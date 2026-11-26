# Mansão — auditoria de placeholder, r34

Crítico de arte isolado, 26/11/2026. Não editei o jogo.

- **Alvo:** `game/build/web/index.pck` de 09:40 (`BUILD r34` no log), nativo com `--main-pack`.
- **Capturas minhas** em `evidencias/auditoria-placeholder/`: `r_ma*` (passeio, M e P) e `v_ma_*` (vitrine de danos; `_e` estragado, `_c` consertado). Folhas: `_t_ma1.png`, `_t_ma2.png`, `_t_v_ma.png`.
- Contrato: dragão, seed 2. Julguei por quadros parados de 640×360 e folhas reduzidas; o que marco "a conferir" não fechei em tamanho cheio. Não testei pulando.

## 1. Inventário (grav. 1 e 2)

| nº | Item | r34 | Captura | O que sobra |
|---|---|---|---|---|
| M1 | Pátio acabava no vazio | **Fechada** | `r_ma_C_1`, `r_ma_C_2`, `r_ma_C2_3`, `r_ma_C3_0` | Muro com hera, grade, lua, linha de árvores e casas ao longe |
| M2 | Ala da cozinha lisa por fora | **Fechada** | `r_ma_C_0`, `r_ma_C_5`, `r_maP_C_0` | Pedra, porta e janelas acesas |
| M3 | Painel bege em pé na cozinha | **Aberta** | `r_ma_B_1`, `r_ma_B_4`, `r_maP_B_1`, `r_maP_B_3` | Ver A1 |
| M4 | Água da pia ciano chapada | **Fechada** | `r_ma_B2_2` | Água de louça em pixel |
| M5 | Andar de cima sem teto | **Fechada** | `r_ma_D_3`, `r_ma_E_1` | Forro em caixotão |
| M6 | Teto da cozinha liso | **Parcial** | `r_ma_B_3`, `r_maP_B_2` | Caixotão verde com pouca leitura; de baixo ainda parece laje pintada. Grav. 3 |
| M7 | Danos trocados em caixa | **Fechada** | `v_ma_00..06` | 7 peças próprias nos dois estados |

## 2. O que o inventário não pegou e regressões

| nº | O que é | Captura | Grav. | Quem |
|---|---|---|---|---|
| A1 | **Origem do M3.** Não é nó criado por script. É a malha `azulejo` dentro de `bancada_pia_a.glb` e `bancada_pia_b.glb`: um espelho de azulejo de 2,1 m e 1,6 m de largura, 0,9 m de altura sobre o tampo (topo a 1,8 m) e 2,5 cm de espessura. Foi desenhado para bancada encostada na parede; o jogo monta as bancadas como ilha (`mansao_sala.gd`:165, z 0,25), então o espelho fica solto no meio da cozinha. De um lado é azulejo branco (`r_ma_B2_0`); do outro, a face de trás bege lisa. Li os nós do GLB, não medi o nó em jogo: a altura de 2,2 m que o programador anotou não bate com a minha conta | `r_ma_B_1`, `r_ma_B_4`, `r_ma_B2_0` | 1 | PROG: esconder o nó `azulejo` nas duas bancadas, ou encostar a ilha. ARTE: se quiser o espelho, face de trás e altura de ilha |
| A2 | Janelas acesas da fachada: bloco creme que estoura na noite; é a peça mais clara da cena | `r_ma_C_0`, `r_ma_C_5`, `r_maP_C_1` | 2 | PROG: baixar a emissão |
| A3 | Cofre do escritório: cubo escuro quase sem desenho, nos dois estados | `v_ma_03_cofre_escritorio_e_0`, `_c_0` | 2 | ARTE |
| A4 | Do canto oeste do pátio, olhando a ala de cima, vê-se um plano verde com friso dourado e janela azul: parece o papel de parede de dentro virado para fora. A conferir | `r_ma_C3_2`, `r_ma_C3_3` | 2 | PROG |
| A5 | Andar de cima: pano verde-oliva liso grande junto ao alto da escada. A conferir que peça é | `r_ma_D_0`, `r_ma_D_4` | 2 | PROG/ARTE |
| A6 | Prateleira estragada: não achei a peça na captura (some no chão escuro ou não nasceu) | `v_ma_06_prateleira_mansao_e_0` | 3 | PROG conferir |

## 3. Mundo contínuo (D071)

Sem vazio dos pontos testados (pátio leste, oeste e sul, olhando por cima e para baixo: `r_ma_C2_*`, `r_ma_C3_*`). O muro alto fecha quase tudo e o fundo lê como mundo.

## 4. Lições do Porto

- Magenta ou cor de teste: nada.
- Estragado lê como quebrado (cadeira tombada, porta fora do prumo).
- Peça clara que estoura: as janelas (A2); o mármore da lareira está no limite.
- Nada "Minecraft".

## 5. Nota e veredito

Silhueta 8,5 · harmonia 8 · texel 8 · acabamento 7 · material 8,5 · função 8 · referência 8 → **80/100** (corte 85).

**O dono consegue avaliar? Sim, com um tropeço certo:** o painel bege (A1), que está nos dois tamanhos e no meio do caminho. É correção de programador; eu fecharia antes de ele jogar. O resto é ajuste.
