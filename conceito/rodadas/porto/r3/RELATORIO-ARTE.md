# Arte do Porto r3 (lote 3): julgado nas capturas do jogo (r28), 8 peças novas (25/11)

**Estado: gerado e medido pelo produtor. As 8 peças novas e a repintura do piso NÃO estão montadas no jogo.** O "depois" deste relatório vem da cena de teste do lineup, não do jogo. Nada foi visto pelo dono; nada está aceito.

- **GLB:** `game/assets/modelos/porto/`, agora 39 (31 + 8 novos). Cinco dos antigos foram repintados: `cais`, `varanda`, `trapiche`, `prancha`, `coca_conves`.
- **Nesta pasta:** `jogo_r28/` (as 7 capturas do jogo que medi, `metricas.md`, paletas), `lineup_verao_l3_*.png` (3), `montado_verao_*.png` (14), `medidas/metricas.md`, `texturas.md`, `medidas.json`, `nos.json`.
- **Meshy:** não usei. 0 créditos, nada lançado no `custo.md`. O guindaste saiu da Forge.
- Não toquei em `game/scripts` nem em `porto.json`.

## 1. O que as capturas do jogo dizem (r28, `medir.py`)
| Captura | Matiz dominante | Arco 90° | Quente / frio | L* p5 / p50 / p95 | Calmos / agitados | Massas/textura |
|---|---|---|---|---|---|---|
| p_cheia (dentro do armazém) | laranja 29 | 89% | 89 / 11 | 39 / 71 / 90 | 63 / 28 | 2,72 |
| p_baixa (dentro) | laranja 30 | 90% | 90 / 10 | 39 / 71 / 90 | 63 / 29 | 2,65 |
| p_carreira | laranja 32 | 83% | 84 / 17 | 32 / 63 / 92 | 65 / 23 | 3,24 |
| m_cheia | laranja 34 | 58% | 58 / 43 | 23 / 46 / 99 | 19 / 64 | 1,76 |
| m_baixa | laranja 34 | 63% | 63 / 37 | 24 / 46 / 100 | 19 / 63 | 1,74 |
| m_cais | azul 211 | 77% | 15 / 77 | 30 / 90 / **100** | 56 / 33 | 2,73 |
| onda_0 | ciano 189 | 92% | 6 / 94 | 31 / 75 / **100** | 18 / 51 | 1,82 |
| *Forja, oficina (referência)* | vermelho 3 | 85% | 81 / 11 | 0 / 9 / 34 | 25 / 29 | 1,49 |

Leitura contra I1–I10:
- **I3 passa em todas** (1,74 a 3,24; a Forja tem 1,49). O Porto não embaralha.
- **I1 e I2 passam dentro do armazém** (89% num arco, 10–11% de frio). Lá o Porto é uma sala quente com o mar como contraponto. Fora, no cais, é o contrário: `m_cais` tem **15% de quente** (a meta era 25%).
- **I4 falha dos dois lados.** Dentro há descanso demais: 63% de blocos calmos (faixa 20–40), porque parede e piso são cor chapada. No M há agitação demais: 63–64% (faixa 15–35).
- **O estouro é real:** `m_cais` tem p95 de L* em 100. As duas maiores massas claras são `#fcf4dc` (26%) e `#fafbfb` (11%): 37% da tela sem textura.
- **Cheia × baixa de dentro:** as duas capturas medem igual em tudo (p50 71,0 nas duas; quente 89,4 × 90,0). A única diferença é a cor da faixa de água no vão (`#5fa0b2` × `#6591b3`, ~5% da tela).
- **I10 falha de dentro, por 1 ponto:** contra o Moinho (laranja 23°, L* 47), o Porto visto de dentro do armazém fica a 6° de matiz e a 24 de L* (a regra pede 40° ou 25). De fora, a 188°: passa.

## 2. De quem é o estouro do piso
Li o `porto_sala.gd` sem mexer. São duas coisas:
1. **Piso do armazém, faixa de terra do cais e rua são caixas de cor chapada** (`#c9b48e`, `#9e9686`, `#b8ae9c`). Não havia peça de arte para eles. É por isso que "perde a textura": não tem textura.
2. **O meu módulo `cais` também estava claro demais** para o sol 1,05 com glow: tábua em `#aa926e`–`#bea682`.

O que fiz no asset:
- baixei a tábua de toda a arquitetura um passo (`cais`, `varanda`, `trapiche`, `prancha`, convés da coca). Textura do `cais`: L* médio 49 → **46**, faixa 30–68 → **34–61**, vizinho 2,00 → 1,49;
- fiz as duas peças de piso que faltavam (seção 3), com valor médio: `piso_tabua_2x2` L* 47 e `calcada_2x2` L* 43.

