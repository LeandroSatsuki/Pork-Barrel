# Nível: O Moinho r2 (P / M / G), r18, D038

Estado: **planta nova (conceito/moinho-r2.md, aprovada pelo dono) aplicada em greybox**, com a arte que já existe onde coube.
Ainda não foi jogada pelo dono. As 12 peças de `moinho/r2/` estão montadas: canal (fim, trechos e saída), tábua, mezanino, guarda-corpo, escada, estufa, cuspe da roda, paredes e colunas altas (4,2 m).
A colisão é minha: a escada visual sobe 1,8 m em 1,4 m, e a colisão é uma rampa mais longa (37°) que o corpo consegue subir.
As seções r16/r17 mais abaixo descrevem a planta antiga (quadrada, com fornalha), que foi reprovada e substituída.

## 0. Função
- **Para que existe:** a água move a roda, a roda move as mós. O canal que move a roda passa **por dentro** do prédio.
- **Caminho da coisa principal:** o grão sobe a escada até a tremonha. A mó mói o grão, e a farinha desce ensacada para o celeiro e a carroça.
  - O Bart faz o caminho do lixo: qualquer ponto da margem → água → roda.
- **Forma:**
  - salão comprido e estreito (6 × 12 m), com a porta numa ponta;
  - o canal corre no comprimento e divide o chão em duas margens.
- **Conjunto:** moinho d'água de roça, baixo, com mezanino. Do lado de fora há o riacho, o terreiro, o trigal e a vila ao fundo.

## O que muda contra a Forja
| | Forja | Moinho r2 |
|---|---|---|
| Formato (P) | sala quadrada 6 × 6 m, gira em torno de um ponto | salão 6 × 12 m, comprido, cortado pela água no comprimento |
| Ralo (jogar fora) | a boca da fornalha (um ponto) | **o canal inteiro** (uma linha); o resto desce visível a 1,5 m/s e a roda o cospe lá fora, com moedas. A tremonha do mezanino é um 2º ralo, só para restos pequenos |
| Queima | a mesma fornalha | a **estufa de secar grão**, no fundo oeste, longe da porta. A água não queima nada: o que não é lixo, a roda devolve para a margem |
| Volta | ida e volta à fornalha, sempre o mesmo lugar | a água corta a sala e só se cruza na **tábua do meio** (z −3) e na **do fundo** (z −7,4), junto da roda. O lixo vai para a água de qualquer ponto, mas a estufa e o bolso do fundo pedem travessia |
| M | + depósito ao lado | + celeiro seco (sem água nem fogo): tudo dali volta ao canal ou à estufa |
| G | + quintal com a carroça | + terreiro e margem **atrás** da casa (porta dos fundos no bolso leste do fundo). O riacho inteiro é ralo, e a carroça fica do outro lado da ponte |
| Altura | 1 andar | mezanino a 1,8 m com escada de 8 degraus (rampa) |

## Base (FEEL.md, pins intocados)
| Medida | Valor |
|---|---|
| Andar / correr | 4,5 / 6,5 m/s |
| Carregando o artefato | 2,7 m/s |
| Alcance | 2,2 m |
| Cápsula | r 0,3 m, altura 1,75 m |
| Tempo P / M / G | 100 / 140 / 180 s |
| Novos (feel.gd, fora dos pins) | `canal_vel` 1,5 m/s; `canal_ajuda_dist` 2,5 m; `tremonha_raio` 0,55; `tremonha_max` 0,35 m; `tremonha_trava` 4 s |

