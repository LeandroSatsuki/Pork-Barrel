# Reauditoria do Porto — r32

Crítico de arte isolado, 26/11/2026. Não construí nem editei nada do jogo. Compara com `INVENTARIO-PLACEHOLDER.md` (r31b, 52/100).

## Como foi feito

- **Alvo:** `game/build/web/index.pck` de 05:51, nativo com `--main-pack`; o log imprime `BUILD r32`.
- **Capturas minhas** (não usei as do programador para julgar): `evidencias/auditoria-placeholder/`, lote `lote_r32.ps1`.
  - `q_*`: os mesmos ângulos do r31b. `n_*`: ângulos novos (em cima de caixote, borda da água de perto nas duas marés, atrás do porto olhando para baixo, fornalha de perto, coca). `d_*`: cada dano e cada prova de queimar de perto.
  - Folhas: `_r_A`, `_r_B`, `_r_CD`, `_r_EFG`, `_r_HJ`, `_r_IKL`, `_r_n1`, `_r_n2`, `_r_d`, `_r_zoom` (.png).
- **Contratos:** M dragão (seed 2), M slime (1), M roubo (5), P slime (1); maré cheia e baixa (`--lab-mare-t0=24`).
- **Limites:**
  - Julguei por quadros parados: **não vi a chama nem a espuma se mexendo**. Comparei só cheia × baixa.
  - "Consertado" só vi na portinhola (`--lab-nos=primo` conserta o 1º dano). Lampião, estrado, banca, arca, cofre e barril consertados: não capturados.
  - O dano `p_dano_tabua` e o `p_dano_barril` não nasceram nos 4 contratos.
  - As folhas `_r_d`, `_r_n2` são reduzidas (480 px); o que dependia de detalhe conferi em tamanho cheio em `_r_zoom`.

---

## 1. Linhas de gravidade 1 e 2 do inventário

