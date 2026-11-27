// r12a: mancha (máscara de esfregar) + dissolve por limiar no shader.
// O dissolve não reenvia a textura: só o uniform "corte" anda de 1 a 0 (antes, cada quadro do dissolve
// regravava a máscara inteira na GPU, caro no WebGL).
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back;

uniform sampler2D mascara : source_color, filter_nearest;
uniform vec3 emissao : source_color = vec3(1.0);
uniform float energia = 0.3;
uniform float corte = 2.0;          // > 1 = nada dissolvido; 0 = tudo some
uniform vec2 res = vec2(64.0, 64.0); // pixels da máscara (o ruído do dissolve é por pixel, como antes)
uniform float semente = 0.0;

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(12.9898, 78.233)) + semente) * 43758.5453);
}

// r37 (D075, "o marcador está atravessando o chão"): a tábua da arte sobe até ~2 cm acima do plano do piso.
// A mancha é puxada 3 cm para a câmera ao longo do próprio raio de visão: fica no mesmo lugar da tela, mas
// ganha do piso irregular no teste de profundidade (sem z-fighting e sem afundar).
uniform float puxa = 0.03;

void vertex() {
	vec4 v = MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	float dist = length(v.xyz);
	v.xyz -= v.xyz / max(dist, 0.001) * min(puxa, dist * 0.5);
	POSITION = PROJECTION_MATRIX * v;
}

void fragment() {
	vec4 c = texture(mascara, UV);
	vec2 px = floor(UV * res);
	// limiar de fora para dentro (75% distância ao centro + 25% ruído), igual ao dissolve da CPU
	float dn = length((px + 0.5) / res - 0.5) / 0.7071;
	float lim = clamp(dn * 0.75 + hash(px) * 0.25, 0.0, 1.0);
	if (lim > corte) {
		discard;
	}
	ALBEDO = c.rgb;
	ALPHA = c.a;
	EMISSION = emissao * energia;
	ROUGHNESS = 1.0;
}
