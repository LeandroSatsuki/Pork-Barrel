# Pacing r26: escolha de área proporcional (correção do modelo)

**Defeito (crítica do r25):** o `sim.mjs` escolhia sempre a área de maior ganho, menos a fração `explora`. A líder ficava com ~67% das runs com qualquer margem: 1% ou 45% davam o mesmo. O "uso das áreas" do r25 media o `explora`, não o equilíbrio.

**Correção (`tools/pacing-sim/sim.mjs`, padrão novo `"escolha": "proporcional"`):** a cada run, a chance de cada área aberta é proporcional ao ganho percebido. O ganho percebido é o ganho × um ruído de ±10% (`ruido`), elevado a `foco` (padrão 1). O modelo antigo continua como `"escolha": "melhor"`; os dois exemplos do pacing-sim passaram a usá-lo, para manter os números do README (o ajustado continua em 48 e 66 runs).

Rodado com `node tools/pacing-sim/sim.mjs` (20 sementes): `pacing-r26-{antes,depois}.md`, `compras-r26-*.csv`.

## Fatia de cada cenário (fração das runs)
| Modelo | Economia | Perfil | Forja | Moinho | Torre |
|---|---|---|---|---|---|
| proporcional, foco 1 | antes (r24: ganho 1,00 / 0,72 / 0,55) | rápido | 42% | 36% | 22% |
| | | mediano | 44% | 35% | 20% |
| proporcional, foco 1 | depois (r25: 1,00 / 1,04 / 1,05) | rápido | 33% | 37% | 29% |
| | | mediano | 32% | 35% | 33% |
| proporcional, foco 3 (sensibilidade) | antes | rápido / mediano | 64% / 66% | 25% / 24% | 11% / 10% |
| | depois | rápido / mediano | 31% / 29% | 38% / 37% | 30% / 34% |

- Antes do fator de dificuldade, a Torre ficava com 10–22% e a Forja com 42–66%. Depois, os três ficam entre 29% e 38%, inclusive com o jogador que persegue a margem (foco 3).

## Runs até o fim (foco 1)
| | Rápido (meta 18–30) | Mediano (meta 24–30) |
|---|---|---|
| antes | 17,9 (falha) | 31,6 (falha) |
| depois | 16,6 (falha) | 29,6 ok |

Com a escolha proporcional, o jogador também vai a lugares que pagam menos, e isso pesa mais na economia de antes. A meta do rápido continua aberta (ver `pacing-r25.md`: a razão rápido/mediano vem da habilidade).
