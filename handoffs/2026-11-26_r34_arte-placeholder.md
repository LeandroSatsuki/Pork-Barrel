# Handoff r34: arte "placeholder" de Mansão, Forja, Moinho e Torre montada (26/11)

**Estado: BUILD r34 na 8124 (`index.pck?v=1ff8d4733a`, conferido com curl e `--main-pack`). Ainda não jogado por uma pessoa.**

## O que entrou
Detalhes na entrada r34 do DEVLOG.
- **Mansão:**
  - M7: 7 danos em 2 estados;
  - M2: fachada da ala da cozinha;
  - paredes de cima da arte;
  - M1: muro, ciprestes, árvores, telhados vizinhos, gramado e céu de gala. Saíram o calçamento e o casario do r33;
  - M4: água da pia própria;
  - M5 e M6: teto de tábua (`teto_2x2`) na cozinha e no andar de cima.
- **Forja:**
  - F1: casca de fora e telhados;
  - F2: bigorna no toco (reimport);
  - F3: livro largado nasce deitado.
- **Moinho:** arco, sobre-janela, fecho da escada, telhado e empenas, tremonha em 0,8, cartões de fundo e rio.
- **Torre:**
  - T1: 6 danos (o cofre segue `manter`);
  - T2: muro do pátio;
  - T3: flores com emissivo leve;
  - fundo de noite.
- **Porto:** fumaça e maresia regravadas.
  - A fumaça continua visível: coluna cinza fina, `r34_porto_fumaca_0`.
  - O limo, depois da regravação e da dessaturação 0,55 do r32c, ficou acinzentado (`r34_porto_limo_0`). Se o dono quiser mais verde, suba a saturação para 0,8 no `porto_sala._dessaturar`.

## Números do robô (0 erros nos 5; % do relógio, abertas entre parênteses)

| | Dragão | Roubo | Slime |
|---|---|---|---|
| Porto P | 79,5 | 76,8 | 74,4 |
| Porto M | 83,5 | 81,6 | 71,1 |
| Mansão P | 74,9 | 80,4 | 71,5 |
| Mansão M | 85,8 | 77,1 | 74,2 |
| Forja P | 80,6 | 79,4 | 76,1 |
| Forja M | 85,5 (1) | 73,3 | 77,9 |
| Forja G | 66,1 (8) | 61,3 | 83,1 (3) |
| Moinho P | 64,0 | 73,0 | 63,2 |
| Moinho M | 73,0 | 60,6 | 59,3 |
| Moinho G | 100 (relógio) | 92,9 | 89,4 |
| Torre P | 69,6 (4) | 77,5 (4) | 54,4 (3) |
| Torre M | 91,6 (4) | 80,7 (2) | 71,5 |
| Torre G | 100 (10) | 76,6 (7) | 100 (2) |

- **Fonte dos números:** Porto em `evidencias/greybox/r34-porto` (rodado antes da arte de Moinho e Torre; a montagem não mudou o Porto). Os outros, depois do ajuste do `deco_dump`, com 3 cenários rodando em paralelo.
- **Mansão dragão M e Forja dragão M:** passaram um pouco de 85% com essa carga.

## Aberto
- **Mansão M3:** o painel bege em pé na cozinha (`r34_mansao_B_1`) continua. Não é a `porta_onda` (ela fica no andar de cima). Não achei de onde vem.
- **Forja:** a casca da parede oeste não tem vão de janela (a arte não fez), e as paredes do depósito ficaram sem casca.
- **Moinho:** o celeiro do M continua sem telhado próprio. A arte propõe um puxado num lote curto.
