# Contrato de feel: Frame & Deny

Estes números definem como o jogo **se sente**. O código tem que cumprir estes valores, e o QA mede contra eles. Todos são **iniciais, a calibrar no greybox** (§6). Mudanças passam por Change Request e entram no changelog.

Unidade: 1 un = 1 m · Física a 60 Hz · Câmera em 1ª pessoa · Mouse e teclado (regra da jam)

**Meta do primeiro minuto** (crítica r1): a primeira moeda cai em até **10 s** depois de entrar no local. Cada prova pequena se resolve entre **0,6 e 2,5 s**.

## 1. Movimento e câmera
| Parâmetro | Valor | Tolerância | Como medir |
|---|---|---|---|
| Velocidade andando | 4,5 m/s | ±5% | sonda `lab_probe`, reta de 3 s |
| Correndo (Shift) | 6,5 m/s | ±5% | idem |
| Tempo até a vel. máx. | 0,10 s | ±0,02 s | idem |
| Tempo até parar | 0,08 s | ±0,02 s | idem |
| Pulo (D045, r23) | espaço; **0,5 m** de altura (passa caixote e degrau), **0,25 m** carregando o artefato; coyote 0,1 s; buffer 0,1 s; sem pulo duplo. Serve para sair de obstáculos, não é plataforma | ±0,05 m | `--lab-teste=pulo`: altura 0,54 m, 0,43 s no ar; sobe num caixote de 0,45 m e sai do outro lado |
| Altura do olho | 1,6 m | — | cena |
| FOV | 80° (ajustável de 70 a 100) | — | configurações |
| Sensibilidade do mouse | 0,12°/px (ajustável) | — | sem aceleração nem suavização: a câmera **é** o mouse |
| Balanço da cabeça | 0,02 m, desligável | — | acessibilidade |

## 2. Interação: os verbos
O alcance de interação é de **2,2 m** do olho. O alvo sob a mira ganha um contorno que pulsa e mostra o ícone do verbo **no mesmo quadro** em que é mirado.

### Esfregar (mancha)
| Parâmetro | Valor | Como medir |
|---|---|---|
| Entrar no modo esfregar | clique na mancha → o cursor vira esfregão em ≤ 1 quadro; a câmera trava enquanto o botão está segurado | captura a 60 fps |
| Apagar | só **mexendo** o mouse: cada px movido sobre a mancha remove sujeira num raio de **0,18 m** (o pincel). Parado não limpa | taxa por px no log |
| Resposta no 1º quadro | o primeiro movimento já apaga pixels e solta uma gota de espuma | captura |
| Mancha média (0,6 m²) | 1,2–1,8 s de esfregada contínua | log por prova |
| "Ding" de fechamento | a **96%** a mancha some de vez (sem caçar pixel) com estalo, brilho e moedas | log |
| Som | chiado em laço com volume e tom pela velocidade do mouse; 3 variações por superfície | audio-check |

### Pegar e jogar fora (resto)
| Parâmetro | Valor |
|---|---|
| Pegar | clique: o objeto voa até a mão em 0,08 s e segue um ponto a 1,4 m (mola, amortecimento crítico) |
| Arremessar | soltar com o mouse em movimento (a velocidade do mouse vira impulso, teto de 12 m/s) ou clique direito = arremesso reto a 9 m/s |
| Ajuda de mira no ralo | cone de 12° e raio de 0,6 m em volta da boca do ralo: o que passa perto entra (física perdoadora) |
| Ralo engoliu | 0,15 s de sucção, arroto, moedas cuspidas para a bolsa |
| Entalar | se o objeto parar mais de 1,5 s fora de um lugar válido, um "puf" o devolve ao chão (meta: < 5% de arremessos entalados) |

### Grudado: esfregar a poça ou arrancar (CR-06, só no slime)
| Parâmetro | Valor | Como medir |
|---|---|---|
| Poça de grude (`grude_poca`) | 0,35 m (cabe no pincel base de 0,36 m) | cena |
| Força na poça (`grude_forca_mult`) | 0,35 do esfregar normal; a poça fecha em **2,0–2,4 s** | sonda, log `dur` |
| Arrancar (`arrancar_t`) | segurar parado **0,6 s ± 0,05** no objeto | sonda com entrada real |
| Pedaços (`arrancar_pedacos`) | 2, a 0,4–0,8 m, só em chão livre | cena |
| Estica (`grude_estica`) | 0,25 m em 0,3 s no clique curto; volta em 0,2 s ao soltar antes de 0,6 s | captura |
| Resposta no 1º quadro | ao segurar, o objeto já estica e os fios afinam | captura |

