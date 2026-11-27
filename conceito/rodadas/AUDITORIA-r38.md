# Auditoria do r38 — os cinco cenários, três tamanhos, portas travadas

Crítico de arte isolado, 27/11/2026. Não editei o jogo.

## Como foi feito e o que vale

- **Alvo:** `game/build/web-r38/index.pck` de 00:35, nativo com `--main-pack`. **O log imprime `BUILD r38-ui1`**, não `BUILD r38`: confira se é o pacote que você quer publicar.
- **Capturas minhas:** 211 PNG com prefixo `y_*` em `evidencias/auditoria-placeholder/` (lote `lote_r38.ps1`). Nome: `y_<cenário><tamanho>_<lugar>_<n>`. Folhas em tamanho cheio: `_y_zA.png` (Forja, Moinho), `_y_zB.png` (Torre), `_y_zC.png` (Mansão), `_y_zD.png` (Porto). Folhas gerais reduzidas: `_y_fo.png`, `_y_mo.png`, `_y_to.png`. Prints do dono lado a lado: `_w_dono.png`.
- Contrato: dragão, seed 2. Teleporte para dentro das salas travadas também, para ver o que há atrás.
- **O que NÃO testei, e pesa no veredito:**
  - **Z-fighting:** não dá para ver em quadro parado. Nada desta auditoria prova que saiu.
  - **Item no chão (D089):** não arremessei nem larguei nada; só olhei onde nascem.
  - **Colisão:** teleportei, não andei contra muro, trava, telescópio nem escada. "Trava sólida", "muro fechado" e "escada funciona" ficam sem confirmação minha.
  - Portas abrindo e fechando, a porta ao vento (CR-10), o disco descendo, o golfinho, as estrelas piscando: nada disso aparece em quadro parado.
  - Mansão: os tamanhos do arquivo de cenário são P e M; não achei G para rodar.
  - Li em tamanho cheio só as ~50 capturas das folhas `_y_z*`; o resto vi reduzido.

---

## Forja — 82/100

**Pedidos do dono (D079)**

| Pedido | r38 | Captura |
|---|---|---|
| Parede de fora escura e lisa | **Resolvido** | `y_foG_qui3_0`: enxaimel, telhado, reboco manchado |
| Remover o "quadro falso" (cartão boiando) | **Resolvido** | `y_foG_qui_1`, `y_foG_qui3_4`: não achei mais |
| Trigo até o horizonte e colinas | **Parcial** | `y_foG_qui2_1`, `y_foG_qui3_1`: há colinas e trigal, mas o trigal é uma **laje levantada com borda escura reta**, e entre a cerca e ele sobra um chão azul liso. Lê como tabuleiro, não como campo |
| Vila e árvores menos cartoon | **Resolvido** | `y_foG_qui_1`, `y_foG_qui3_4`: silhuetas escuras com janelas acesas e fumaça |
| Luz da lanterna bugando | **Parece resolvido** | `y_foP_dep_3`: lampião com halo coerente. É defeito de movimento; conferir andando |
| Pregos | **Não conferido de perto** | — |
| Céu | **Parcial** | `y_foG_qui_4`: a nuvem no zênite é uma mancha grande de contorno fechado; olhando para cima parece um buraco. No horizonte lê bem |

**Travas**
- P, depósito: cavalete na frente da porta (`y_foP_in_0`). Lê "interditado". As tábuas pregadas não distingui. Atrás, o depósito está mobiliado (`y_foP_dep_0..3`).
- P e M, quintal: carrinho com o brasão atravessado na porta (`y_foP_in_1`, `y_foM_in_1`). Lê de propósito. Pelo vão vê-se o quintal e a vila, sem vazio. O azul-marinho liso do r34 no P/M **saiu**.

**Novos:** a laje do trigal; o chão azul liso além da cerca.

**Dá para passear? Sim.** Arte: trigal sem borda de laje, nuvem do zênite. Programador: nada que impeça.

---

## Moinho — 82/100

**Pedidos do dono (D088)**

