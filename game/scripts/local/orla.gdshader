// r37 (D075, "borda mar/areia ainda minecraft"): a água entra por cima da beira reta da areia numa língua
// irregular que vai e volta, com espuma na ponta. Uma fita deitada na beira: UV.x ao longo da beira (0..1 =
// "comp" metros), UV.y = 0 na beira e 1 a "larg" metros para dentro da areia. Pixel de 1/16 m, como a arte.
// modo "anel": a mesma espuma num anel elíptico (o casco da coca); UV centrado, raio 1 = a borda do anel.
shader_type spatial;
render_mode unshaded, blend_mix, cull_disabled, depth_draw_never, shadows_disabled;

uniform vec4 cor_agua : source_color = vec4(0.36, 0.72, 0.80, 0.70);
uniform vec4 cor_espuma : source_color = vec4(0.95, 0.98, 1.0, 0.92);
uniform vec4 cor_molhado : source_color = vec4(0.45, 0.40, 0.30, 0.30);
uniform float comp = 4.0;
uniform float larg = 1.0;
uniform float semente = 0.0;
uniform float forca = 1.0;      // 0..1: quanto a onda avança agora (a fita some na cheia por fora)
uniform bool anel = false;

float h1(float x) {
	return fract(sin(x * 127.1 + semente * 31.7) * 43758.5453);
}

float ruido(float x) {
	float i = floor(x);
	float f = fract(x);
	f = f * f * (3.0 - 2.0 * f);
	return mix(h1(i), h1(i + 1.0), f);
}

void fragment() {
	vec2 px;
	float v;
	float x;
	if (anel) {
		vec2 c = (UV - 0.5) * 2.0;                 // -1..1
		px = floor(UV * vec2(comp, larg) * 16.0) / 16.0;
		vec2 cq = (px / vec2(comp, larg) - 0.5) * 2.0;
		float r = length(cq);
		float ang = atan(cq.y, cq.x);
		x = ang * 3.0;
		// a borda do casco em r 0,78; a espuma se espalha para fora até ~1
		float borda = 0.78 + 0.10 * ruido(x * 1.7 + TIME * 0.6) + 0.05 * sin(TIME * 1.3 + ang * 4.0);
		if (r < 0.74 || r > borda + 0.06) {
			discard;
		}
		float k = smoothstep(borda + 0.06, 0.74, r);
		ALBEDO = cor_espuma.rgb;
		ALPHA = cor_espuma.a * k * (0.55 + 0.45 * forca);
	} else {
		px = floor(UV * vec2(comp, larg) * 16.0) / 16.0;   // metros, quantizados em 1/16
		x = px.x;
		v = px.y / larg;
		float onda = 0.5 + 0.5 * sin(TIME * TAU / 2.4 + semente);
		float t = 0.18 + 0.38 * ruido(x * 0.9) + 0.16 * ruido(x * 2.7 + 5.0) + 0.18 * onda * forca;
		if (v > t + 0.22) {
			discard;
		}
		if (v > t) {
			// areia molhada além da língua (escurece, sem água)
			ALBEDO = cor_molhado.rgb;
			ALPHA = cor_molhado.a * (1.0 - (v - t) / 0.22);
		} else if (v > t - 0.07) {
			ALBEDO = cor_espuma.rgb;
			ALPHA = cor_espuma.a;
		} else {
			ALBEDO = cor_agua.rgb;
			ALPHA = cor_agua.a * (0.55 + 0.45 * (1.0 - v / max(t, 0.01)));
		}
	}
}
