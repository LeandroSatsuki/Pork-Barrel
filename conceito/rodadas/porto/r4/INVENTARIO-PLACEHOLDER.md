# Inventário de placeholder — Porto (P e M) e os outros quatro cenários

Crítico de arte isolado, 26/11/2026. Não construí nada disto. Pedido do dono: D068 e D073.

## Como foi feito e o que vale

- **Alvo: o build que o dono jogou.** As capturas rodam o pacote exportado `game/build/web/index.pck` (imprime `BUILD r31b`, gravado 26/11 02:39), nativo, com `--main-pack`.
- **A pasta `game/` estava sendo editada por outra sessão durante a auditoria** (03:47–03:51: `porto_sala.gd`, `dano.gd`, `gerador.gd`, `chama.gd`, `porto.json`; comentários `r32`). Um lote meu rodado da pasta viva quebrou na compilação (`Could not find type "Chama"`) e foi descartado. Por isso:
  - os **números de linha são do r31b** (li `porto_sala.gd` e `dano.gd` antes das 03:47). No arquivo de hoje as linhas já andaram;
  - vários itens abaixo **já têm correção em andamento no r32** (marquei "r32 mexe"). Não conferi o r32: nada dele foi visto rodando por mim.
- **Captura:** `evidencias/auditoria-placeholder/capturar.py` teleporta o jogador (`--lab-pos`), vira a câmera para uma lista de pontos (LabProbe) e guarda um PNG de 640×360 por mira. Lotes: `lote_porto_m.ps1`, `lote_outros.ps1`. Folhas de contato: `_f_*.png` (Porto) e `_g_*.png` (outros).
- **Contratos vistos:** Porto M dragão (seed 2), slime (1), roubo (5); Porto P slime (1); Mansão M, Forja G, Moinho G, Torre G no dragão (seed 2). Maré cheia e baixa (`--lab-mare-t0=24`).
- **Nota do Porto r31b, pela rubrica do crítico: 52/100, reprovado.** Silhueta 7, harmonia 5, texel 5, acabamento 3, material 5, função 6, referência 5. Reprova sozinho por "peça faltando/cortada" (R-006): fachada, cercas, forro, danos em caixa.
- **Não capturado (digo, não invento):** o Porto com o gigante (fora do sorteio); a Forja e o Moinho em P/M; a Mansão P; a Torre P/M e a galeria (y 2,4); os estados "consertado" dos danos; o contrato com a grade da varanda aberta. O G do Porto não existe.

Legenda — **Tipo:** caixa (cor chapada) · sem modelo · torto · cortado · vazio · shader solto. **Grav.:** 1 o dono vê na hora · 2 vê andando · 3 só procurando. **Quem:** ARTE (falta peça) · PROG (montar peça que existe, ou bug de posição/rotação).

---

## 1. Porto (P e M)

Coordenadas em metros (x, y, z); o mar fica em −z. Arquivo sem nome = `game/scripts/local/porto_sala.gd`.