**Não medi o resultado no jogo.** Se com as peças novas o piso ainda estourar, aí é luz.

## 3. Lote 3: 8 peças
| GLB | Medida L × A × P | Tri | px/m | Pivô | Nós |
|---|---|---|---|---|---|
| `piso_tabua_2x2` | 2,0 × 0,2 × 2,0 | 84 | 32 | centro do topo (y 0) | — |
| `calcada_2x2` | 2,0 × 0,2 × 2,0 | 12 | 32 | centro do topo (y 0) | — |
| `guindaste` | 1,6 × 4,66 × 3,16 | 328 | 64 | centro da cruzeta, no piso; lança em −Z | `gancho` (0; 2,0; −2,3), `roda` (0,42; 1,15; 0) |
| `cabeco` | 1,02 × 0,62 × 0,53 | 260 | 64 | centro da base | — |
| `barril_porto` | 0,73 × 1,01 × 0,75 | 396 | 64 | centro da base | — |
| `placa_carga` | 1,04 × 2,12 × 0,36 | 116 | 64 | pé do poste; frente +Z (lê dos 2 lados) | — |
| `banca_peixe` | 3,2 × 2,25 × 1,25 | 644 | 64 | centro da base; frente +Z | — |
| `mastro_sinal` | 0,9 × 3,7 × 0,62 | 292 | 64 | pé do mastro | `bola` (grupo), `alto` (0; 3,05; 0,2), `baixo` (0; 1,2; 0,2) |

- **`piso_tabua_2x2`:** 6 tábuas largas sobre contrapiso, na mesma tábua do cais. Gire 90° em módulos alternados para quebrar a fila.
- **`calcada_2x2`:** laje com lajotas pintadas em fiadas desencontradas, pedra quente de valor médio (rampa nova `lajota`, `#7c705c`–`#948670`). É calçada de porto, não areia.
- **`guindaste`:** cruzeta, mastro, 3 escoras, lança de 2,3 m para o mar, roda de pisar de 1,4 m com raios pintados, tambor, cabo e gancho. Parado.
- **`mastro_sinal`:** sinal de maré de porto de verdade: bola vermelha içada quando há fundo, arriada na baixa. É a resposta de arte para "cheia e baixa não se distinguem". Mova o grupo `bola` entre `alto` e `baixo` (1,85 m de curso). Usa o vermelho reservado na função dele.
- **`placa_carga`:** tábua caiada com caixote e seta em preto-breu, faixa ocre e telhadinho de barro.
- **`banca_peixe`:** substitui a caixa `banca de peixe` do greybox; toldo de lona ocre listrada.
- **`barril_porto`:** aduelas, 3 aros, marca na tampa e um escorrido de vinho na cor nova das provas (`#5e1438`).

## 4. Onde cada peça vai (para o programador montar)
Coordenadas do `niveis/porto.md`. São sugestões: onde digo "troca", é no lugar de uma caixa que já existe no `porto_sala.gd`.

| Peça | Onde | Observação |
|---|---|---|
| `piso_tabua_2x2` | armazém inteiro: x −9, −7 … 1; z −2, 0, 2 (18 módulos), y 0 | **troca** a caixa `COR_PISO` |
| `calcada_2x2` | faixa de terra do cais: x 3, 5 … 17; z 2 (8 módulos) | **troca** a caixa `#9e9686` |
| `calcada_2x2` | rua: x −9 … 17; z 4 e 6 (28 módulos) | **troca** a caixa `#b8ae9c`; gire 180° em módulos alternados |
| `guindaste` | (15,6; 0; −1,6), sem girar | **troca** a caixa `guindaste (parado)`; o gancho fica sobre a água em z −3,9. O segundo livro-caixa do conceito mora na pilha ao pé dele |
| `cabeco` | borda do cais: (5; 0; −2,45), (9; 0; −2,45), (13; 0; −2,45) | entre as estacas da barreira; gire cada um |
| `barril_porto` | armazém, canto oeste: (−9,3; 0; −1,6), (−9,3; 0; −0,7), (−8,5; 0; −1,2) | **troca** as caixas de barril `#5a3424`. No cais: (12,0; 0; 0,5), (12,8; 0; 0,9) |
| `placa_carga` | (3,0; 0; 0,7) e (16,9; 0; 0,7), a segunda girada 180° | marcam as duas pontas do cais |
| `banca_peixe` | (4,5; 0; 2,4), girada 180° (a frente para o mar) | **troca** a caixa `banca de peixe` |
| `mastro_sinal` | na borda da varanda: (−7,3; 0; −4,7); no cais: (17,4; 0; −2,3) | o da varanda aparece no vão de carga, visto de dentro |