## Camadas (grade de 1 m; x para leste, z para o sul)
| Camada | P | M | G |
|---|---|---|---|
| Terreno | salão x −3..3, z −9..3, pé-direito de 4,2 m | + celeiro x 3,3..7,3, z −1..3 (vão leste em z 1,5..2,5, junto da porta) | + terreiro x 1,6..7, z −17,5..−9,5 e margem x −7..−1,6 (atrás da casa) |
| Água | canal: água x −0,6..0,6, bordas de pedra até ±1,0, fundo a −0,6, entra sob a parede sul e sai sob a parede norte até a roda (eixo a z −11,5, 1,9 m) | idem | + riacho x ±1,0 de z −9,3 a −30 (ralo inteiro); barreira nas margens aberta só na ponte (z −15) |
| Passagem | porta sul em x 2 (margem leste); tábuas de 1,2 m em z −3 e z −7,4; escada x 2,1..3, z −2..−4,4 | + vão do celeiro | + porta dos fundos (x 2, z −9) e ponte de 3,2 m |
| Obstáculos | mezanino maciço x 1..3, z −6,6..−4,4 (1,8 m, não se passa por baixo); estufa (−2,1; −8,35); barril (−1,5; −1,9); balança (−2,45; −5); estante (parede leste, z −1,9..0,3); painel (parede norte, bolso leste) | estante e painel vão para o celeiro; sacos, fenos e barril d'água | + cerca de 1,2 m, carroça do moleiro, barril |
| Ralos | canal (qualquer ponto), tremonha (mezanino, só pequenos) | idem | + riacho |
| Queima | estufa (fundo oeste) | idem | idem |
| Carroça | fora da porta sul (2; 5) | idem | do outro lado da ponte, na margem (−3,6; −15) |

## A tremonha: o que é "pequeno"
Pequeno é o resto (tipo `resto`) cujo maior lado mede até `tremonha_max` = 0,35 m:
- **cabem:** grãos (0,33), escama de dragão (≤ 0,28), pedaço de gosma (0,25);
- **entalam:** cacos de cerâmica (0,48), saco rasgado (0,64), telha (0,37), tábua (0,9).

O resto grande entala: a tremonha trava 4 s, segura o resto na boca e o cospe de volta no mezanino. Enquanto ela está travada, tudo que chega volta.
Queimar, guardar e o artefato nunca entram na tremonha.

## Checklist medido
- [x] Passagens ≥ 1,5× a cápsula (0,9 m): tábuas 1,2 m; escada 0,9 m; porta 0,975 m; corredor ao lado da escada 1,05 m.
- [x] A água não deixa o jogador cair: barreira só do jogador (camada 16) nas bordas e nas laterais das tábuas. Os restos passam e caem.
- [x] Bordas de pedra e tábuas rentes ao piso. O corpo de personagem não sobe degrau, então 5 cm já travavam o robô.
- [x] Mezanino: escada com rampa de 37°, abaixo do limite de 45° do corpo; o robô subiu e desceu nas capturas.
- [x] Dano de chão não fecha a escada nem as tábuas: `sem_provas` (canal, pé da escada, mezanino) e reservas nos pousos das tábuas.
- [x] Celeiro e terreiro valem como lugar de resto. O "puf" de resto parado em lugar inválido era da Forja (z −3..7,2) e mandava tudo para o meio da sala, que agora é o canal.
- [x] Tempo do robô contra o relógio: tabela abaixo. P cabe nos 100 s; o M e o G do dragão e o G do slime estouram.
- [ ] Gosto, luz e escala: o dono ainda não julgou.

## Robô r18
| Acontecimento | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | sino 91,8 s, 4 restantes | relógio, 19 restantes | relógio, 11 restantes |
| roubo | sino 93,1 s, entregue | sino 127,6 s, 0 restantes, entregue | relógio, 3 restantes, entregue |
| slime | sino 88,1 s, entregue | sino 134,2 s, entregue | relógio, 17 restantes |

0 erros nos 9. Nas 9 rodadas, 41 restos foram para o canal e a roda cuspiu os 41; a estufa queimou 4.
Na Forja, o mesmo robô fecha entre 41 e 115 s. No moinho ele leva mais tempo porque a água obriga a cruzar pelas tábuas.

Onde o robô ainda perde tempo:
- no M do dragão, os lugares da estante no corredor norte do celeiro ficam presos atrás das pilhas, com o robô carregando o objeto;
- no slime G, a gosma de parede não fecha com o vaivém do robô (a Forja tem o mesmo limite);
- no começo do dragão, procurando "brasa", o robô mira um ponto vazio (limite antigo do robô; custa uns 6 s).