| nº | Item do r31b | r32 | Captura | O que sobra |
|---|---|---|---|---|
| P01 | Fachada sul cortada | **Fechada** | `q_H_0`, `q_O_3`, `q_H2_4` | Parede inteira, com rodapé, beiral e telhado; portão de duas folhas aberto |
| P02 | Fachada sem janela | **Fechada** | `q_H_0`, `q_J_2` | — |
| P03 | Fundo da janela | **Fechada** | `q_L_0`, `q_L_3`, `q_A_4` | Vidro com mar/céu pintado. Lê como janela |
| P04 | Paredes por fora lisas | **Parcial** | `q_E_0`, `q_D_5`, `q_PB_2` | Sul, oeste e norte vestidas. **Leste continua um pano liso** com rodapé: creme no M (`q_E_0`), cinza-pardo grande no P (`q_PB_2`, `q_PB_3`). Caiu para grav. 2 |
| P05 | Trecho nu da parede leste por dentro (M) | **Fechada** | `q_A_1`, `q_B_3` | Creme com rodapé, igual às outras |
| P06 | Forro chapado | **Fechada** | `q_A_3`, `q_B_5` | Vê-se o telhado de tábua e as tesouras |
| P07 | Tesouras em caixa | **Fechada** | `q_A_1`, `q_B_4` | — |
| P08 | Pilares em caixa | **Fechada** | `q_A_2`, `q_B_2`, `q_B_4` | Pilar de madeira com base de pedra e mãos-francesas |
| P09 | Verga da carreira | **Fechada** | `q_B_3`, `q_D_5` | — |
| P10 | Verga do vão do cais | **Fechada** | `q_E_5` | — |
| P11 | Forro e caixas passando do telhado | **Fechada** | `q_H2_1`, `q_E_5` | — |
| P12 | Barril do roubo em caixa | **Fechada** | `q_B_1`, `q_B_2` | Barril da arte |
| P13 | Cerca do barco | **Fechada** | `q_D_2`, `q_D_3`, `q_B_0` | Estacas com cabo acompanhando a rampa |
| P14 | Postes duplicados na varanda | **Fechada** | `q_C_1`, `n_borda_0` | — |
| P15 | Cerca do cais para a rua | **Fechada** | `q_F_3`, `q_G_1` | — |
| P16 | Cerca da rua | **Fechada** | `q_H_4`, `q_I_1`, `q_PB_0` | Com lampião de poste |
| P17 | Banca de peixe em caixa | **Fechada** | `q_E_1`, `q_E_3`, `d_m2c_1` | Banca com peixes |
| P18 | Peças paradas | **Parcial** | `q_I_2`, `q_K_1` | `lampiao_poste` e `banca_peixe` entraram. A `coca_conves` entrou mal (ver N1). `prancha` e `trapiche`: não vi |
| P19 | Caixa translúcida no tripé | **Fechada** | `n_fogo_2`, `n_fogo_b_1`, `q_D_4` | Fumaça em baforadas de pixel. Na baixa as baforadas escuras leem como "cruzes" empilhadas (`n_fogo_b_1`): grav. 3 |
| P20 | Sem fogo embaixo | **Fechada, com ressalva** | `n_fogo_0`, `n_fogo_1`, `n_fogo_b_0` | Há chama laranja no braseiro, baixa na cheia e alta na baixa. Movimento não conferido. A chama ainda é o provisório gerado em código (falta a arte) |
| P21 | Bloquinho rosa (estopa) | **Fechada** | `d_s1b_1`, `d_m2b_0`, `d_p1a_2`, `d_p1a_3` | Agora são 4 provas com modelo: estopa, caixote, corda de breu, rede podre. **Nenhum magenta em nenhuma captura** |
| P22 | Espinha em caixa | **Fechada** | `d_m2c_0` | Modelo pequeno; some um pouco no piso claro |
| P23 | Danos trocados em caixa | **Parcial** | `d_m2a_0`, `d_s1a_0`, `d_s1b_0`, `d_r5a_0`, `d_r5b_0` | Nenhum é mais caixa. Mas são as **peças da Forja emprestadas** (porta chamuscada, prateleira, mesa, gaveta, cofre), não as 7 do Porto |
| P24 | Lampião torto | **Parcial** | `d_m2a_1` (cheio em `_r_zoom`), `d_m2primo_1` | Agora olha para fora da parede. Mas o estado estragado da arte **é um lampião pendurado torto** (ver §2) |
| P25 | Dano de parede sem giro | **Fechada** | `d_p1a_0` (estrado na parede leste), `d_s1a_0` (sul) | Encostado e de frente nas duas |
| P26 | Portinhola sobre a janela | **Fechada** nos 4 contratos | `d_m2a_0` | — |
| P28 | Faixa de água clara | **Fechada** | `q_C_0`, `q_B_0`, `q_K_0`, `n_borda_cais_3` | Um azul só até a borda |
| P29 | Borda quadrada | **Parcial** | `n_borda_cais_0`, `q_Db_2`, `q_Kb_1` | (a)(b)(c) fechados. **(d) a vala na baixa ainda é um retângulo azul na areia** (`q_Db_2`). **(e) o baixio ainda acaba em degrau reto a leste** (`q_Kb_1`). E o remédio trouxe a "fila de bolas" (N2) |
| V1–V3 | Vazio atrás e nas pontas da rua | **Fechada** | `q_H_3`, `q_H_4`, `n_tras_0..5`, `q_J_0`, `q_J_1`, `q_I_3`, `q_PB_0` | Praça calçada até o casario; faixa de areia e mar a oeste |
| V4 | Vazio a leste do cais | **Fechada** | `q_G_0`, `q_G_2`, `q_K_1` | Mar e uma praia cinza. A praia é um plano liso com borda reta: grav. 3 |
| V5, V6 | Fim do raso a oeste; leste do P | **Fechada** | `q_C_2`, `q_PC_0`, `q_PC_3` | — |

**Placar:** 25 fechadas, 5 parciais (P04, P18, P23, P24, P29), 0 abertas.

---

## 2. Itens do dono (D068–D073): resolvido aos olhos de quem joga?

