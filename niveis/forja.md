# Nível: A Forja (P / M / G), r8, D033

Estado: **proposta aplicada em greybox**. Ainda não foi jogada pelo dono.
Dados: `game/dados/cenarios/forja.json`. Montagem: `game/scripts/local/sala.gd`. Leitura: `game/scripts/cenario.gd`.

## 0. Função
- **Para que existe:** ferreiro trabalha o ferro na oficina (fornalha, bigorna). O ferro, o carvão e as encomendas ficam guardados no depósito. O que chega ou sai passa pelo quintal, onde para a carroça.
- **Caminho da coisa principal:** quintal (carroça) → porta sul → oficina (fornalha) → passagem leste → depósito (estoque).
  - O Bart faz o caminho ao contrário: acha a prova, ela vai para a fornalha ou para a estante, e o artefato vai para a carroça.
- **Forma:**
  - a oficina é quadrada e gira em torno da fornalha;
  - o depósito é uma sala estreita de paredes cheias (prateleiras);
  - o quintal é aberto e cercado, porque a carroça manobra ali.
- **Conjunto:** forja de rua de ofícios. O quintal tem lenha e uma tocha de poste.
- **Diferença dos outros mapas:** o fogo no centro, e o quintal é o único chão de terra do capítulo 1.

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
| Terreno | oficina x−3..3, z−3..3 | + depósito x3,3..7,3, z−1..3 | + quintal x−4..4, z3,3..9,3 (terra) |
| Passagem | porta sul (vão 0,975 m) | + vão leste z1,525..2,5 (0,975 m) | idem |
| Obstáculos | fornalha, bigorna, barril, estante (parede leste) | estante e painel vão para o depósito; caixotes, sacos, prateleira alta | + carroça, lenha, poste da tocha, cerca de 1,2 m |
| Objetivos | provas espalhadas pela área das salas | idem, depósito incluso (gosma e fuligem nas paredes dn/dl/ds) | idem, quintal incluso (só chão) |
| Carroça | fora da porta (0; 4,6) | fora da porta (0; 4,6) | no quintal (2,6; 8,0) |
| Artefato | o mais longe da carroça entre 7 sorteios; no roubo, em cima do barril | idem | idem |
| Pegadas do roubo | porta → barril | porta → depósito → barril (14 pontos) | cerca oeste do quintal → porta → depósito → barril (18 pontos) |

## Checklist medido
- [x] Portas ≥ 1,5× a cápsula: os vãos têm 0,975 m, e 1,5 × 0,6 = 0,9 m.
- [x] Nenhum objeto sobre a passagem:
  - ponto livre em (3,7; 2,0) diante do vão leste;
  - ponto livre em (0; 3,9) diante da porta, no quintal;
  - a soleira tem piso.
- [x] Todo objetivo é alcançável: o robô anda pelas portas (`lab_rota`, `GOTO ok ... (rota N portas)`).
- [x] Sem área sem saída: as salas formam uma árvore com a oficina no meio.
- [x] Colisão cobre o visual: a cerca tem 1,2 m de colisão para 1,0 m de visual; prateleira, caixotes, sacos, lenha e carroça têm caixa.
- [ ] Tempo do robô contra o relógio: ver o resumo na seção r8 do handoff.
- [ ] Gosto, luz e escala: ainda não foram julgados pelo dono.

## Para trocar a arte (lotes da Noct)
- `pecas` em `forja.json`: carroca, estante, painel.
- O greybox só é trocado com `arte_noct: true` em `feel.gd` e com o arquivo presente.
