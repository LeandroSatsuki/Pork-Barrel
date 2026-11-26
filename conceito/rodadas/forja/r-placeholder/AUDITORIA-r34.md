# Forja — auditoria de placeholder, r34

Crítico de arte isolado, 26/11/2026. Não editei o jogo.

- **Alvo:** `game/build/web/index.pck` de 09:40 (`BUILD r34` no log), nativo com `--main-pack`.
- **Capturas minhas** em `evidencias/auditoria-placeholder/`: `r_fo*` (G), `r_foM*`, `r_foP*` e `v_fo_*` (vitrine de danos). Folhas: `_t_fo.png`, `_t_fo2.png`, `_t_v_fomo.png`.
- Contrato: dragão, seed 2. Quadros parados de 640×360, folhas reduzidas. Não testei pulando.

## 1. Inventário (grav. 1 e 2)

| nº | Item | r34 | Captura | O que sobra |
|---|---|---|---|---|
| F1 | Oficina vista do quintal era bloco liso | **Fechada** | `r_fo_C_4`, `r_fo_C3_4` | Enxaimel, telhado e porta |
| F2 | Bigorna sobre bloco azul | **Fechada** | `r_fo_C_0`, `r_fo_C_3` | Toco |
| F3 | Cubo cinza perto da carroça | **Não reencontrado** | `r_fo_C_1`, `r_fo_C_5` | — |

## 2. O que o inventário não pegou e regressões

| nº | O que é | Captura | Grav. | Quem |
|---|---|---|---|---|
| B1 | **Forja P e M: lá fora é um azul-marinho liso em toda a volta.** Sem céu, sem horizonte, sem chão além de um retalho de calçada sob a carroça. Vê-se de dentro pela porta. O G tem céu e campo; P e M não | `r_foP_D_1..5`, `r_foM_D_1..5`, `r_foM_A_0..5`, `r_foP_C_0` | 1 | PROG: usar no P/M o mesmo fundo (céu, chão, cartões) do G |
| B2 | No P/M a oficina por fora é pano escuro liso com empena cinza chapada | `r_foP_D_0`, `r_foP_D_3`, `r_foM_D_0` | 1 | PROG: a casca do G |
| B3 | `p_dano_degrau` é uma **tábua laranja chapada** (a cor de teste do dano). Vi só na vitrine; não sei se nasce em contrato normal da Forja | `v_fo_04_degrau_e_0`; ao fundo em `v_fo_06_prateleira_e_0` | 1 se nascer | PROG conferir; ARTE: peça |
| B4 | Deixados abertos pelo programador (depósito sem casca, parede oeste sem vão de janela): do quintal o depósito é um bloco escuro com telhado; de noite passa | `r_fo_C3_0`, `r_fo_C3_1`, `r_fo_C2_0` | 3 | PROG |

Os outros 6 danos têm modelo nos dois estados (`v_fo_00..06`).

## 3. Mundo contínuo (D071)

- **G: sim.** Campo, árvores, vila e moinho ao fundo leem como mundo (`r_fo_C_0`, `r_fo_C2_2`, `r_fo_C3_3`); olhando para baixo por cima da cerca há chão.
- **P e M: não** (B1).

## 4. Lições do Porto

- Magenta: não. Cor de teste: o laranja do degrau (B3).
- Estragado lê como quebrado.
- Nada estoura. Nada "Minecraft".

## 5. Nota e veredito

G: **85/100**. P/M: **66/100** (o lado de fora derruba harmonia, acabamento e referência). O interior é o melhor do jogo nos três tamanhos.

**O dono consegue avaliar? No G, sim. No P e no M, não:** ele sai pela porta para a carroça em todo contrato e dá no vazio. Impedem B1 e B2, os dois de programador. B3 a conferir.
