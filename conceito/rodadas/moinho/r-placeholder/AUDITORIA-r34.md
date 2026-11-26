# Moinho — auditoria de placeholder, r34

Crítico de arte isolado, 26/11/2026. Não editei o jogo.

- **Alvo:** `game/build/web/index.pck` de 09:40 (`BUILD r34` no log), nativo com `--main-pack`.
- **Capturas minhas** em `evidencias/auditoria-placeholder/`: `r_mo*` (G), `r_moM*`, `r_moP*` e `v_mo_*` (vitrine de danos). Folhas: `_t_mo1.png`, `_t_mo2.png`, `_t_v_fomo.png`.
- Contrato: dragão, seed 2. Quadros parados de 640×360, folhas reduzidas. Não testei pulando.

## 1. Inventário (grav. 1 e 2)

| nº | Item | r34 | Captura | O que sobra |
|---|---|---|---|---|
| O1 | Fachada da chegada em retângulos lisos | **Parcial** | `r_mo_D_0`, `r_mo_D_4`, `r_moM_A_0` | Ganhou empena e madeiramento, mas os panos entre as vigas continuam cinza-azulados chapados, e à direita há um bloco escuro sem desenho |
| O2 | Mezanino e tremonha em prismas | **Aberta** | `r_mo_B_1`, `r_mo_B_4`, `r_mo_B_5`, `r_moM_C_0` | Lajes e funil ainda são caixas marrons e escuras lisas. É o que mais lê placeholder por dentro |
| O3 | Painéis cinza lisos no salão | **Parcial** | `r_mo_A_1`, `r_mo_B_2`, `r_moM_C_2` | Leem como reboco entre vigas, com um círculo desbotado; aceitável de longe, liso de perto. Grav. 2 |
| O4 | Painel marrom junto ao canal | **Parcial** | `r_mo_A_5` | Escada e guarda existem; sobra uma placa lisa. Grav. 3 |
| O5 | Casa vista do terreiro | **Fechada** | `r_mo_C_3`, `r_mo_C2_0`, `r_mo_C2_3` | Telhado, enxaimel e base de pedra |

## 2. O que o inventário não pegou e regressões

| nº | O que é | Captura | Grav. | Quem |
|---|---|---|---|---|
| C1 | **Moinho P e M: lá fora é azul-marinho liso**, com uma tira de trigal e árvores boiando no meio como cartão. Sem céu nem chão além do retalho da carroça | `r_moM_A_1..5`, `r_moP_A_1..5` | 1 | PROG: o fundo do G |
| C2 | Celeiro do M sem telhado próprio (deixado aberto): bloco escuro liso ao lado da casa | `r_moM_A_0`, `r_moM_A_2`, `r_moP_A_2` | 1 | PROG/ARTE |
| C3 | `p_dano_degrau`: tábua laranja chapada. Só vi na vitrine | `v_mo_04_degrau_e_0`; ao fundo em `v_mo_03_cofre_e_0` | 1 se nascer | PROG conferir; ARTE |
| C4 | Celeiro por dentro: panos de parede brancos lisos entre postes | `r_mo_E_0..2`, `r_moM_B_0` | 2 | PROG (kit) |

Os outros 6 danos têm modelo (`v_mo_00..06`).

## 3. Mundo contínuo (D071)

- **G: sim.** O campo vai ao horizonte e os cartões de árvore e trigal leem como mundo (`r_mo_D_1`, `r_mo_C2_1`).
- **P e M: não** (C1). Ali o mesmo cartão vira cenário de teatro, porque não há chão nem céu em volta.

## 4. Lições do Porto

- Magenta: não. Cor de teste: o laranja do degrau.
- Estragado lê como quebrado.
- Nada estoura.
- O mezanino em caixas é o mais perto de "Minecraft" que sobrou no jogo.

## 5. Nota e veredito

G: **74/100**. P/M: **62/100**.

**O dono consegue avaliar? Não.** Impedem:
- **Programador:** C1 (fundo no P/M); O1 e C2 (cascas da fachada e do celeiro com o kit que existe).
- **Arte:** O2 (mezanino e tremonha); peça do degrau.