A tremonha foi testada à parte (`lab/scenarios/r18_tremonha.json`): os grãos foram moídos.
O robô não sobe a escada sozinho: a grade dele é 2D. O jogador sobe, e o tour sobe empurrando para a frente.
Logs: `evidencias/greybox/r18-logs/`.

# (antigo) O Moinho r16/r17 — planta reprovada em 24/11

Estado: **proposta aplicada em greybox**. Ainda não foi jogada pelo dono. A arte (moinho/kit, props, celeiro, exterior) ainda não chegou: tudo que é do moinho é caixa e cilindro.
Dados: `game/dados/cenarios/moinho.json`. Montagem: `game/scripts/local/sala.gd` (`moenda_greybox`, `celeiro_greybox`, `exterior_moinho`, `margem_moinho`). Leitura: `game/scripts/cenario.gd`.

## 0. Função
- **Para que existe:** o moleiro mói o grão dos vizinhos. O grão chega de carroça, atravessa o riacho, é guardado no celeiro e vai para a mó; a farinha sai ensacada pelo mesmo caminho.
- **Caminho da coisa principal:** margem (carroça) → ponte → terreiro → porta sul → moenda (mó) ↔ vão leste → celeiro (sacos).
  - O Bart faz o caminho ao contrário: a prova vai para o forno ou para a estante, o artefato vai para a carroça do outro lado da ponte.
- **Forma:**
  - a moenda é quadrada e gira em torno da mó (obstáculo grande no centro); o eixo sobe ao teto e desce para a engrenagem na parede oeste;
  - o celeiro é a sala dos corredores: pilhas de sacos dividem o chão em duas faixas;
  - o exterior é cortado pelo riacho: só se passa pela ponte. A roda d'água fica na parede de fora da moenda, alimentada por um canal.
- **Diferença da Forja:** o centro da sala é um obstáculo (na Forja é o fogo encostado na parede); no G a carroça fica do outro lado de um gargalo (a ponte), então levar o artefato custa mais caminho.

## Base (FEEL.md, pins intocados)
| Medida | Valor |
|---|---|
| Andar | 4,5 m/s |
| Correr | 6,5 m/s |
| Carregando o artefato | 2,7 m/s |
| Alcance | 2,2 m |
| Cápsula | r 0,3 m (largura 0,6 m) |
| Tempo P / M / G | 100 / 140 / 180 s |

## Camadas (grade de 1 m; x para leste, z para o sul)
| Camada | P | M | G |
|---|---|---|---|
| Terreno | moenda x−3..3, z−3..3 | + celeiro x3,3..7,3, z−1..3 | + terreiro x−4..4, z3,3..6,0 e margem z7,0..9,3 (riacho z6,0..7,0) |
| Passagem | porta sul (0,975 m) | + vão leste z1,525..2,5 (0,975 m) | + ponte x−0,5..0,7 (1,2 m entre corrimãos) |
| Obstáculos | mó r1,0 em (−1,2; 0,6), fora da linha porta → forno, eixo, engrenagem na parede oeste (−2,8; −2,2), forno, barril, estante | estante e painel vão para o celeiro; 3 pilhas de sacos (1,8 / 0,7 / 0,7 m de largura) | + riacho (colisão de 1 m de altura dos dois lados da ponte), roda d'água (−2,4; 3,65), canal, cerca de 1,2 m, carroça |
| Objetivos | provas do acontecimento + provas do cenário (farinha, pegadas na farinha, grãos, saco rasgado, engrenagem com dente quebrado) | idem, celeiro incluso | idem, terreiro e margem inclusos (só chão); pá quebrada |
| Carroça | fora da porta (0; 4,6) | fora da porta (0; 4,6) | na margem (2,6; 8,4), atravessando a ponte |
| Artefato | o mais longe da carroça entre 7 sorteios | idem | idem |