| Item | Veredito | Por quê |
|---|---|---|
| D069 · água numa cor só até a borda | **Sim** | Um azul do horizonte ao cais, nas duas marés (`q_C_0`, `q_Cb_0`) |
| D070 · borda sem cara de Minecraft | **Não ainda** | Não é mais quadrada, mas trocou um defeito por outro: uma fileira cerrada de pedras brancas facetadas, quase do mesmo tamanho, estourando no sol. O aviso do programador confere: lê como "fila de bolas" (`n_borda_cais_0`, `n_borda_cais_1`, `n_borda_b_0`). A espuma em arcos dentados lembra engrenagem (`q_C_1`, `q_C_3`). Na baixa, a vala continua retângulo |
| D071 · mundo contínuo, sem abismo | **Sim** | Não achei vazio de nenhum ponto, nem olhando para baixo por cima da cerca (`n_tras_0`, `n_tras_5`, `q_H_4`). Ilha ao fundo e navios: vejo navios e um vulto de ilha no horizonte (`q_C_0`); a "polida" nos navios é julgamento dele |
| D072 · prova não nasce sob decoração | **Não testei** de propósito; nos 4 contratos não vi prova escondida. Efeito colateral possível: a grade da varanda não nasceu no dragão nem no slime do M (só no roubo, `d_r5a_2`). Conferir com o programador |
| D073 · bloquinhos rosa | **Sim** | Zero magenta |
| D073 · fogo de verdade na fornalha | **Sim, com ressalva** | Chama visível e maior na baixa; animação não vista por mim; arte provisória |
| D073 · shader no quadrado do tripé | **Sim** | Saiu a caixa; entraram baforadas |
| D073 · placas de consertar tortas | **Provável sim** | Encostadas e de frente. A portinhola e o estrado nascem inclinados porque estão quebrados e endireitam ao consertar (`d_m2primo_0`). Se a queixa dele era essa inclinação, continua |
| D073 · lanternas tortas | **Em dúvida — é do dono** | O bug de rotação saiu. Sobra a arte: o lampião estragado é desenhado caído de lado. Quem não sabe lê "torto" de novo. Não vi o consertado |
| D073 · placa sem modelo | **Sim** | Todo dano tem modelo (emprestado da Forja) |
| D073 · parede da porta do carrinho | **Sim** | Inteira e simétrica |
| D073 · cerca do barco | **Sim** | — |
| D073 · fundo da janela, pilares, teto | **Sim** | — |
| D068 · "nenhum placeholder" | **Quase** | Sobram os da §3 |

---

## 3. Placeholders novos e regressões do r32

| nº | O que é | Onde · captura | Tipo | Grav. | Quem resolve |
|---|---|---|---|---|---|
| N1 | **Coca sem casco:** um bloco retangular de tábua escura com tampo teal boiando a leste do cais. Lê como caixote ou balsa flutuando, não como navio | ~x 20..26, z −6 · `q_K_1` (cheio em `_r_zoom`), `q_G_0`, `q_G_2`, `q_F_1`, `q_Kb_1` | sem modelo / cortado | 1 | ARTE: falta casco, proa e mastro. Até lá PROG tira a peça |
| N2 | **Pedras de borda em "fila de bolas":** brancas, facetadas, tamanho quase igual, coladas, estouradas no sol | toda a borda do cais, varanda e canal · `n_borda_cais_0`, `n_borda_cais_1`, `q_C_0`, `n_borda_b_0` | harmonia | 1 | ARTE: pedra mais escura e molhada, 3 tamanhos, falhas na fila. PROG: espaçar, girar e afundar parte delas |
| N3 | **Pontilhado amarelo no chão da carreira**, ao pé da caldeira. Não sei o que é (clarão do fogo? a mancha de maresia recolorida?). Lê como defeito | (0,6; −0,4; −5,4) · `n_fogo_1` (cheio em `_r_zoom`), `q_D_0`, `q_D_1`, `q_Db_1` | shader solto | 1 | PROG: identificar. No r31b havia ali uma mancha verde-escura |
| N4 | Espuma em arco dentado, como meia engrenagem branca | bordas na cheia · `q_C_1`, `q_C_3`, `n_borda_2` | harmonia | 2 | ARTE (quadros da espuma) |
| N5 | **Cartões de casario e praça:** leem como mundo de longe, e isso basta para tirar o abismo. De perto da cerca viram cenário de teatro: uma fila só de casas, todas da mesma altura, atrás de ~30 m de praça vazia com moiré no ladrilho | sul da rua · `q_H_3` (cheio em `_r_zoom`), `n_tras_1`, `n_tras_2`, `q_F_3` | harmonia | 2 | ARTE: segunda fila mais alta/mais longe, 2–3 objetos na praça (poste, carroça parada, barris). PROG: encurtar a praça |
| N6 | Morro e ilha: leem como horizonte pintado. Aceitável | `q_H_3`, `q_C_0`, `n_caixote_3` | — | 3 | — |
| N7 | Disco escuro octogonal no oitão, por dentro e por fora (óculo?) sem moldura | alto das paredes leste/oeste · `q_A_0`, `q_B_5`, `n_caixote_1` | sem função legível | 3 | ARTE: moldura ou vidro |
| N8 | De cima de um caixote sob o toldo, a câmera entra na lona: uma chapa creme atravessa a tela | (7; 0,6; −0,6) · `n_caixote_2`, `n_caixote_5` | cortado | 3 | PROG (colisão do toldo ou altura) |
| N9 | Praia a leste: plano cinza liso, borda reta contra o mar | x > 27 · `q_G_0`, `q_K_1` | caixa | 3 | ARTE |

