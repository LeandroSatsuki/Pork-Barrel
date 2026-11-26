# Torre — auditoria de placeholder, r34

Crítico de arte isolado, 26/11/2026. Não editei o jogo.

- **Alvo:** `game/build/web/index.pck` de 09:40 (`BUILD r34` no log), nativo com `--main-pack`.
- **Capturas minhas** em `evidencias/auditoria-placeholder/`: `r_to*` (G, com a galeria), `r_toM*`, `r_toP*` e `v_to_*` (vitrine de danos). Folhas: `_t_to1.png`, `_t_to2.png`, `_t_v_to.png`.
- Contrato: dragão, seed 2. Quadros parados de 640×360, folhas reduzidas; a cena é escura e alguma peça pode ter me escapado. Não testei pulando.

## 1. Inventário (grav. 1 e 2)

| nº | Item | r34 | Captura | O que sobra |
|---|---|---|---|---|
| T1 | Danos trocados em caixa bege | **Fechada** | `v_to_00..06` | Aro, grade, baú, cofre de ferro, degrau de pedra, dobradiça e suporte de latão, nos dois estados |
| T2 | Volumes lisos no pátio | **Fechada** | `r_to_D_0`, `r_to_D_5`, `r_to_D2_3` | Torre e muro em pedra |
| T3 | Retângulos rosa nas sebes | **Fechada** | `r_to_D_1`, `r_to_D_3` | Viraram flores claras e cristais |

## 2. O que o inventário não pegou e regressões

| nº | O que é | Captura | Grav. | Quem |
|---|---|---|---|---|
| D1 | Galeria: um painel escuro liso grande com filete laranja ocupa meia tela. Suponho que seja a estante-selo vista de costas | `r_to_Gal_1`, `r_to_Gal_2`, `r_to_Gal_4`, `r_toM_Gal_1`, `r_toM_Gal_2` | 2 | ARTE (face de trás) ou PROG (posição) |
| D2 | Retângulo magenta pequeno na galeria. Suponho que seja o livro-selo violeta, prova de guardar em caixa de cor | `r_to_Gal_0`, `r_toM_Gal_0` | 2 | ARTE: livro-selo. Lê como cor de teste |
| D3 | Laboratório do M: o teto é uma calota roxa lisa | `r_toM_Lab_3` | 2 | PROG/ARTE |
| D4 | P e M, lá fora: a carroça fica sobre uma laje cinza-azulada lisa e reta | `r_toM_A_1`, `r_toM_A_4`, `r_toP_A_1` | 2 | PROG: o piso de pedra do pátio |
| D5 | Dobradiça/porta estragada quase invisível no escuro | `v_to_05_dobradica_e_0`, `_c_0` | 3 | — |

## 3. Mundo contínuo (D071)

Sim nos três tamanhos: pinheiros, serra e céu estrelado em toda a volta, do pátio, da porta e do terraço (`r_to_C_1..5`, `r_toM_A_1..3`, `r_to_D2_4`). Leem como mundo. Junto ao muro, olhando para baixo, só pedra escura (`r_to_D2_0..2`).

## 4. Lições do Porto

- Magenta: o livro-selo (D2).
- Estragado lê como quebrado (grade torta, baú aberto).
- Nada estoura; o risco aqui é o contrário, peça que some no escuro (D5).
- Nada "Minecraft".

## 5. Nota e veredito

Silhueta 8,5 · harmonia 9 · texel 8 · acabamento 7,5 · material 8,5 · função 7,5 · referência 8,5 → **83/100** (corte 85).

**O dono consegue avaliar? Sim.** Nada impede. O que ele pode notar: D1 e D2 na galeria, D4 na chegada do P/M.