## Provas do cenário (`"ambiente"` em moinho.json, somam ao kit do acontecimento)
| Prova | Tipo | P / M / G |
|---|---|---|
| farinha espalhada (0,7 × 0,6 m) | mancha (esfregar) | 1 / 1 / 2 |
| pegadas na farinha | mancha | 1 / 1 / 1 |
| grãos espalhados | resto (jogar fora) | 0 / 1 / 1 |
| saco rasgado | resto | 0 / 1 / 1 |
| engrenagem com dente quebrado | dano de parede (consertar) | 1 / 1 / 1 |
| pá quebrada | dano de chão | 0 / 0 / 1 |

Somam 3 / 5 / 7 provas ao kit do acontecimento (r16: com 7 / 11 / 14 o G do dragão ia a 48 provas e estourava os 180 s). A cor vem do JSON (`"cor"`), não do acontecimento. Os nomes têm `_ok` previsto para a arte (`p_dano_engrenagem_ok.glb`, `p_dano_pa_ok.glb`).

## Checklist medido
- [x] Portas ≥ 1,5× a cápsula: vãos de 0,975 m e ponte de 1,2 m (1,5 × 0,6 = 0,9 m).
- [x] Volta em torno da mó: a mó fica a oeste do eixo porta → forno; de pé a 2,4 m do forno o arremesso passa livre. Corredor oeste (mó ↔ parede) 0,8 m, leste ≥ 2 m.
- [x] Celeiro: corredor sul (entrada, z 1,5..2,5) e corredor norte (z −1,0..0,8), ligados a leste entre a pilha do meio (x ≤ 5,35) e a estante; medido com a grade do robô (esfera r 0,32). Sem dano de chão no celeiro (`"danos_chao": false`): a peça consertada fica e fechava o corredor.
- [x] Todo objetivo é alcançável: o robô anda pelas portas e pela ponte (`lab_rota`); ver o resumo do robô abaixo.
- [x] Sem área sem saída: árvore moenda → celeiro / terreiro → margem.
- [x] Colisão cobre o visual: mó (cilindro r1,0), engrenagem, roda d'água, riacho e cerca têm caixa.
- [ ] Tempo do robô contra o relógio: ver a tabela do robô.
- [ ] Gosto, luz e escala: ainda não foram julgados pelo dono.

## Robô (r16, `lab/scenarios/r16_limpa_<acontecimento>_<tam>.json`)
| Acontecimento | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | sino 46,7 s, entregue | sino 84,3 s | sino 144,2 s, entregue |
| roubo | sino 57,3 s, 0 restantes (artefato quebrou no caminho) | sino 81,8 s | sino 124,3 s, 1 restante |
| slime | sino 74,5 s, entregue | relógio (10 restantes) | relógio (24 restantes) |

0 erros nos 9. O slime M/G estoura por limites do robô que a Forja também tem (gosma de parede que o rebolado do robô não fecha; o r8 da Forja deixou 6 no slime G), não por caminho fechado. Logs: `evidencias/greybox/r16-logs/`.

## Para trocar a arte (quando chegar moinho/kit, props, celeiro, exterior)
- Os placeholders estão marcados `PLACEHOLDER` em `sala.gd` (`_moenda`, `_exterior_moinho`) e as pilhas de sacos são `"greybox"` em `moinho.json` (troca por `"props"`, como o depósito da Forja).
- As provas do cenário pegam arte por nome em `Gerador.ARTE_PROVA`.

