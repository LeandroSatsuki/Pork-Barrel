# Nível: O Porto (P / M), r28

Estado: **greybox jogável da entrega 1 de `conceito/porto-r2.md`** (CR-07 no GDD). Ninguém jogou ainda.
- As 14 peças mínimas (G0) são caixas na medida certa. A arte do Porto começou a chegar em `assets/modelos/porto/`, mas ainda não está montada; só a água usa os quadros da arte.
- O G (trapiche, coca e castelo de proa) é a segunda entrega e espera o veredito do dono.
- O dia é de verão (D066): sol alto, céu azul, cal, madeira clareada e mar turquesa claro.

Onde está:
- dados: `game/dados/cenarios/porto.json`;
- montagem: `game/scripts/local/porto_sala.gd`;
- regra da maré e devolução: `game/scripts/local/porto_mare.gd`;
- ligações no `local.gd`: `_restos_porto`, `lab_point` do mar, `PORTO_VIVOS` e os testes `porto_*`.

## Medidas reais
| Lugar | x | z | y | Área |
|---|---|---|---|---|
| Armazém (nave de carga, x −10..−2, e nave da carreira, x −2..2) | −10..2 | −3..3 | 0 | 72 m² |
| Varanda de carga (guarda-corpo de 1,0 m) | −8,5..−3,6 | −5..−3 | 0 | 9,8 m² |
| Carreira (rampa de 11°) | −2..2 | −3..−7 | 0 → −0,8 | 16 m² |
| Cais (M), com caixotes de 0,40 m em x 6..11 e uma falha só em x 8,5 | 2..18 | −3..3 | 0 | 96 m² |
| Rua (sem provas) | −10..18 | 3..7 | 0 | — |
| Baixio (patamar plano) | −10..30 | −3..−10,5 | −1,0 | não se pisa |
| Vala do bote (sempre com água) | −0,6..0,6 | −7..−10,5 | fundo −2,8 | — |
| Canal fundo | z < −10,5 | | fundo −2,8 | — |

- **Caldeira de breu:** boca em (1,3; 0,3; −5,8), na carreira, sempre acesa.
- **Carroça:** (−6; 0; 5,5), na rua, diante da porta de terra.
- **Pontos de devolução:**
  - P: varanda (−7,9; −4,45) e lado da carreira (1,55; −3,7);
  - M: + cais (4,0; −2,45) e (16,8; −2,45).
  - Cada um tem 4 lugares.
- **Régua de maré:** no canto da carreira (2,4; −3,4) e, no M, na ponta leste do cais (17,5; −3,4). No P, a 2ª régua fica no canto da varanda.
- **Muda a área do contrato (o P = 82 m² do papel):** o P real tem 98 m² secos, porque a carreira entrou inteira.

## A maré (`feel.gd`: `mare_*`)
- Ciclo de 40 s: 20 de cheia e 20 de baixa, começando na cheia.
- O nível vai de −1,0 a −0,3 e volta (cheia), e de −1,0 a −1,9 e volta (baixa).
- A regra vira quando o nível cruza o patamar. A decisão é tomada no toque do objeto.
- **Cheia:**
  - o resto que cai abaixo da linha da costa é levado;
  - o breu pede o dobro de bombadas;
  - a maresia da carreira sai na metade da velocidade.
- **Baixa:**
  - só o canal (z < −10,5) e a vala levam;
  - o resto que para no baixio fica na lama, congelado à vista, e volta ao remetente na virada para a cheia.
- **Aviso de 3 s:** o sino da boia toca 1 vez antes de vazar e 2 antes de encher. A marca da régua anda os 20 s e pisca em vermelho no limiar.
- **Devolvido ao remetente:**
  - o que não é resto volta em 3 s ao ponto de devolução mais perto de onde saiu da mão (`saiu_de`, gravado no `soltar`);
  - o objeto de fogo volta molhado e pede o dobro de bombadas;
  - o salvado quebra, e os cacos ficam no ponto, sem espirrar.
- **Ondas leves (D065, só visual):**
  - 2 quadros da arte (`porto/agua/`) trocados a cada 0,6 s e andando 1 texel por passo, sem interpolação;
  - o nível sobe e desce 3 cm em 4 passos;
  - a espuma da batida (`espuma_faixa.png`) acompanha a linha d'água: na cheia fica nas bordas do armazém, da varanda, da carreira e do cais; na baixa, na beira do canal. Ela pulsa em 4 passos a cada 2,4 s.

## Testes (`--lab-teste=<nome>`, `--lab-cenario=porto --lab-dia=1`)
| Teste | Resultado |
|---|---|
| `porto_virada_exata` | OK: 10/10 (0,5 s antes e depois de 5 viradas) |
| `porto_devolucao_8` | OK: 8 na lama, 8 devolvidos, 0 numa porta |
| `porto_mar_nao_e_correio` | OK: 12 objetos. O maior atalho a pé foi de 2,16 m (0,48 s), contra 3 s de devolução; o fogo volta molhado (o dobro); o salvado quebra e os cacos ficam no ponto |
| `porto_grade_varanda` (M) | OK: emperrada, fecha o vão; consertada, abre, e o robô volta a usar a varanda na baixa |
| `porto_fogo_preco` | OK: cheia ×2, baixa ×1, molhado ×2 (base de 8 bombadas) |

- **Ressalva do `porto_mar_nao_e_correio`:** do pé da carreira, o objeto de guardar volta ao ponto do alto da carreira, 2 m mais perto da estante. Esse atalho custa 0,5 s a pé e paga 3 s de espera. A comparação "robô que joga tudo no mar × robô que carrega" (o teste do r2) ainda não foi feita.