### 1.1 Estrutura do armazém

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| P01 | **Fachada sul (porta do carrinho):** duas lajes cinza-claras lisas ladeiam a porta, 20 cm à frente da arte e 50 cm mais altas que o beiral; entre laje e portão sobra uma faixa creme | x −10..2, z 3,0–3,2 · `pm_H_rua_0`, `pm_O_fachada_3`, `pm_H2_rua_4` | :91–92 (`_parede` sul) + :481–484 | cortado / caixa | 1 | PROG: a arte só veste a face de dentro. Vestir a face de fora com `parede_2x3`/`parede_janela_2x3` espelhadas e baixar a caixa para 3,0 m. r32 mexe (:499) |
| P02 | Fachada sem janela por fora: as 2 janelas do sul e a do oeste só existem por dentro | (−9; 3), (−3; 3), (−10; 0) · `pm_H_rua_2`, `pm_J_rua_o_2` | idem P01 | cortado | 2 | PROG (mesma correção de P01) |
| P03 | **Fundo da janela:** os vidros são retângulos creme opacos; atrás está a caixa da parede | 3 janelas · `pm_L_janelas_0`, `pm_L_janelas_5` | `parede_janela_2x3.glb` sobre :91–93 | caixa | 1 | ARTE: vidro com céu/mar pintado ou vão aberto de verdade (aí PROG recorta a caixa) |
| P04 | Paredes oeste, norte e leste por fora: caixa creme/branca lisa, sem rodapé nem tábua | oeste x −10,2; norte z −3,2 (x −10..−8,5 e −3,6..−2); leste x 2,2 · `pm_J_rua_o_3`, `pm_D_carreira_5`, `pm_E_cais_o_0`, `pP_B_2` | :86–87, :93, :95, :98 | caixa | 1 | PROG (peças existem: `parede_2x3.glb`) |
| P05 | **Parede leste por dentro, M:** trecho z −0,7..1,0 é caixa branca nua (a arte só cobre z 1..3) | x 2,0 · `pm_A_armazem_1`, `pm_B_nave_3`, `ps_B_0` | :95 × :490 (no M só `Vector3(2,0,2)`) | caixa / cortado | 1 | PROG: falta 1 módulo; pede peça de 1,7 m ou um batente (ARTE se não houver) |
| P06 | **Teto:** forro é uma laje cinza chapada de 12,4 × 6,4 m | y 3,05 · `pm_A_armazem_3`, `pm_B_nave_5` | :99 | caixa | 1 | PROG: tirar o forro e deixar ver `telhado_agua.glb` + `tesoura.glb` (já montados em :495–503, escondidos atrás da laje). Se o telhado não tiver face de dentro, ARTE |
| P07 | Tesouras do greybox: 4 vigas marrons lisas atravessando o teto | x −10, −6, −2, 2; y 2,9 · `pm_A_armazem_3` | :100–101 | caixa | 1 | PROG: sobram com a `tesoura.glb` montada; apagar ou trocar |
| P08 | **Pilares** entre as naves: 2 prismas marrons de 0,4 × 3,0 × 0,4 | (−2; −0,3) e (−2; 2,0) · `pm_A_armazem_1`, `pm_B_nave_4` | :102–103 | caixa | 1 | ARTE: falta `pilar` do Porto (o do `moinho/kit` é de outra madeira) |
| P09 | Verga da carreira: prisma marrom 4,0 × 0,6 × 0,25 | (0; 3,2; −3,1) · `pm_D_carreira_5` | :90 | caixa | 1 | ARTE (a verga da varanda vem na `varanda.glb`; a da carreira não tem peça) |
| P10 | Verga do vão para o cais (M): prisma marrom | (2,1; 3,2; −1,85) · `pm_E_cais_o_5` | :96 | caixa | 2 | ARTE (junto com P05) |
| P11 | Forro e paredes passam do telhado: aba cinza de 20 cm em volta e topo das caixas acima do beiral | perímetro, y 3,0–3,5 · `pm_E_cais_o_5`, `pm_H2_rua_1` | :85 (`h := 3.5`), :99 | cortado | 2 | PROG |
| P12 | **Barril do roubo:** prisma marrom 0,66 × 0,9 × 0,66 (os outros barris são arte) | (−1,5; −1,9) · `pm_B_nave_2`, `pr_B_2` | :164–165 | caixa | 1 | PROG: montar `porto/barril_porto.glb` |