## r17: o exterior refeito com o lote 6 e o kit do moinho
- **Porta em x = 2** (painel leste da parede sul): a roda d'água e a engrenagem grande ficam no mesmo eixo, a oeste (x −1,0; y 1,9), sem bater na ponte. O eixo horizontal atravessa a parede (z 3,3) do cubo da roda ao cubo da engrenagem.
- **G:** o riacho corre rente à face externa da parede sul (canal de 2 m, z 3,3..5,3, água a y −0,25 com 3 quadros); a porta abre direto na ponte (x 1,4..2,6, sala `ponte` sem provas); o terreiro cercado (x −4..4, z 5,9..9,7) tem a carroça do moleiro (enfeite, com colisão), a da Pork Barrel e um barril. Fundo: trigal em 3 faixas (12, 15 e 18,5 m), morro com a vila a ~115 m, céu de manhã, bruma 22-170 m.
- **P/M:** o "fora" acompanha a porta (carroça em (2; 4,6)).
- **Provas do cenário (decisão do coordenador, regra prova > objeto > cenário):** a farinha branca saiu (o chão já tem farinha de cenário). Ficam pegadas na farinha (bota ou casco), grãos, saco rasgado, engrenagem quebrada (chão) e pá quebrada: P +3, M +5, G +6. As pegadas leem escuras na luz de jogo, sem contorno extra.
- **Celeiro:** props do lote 6 com a colisão das pilhas do greybox (sacos altos, fenos, sacos baixos, barril d'água, forcado, lampião).

### Robô r17 (com a arte; `lab/scenarios/r17_limpa_*.json`, logs em `evidencias/greybox/r17-logs/`)
| Acontecimento | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | sino 60,6 s, entregue | sino 74,5 s, entregue (22 restantes) | relógio, 32 restantes |
| roubo | sino 69,8 s, entregue | sino 105,2 s, entregue | sino 125,9 s, entregue |
| slime | sino 59,7 s (artefato quebrou) | sino 125,7 s (artefato quebrou) | sino 160,3 s, entregue |

0 erros nos 9. O G do dragão falha por um bolsão do robô: o ponto de chegada de uma mancha de parede cai dentro do barril e, no desvio, o robô fica preso entre o barril, a cadeira quebrada e a moenda. A moenda do M/G fica cheia (moenda, engrenagem na parede sul, forno, barril, balança e os danos de chão do acontecimento): candidato a ajuste de nível (menos dano de chão na moenda, ou o barril em outro canto).

## r19: robô vertical e Moinho menos denso (D039, regra 5 do estudo)
- **Densidade:** `"densidade"` no `moinho.json` multiplica as provas do acontecimento (mancha 0,6/0,55/0,6, resto 0,7/0,6/0,65, guardar 0,6/0,5/0,6). Pegadas na farinha 1/1/2. O total por contrato (kit + cenário + artefato) ficou em **14–17 / 17–22 / 25–32**. A Forja não tem a chave e ficou igual.
- **Dano de chão** encosta na parede da margem (no Moinho as margens têm 2 m), longe do barril (reserva de 1,2 m). Não cai mais no celeiro nem no fallback.
- **Robô vertical:** `andares` (y e retângulos) e `ligacoes` (escada, rampa, escorregador só de descida, atalho que depende de algo aberto) no cenário. A rota é: trecho no andar de saída → ligações → trecho no andar de chegada, cada trecho com a grade do próprio andar. A sonda passa a altura da meta. Prova (`evidencias/greybox/r19-logs/tremonha_seed*.log`): o robô sobe ao mezanino e usa a tremonha. Grãos e gosma foram moídos; os cacos entalaram. Depois ele desce para a estufa.
- **Gargalos corrigidos:**
  - "brasa": o robô procurava `tipo == "brasa"`, mas a brasa é uma Mancha;
  - estante do celeiro: um dano de chão caía no celeiro pelo fallback e fechava o corredor.

### Robô r19 (fim / relógio)
| Acontecimento | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | 62,3 s (62%), entregue | 88,1 s (63%), entregue, 0 restantes | relógio, 1 restante |
| roubo | 70,4 s (70%), 0 restantes (artefato quebrou) | 71,6 s (51%), 0 restantes (artefato quebrou) | 136,7 s (76%), 0 restantes (artefato quebrou) |
| slime | 55,3 s (55%), 1 restante (artefato quebrou) | 106,2 s (76%), entregue | relógio, 22 restantes |

0 erros nos 9. O P e o M ficaram abaixo da meta (55–70%): pela regra 5, a carga deve subir em camada (a tremonha, a estufa), não em contagem.
- O slime G ainda estoura: a gosma de parede não fecha com o vaivém do robô. É o mesmo limite da Forja.
- Os artefatos quebrados são todos do robô, que bate andando. A quebra pela componente normal do impacto entra no r20.