**Sobre o sinal visto de dentro:** o vão tem 2,2 m de altura. Com a bola no `alto` (3,05 m) ela some atrás da verga; de dentro só se vê a bola quando está arriada. Na cena de teste é assim. Para o mastro da varanda, sugiro um curso mais baixo (de 0,9 a 1,9 m), para a bola aparecer no vão nas duas marés. O mastro do cais pode usar o curso inteiro.

## 5. Antes e depois (cena de teste do lineup, luz `--lab-luz=verao`; NÃO é o jogo)
| | r2 (antes) | r3 (depois) |
|---|---|---|
| Quente, vistas abertas do cais (borda, coca) | 19–24% | 17–22% |
| Quente, rua olhando o armazém | 5,5% | **29,6%**, com azul predominante |
| Quente, dentro do armazém | 9–10% | 12–14% |
| L* p50 dentro do armazém | 61 | **53–55** (o piso deixou de ser a massa mais clara) |
| I1 (arco de 90° em 75–90%) | 7 de 14 | 7 de 14 |
| I2 (contratemperatura 8–20%) | 5 de 14 | **7 de 14** |
| I3 (≥ 1,4) | 14 de 14 | 14 de 14 (1,44–2,42) |
| I4 | 1 de 14 | 0 de 14; agitados 36–59% |
| I6, piso | cais 2,00 / 38 | cais 1,49 / 27; trapiche 1,57 / 27; prancha 2,09 / 35 (passou a passar); piso 1,48 / 34; calçada 0,91 / 18 |
| I6, ainda falhando | vão, varanda, paredes, coca, prancha | vão, varanda (2,37 / 43), paredes, coca |

- **O quente só passou de 25% numa vista** (a da rua, onde entram calçada e telhado). No cais aberto ele caiu um pouco, porque a tábua mais escura mede menos quente. Escurecer o piso para não estourar e subir o quente puxam para lados opostos.
- **I4 piorou.** O piso agora tem tábua e junta onde antes era chapado; somado ao mar, a tela agita mais. No jogo isso deve ajudar o lado de dentro (63% de calmos) e pesar no cais.

## 6. Notas das peças novas (do produtor, luz de verão do lineup)
| Peça | Nota | Observação |
|---|---|---|
| `guindaste` | 86 | silhueta de porto; a roda lê |
| `mastro_sinal` | 87 | vermelho no alto, lê de longe |
| `placa_carga` | 86 | o desenho lê a 5 m |
| `banca_peixe` | 84 | o peixe saiu manchado de vermelho e azul (herdou a ferrugem do ferro); parece fruta |
| `barril_porto` | 86 | |
| `cabeco` | 84 | cabo de seção quadrada |
| `piso_tabua_2x2` | 84 | manchas de desgaste grandes; a junta entre módulos aparece |
| `calcada_2x2` | 83 | lajotas regulares demais |

## 7. O que ficou de fora
1. **Montagem e medida no jogo** das 8 peças e do piso repintado. Sem isso não sei se o estouro acabou nem se o quente subiu.
2. **I4** continua sem fechar, e **o quente no cais aberto** continua abaixo de 25%.
3. **O peixe da banca** e as **lajotas regulares** pedem uma volta.
4. **Vão, varanda, paredes e coca** continuam falhando a I6.
5. **Pilar e viga entre as naves:** no jogo ainda é uma caixa marrom. Não entrou nas 8.
6. **Redes penduradas na parede, painel de ganchos, provas, escondidos, gaivota, casco e mastro da coca.**
7. **A prancha continua não cabendo** entre o trapiche e a coca (pendência de conceito do r2).
8. As notas são minhas; falta o crítico isolado.

## Linhas para o DEVLOG
- **Arte do Porto, lote 3:** medi as capturas do r28 com o `medir.py`. I3 passa em todas (1,74–3,24; Forja 1,49); dentro do armazém a sala é quente com 10% de frio; no cais o quente é 15%; o piso estoura (p95 de L* em 100, 37% da tela em duas massas claras sem textura). Causa: piso, faixa do cais e rua eram caixas chapadas, e a tábua do meu cais estava clara demais.
- **Correção no asset:** a tábua da arquitetura desceu um passo (`cais` L* 49 → 46) e entraram `piso_tabua_2x2` e `calcada_2x2`.
- **Peças novas (8, Forge, 0 créditos de Meshy):** os 2 pisos, `guindaste` de roda, `cabeco`, `barril_porto`, `placa_carga`, `banca_peixe` e `mastro_sinal` (bola vermelha que sobe na cheia e desce na baixa). Lista de onde cada uma vai em `conceito/rodadas/porto/r3/RELATORIO-ARTE.md`.
- **Não montado no jogo.** Na cena de teste: I2 foi de 5 para 7 vistas em 14; o quente só passa de 25% na vista da rua; I4 não fechou.