### 1.2 Cercas e guarda-corpos (`_guarda`, :737–756: corrimão e postes em BoxMesh)

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| P13 | **Cerca do barco (carreira):** corrimão laranja liso e postes lisos; o corrimão fica horizontal na média da altura numa rampa de 11°, então não encosta nos postes | x ±2, z −3..−7, e o pé em z −7 · `pm_D_carreira_2`, `pm_D_carreira_3` | :109–111; :747–749 (só `rotation.y`) | caixa / torto | 1 | ARTE: falta guarda-corpo de rampa. PROG: inclinar o corrimão (falta `rotation.x`) |
| P14 | Postes da varanda sob o corrimão turquesa da arte: prismas marrons duplicando a peça | x −8,5..−3,6, z −5 · `pm_C_varanda_1`, `pP_D_0` | :106–108 | caixa | 2 | PROG: `_guarda(..., visivel=false)` como já se faz no cais (:114) |
| P15 | Cerca do cais para a rua e ponta leste (M): cabo branco liso e postes cinza lisos | z 3 (x 2..11 e 13..18), x 18 · `pm_F_cais_m_3`, `pm_G_cais_l_0` | :119–121 | caixa | 2 | PROG: `estacas_cabo.glb` + `estaca_cabo_ponta.glb` já existem (usados só na borda norte, :116–118) |
| P16 | Cerca da rua (fundo e pontas): idem | z 7 (x −10..18), x −10, x 18, x 2 no P · `pm_H_rua_3`, `pm_I_rua_l_1`, `pP_B_0` | :157–162 | caixa | 2 | PROG (mesma peça). O dono disse que o perímetro "está ok"; listo porque é BoxMesh |

### 1.3 Peças do cais (M)

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| P17 | **Banca de peixe:** caixa creme 3,0 × 1,0 × 1,0 | (4,5; 0,5; 2,4) · `pm_E_cais_o_1`, `pm_E_cais_o_3` | :130 | caixa | 1 | PROG: **`porto/banca_peixe.glb` existe e não é carregada por nenhum script** |
| P18 | Peças prontas e nunca montadas: `lampiao_poste`, `prancha`, `trapiche`, `coca_conves` | — | sem referência em `scripts/` nem `dados/` | sem montar | 2 | PROG (o lampião de poste e o trapiche respondem a P16 e V2) |

### 1.4 Caldeira (a "fornalha" do Porto)

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| P19 | **Caixa translúcida cinza em cima do tripé** (a "fumaça"): BoxMesh 0,4 × 1,2 × 0,4 com alpha; na cheia escala 1,6 × 0,5 e fica branca | (1,3; ~1,9; −5,8) · `pm_D_carreira_4`, `pm_D_carreira_5`, `pr_C_1` | :253–256, :383–384 | shader solto | 1 | PROG/ARTE: fumaça em quadros. r32 mexe (`chama.gd`, provisório gerado em código) |
| P20 | **Sem fogo embaixo:** só a malha `brasa_viva` com emissão; nada anima | idem · `pm_D_carreira_0`, `pm_D_carreira_1` | :241 (`_emissivo`), :376–382 | sem modelo | 1 | ARTE: 4 quadros de chama (o r32 espera `porto/fogo/chama_%d.png`). PROG já montou o provisório |

### 1.5 Provas, restos e consertos do Porto

