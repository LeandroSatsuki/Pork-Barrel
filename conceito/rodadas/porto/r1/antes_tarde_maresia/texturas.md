## Texturas (PNG, sem luz)

| Textura | px | L* medio | L* p5-p95 (faixa) | dL vizinho | C* medio | I6 |
|---|---|---|---|---|---|---|
| baixio (lodo) | 128x128 | 54 | 36-63 (27) | 1.37 | 7 | passa |
| baixio (talude) | 64x64 | 24 | 11-49 (38) | 1.88 | 8 | passa |
| baixio (fundo) | 32x32 | 12 | 11-20 (9) | 0.35 | 10 | passa |
| boia_sino (tex) | 256x256 | 33 | 5-83 (78) | 1.57 | 32 | objeto |
| bote (tex) | 512x512 | 16 | 3-63 (61) | 1.30 | 7 | objeto |
| cais (tex) | 512x256 | 20 | 6-35 (29) | 1.44 | 4 | passa |
| caixote (tex) | 256x128 | 26 | 3-76 (73) | 2.40 | 9 | objeto |
| caixote_marcado (tex) | 256x128 | 25 | 3-76 (73) | 2.83 | 9 | objeto |
| caldeira_breu (tex) | 512x512 | 24 | 3-80 (77) | 2.72 | 17 | objeto |
| carreira (tex) | 512x512 | 20 | 6-30 (24) | 0.90 | 6 | passa |
| estaca_cabo_ponta (tex) | 128x128 | 18 | 3-63 (61) | 3.38 | 8 | objeto |
| estacas_cabo (tex) | 256x128 | 27 | 3-86 (84) | 4.57 | 10 | objeto |
| estacas_fita (tex) | 256x128 | 20 | 3-49 (46) | 2.00 | 22 | objeto |
| estrado_carga (tex) | 512x512 | 14 | 3-32 (29) | 1.18 | 6 | objeto |
| grade_varanda (tex) | 1024x512 | 23 | 5-53 (48) | 4.44 | 12 | objeto |
| lampiao_parede (tex) | 128x128 | 24 | 5-94 (89) | 3.25 | 13 | objeto |
| lampiao_poste (tex) | 128x256 | 19 | 5-53 (48) | 2.74 | 11 | objeto |
| ponto_devolucao (tex) | 256x128 | 39 | 5-66 (60) | 5.06 | 49 | objeto |
| regua_mare (tex) | 256x512 | 35 | 3-83 (81) | 1.84 | 20 | objeto |
| vao_carga (tex) | 512x256 | 21 | 6-58 (52) | 2.64 | 8 | FALHA |
| varanda (tex) | 512x256 | 24 | 6-58 (52) | 2.46 | 6 | FALHA |
| agua/agua_mar.png | 64x64 | 22 | 11-27 (16) | 0.72 | 13 | — |
| agua/agua_raso.png | 64x64 | 32 | 27-35 (8) | 0.57 | 16 | — |
| fundo/ceu_porto.png | 1024x512 | 40 | 20-79 (59) | 0.42 | 8 | — |

## Pares de cor (hex da paleta, sem luz)

| Par | A (L*, C*, h) | B (L*, C*, h) | dL* | d matiz | Regra | |
|---|---|---|---|---|---|---|
| lama x canal fundo (baixa) | #9a9a8c (63, 8, 109) | #16343c (20, 12, 225) | 43 | 116 | dL* >= 25 (porto_lama_legivel) | passa |
| lama x mar raso | #9a9a8c (63, 8, 109) | #2a5a5c (35, 17, 202) | 28 | 92 | dL* >= 25 | passa |
| mar do Porto x canal do Moinho | #16343c (20, 12, 225) | #3a7e88 (49, 22, 213) | 29 | 12 | dL* ou matiz >= 25 (porto_agua_x_moinho) | passa |
| vinho (prova) x verde-mar | #8e1e3a (32, 49, 14) | #245460 (33, 17, 224) | 1 | 150 | >= 90 graus ou dL* >= 30 (I8) | passa |
| vinho (prova) x tabua de sal, so a 2a clausula da I8 | #8e1e3a (32, 49, 14) | #494244 (29, 3, 358) | 3 | 17 | dL* >= 30 (a 1a clausula ja passou) | FALHA |
| vinho (prova) x vermelho de boia | #8e1e3a (32, 49, 14) | #d24030 (49, 70, 37) | 17 | 22 | dL* >= 25 ou matiz >= 60 (porto_cores_prova) | FALHA |
| vermelho de boia x verde-mar | #d24030 (49, 70, 37) | #245460 (33, 17, 224) | 16 | 173 | foco: >= 90 graus (I5) | passa |
| caixote x tabua de sal (piso) | #a89878 (63, 19, 88) | #494244 (29, 3, 358) | 35 | 90 | objeto x fundo: dL* >= 25 (X-008) | passa |
| preto-breu (marca) x caixote | #12121a (6, 6, 290) | #a89878 (63, 19, 88) | 58 | 157 | dL* >= 30 | passa |

Agua do Moinho (game\assets\modelos\moinho\exterior\agua_quadros.png): L* 27, C* 11, matiz 215. Agua do Porto (agua_mar.png): L* 22, C* 13, matiz 220. dL* = 5.
