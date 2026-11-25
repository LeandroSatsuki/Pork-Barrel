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
| Pulo | não há | — | — |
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