| nº | Prova | Como aparece · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| P21 | **`p_queimar_estopa`** (1 no M, 2 no P; todo contrato) | bloco **magenta** 0,35 × 0,12 × 0,25 · `pm_N_portinhola_1`, `ps_C_1`, `pr_B_1`, `pP_A_3` | `porto.json` "ambiente" (sem "modelo") → `gerador.gd`:335 forma "caixa" → `local.gd`:566 usa `COR_QUEIMAR` (0,8; 0,1; 0,55) e ignora a "cor" do JSON | caixa | 1 | ARTE: falta `estopa`. PROG: `local.gd`:566 não lê `d["cor"]` |
| P22 | `p_resto_espinha` (M, cais) | bloquinho branco 0,4 × 0,06 × 0,12 · `ps_D_1` | `porto.json` "ambiente" → `gerador.gd`:366 | caixa | 2 | ARTE: falta `espinha` |
| P23 | **Danos trocados** (`trocar_danos`): banca, barril, arca, cofre de alfândega, portinhola, estrado, tábua | caixas chapadas com pregos: portinhola teal 0,9 × 1,8 (em cima da janela), estrado cinza na parede, banca cinza-verde, barril bege, arca azul-acinzentada, cofre cinza-escuro · `pm_N_portinhola_0`, `ps_A_0`, `ps_C_0`, `ps_D_0`, `pr_A_0`, `pr_B_0`, `pm_F_cais_m_3` | `gerador.gd`:560–566 (`p.erase("modelo")`) → `dano.gd`:87–100 | sem modelo | 1 | ARTE: 7 peças (quebrada + `_ok`). Até lá PROG pode manter os GLB de `provas/` (gaveta, cofre, mesa, cadeira, porta, prateleira). r32 mexe (`gerador.gd`:567) |
| P24 | **`p_dano_lampiao`** (todo contrato) | a arte existe (`lampiao_parede.glb`) mas nasce virada para +z em qualquer parede: de costas na sul, de perfil na leste · `pm_M_perto_0`, `pm_M_perto_3`, `ps_B_0`, `ps_B_1`, `pr_C_0` | `dano.gd`:68 (lista de `_base_rot` sem o lampião) | torto | 1 | PROG. r32 mexe (`dano.gd`:73) |
| P25 | Dano de parede em parede norte/oeste/leste | caixa sem giro para a normal: atravessa a parede ou fica de lado | `dano.gd`:42–71: o `match` usa o nome já trocado e não acha "prateleira"/"porta" | torto | 1 | PROG. r32 mexe (`nome_base`) |
| P26 | Portinhola nasce sobre a janela | (−8,97; 0,92; 2,94) em cima da janela de (−9; 3) · `pm_L_janelas_3` | `porto.json` parede "s" `excl` não exclui as janelas | cortado | 2 | PROG (D072 no r32 cobre) |
| P27 | Quadro vermelho de devolução, grade, bote, régua, boia, sinal, caixotes, guindaste, toldo, varal, placa de carga | arte | — | — | — | ok |

Têm modelo e estão certos: escama, pé de cabra, cacos, gosma, goteira, brasa, pegadas, vinho, maresia, livros, ferramentas, panelas, potes, artefatos, grade da varanda, bote.

### 1.6 Água e borda (D069, D070)

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| P28 | **Faixa de água mais clara/verde:** são dois planos com texturas diferentes; o raso (44 × 7,5 m) é verde-turquesa, o fundo é azul | raso z −10,5..−3; fundo z < −10,5 · `pm_C_varanda_0`, `pm_B_nave_0`, `pm_K_cais_ne_0` | :199–209 (`agua_raso_*` × `agua_mar_*`), :15–18 | — | 1 | PROG: um material só. r32 mexe (:209) |
| P29 | **Borda quadrada:** (a) emenda reta raso/fundo em z −10,5; (b) o plano do raso acaba em retângulo em x −12 e x 32; (c) a espuma são quads em pé de 2,0 × 0,5 m colados nas faces; (d) a vala na baixa é um retângulo verde recortado na areia; (e) o baixio da arte acaba em degrau reto a leste do cais | (a) `pm_D_carreira_3`; (b)(e) `pm_K_cais_ne_1`, `pm_Kb_cais_baixa_1`; (d) `pm_Db_carreira_baixa_2` | :199–200, :635–669 (`_espuma_batida`), :187 | caixa | 1 | PROG (a)(b)(c). ARTE (d)(e): borda irregular do baixio e da vala. r32 mexe em (c) |

### 1.7 De onde se vê o vazio (D071)

O fundo é um cilindro de raio 140 m com a pintura do horizonte (:673–697). Não há chão nem água fora destes retângulos: raso x −12..32, z −10,5..−3; fundo x −50..70, z < −10,5; rua até z 7.

