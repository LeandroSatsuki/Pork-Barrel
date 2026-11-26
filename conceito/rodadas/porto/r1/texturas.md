## Texturas (PNG, sem luz)

| Textura | px | L* medio | L* p5-p95 (faixa) | dL vizinho | C* medio | I6 |
|---|---|---|---|---|---|---|
| baixio (lodo) | 128x128 | 62 | 45-68 (23) | 1.20 | 8 | passa |
| baixio (talude) | 64x64 | 37 | 30-58 (28) | 1.85 | 12 | passa |
| baixio (fundo) | 32x32 | 32 | 31-43 (11) | 0.45 | 20 | passa |
| boia_sino (tex) | 256x256 | 37 | 11-91 (81) | 1.61 | 33 | objeto |
| bote (tex) | 512x512 | 33 | 6-74 (68) | 1.98 | 9 | objeto |
| cais (tex) | 512x256 | 47 | 26-69 (42) | 1.97 | 7 | FALHA |
| caixote (tex) | 256x128 | 26 | 13-52 (39) | 1.96 | 11 | objeto |
| caixote_marcado (tex) | 256x128 | 26 | 13-52 (39) | 2.33 | 11 | objeto |
| caldeira_breu (tex) | 512x512 | 35 | 3-80 (77) | 3.30 | 17 | objeto |
| carreira (tex) | 512x512 | 41 | 26-60 (34) | 1.37 | 6 | passa |
| estaca_cabo_ponta (tex) | 128x128 | 33 | 16-63 (48) | 4.08 | 8 | objeto |
| estacas_cabo (tex) | 256x128 | 36 | 16-86 (71) | 4.96 | 10 | objeto |
| estacas_fita (tex) | 256x128 | 34 | 17-62 (46) | 2.38 | 24 | objeto |
| estrado_carga (tex) | 512x512 | 36 | 17-62 (46) | 1.64 | 6 | objeto |
| grade_varanda (tex) | 1024x512 | 31 | 11-68 (57) | 5.01 | 13 | objeto |
| lampiao_parede (tex) | 128x128 | 30 | 11-94 (84) | 3.33 | 15 | objeto |
| lampiao_poste (tex) | 128x256 | 29 | 11-68 (57) | 3.14 | 12 | objeto |
| ponto_devolucao (tex) | 256x128 | 41 | 11-66 (55) | 5.15 | 50 | objeto |
| regua_mare (tex) | 256x512 | 46 | 11-91 (81) | 2.18 | 21 | objeto |
| vao_carga (tex) | 512x256 | 46 | 26-86 (60) | 3.64 | 6 | FALHA |
| varanda (tex) | 512x256 | 48 | 26-77 (51) | 2.92 | 9 | FALHA |
| agua/agua_mar.png | 64x64 | 46 | 31-53 (22) | 1.11 | 25 | — |
| agua/agua_raso.png | 64x64 | 59 | 53-63 (10) | 0.79 | 29 | — |
| fundo/ceu_porto.png | 1024x512 | 61 | 43-79 (36) | 0.35 | 30 | — |

## Pares de cor (hex da paleta, sem luz)

| Par | A (L*, C*, h) | B (L*, C*, h) | dL* | d matiz | Regra | |
|---|---|---|---|---|---|---|
| lama x canal fundo (baixa) | #a6a898 (68, 9, 114) | #1e6e7c (43, 24, 218) | 26 | 104 | dL* >= 25 (porto_lama_legivel) | passa |
| lama x mar raso | #a6a898 (68, 9, 114) | #3aa6aa (63, 31, 201) | 6 | 87 | dL* >= 25 | FALHA |
| mar do Porto x canal do Moinho | #1e6e7c (43, 24, 218) | #3a7e88 (49, 22, 213) | 6 | 5 | dL* ou matiz >= 25 (porto_agua_x_moinho) | FALHA |
| vinho (prova) x verde-mar | #8e1e3a (32, 49, 14) | #2c7c88 (48, 24, 214) | 16 | 160 | >= 90 graus ou dL* >= 30 (I8) | passa |
| vinho (prova) x tabua de sal, so a 2a clausula da I8 | #8e1e3a (32, 49, 14) | #9e9686 (62, 9, 89) | 31 | 75 | dL* >= 30 (a 1a clausula ja passou) | passa |
| vinho (prova) x vermelho de boia | #8e1e3a (32, 49, 14) | #d24030 (49, 70, 37) | 17 | 22 | dL* >= 25 ou matiz >= 60 (porto_cores_prova) | FALHA |
| vermelho de boia x verde-mar | #d24030 (49, 70, 37) | #2c7c88 (48, 24, 214) | 1 | 178 | foco: >= 90 graus (I5) | passa |
| caixote x tabua de sal (piso) | #7c5e44 (42, 21, 66) | #9e9686 (62, 9, 89) | 20 | 23 | objeto x fundo: dL* >= 25 (X-008) | FALHA |
| preto-breu (marca) x caixote | #12121a (6, 6, 290) | #7c5e44 (42, 21, 66) | 37 | 136 | dL* >= 30 | passa |

Agua do Moinho (game\assets\modelos\moinho\exterior\agua_quadros.png): L* 27, C* 11, matiz 215. Agua do Porto (agua_mar.png): L* 46, C* 25, matiz 215. dL* = 19.