### Consertar (dano)
| Parâmetro | Valor |
|---|---|
| Martelada | clique = 1 martelada. A antecipação dura 3 quadros e o impacto acontece no 4º |
| Hitstop no impacto | 50 ms, faísca e 0,05 m de tremor da câmera |
| Ritmo | 3 marteladas; uma dentro da janela de **0,35 ± 0,12 s** depois da anterior é "perfeita" (+50% no valor da prova). Fora da janela também conserta, só sem o bônus |
| Visual | a peça se endireita um terço a cada martelada (sem animação travada) |

## 3. Recompensa: as moedas
| Parâmetro | Valor |
|---|---|
| Valor que sai do pedido | o número do pedido do segurado diminui com um tique e `-12` sobe de onde estava a prova |
| Moedas físicas | 3–8 moedas sprite voam em arco até a bolsa do HUD em 0,45 s, com escalonamento de 0,03 s |
| Contador da bolsa | conta até o novo valor em 0,3 s e cresce 115% por 0,1 s a cada moeda |
| Som | tilintar com tom subindo meio tom por moeda seguida (combo), voltando ao normal depois de 1,5 s sem moeda |

## 4. Relógio e fim
| Parâmetro | Valor |
|---|---|
| Relógio | `m:ss` no topo central, altura mínima de 5% da tela |
| Duração do contrato P | 2:30 (M 3:30, G 4:30), a calibrar |
| Últimos 30 s | vermelho, pulso a 1 Hz, tique; a música sobe |
| Sino (encerrar antes) | segurar **E** por 0,6 s (evita toque acidental) |
| Laudo | uma linha a cada 0,25 s. O carimbo tem 2 quadros de antecipação, impacto com hitstop de 80 ms, tremor de 0,12 m e poeira |

## 5. Interface
- Menus no **relógio do sistema** (não no relógio do jogo); toda tecla e todo clique respondem no próximo quadro.
- O jogo responde ao redimensionar a janela (regra da jam).

## 6. Como calibrar no greybox
Use os cenários `events` do `tools/godot-lab` com entrada real: esfregar uma mancha, arremessar 10 restos e martelar 3 danos. O log por prova grava o tempo e o valor. O dono joga, e o que ele disser manda.

## Origem dos números
- Mecânica: PowerWash (o "ding" antes dos 100%), Viscera (pegar e arremessar), Quest Cleaners (segurar para consertar, observado no vídeo). Só números e princípios.
- Medição: nenhuma ainda; são valores iniciais a calibrar no greybox.

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-22 | Primeira versão | Fase 1; decisões D007, D010, D011 |
| 2026-11-24 | Quebra do artefato (3,5 m/s, sem mudança no limite). **Segurado:** conta só a velocidade do jogador projetada na normal do contato; a mola da mão não empurra para dentro do que o artefato toca. **Solto ou jogado:** conta a componente normal do impacto (r20). | Bug: parado olhando o guarda-corpo, a mola empurrava o artefato a 4,6–5 m/s e ele quebrava (r21d, decisão do coordenador) |
| 2026-11-25 | Pulo: de "não há" para 0,5 m (0,25 m com o artefato), coyote e buffer de 0,1 s, sem pulo duplo. Change Request D045 | O dono ficava travado em obstáculos ao jogar a Torre |
| 2026-11-25 | Porto (CR-07), fora dos pins: maré de 40 s (`mare_ciclo`; 20 de cheia e 20 de baixa, começando na cheia), aviso de 3 s, nível −1,9 ↔ −0,3 com patamar em −1,0; devolução em 3 s (`devolucao_t`); debaixo d'água e molhado custam ×2 (`submerso_mult`, `molhado_mult`). Os tempos de contrato não mudam | `conceito/porto-r2.md` §10 |
| 2026-11-26 | Mansão (CR-08), fora dos pins: escadaria de 34,3° (4,4 m no plano, sobe 3,0 m); teto da onda 1 do M em 85 s; aviso da onda de 3 s (`relogio_aviso`); o que não é resto volta da pia em 1,2 s. Os tempos de contrato não mudam | `conceito/mansao-r2.md` §4–§5 |
| 2026-11-26 | Grudado (CR-06), fora dos pins: `grude_poca` 0,35 m, `grude_forca_mult` 0,35 (poça em 2,0–2,4 s), `arrancar_t` 0,6 s, 2 pedaços, estica 0,25 m / 0,3 s. Os tempos de contrato não mudam | `conceito/ataques-r2.md` §2 e a crítica r2 |