Não achei regressão no que já estava bom (chão, movimento da água, navios, bote, régua, boia, guindaste).

---

## 4. Nota e veredito

| Critério | Peso | r31b | r32 | Observação |
|---|---|---|---|---|
| Silhueta e leitura | 20 | 7 | 8 | Armazém, cais e rua leem de qualquer ângulo. A coca não |
| Harmonia com o mundo | 20 | 5 | 7 | Pedras brancas estouram; casario um tom pastel acima do cais |
| Resolução e texel | 15 | 5 | 7 | Praça com moiré; parede leste sem textura |
| Detalhe e acabamento | 15 | 3 | 6,5 | Pontilhado amarelo, vala reta, degrau do baixio |
| Época e material | 10 | 5 | 7 | Danos com peça da Forja (queimada) num porto |
| Função no jogo | 10 | 6 | 7,5 | Provas todas legíveis; lampião estragado ambíguo |
| Fidelidade à referência | 10 | 5 | 7 | — |
| **Total** | | **52** | **72** | Corte em 85: **reprovado, mas é outro jogo** |

**O dono consegue avaliar o Porto sem tropeçar em placeholder? Quase.** Do que ele listou, tudo saiu, com duas dúvidas que são dele (lampião estragado; borda). Ele vai tropeçar em três coisas novas na primeira volta: a coca-caixote (N1), a fila de bolas (N2) e o pontilhado amarelo junto da fornalha (N3), justamente onde ele vai olhar o fogo.

### O que falta, em ordem

**Programador (dá para fechar antes de o dono jogar):**
1. N3: achar e tirar o pontilhado amarelo da carreira.
2. N1: tirar a coca até a arte mandar o navio inteiro.
3. N2: espaçar, girar, variar a escala e afundar parte das pedras; escurecer o material.
4. P29d/e: quebrar a borda da vala e o degrau leste do baixio com as mesmas pedras ou areia.
5. P04: vestir a parede leste por fora (M e P) com `parede_2x3`.
6. Conferir por que a grade da varanda não nasce no dragão e no slime do M.
7. N5: encurtar a praça; N8: toldo.

**Arte:**
1. Coca com casco (N1).
2. Pedra de borda em 3 tamanhos, molhada e mais escura; espuma sem dente (N2, N4).
3. Quadros da chama e da fumaça (P19, P20) no lugar do provisório.
4. As 7 peças de dano do Porto, quebrada e inteira (P23).
5. Lampião estragado que leia como quebrado e não como mal pendurado (P24) — depois de o dono dizer se incomoda.
6. Segunda fila de casario e 2–3 objetos na praça (N5); moldura do óculo (N7).

**Perguntas para o dono ao jogar:** o lampião caído lê como "estragado"? As pedras resolvem a borda ou trocaram de problema? O casario basta como mundo?