| Pedido | r38 | Captura |
|---|---|---|
| Lama com textura e borbulhas | **Resolvido** | `y_moG_mar_5`: lama rachada com poças claras. Borbulha animada não dá para ver parado |
| Árvores distantes | **Resolvido** | `y_moG_ponte_0`, `y_moG_rua_3` |
| Parede clara demais | **Parcial** | `y_moP_in_0`, `y_moP_fundo_0`: a madeira de dentro continua laranja-clara no sol; por fora escureceu (`y_moG_rua_0`) |
| Menos manchas brancas em sacos e fenos | **Não conferido** | Os sacos das travas são claros com faixa azul e leem bem |
| Escada para a parte elevada, mais escura | **Não testado** | Vi a escada (`y_moG_in_4`); não subi |
| Cais e ponte; cerca no lugar do placeholder | **Resolvido** | `y_moG_ponte_0`, `y_moG_ponte_2`: ponte com cerca de madeira, juncos na margem |
| Esteios por fora | **Resolvido** | `y_moG_rua_0`, `y_moG_ter_2`: enxaimel escuro com mãos-francesas |
| Encontro da água com a plantação | **Parcial** | `y_moG_ponte_0`: a margem é um verde liso entre a água e o trigal |

**Travas**
- P, celeiro: sacos empilhados e um banco na porta (`y_moP_in_0`). Lê bem.
- P e M, fundos: sacos no vão largo (`y_moP_fundo_0`, `y_moM_fundo_0`). O vão é grande e os sacos chegam à cintura: **lê como barreira baixa; quem joga vai tentar pular**. Atrás há terreiro e campo, sem vazio.
- P e M, rua: carrinho na porta sul (`y_moP_in_1`). Lê de propósito.

**Do inventário:** o mezanino e a tremonha em caixas (O2) continuam (`y_moG_fundo_1`, `y_moG_fundo_4`, vistos reduzidos). O azul-marinho do P/M saiu.

**Dá para passear? Sim.** Arte: mezanino e tremonha; margem. Programador: altura ou leitura da trava dos fundos.

---

## Torre — 85/100

**Pedidos do dono (D085–D087)**

| Pedido | r38 | Captura |
|---|---|---|
| Fornalha vira fogão de alquimista | **Resolvido** | `y_toP_lab_2` (folha `_y_to.png`): cúpula laranja com alambique |
| Topo com teto pontudo | **Resolvido** | `y_toG_ter_0`: cone escuro por dentro, visto do terraço |
| Telescópio obstáculo, apontando para a lua | **Parcial** | `y_toG_ter2_0`, `y_toG_ter2_1`: peça detalhada, inclinada para o céu. Não conferi se mira a lua nem a colisão |
| Arbustos, chão do pátio | **Resolvido** | `y_toG_pat2_0`, `y_toG_pat_5` |
| Ponteiro do relógio de flores | **Parcial** | `y_toG_pat_5`: mostrador raiado com disco dourado no centro; **não distingo um ponteiro**. Lê como sol ou mandala, não como relógio |
| Flores | **Resolvido** | `y_toG_pat2_0`: flores claras e rosa com caule, bem desenhadas |
| Escadas (colisão, barreiras, mistura com a parede) | **Não testado** | `y_toP_lab_0`: os degraus de pedra ainda se confundem com a parede |
| Disco mágico que desce | **Não visto** | Não o achei nas capturas do terraço |

**Travas**
- P e M, pátio: carrinho com brasão na porta (`y_toP_bib_0`). Lê de propósito; atrás vê-se o pátio com sebe e vela.
- P e M, terraço: grade fina no alto da escada (`y_toP_lab_0`, `y_toP_lab_1`). **Mal se vê no escuro, e ao lado há um quadradinho magenta** (o selo?) que lê como cor de teste.

**Do inventário:** o painel escuro liso da galeria continua (`y_toG_gal_1`).

**Dá para passear? Sim.** Arte: ponteiro do relógio; selo da grade. Programador: grade mais legível; painel da galeria.

---

## Mansão — 85/100

**Pedidos do dono (D082–D084)**