| nº | De onde | O que se vê · captura | Grav. |
|---|---|---|---|
| V1 | **Rua, olhando para o sul** por cima da cerca (qualquer x) | verde-acinzentado liso até o pé do cilindro: é o abismo que o dono viu · `pm_H_rua_3`, `pm_H_rua_4`, `pm_I_rua_l_1` | 1 |
| V2 | Rua, canto oeste (−10; 7), olhando oeste e para baixo | o mar acaba numa diagonal reta contra o vazio · `pm_J_rua_o_0`, `pm_J_rua_o_1`, `pm_J_rua_o_4`, `pm_H_rua_5` | 1 |
| V3 | Rua, ponta leste (x 18 no M; x 2 no P) | idem a leste · `pm_I_rua_l_2`, `pm_I_rua_l_3`, `pP_B_0`, `pP_B_1` | 1 |
| V4 | Cais, ponta leste (M) | baixio em degrau, faixa turquesa, depois o vazio em x 32 · `pm_G_cais_l_0`, `pm_G_cais_l_2`, `pm_K_cais_ne_1` | 1 |
| V5 | Varanda, olhando oeste | o raso acaba em x −12 · `pm_C_varanda_2` | 2 |
| V6 | Carreira no P, olhando leste | onde seria o cais, raso até x 32 e vazio · `pP_C_0`, `pP_C_2` | 2 |

Correção: PROG (plano de mar até o anel, chão do lado de terra). ARTE: ilha ao fundo e polimento dos navios (pedido no D071), fundo de rua. r32 mexe (:200, :720; existe `porto/rua_fundo.glb` novo).

---

## 2. O que o dono apontou: confirma? Qual a causa?

| Item do dono | Confirma | Causa técnica | nº |
|---|---|---|---|
| Bloquinhos rosa que vão ao fogo | **Sim** | A estopa não tem modelo e `local.gd`:566 pinta toda prova de queimar sem GLB com `COR_QUEIMAR` magenta | P21 |
| Fornalha sem fogo embaixo | **Sim** | Só há uma malha emissiva estática (`brasa_viva`) | P20 |
| Shader sobre um quadrado no pilar/triângulo | **Sim** | O "triângulo" é o tripé da caldeira; o quadrado é a `fumaca`: BoxMesh com alpha, sem textura | P19 |
| Placas de consertar tortas | **Sim, em parte** | Não é o giro de "quebrado" (esse nem roda). O `match` do `dano.gd` procura o nome original e o Porto já trocou o nome: o dano de parede perde o giro para a normal. Vi a portinhola e o estrado na parede sul, onde a caixa fica reta; nas paredes norte, oeste e leste o código dá o erro, mas não capturei um caso | P25 |
| Lanternas tortas | **Sim** | `p_dano_lampiao` ficou fora da lista que gira o dano para a normal da parede (`dano.gd`:68). É rotação do nó, não o modelo | P24 |
| Placa sem modelo | **Sim** | `trocar_danos` apaga o "modelo" (`gerador.gd`:566) e o dano vira caixa de cor | P23 |
| Parede da porta do carrinho cortada | **Sim** | A arte veste só a face interna. Por fora ficam as caixas do greybox (:91–92), lisas, à frente e mais altas; no vão da porta aparece a arte recuada. Vi laje + faixa creme de cada lado, simétrico; **não reproduzi a contagem "2 à direita, 1 à esquerda"** — pode vir do ângulo dele junto à carroça | P01 |
| Cerca do barco em placeholder | **Sim** | `_guarda` em BoxMesh nos 3 lados da carreira; corrimão sem inclinação | P13 |
| Fundo da janela em placeholder | **Sim** | Vidro creme opaco com a caixa atrás; por fora a janela nem existe | P03, P02 |
| Pilares em placeholder | **Sim** | 2 BoxMesh marrons | P08 |
| Teto em placeholder | **Sim** | Forro e tesouras em BoxMesh, tapando o telhado da arte | P06, P07 |
| Abismo atrás do porto | **Sim** | Sem chão ao sul de z 7; vê-se o pé do cilindro do horizonte | V1–V3 |
| Borda do oceano "Minecraft" | **Sim** | Planos retangulares, emenda reta e espuma em quads | P29 |
| Faixa de água mais clara | **Sim** | Dois planos, duas texturas | P28 |