## Robô (2 rodadas P/M): ver o handoff r28

## Arte montada (r28)
- **Lote 1:** vão de carga, varanda, carreira, baixio (no mundo), módulos de cais, régua de maré (o cursor `marca` fica no nível + 1,0), boia, caldeira, estacas com fita e com cabo, pontos de devolução e caixotes.
  - Os consertos vivos (grade basculante, lampião de parede e bote) têm 2 estados.
  - A colisão continua a das caixas do greybox.
- **Caldeira da arte:** fica na carreira em (1,3; −0,58; −5,8), e não no pé, como sugeria a arte. O pé da carreira é passagem para a vala.
  - A boca vem do nó `boca`.
  - A brasa viva é emissiva (3,5), o foco do cenário.
  - Na cheia aparece `brasa_abafada`.
- **Lote 2:** paredes de cal, janelas e portão (na frente das caixas do greybox, que só aparecem nos vãos), telhado e tesouras.
  - No cais entram o estrado com o toldo de lona, 2 pilhas de caixotes, 2 rolos de corda e o varal de rede (alpha scissor forçado).
  - Os obstáculos dessas peças estão no `porto.json`.
- **Água:** 4 quadros de mar e de raso (0,30 s por quadro, UV parada) e espuma de batida (4 quadros mais um descanso sorteado por trecho), colada nas faces, que segue a linha d'água. Na baixa, a espuma fica na beira do canal.
- **Céu:** `ceu_porto.png` (panorama de meio-dia) e `horizonte_porto.png` num anel de 140 m.
- **`porto_agua_x_moinho`: falha na cor.**
  - Mar do Porto (lote 1, no jogo): matiz ~181–189°, L* ~60. Canal do Moinho: matiz 189°, L* ~46. ΔL* ~14, abaixo dos 25 pedidos.
  - O lote 2 trocou o mar para azul profundo (`#144876`) e raso verde (`#40ac8c`). A medida no jogo vai no handoff.
  - Captura lado a lado: `evidencias/greybox/r28_porto_agua_x_moinho.png`.

## Arte do lote 3 e sobras (r29)
- **Montado** (`porto_sala.gd`, `_ladrilhos` e `_sinal`):
  - `piso_tabua_2x2` no armazém (18 módulos, girados 90° alternados) e `calcada_2x2` na faixa do cais (8) e na rua (28, 180° alternados). As caixas chapadas viraram só colisão.
  - `guindaste` em (15,6; 0; −1,6); a colisão e o obst da caixa antiga ficam.
  - `cabeco` ×3 na borda (x 5, 9, 13; z −2,45), com colisão pequena e obst.
  - `barril_porto`: 2 no cais (12,0; 0,5) e (12,8; 0,9); 2 no armazém **onde o greybox já estava** (−9,3; 1,3 / 2,3). O canto norte sugerido (−9,3; −1,6…) é o lugar das âncoras da mesa (−10; −1,6) e da gaveta (−10; −2,2).
  - `placa_carga` em (3,0; 0,7) e (16,9; 0,7), a segunda girada 180°.
  - `mastro_sinal`: cais (17,4; 0; −2,3) com o curso inteiro (1,2–3,05 m) e varanda (−7,3; 0; −4,7) com curso de 0,9–1,9 m. A bola corre até o alvo em 1,5 s depois da virada: içada na cheia, arriada na baixa.
  - `banca_peixe` ficou fora (o peixe saiu manchado); a caixa continua.
  - `--lab-sem-lote3` tira as peças do lote 3 (o "antes" na mesma câmera).
- **Âncoras e obst:**
  - a mesa do cais saiu de x 6,0 para 6,9 e a gaveta de 5,0 para 14,2: estavam atrás da caixa da banca de peixe (x 3..6), e a prova da banca ficava escondida (o robô do r28 terminava com ela aberta);
  - a banca de peixe tem 3 círculos de obst em vez de 1 (cobre x 3..6).
- **Piso (antes → depois, p95 de L* na faixa de baixo da tela):** de dentro do armazém olhando o cais, 99 → 95 (pixels acima de 95: 11,5% → 4,2%); no cais, 95 → 94 (4,2% → 3,6%). O que sobra acima de 95 é a caixa da banca de peixe e o céu. A luz não foi mexida.
- **O bloco cinza atrás do toldo** era a caixa do guindaste do greybox (1,6 × 4,5 m em 15,6; −1,9). O lote 3 a trocou.
- **`porto_agua_x_moinho` (mar do lote 2):** não passa por pouco. Massa do canal do Moinho: matiz 188°, L* 56. Raso do Porto: 166°, L* 70 (ΔH 22, ΔL* 14). Fundo: 208°, L* 55 (ΔH 20, ΔL* 1). O critério é 25 em um dos dois.
- **`porto_mar_nao_e_correio` (2 robôs):** jogar tudo no mar sempre rende menos que carregar; ver o handoff r29.
- **Contraste na luz forte:** `evidencias/greybox/r29_porto_verbo_*.png` e `r29_porto_verbos.png`; o veredito está no handoff r29.

## Pendências do G (segunda entrega)
- `trapiche`, `prancha` e `coca_conves` existem na arte, mas **não foram montados**: a prancha tem 3,29 m, e o vão entre o trapiche e a coca é de 0,4 m. Não cabe sem refazer a planta do G.
- `coca_conves` foi reprovada como arte (é caixa); serve de greybox na medida.
