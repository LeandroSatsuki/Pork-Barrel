extends Node
## Arquivo ÚNICO de tuning do Pork Barrel.
## Todos os números do FEEL.md (feel) e do GDD §4, §6, §7 e §9 (economia) moram aqui.
## O código lê Feel.FEEL["chave"]; nada de número mágico espalhado.
## F1 abre o painel do LabTune (tools/godot-lab/tune_panel.gd) com um slider por valor.
## Mudanças: Change Request no FEEL.md / GDD.md e changelog do arquivo dono.

var FEEL := {
	# --- FEEL §1 Movimento e câmera ---
	"andar": 4.5,              # m/s
	"correr": 6.5,             # m/s (Shift)
	"t_acel": 0.10,            # s até a vel. máx.
	"t_parar": 0.08,           # s até parar
	"olho": 1.6,               # m
	"fov": 80.0,               # graus (70–100 nas opções)
	"sens": 0.12,              # graus por pixel de tela, sem aceleração
	"balanco": 0.02,           # m (balanço da cabeça; desligável)
	"gravidade": 20.0,         # m/s² (r23: também é a gravidade do pulo)
	"pulo_altura": 0.5,        # m (r23, D045): passa caixote e degrau; não é plataforma
	"pulo_altura_artefato": 0.25, # m carregando o artefato
	"pulo_coyote": 0.1,        # s depois de sair do chão ainda pula
	"pulo_buffer": 0.1,        # s antes de tocar o chão o aperto vale
	# --- FEEL §2 Interação ---
	"alcance": 2.2,            # m do olho
	"pulso_hz": 3.0,           # contorno pulsando no alvo
	# Esfregar
	"pincel": 0.18,            # m, raio do pincel
	"esfregar_forca": 0.3,     # alpha removido por carimbo do pincel (calibrado no greybox)
	"esfregar_passo": 0.025,   # m de trajeto do cursor entre carimbos (só movimento limpa)
	"esfregar_ganho": 1.0,     # px do mouse -> px do cursor de esfregão
	"fecha_em": 0.96,          # fração limpa que fecha a mancha
	"dissolve_t": 0.25,        # s: a mancha fechada some pela máscara, de fora para dentro (r4)
	"mancha_px_m": 64.0,       # resolução da máscara (px por metro)
	# Pegar e jogar fora
	"pegar_t": 0.08,           # s até a mão
	"segurar_dist": 1.4,       # m do olho
	"arremesso_teto": 12.0,    # m/s
	"arremesso_reto": 9.0,     # m/s (clique direito)
	"arremesso_min_px": 350.0, # px/s de mouse para soltar virar arremesso
	"arremesso_ganho": 0.006,  # (m/s) por (px/s)
	"arremesso_lado": 0.15,    # peso lateral do flick (era 0,6; crítica r1 F3)
	"ralo_cone": 12.0,         # graus, ajuda de mira
	"ralo_raio": 0.6,          # m em volta da boca
	"canal_vel": 1.5,          # r18: correnteza do canal do moinho (m/s); o resto desce visível até a roda
	"canal_ajuda_dist": 2.5,   # r18: ajuda de mira ao longo da margem (até esta distância da água)
	"tremonha_raio": 0.55,     # r18: boca da tremonha (mezanino)
	"tremonha_max": 0.35,      # r18: "pequeno" = maior lado até 0,35 m (grãos 0,33, escama 0,28, gosma 0,25); cacos 0,48 e saco 0,64 entalam
	"tremonha_trava": 4.0,     # r18: resto grande entala a tremonha por 4 s e volta
	"relogio_ciclo": 15.0,     # r20: a cada 15 s um canteiro dorme (Torre G)
	"relogio_aviso": 3.0,      # r20: pétalas, sino na passagem e ponteiro 3 s antes
	"ralo_succao": 0.15,       # s
	"entalar_t": 1.5,          # s parado fora de lugar válido -> puf
	# Consertar
	"martelo_antecip": 3,      # quadros de antecipação; impacto no seguinte
	"hitstop_martelo": 0.05,   # s
	"tremor_martelo": 0.05,    # m
	"ritmo_alvo": 0.35,        # s entre marteladas
	"ritmo_tol": 0.12,         # ± s
	"bonus_perfeito": 0.5,     # +50% do valor
	"marteladas": 3,
	# --- FEEL §3 Moedas ---
	"moedas_voo": 0.45,        # s
	"moedas_escalona": 0.03,   # s entre moedas
	"bolsa_conta": 0.3,        # s para o contador chegar
	"bolsa_pulo": 1.15,        # escala por moeda
	"bolsa_pulo_t": 0.1,       # s
	"combo_reset": 1.5,        # s sem moeda volta o tom
	# --- FEEL §4 Relógio e fim ---
	"tempo_P": 100,            # s (crítica r1 F1: era 150)
	"tempo_M": 140,            # s (era 210)
	"tempo_G": 180,            # s (era 270)
	"alerta_final": 30,        # s
	"sino_segurar": 0.6,       # s segurando E
	"laudo_linha": 0.25,       # s por linha
	"laudo_entra_t": 0.4,      # s: o papel do laudo sobe do pé da tela (r4)
	"hitstop_carimbo": 0.08,   # s
	"tremor_carimbo": 0.12,    # m
	# --- r3 (conceito-r3-acoes.md §6, D019) ---
	# Consertar: anel de precisão por prego
	"pregos_P": 4, "pregos_M": 5, "pregos_G": 5,
	"anel_t": 0.8,             # s para o anel fechar
	"anel_perfeito": 0.06,     # ± s (bônus)
	"anel_bom": 0.15,          # ± s
	"anel_r0": 34.0,           # px do anel aberto (viewport 640x360)
	"anel_ralvo": 7.0,         # px do anel-alvo
	# Guardar
	"guardar_P": 5, "guardar_M": 6, "guardar_G": 8, "guardar_roubo": 8,
	"guardar_min": 10, "guardar_max": 18,
	# r30 (CR-06): Grudado (ataque do slime). Fora dos pins
	"grude_poca": 0.35, "grude_forca_mult": 0.27, "arrancar_t": 0.6, "arrancar_pedacos": 2, "grude_estica": 0.25,
	"grude_estica_t": 0.3, "grude_volta_t": 0.2, "grude_valor": 8, "grude_auto_ralo": 3.0,
	"slime_frac_mancha": 0.6, "slime_frac_resto": 2.0, "slime_frac_guardar": 0.6,
	"guardar_ima": 0.5,        # m: encaixe magnético no contorno certo
	"contorno_dist": 8.0,      # m: o contorno brilha quando você segura um objeto da classe
	# Queimar
	"queimar_bombadas": 8,     # cliques no fole (~2,5 s)
	"queimar_queda": 0.10,     # fração por segundo que a barra perde com o fole parado
	"fole_pausa": 0.45,        # s sem bombear até a barra começar a cair
	"fole_dist": 3.0,          # m da boca: mais longe, a prova cai do fogo (a barra para)
	"queimar_min": 28, "queimar_max": 38,
	# Levar ao carro (artefato)
	"artefato_vel": 2.7,       # m/s carregando (sem correr)
	"artefato_quebra": 3.5,    # m/s de batida/queda que quebra
	"artefato_altura": 0.6,    # m do chão (carregado nos braços)
	"artefato_frente": 0.9,    # m à frente
	"artefato_seguir_t": 0.25, # s (mola mais lenta: é pesado)
	"artefato_seguir_max": 6.0,# m/s
	"artefato_carencia": 0.5,  # s depois de pegar sem contar batida
	"cacos_n": 3,
	"arriscado_valor": 0.35,   # r4: o 2º contrato da mesa vale +35% (mais provas no mesmo tempo vêm do sorteio)
	"dialogo_cps": 70.0,       # r5: letras por segundo no balão de fala
	"assinatura_t": 0.5,       # r6 (D027): rabisco da assinatura do Bart antes do carimbo
	"pistas_na_fase": false,
	"vm_fov": 50.0,            # r14b: FOV da câmera do viewmodel (ferramenta na mão)
	"vm_escala": 0.62,         # escala das ferramentas na mão (~20–25% da altura da tela)
	# r12 (D034, árvore r2, conceito/arvore-r2.md): custos e efeitos dos 18 nós
	# r25 (D058): o ramo Almoxarifado saiu da árvore e virou a loja (loja_*, abaixo)
	# r27 (Amarração A): o Plano de Carreira custa HORAS do banco (0,045 h por coroa do preço antigo; pacing-r27)
	"custo_lupa": 9, "custo_culpar_gato": 14, "custo_relogio_bolso": 20, "custo_letra_dourada": 27, "custo_carimbo_ouro": 36, "custo_contrato_duplo": 50,
	"custo_comissao_11": 25, "custo_comissao_12": 45,   # r31 (D067): comissão 10 -> 11 -> 12% (pacing-r31)
	"custo_cafe": 7, "custo_rato": 14, "custo_juninho": 20, "custo_corvo": 27, "custo_primo": 34, "custo_lareira": 45,
	# r27: Banco de Horas. Sobra do turno com laudo limpo (>= pressa_min_limpo) vira horas, com teto por turno.
	"horas_por_s": 0.5, "horas_teto": 15,
	# r28 (CR-07, porto-r2 §10): a maré do Porto (fora dos pins)
	"mare_ciclo": 40.0, "mare_aviso": 3.0, "mare_y_patamar": -1.0, "mare_y_cheia": -0.3, "mare_y_baixa": -1.9,
	"devolucao_t": 3.0, "submerso_mult": 2.0, "molhado_mult": 2.0,
	# r27 (D060): metas do Coach Max, [alvo inicial, prêmio em horas]; paga por fatia (prêmio ÷ alvo por unidade);
	# a 100% o alvo triplica (o valor por unidade fica igual)
	"metas": {"manchas": [500, 200], "restos": [300, 240], "pregos": [1000, 200], "guardados": [300, 180],
		"queimados": [100, 200], "artefatos": [50, 200], "consertos": [60, 120]},
	# r25 (D058): loja de ferramentas. [comprar, melhoria 1, melhoria 2] em coroas; no núcleo o índice 0 não se usa.
	# Melhorar é direto (sem troca). Recalibrado no pacing-sim (evidencias/pacing-r25.md).
	"loja_balde": [150, 300, 500], "loja_carrinho": [350, 450, 650],
	"loja_esfregao": [0, 300, 600], "loja_martelo": [0, 350, 650], "loja_fole": [0, 300, 550],
	"balde_cap_nv": [3, 4, 5],           # restos de uma vez (o da mão conta)
	"esfregao_nv": [1.0, 1.5, 2.0],      # largura do pincel
	"martelo_nv": ["", "perfeito", "bom"],  # a partir de qual acerto a martelada prega 2 pregos
	"fole_nv": [1.0, 0.75, 0.5],         # bombadas (o nível 2 também queima na tocha/lampião, como o antigo Fole de Bolso)
	"carrinho_quebra_nv": [2.0, 3.0, 4.0],  # quantas vezes o limite de batida o artefato aguenta
	"balde_cap": 3,            # restos carregados de uma vez (o da mão conta)
	"balde_boca_dist": 2.6,    # m da boca para despejar o balde (olhando para ela)
	"balde_bonus": 4,          # moedas por resto no "arroto triplo" (despejar o balde na fornalha)
	"esfregao3_mult": 2.0,     # pincel 2x
	"carrinho_quebra_mult": 2.0,  # o artefato aguenta batidas até 2x o limite
	"fole_bolso_mult": 0.5,    # metade das bombadas
	"fogo_extra_raio": 0.6,    # m: jogar a prova de queimar no lampião/tocha
	"lupa_t": 3.0, "lupa_recarga": 20.0,
	"letra_dourada_mult": 3.0,
	"carimbo_ouro_mult": 2.0,
	"cafe_t": 20.0, "cafe_mult": 1.4,
	"rato_vel": 0.9, "rato_raio": 2.5, "rato_resto_max": 0.4, "rato_comer_t": 1.0,
	"lareira_clausulas": 4,
	"esfregao_mola": 22.0,     # r12a: 1/s, quão rápido a cabeça do esfregão 3D alcança o ponto do mouse (inércia leve)
	"esfregao_incl": 18.0,     # graus máximos que a cabeça inclina na direção do movimento
	"esfregao_incl_v": 0.012,  # graus por (m/s) de velocidade da cabeça
	"arte_noct": true,          # r8: liga a arte por nome do cenário (pecas em dados/cenarios/*.json) quando os GLB chegarem
	"dica_chance": 0.6,        # r7 (D030): chance de alguém passar pela mesa com uma dica (e um bônus) antes de assinar
	"dica_entra_t": 0.9,       # s depois de abrir o pergaminho até o personagem chegar
	"dono_chance": 0.34,       # r7: chance do artefato do contrato ser um objeto com dono no escritório
	"copinho_chance": 0.34,    # r7: chance do copinho de café da empresa aparecer num canto da fase (cenário)
	"bonus_artefato": 0.2,     # artefato_20: +20% no valor do artefato
	"bonus_fole": 2,           # fole_rapido: bombadas a menos para queimar
	"bonus_pressa": 0.5,       # pressa_50: +50% no bônus de pressa
	"bonus_luva": 1,           # luva_1: batidas que o artefato aguenta   # r6 (D026): a pista secreta saiu da fase; o código fica atrás desta flag
	"pegada_frac": 0.6,        # pegada de bota vale 60% de uma mancha
	"pegada_dobro": 2.0,       # tesouro no barril: pegadas contam em dobro no laudo
	# --- GDD §4 Provas ---
	"mancha_min": 15, "mancha_max": 25,
	"resto_min": 10, "resto_max": 20,
	"dano_min": 30, "dano_max": 45,
	"brasa_valor": 10,
	"poca_gota_valor": 15,
	"gota_intervalo": 20.0,    # s (slime)
	"brasa_prazo": 30.0,       # s (dragão)
	"artefato_frac": 0.22,     # até 25% do pedido
	"artefato_lento": 0.6,     # anda 60% mais devagar
	"mult_M": 1.5,             # quantidade de provas no M em relação ao P
	"mult_G": 2.1,
	"pressa_por_s": 0.0,        # r27: a pressa não paga mais coroas (virou horas: horas_por_s)
	"pressa_min_limpo": 0.8,   # só ganha pressa quem tirou 80% do pedido (CR-01, 22/11)
	# --- GDD §6 Semana e cláusulas ---
	"cota_inicial": 450,        # reserva (só se a soma dos pedidos falhar)
	"cota_frac": 0.64,          # r27: era 0,65; a pressa saiu da comissão (pacing-r27: o mediano fecha 2,8 semanas seguidas, antes 2,5)          # cota = 65% da soma dos 3 pedidos da semana (crítica r1 F2)
	"cota_sobe": 0.15,         # +15% por semana: semana 2 pede ~75% da soma (CR-02, orquestrador)
	"demitido_guarda": 0.5,    # 50% vira economia
	"letra_miuda_mult": 2.0,
	"faminta_raio": 1.5,       # m
	"martelo_leve_mult": 2.0,
	"relampago_tempo": 30,     # s a menos
	"relampago_valor": 0.5,    # +50%
	"botas_raio": 0.35,        # m do rastro de espuma
	# --- GDD §7 Árvore ---
	"espuma_t": 3.0,           # s limpando sozinho
	"tapete_frac": 0.7,        # 70% do valor
	"cha_t": 10.0,             # s de relógio parado
	"goblin_raio": 1.5,        # m da porta
	"goblin_viagem": 2.5,      # s até a fornalha
	"corvo_n": 3,
	"custo_espuma": 300, "custo_tapete": 500, "custo_cha": 375,   # ×2,5 (crítica r1 F2)
	"custo_gato": 625, "custo_goblin": 750,   # árvore r1 (fora; a migração do save usa Jogo.NOS_ANTIGOS)
}


func _ready() -> void:
	add_to_group("lab_tunable")


func f(chave: String) -> float:
	return float(FEEL[chave])


func i(chave: String) -> int:
	return int(FEEL[chave])