---

## 3. Mansão (M) — gravidade 1 e 2

`game/scripts/local/mansao_sala.gd`. Folha: `_g_ma.png`.

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| M1 | **Pátio acaba no vazio:** céu azul-marinho liso, sem horizonte nem chão além da calçada | fora, sul e leste · `ma_C_fora_1`, `ma_C_fora_2`, `ma_C_fora_4` | :40 (pátio 16 × 5,5) e sem `fundo` | vazio | 1 | ARTE (fundo) + PROG |
| M2 | Ala da cozinha por fora: parede creme lisa embaixo e verde lisa em cima | x −11,5..−4,5, z 2,65 · `ma_C_fora_3`, `ma_C_fora_5` | :59–63, :71 | caixa | 1 | PROG: `fachada.glb` só cobre o salão; ARTE se faltar módulo |
| M3 | Painel bege liso em pé no meio da cozinha | perto de (−4,5; 1,5) · `ma_B_cozinha_1`, `ma_B_cozinha_4` | :110 (`porta_onda_vis`) ou :185 | caixa | 1 | PROG: `porta_onda_100/160/200.glb` existem |
| M4 | Água da pia: faixa ciano chapada | bancadas · `ma_B_cozinha_1`, `ma_B_cozinha_2` | :167 | caixa | 2 | ARTE (quadros de água) |
| M5 | Andar de cima sem teto: olhando para cima vê-se o céu | galeria/escritório · `ma_D_cima_3` | sem forro acima de :71–73 | vazio | 1 | PROG: `teto_2x2.glb` existe |
| M6 | Teto da cozinha: laje verde-escura lisa | y 2,9 · `ma_B_cozinha_3` | :67 | caixa | 2 | PROG: `teto_2x2.glb` / `laje_cima.glb` |
| M7 | Danos trocados (os mesmos 7 do Porto) viram caixa de cor | salão, cozinha | `mansao.json` `trocar_danos` | sem modelo | 1 | ARTE. Só pelo código: não nasceu nenhum no contrato capturado |
| M8 | Caixas de reserva (lareira :136–139, fogão :173, mesa :158, monta-pratos :179) | — | só entram se o GLB faltar | — | 3 | ok hoje |

## 4. Forja (G) — gravidade 1 e 2

Folha: `_g_fo.png`. É o cenário mais acabado; por dentro não achei placeholder.

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| F1 | Oficina vista do quintal: bloco escuro liso, sem telhado nem textura | z 3,3 · `fo_C_quintal_4`, `fo_C_quintal_1` | `sala.gd` `_quintal` (:2483–2560) | caixa | 2 | PROG/ARTE |
| F2 | Bigorna do quintal sobre um bloco azul-acinzentado liso | quintal · `fo_C_quintal_0`, `fo_C_quintal_3` | `sala.gd` `_quintal` | caixa | 2 | ARTE (toco) |
| F3 | Cubo cinza-claro pequeno no chão perto da carroça | ~(1,5; 8,5) · `fo_C_quintal_1`, `fo_C_quintal_5` | **não identifiquei**; parece prova em caixa | caixa | 2 | conferir |

## 5. Moinho (G) — gravidade 1 e 2

