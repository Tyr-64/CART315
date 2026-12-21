shader_type canvas_item;
render_mode unshaded;

// Full-screen post-process pass. Put this on a ColorRect that covers the screen
// (inside a CanvasLayer drawn above everything else). tDiffuse reads whatever has
// been rendered behind it, which replaces three.js's renderTarget2.
uniform sampler2D tDiffuse : hint_screen_texture, filter_linear;

uniform float opacity = 1.0;          // declared in the original but never used
uniform vec2 resolution = vec2(1280.0, 720.0);
uniform sampler2D cellTex;            // declared in the original but never sampled
uniform float iTime = 0.0;
uniform float sceneBright = 0.5;
uniform float coneRodWeight = 0.0;
uniform float coneScale = 0.5;
uniform float rodScale = 0.5;
uniform float foveaSize = 0.5;
uniform float deut = 0.0;
uniform float protan = 0.0;
uniform float tritan = 0.0;
uniform float coneAmount = 1.0;
uniform float rodAmount = 1.0;

vec3 contrast(vec3 adjust, float amount) {
	return ((adjust - 0.5) * max(amount, 0.0)) + 0.5;
}

vec2 hash2(vec2 p) {
	p = vec2(dot(p, vec2(127.1, 311.7)), dot(p, vec2(269.5, 183.3)));
	return fract(sin(p) * 43758.5453);
}

vec3 grey(vec3 colorIn) {
	return vec3(max(colorIn.r, max(colorIn.g, colorIn.b)));
}

// Smooth voronoi that samples tDiffuse per cell.
// colorset.x picks the channel: ~0.2 = blue cones, ~0.5 = red, ~0.7 = green, >= 1.0 = rods.
vec4 voronoi(vec2 x, float scale, vec2 colorset) {
	vec2 n = floor(x);
	vec2 f = fract(x);
	// Was a hard-coded 1.78 (16:9); now follows the actual aspect ratio.
	float aspect = resolution.x / resolution.y;

	vec4 m = vec4(8.0, 0.0, 0.0, 0.0);
	for (int j = -1; j <= 1; j++) {
		for (int i = -1; i <= 1; i++) {
			vec2 g = vec2(float(i), float(j));
			vec2 o = hash2(vec2(n.x + g.x + iTime + colorset.x, n.y + g.y + iTime + colorset.y));
			vec2 offset = n + g;

			// animate
			o = 0.5 + 0.5 * sin(6.2831 * o);

			// distance to cell
			float d = length(g - f + o);

			// cell color
			vec3 startCol = texture(tDiffuse, vec2((offset.x / scale) / aspect, offset.y / scale)).rgb;
			vec3 col = vec3(0.0);

			col.g = clamp(step(0.66, colorset.x) + step(1.0, colorset.x), 0.0, 1.0) * startCol.g;
			col.r = clamp(step(colorset.x, 0.66) * step(0.33, colorset.x) + step(1.0, colorset.x), 0.0, 1.0) * startCol.r;
			col.b = clamp(step(colorset.x, 0.33) + step(1.0, colorset.x), 0.0, 1.0) * startCol.b;

			// rods contrast adjust
			col = (col * step(colorset.x, 1.0))
				+ step(1.0, colorset.x) * contrast(col + contrast(6.0 * col, 0.3), 4.0);
			// cones contrast adjust
			col = (col * step(1.0, colorset.x))
				+ step(colorset.x, 1.0) * contrast(col * 1.25 * smoothstep(0.12, 0.3, sceneBright),
					mix(3.1, 1.2, smoothstep(0.15, 0.4, sceneBright)));

			// colour-blindness simulation (cones only)
			col.r = step(colorset.x, 1.0) * protan * ((col.g + col.b) / 2.0)
				+ step(colorset.x, 1.0) * mix(1.0, 0.0, protan) * col.r
				+ col.r * step(1.0, colorset.x);
			col.g = step(colorset.x, 1.0) * deut * ((col.r + col.b) / 2.0)
				+ step(colorset.x, 1.0) * mix(1.0, 0.0, deut) * col.g
				+ col.g * step(1.0, colorset.x);
			col.b = step(colorset.x, 1.0) * tritan * ((col.g + col.r) / 2.0)
				+ step(colorset.x, 1.0) * mix(1.0, 0.0, tritan) * col.b
				+ col.b * step(1.0, colorset.x);

			// smooth min for colors and distances
			float h = smoothstep(-1.0, 1.0, (m.x - d) / 0.2);
			m.x = mix(m.x, d, h) - h * (1.0 - h) * 0.4 / (1.0 + 3.0 * 0.01);
			m.yzw = mix(m.yzw, col, h) - h * (1.0 - h) * 0.2 / (1.0 + 3.0 * 0.1);
		}
	}
	return m;
}

void fragment() {
	// Godot's FRAGCOORD and screen UVs both start at the top-left, so the
	// coordinate math stays consistent with three.js without any flipping.
	vec2 p = FRAGCOORD.xy / resolution.y;
	vec2 spot = (2.0 * FRAGCOORD.xy - resolution.xy) / min(resolution.x, resolution.y);
	float baseScale = 15.0 * length(spot) - foveaSize;

	float scale = 30.0 * coneAmount;
	scale += step(baseScale, 8.0) * 10.0 * coneAmount;
	scale += step(baseScale, 7.0) * 30.0 * coneAmount;
	scale += step(baseScale, 6.0) * 40.0 * coneAmount;
	scale += step(baseScale, 5.0) * 50.0 * coneAmount;
	scale += step(baseScale, 4.0) * 60.0 * coneAmount;
	scale += step(baseScale, 3.0) * 100.0 * coneAmount;

	vec4 vg = voronoi(scale * p, scale, vec2(0.70, 0.0));
	vec4 vr = voronoi(scale * p, scale, vec2(0.50, 12.0));
	vec4 vb = voronoi(scale * p, scale, vec2(0.20, 22.0));
	vec4 vRods = voronoi(70.0 * rodAmount * p, 70.0 * rodAmount, vec2(2.0, 25.0));

	// gamma
	vec3 colg = sqrt(vg.yzw) - (0.5 + coneScale) * vg.x;
	vec3 colr = sqrt(vr.yzw) - (0.5 + coneScale) * vr.x;
	vec3 colb = sqrt(vb.yzw) - (0.5 + coneScale) * vb.x;
	vec3 colRods = grey(sqrt(vRods.yzw) - (0.8 + rodScale) * vRods.x);

	vec3 col = clamp(colg, vec3(0.0), vec3(1.0))
		+ clamp(colr, vec3(0.0), vec3(1.0))
		+ clamp(colb, vec3(0.0), vec3(1.0));

	col = mix(smoothstep(0.0, 9.3, baseScale) * colRods, col,
		smoothstep(0.1, 0.42, sceneBright * coneRodWeight));

	COLOR = vec4(col, 1.0);
}