| Pedido | r38 | Captura |
|---|---|---|
| Lareira e espelho com mais luxo | **Resolvido** | `y_maP_sal_0`, `y_maP_sal_1`: moldura dourada trabalhada, consolo com colunas |
| Lustre com mais luxo | **Parcial** | `y_maP_sal_2`: de baixo é um disco laranja hachurado com velas na borda; lê como tampa |
| Móveis mais sofisticados; mesa de sinuca | **Resolvido** | `y_maP_sal_3`: feltro, caçapas, triângulo e taco |
| Cozinha legível à primeira vista | **Resolvido** | `y_maP_coz_1`: coifa de cobre, panelas, prateleira de temperos, garrafa |
| Janelas e fachada | **Resolvido** | `y_maP_fora_0`. A janela acesa ainda é a peça mais clara da cena |
| Muro fechado | **Visual: sim** | `y_maP_fora_1`, `y_maP_fora2_0`: muro, grade e cidade acesa além. Colisão não testada |
| Limusine | **Parcial** | `y_maP_fora_1`: vulto preto com um filete dourado, cortado pelo quadro; não leio "limusine" |
| Estrelas piscando; z-fighting; porta principal | **Não testado** | — |
| Sala nova no 2º andar (D083) | **Resolvido** | `y_maM_bil_0`, `y_maM_bil_1`: Sala de Bilhar com mesa, luminária, quadro e janelas |

**Travas**
- M, Sala de Bilhar: cavalete listrado com placa (`y_maM_gal_0`, `y_maM_bil_3`). É a melhor trava do jogo; atrás a sala está inteira.
- P, andar de cima: há um cavalete junto ao pé da escada, mas de frente para a lareira (`y_maP_sal_0`, `y_maP_sal_1`). **Parece interditar a lareira, não a escada.** A lareira é o único fogo; conferir a posição.

**Do inventário:** o painel bege da cozinha (M3) — em `y_maP_coz_1` ainda há um pano bege liso grande à esquerda. Não sei se é o azulejo ou parede nova. A conferir.

**Dá para passear? Sim.** Programador: cavalete do P; painel bege. Arte: lustre visto de baixo; limusine.

---

## Porto — 87/100

**Pedidos do dono (D075–D078)**

| Pedido | r38 | Captura |
|---|---|---|
| Caibros e madeira escura | **Resolvido** | `y_poM_a_0`: telhado escuro com caibros, tesouras e mãos-francesas |
| Umidade na parede | **Resolvido** | `y_poM_a_2` |
| Janela no estilo do jogo | **Resolvido** | `y_poM_a_2`: moldura de pedra, caixilho de madeira |
| Barco e encontro com a areia | **Resolvido** | `y_poM_b_0` (cheia), `y_poM_bb_0` (baixa): casco com quilha, espuma na cheia, sombra molhada na baixa |
| Borda mar/areia; vala | **Resolvido** | `y_poM_bo_1`: pedras e areia irregular; não vejo mais a faixa reta |
| Cidade menos cartoon | **Resolvido aos meus olhos** | `y_poM_c_0`: três planos com névoa |
| Item preto no cais (print 05) | **Resolvido** | `y_poM_ser_0`: a ferramenta aparece como peça clara com o marcador |
| Gaivotas | **Resolvido** | `y_poM_b_0` |
| Golfinho, z-fighting, porta consertada | **Não testado** | — |

**Travas (P)**
- Armazém → cais: placa branca e boia vermelha no vão (`y_poP_arm_0`). Lê. Atrás, o cais está montado (`y_poP_cais_0`, `y_poP_cais_1`).
- Rua depois do armazém: **não achei o cordão** em `y_poP_rua_0`; a rua parece livre até o fundo. A conferir.

**Dá para passear? Sim.** Programador: cordão da rua no P.

---

## Veredito

**Dá para o dono passear no r38: sim, nos cinco.** Nenhum placeholder de primeira volta e nenhum vazio nas capturas; atrás de toda trava há sala montada. A ressalva é o que quadro parado não mostra: z-fighting, colisão das travas e dos muros, e item arremessado.

**O que pode fazê-lo tropeçar**

Programador:
1. Mansão P: cavalete que parece interditar a lareira.
2. Porto P: cordão da rua não encontrado.
3. Moinho P/M: trava dos fundos baixa num vão largo.
4. Torre: grade do terraço quase invisível.
5. Mansão: painel bege da cozinha a conferir.
6. Carimbo do build (`r38-ui1`).

Arte:
1. Forja: trigal em laje com borda reta; nuvem do zênite.
2. Torre: ponteiro do relógio de flores; selo magenta da grade.
3. Moinho: mezanino e tremonha.
4. Mansão: lustre visto de baixo; limusine.