Folha: `_g_mo.png`. Depois do Porto, é o que mais tem caixa.

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| O1 | **Fachada da chegada:** retângulos cinza-azulados lisos e blocos escuros sem textura dos dois lados da porta | z 3,3 · `mo_D_fora_0`, `mo_D_fora_2`, `mo_D_fora_4` | `sala.gd` `_casa_da_roda` (:988–1115) / `_exterior_moinho` (:861) | caixa | 1 | PROG: `moinho/kit/parede_*` existem |
| O2 | **Mezanino e tremonha:** lajes, vigas e funil em prismas marrons lisos | fundo do salão · `mo_B_fundo_1`, `mo_B_fundo_3`, `mo_B_fundo_4`, `mo_B_fundo_5` | `sala.gd` `_mezanino` (:1348–1435) | caixa | 1 | ARTE |
| O3 | Painéis cinza lisos em trechos de parede do salão | `mo_A_moenda_1`, `mo_A_moenda_4`, `mo_B_fundo_0`, `mo_B_fundo_2` | `sala.gd` `_casa_da_roda` | caixa / cortado | 1 | PROG |
| O4 | Painel marrom liso em pé junto ao canal | `mo_A_moenda_5` | `sala.gd` `_canal_dentro` (:1212) | caixa | 2 | PROG/ARTE |
| O5 | Casa vista do terreiro: blocos escuros, laje cinza no lugar do telhado | `mo_C_terreiro_3` | `sala.gd` `_exterior_moinho` | caixa | 2 | PROG |

Sem vazio: o campo vai até o horizonte (`mo_D_fora_1`).

## 6. Torre (G) — gravidade 1 e 2

Folha: `_g_to.png`.

| nº | O que é | Onde · captura | Origem | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|---|
| T1 | **Danos trocados viram caixa bege/latão com pregos** | junto ao poço e no terraço · `to_A_biblio_4`, `to_C_terraco_3`, `to_C_terraco_4` | `torre.json` `trocar_danos` → `gerador.gd`:560–566 | sem modelo | 1 | ARTE (D046 pediu latão/ferro/pedra; as peças não vieram) |
| T2 | Pátio: volumes azul-violeta lisos atrás da torre e do muro | `to_D_patio_0`, `to_D_patio_2` | `sala.gd` `_patio_torre` (:2368–2393) | caixa | 2 | ARTE |
| T3 | Retângulos rosa chapados nas sebes do pátio | `to_D_patio_1`, `to_D_patio_3` | `sala.gd` `_patio_torre` / canteiros | caixa | 2 | ARTE (flor) |

Sem vazio visível do terraço nem do pátio.

---

## 7. Contagem

| Cenário | Grav. 1 | Grav. 2 | Grav. 3 | Total | Vazio |
|---|---|---|---|---|---|
| Porto | 18 | 9 | 0 | 27 (+ P27 ok) | 6 pontos (4 de grav. 1) |
| Mansão | 5 | 2 | 1 | 8 | 2 (M1, M5) |
| Forja | 0 | 3 | — | 3 | 0 |
| Moinho | 3 | 2 | — | 5 | 0 |
| Torre | 1 | 2 | — | 3 | 0 |

No Porto, por dono: PROG resolve sozinho P01, P02, P04, P06, P07, P11, P12, P14–P18, P24–P26, P28 (peça existe ou é bug). ARTE precisa mandar: pilar, vergas, guarda-corpo de rampa, vidro de janela, estopa, espinha, 7 danos, chama/fumaça, borda do baixio, fundo de terra.

## 8. As 10 correções que mais sobem a nota do Porto

1. **Fachada e paredes por fora** (P01, P02, P04, P11): é a primeira coisa que se vê da carroça. Peças existem.
2. **Mundo contínuo** (V1–V6): mar até o anel e chão do lado de terra.
3. **Provas e danos sem modelo** (P21, P22, P23): estopa, espinha e 7 danos. Aparecem em todo contrato e são o que o jogador mira.
4. **Teto** (P06, P07): tirar o forro e mostrar o telhado e a tesoura da arte.
5. **Lampião e danos de parede virados para a parede certa** (P24, P25, P26).
6. **Água de uma cor só e borda sem retângulo** (P28, P29).
7. **Caldeira: fogo animado e fumaça de verdade** (P19, P20).
8. **Cercas** (P13 primeiro, depois P14–P16).
9. **Pilares, vergas e o trecho nu da parede leste** (P08, P09, P10, P05).
10. **Montar o que já está pronto e parado** (P12 barril, P17 banca de peixe, P18).

O fundo da janela (P03) entra junto com a 1 se a arte mandar o vidro.
