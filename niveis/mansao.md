# Nível: A Mansão do Barão (P / M), r29

Estado: **greybox jogável da entrega 1 de `conceito/mansao-r2.md`** (CR-08 no GDD). Ninguém jogou ainda.
- O G (a festa no salão, entrada pelos fundos) e a narrativa do Barão esperam o dono.
- O contrato usa o texto neutro de sempre.

Onde está:
- dados: `game/dados/cenarios/mansao.json`;
- montagem: `game/scripts/local/mansao_sala.gd`;
- ralos e ondas: `game/scripts/local/mansao_onda.gd`;
- ligações no `local.gd` e no `gerador.gd`: alas de guardar, de queimar e do artefato, `sem_barril`.

## Medidas reais (a soma por parede segue o §5 do conceito)
| Lugar | x | z | y | Área | Pé-direito |
|---|---|---|---|---|---|
| Salão de Gala | −4,0..4,0 | −3,0..3,5 | 0 | 52 m² | 5,5 m |
| Cozinha | −11,5..−4,5 | −3,0..2,5 | 0 | 38,5 m² | 2,8 m |
| Galeria (M) | −7,5..−4,5 | −3,0..0,5 | 3,0 | 10,5 m² | 2,5 m |
| Escritório (M) | −11,5..−7,5 | −3,0..0,5 | 3,0 | 14 m² | 2,5 m |
| Pátio (chegada, sem provas) | −11,5..4,5 | 3,5..9,0 | 0 | — | céu |

- **Escadaria:** ao longo da parede norte do salão, do pé em x 0,4 (y 0) a x −4,0 (y 3,0): 4,4 m no plano, 34,3°.
  - A colisão está na camada 32: na grade do térreo ela é parede, e o robô sobe pela ligação.
  - A balaustrada (só para o jogador) fecha o lado aberto e o vão embaixo da escada.
- **Porta de onda (M):** de correr, no alto da escadaria (x −4,25, y 3,0..5,2). Não é prova e não tem verbo.
- **Lareira:** boca em (2,0; 0,45; −2,55); é a "fornalha" da casa.
- **Pia corrida:** a ilha do meio da cozinha, com bancada A (x −10,7..−8,6) e B (x −7,6..−6,0). Leva o resto que para ou cai na água, dos dois lados.
- **Fogão fechado:** (−9,7; −2,55), parede norte; não aceita nada.
- **Monta-pratos (M):** boca de cima em (−11,05; 3,9; 0,25) no escritório; o resto cai pelo duto e sai na pia.
- **Mobília de guardar:**
  - a estante fica no salão (parede leste) e é para onde a prata, a louça e os potes vão;
  - o painel fica na parede norte da cozinha e recebe as ferramentas.
  - Cada classe nasce na ala oposta (`guardar_alas`).
- **Carroça:** (−4,5; 0; 6,0), no pátio, entre as duas portas.

## Desvios do conceito (greybox)
- **Escada de serviço: não construída.** O M sobe só pela escadaria. As travessias obrigatórias caem de 3 para 2 + 1 escada.
- **Aparador, abajur e escondidos:** não montados. Os consertos vivos são o relógio de pêndulo (P, M) e o retrato (M), como danos de parede. Não há destravamento na Mansão nesta entrega.
- **Bengala e pasta de apólices** (guardar do andar de cima): não entraram. O guardar do kit e a prata própria (M) cruzam o térreo.
- **A cozinha não tem goteira** (`teto: false`): com ela, o slime passava de 94%.

## Testes
| Teste | Resultado |
|---|---|
| `mansao_onda_fechavel` | OK: 72 contratos (3 acontecimentos × P/M × 12 sementes). 0 provas sem destino aberto, artefato sempre no térreo, 0 no pátio, toda onda com ≥ 25% de cruzamento |
| `mansao_porta_sem_interacao` | OK: a porta não é prova, não há cordão e a mira nela não acha alvo |
| `mansao_onda` | OK: fechada no começo; abre por progresso 4 s depois do térreo vazio (3 s de aviso) |
| `mansao_ralos` | OK: a pia leva o resto; o pano (fogo) volta à beira de quem jogou |

## Arte no greybox (r30, lote 1 inteiro: `conceito/rodadas/mansao/r1/RELATORIO-ARTE.md`)
- **Paredes e forro:**
  - `parede_2x3` e `parede_porta_2x3` no salão (as portas esticadas batem com os vãos de 1,6 m e de 1,0 m);
  - `parede_sup_2x25` de 3,0 a 5,5 m no salão e no andar de cima;
  - `parede_cozinha_2x3` e `_porta` na cozinha (esticadas para 2,8 m);
  - `teto_2x2` (caixotão) no salão e na cozinha, e `laje_cima` no M (parquet em cima, caixotão embaixo).
  - Cada módulo fica 2 cm na frente da face da caixa (a colisão continua a do greybox) e estica no comprimento do trecho (`_kit_paredes`, `_modulo`).
- **Consertos vivos:**
  - `relogio_pendulo` e `retrato_barao` têm a arte com estados, e o relógio agora fica no chão (antes, a caixa flutuava);
  - `aparador_cristaleira` (M) é um conserto novo, `p_dano_aparador`, fixo na parede leste do salão (z −1,7). A prata (`classe: prata`) só entra nos `lugar_prata_1..4` dele depois de consertado; antes, aviso "conserte antes" (como o armário da Forja). No P o aparador é cenário, já consertado.
- **Peças soltas:**
  - lustre consertado com 8 chamas emissivas, a 5,3 m;
  - bengaleiro junto da porta da frente;
  - estante de pastas no escritório (M);
  - fachada com 4 janelas emissivas;
  - portão no sul do pátio;
  - 2 lampiões com vidro emissivo;
  - as lâmpadas do quadro de campainhas e a lâmpada e a fresta da porta de onda emissivas;
  - a água da pia com o material animado do canal do Moinho.
  - Nenhuma omni nova; continuam 4 omni na casa.
- **Fora, com motivo:**
  - `balaustrada_1m` (borda da galeria): no greybox a galeria não tem borda aberta (o lado sul é parede), e a escadaria já traz a dela;
  - `escada_servico`: a escada de serviço não existe no greybox (desvio do r29); pô-la atrás da parede norte seria uma escada de mentira;
  - `parede_janela_2x3` (sem janela no traçado atual) e as portas de onda de 160 e 200 (o M usa a de 100).
- O ladrilho de piso agora encolhe na borda (antes, o parquet do salão passava 1,5 m para dentro do pátio).

## Capturas
`evidencias/greybox/r29_mansao_{m_salao,m_cozinha,m_escada,m_cima,m_patio,p_salao}.png` e a folha `r29_mansao_folha.png`.
- r30 (mesmas câmeras): `evidencias/greybox/r30_mansao_{m_salao,m_cozinha,m_escada,m_cima,m_patio,p_salao}.png` e `r30_mansao_folha.png`.
