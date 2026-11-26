# Pacing r25: loja de ferramentas e quadro de chamados (antes × depois)

Rodado com `node tools/pacing-sim/sim.mjs` (20 sementes por perfil). Arquivos:
- antes: `evidencias/economia-r24-antes.json` → `pacing-r25-antes.md`, `compras-r25-antes.csv`
- depois: `economia.json` → `pacing-r25-depois.md`, `compras-r25-depois.csv`

## O que mudou no modelo
| | Antes (r24) | Depois (r25) |
|---|---|---|
| Árvore | 18 nós (Almoxarifado, Lábia, Escritório): 9.750 coroas | 12 nós (Lábia, Escritório): 6.700 coroas |
| Loja | — | balde 150 / 300 / 500; carrinho 350 / 450 / 650; esfregão 300 / 600; martelo 350 / 650; fole 300 / 550 = 5.150 coroas |
| Total de sumidouro | 9.750 | 11.850 |
| Ganho relativo por cenário (comissão do robô r24) | Forja 1,00 · Moinho 0,72 · Torre 0,55 | Forja 1,00 · Moinho 1,04 · Torre 1,05 (pedido × dificuldade 1,0 / 1,45 / 1,9) |

`explora 0,33` nos dois perfis: o 1º chamado é sempre do capítulo, e o jogador não escolhe o lugar em todo dia.

## Resultado
| | Rápido (meta 18–30) | Mediano (meta 24–30) | Cenário que o otimizador escolhe |
|---|---|---|---|
| Antes | 16,3 (15–18) **falha** | 29,2 (27–31) ok | Forja (paga 28–45% mais que os outros) |
| Depois | 16,4 (16–17) **falha** | 29,4 (28–31) ok | Torre, por 1–5%: os três ficam a 5% um do outro, e o difícil paga um pouco mais |

- **Ritmo da progressão:** igual ao de antes (±0,2 contrato). Tirar o Almoxarifado da árvore e abrir a loja não acelerou nem atrasou o fim.
- **O rápido abaixo de 18 já falhava antes.** A razão rápido/mediano (~1,8) vem da habilidade, não do preço (README do pacing-sim). Subir os preços da loja 35% põe o rápido em 18,6, mas leva o mediano a 33,5 (fora de 24–30). Mantive os preços que não mexem no mediano; o dono decide se a meta do rápido continua.
- **Dificuldade por cenário:** antes, o lugar mais fácil era também o que mais pagava (Forja). Depois, a diferença cai para 5%, e quem vai ao lugar difícil ganha um pouco mais. Os fatores (Moinho 1,45, Torre 1,9) vêm da comissão do robô r24, e o robô é fraco na Torre (deixa 4–8 provas). Com playtest humano, a Torre provavelmente pede menos que 1,9.
- **Limites:** o `uso das áreas` do simulador mede o `explora`, não o gosto. Os efeitos das ferramentas (+1% a +4% de ganho) são hipóteses no mesmo padrão dos nós.
