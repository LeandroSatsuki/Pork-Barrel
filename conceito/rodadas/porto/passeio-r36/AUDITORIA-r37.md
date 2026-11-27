# Porto — auditoria do r37 contra o passeio do dono (D075–D078, D089)

Crítico de arte isolado, 26/11/2026. Não editei o jogo.

- **Alvo:** `game/build/web-r37/index.pck` de 18:54 (`BUILD r37` no log), nativo com `--main-pack`.
- **Capturas minhas:** prefixo `x_*` em `evidencias/auditoria-placeholder/`; folhas `_u_1.png`, `_u_2.png`, `_u_3.png`. Os prints do dono juntos: `_u_dono.png`.
- Contratos: M dragão (seed 2), P slime (seed 1), vitrine de danos nos dois estados, cheia e baixa.
- **O que NÃO fiz, e pesa no veredito:**
  - **Não arremessei nem larguei nenhum item.** A parte "depois da física" do D089 ficou sem teste meu.
  - Não usei o modo passeio; rodei contrato normal nos pontos dos prints.
  - Não abri nem fechei a porta consertada (D076): só vi os dois estados parados.
  - Z-fighting só aparece em movimento; em quadro parado de 640×360 não vi, o que não prova que saiu.
  - Não vi o golfinho em ~40 s de mar somados.
  - P: só uma sala capturada; a procura de item no chão foi pela lista de posições, não andando.

## 1. Itens do dono

| Print | Item | r37 | Captura | Observação |
|---|---|---|---|---|
| 01 | Quadro de ferramentas dentro da parede | **Resolvido** | `x_01_0`, `x_01_1` (mesma posição e direção do print) | Encostado na face, inteiro |
| 02 | Caibros com conexão incompleta, madeira mais escura | **Parcial — arte** | `x_02_0..3` | O telhado já está escuro; as conexões dos caibros não consegui julgar nesta resolução |
| — | Parede suja de umidade subindo | **Parece resolvido** | `x_07_0`, `x_02_2`, `x_10f_0` | Há mancha de umidade subindo do rodapé em todas as paredes. O coordenador disse que a arte não entrou; se isto é provisório, lê bem |
| 03 | Borda mar/areia "Minecraft" | **Parcial** | `x_03b_0..3`, `x_03c_0..3`, `x_03_0..3` | A beira da areia agora é curva e irregular. **A vala do bote continua uma faixa reta de lados paralelos** (`x_03b_1`) |
| — | Chama do caldeirão menor | **Resolvido** | `x_fogo_0_s0..s5` | Pequena, dentro do braseiro. A coluna de "cruzes" da fumaça também saiu |
| 04 | Marcador atravessando o chão | **Não confirmo** | `x_04_0`, `x_04_1`, `x_04b_0` | A régua assenta nos suportes vermelhos e não vi nada furando o piso; mas não sei ao certo qual "marcador" ele apontou |
| 05 | Item dentro do chão | **Aberto** | `x_03c_1`, `x_03d_1` (cheio em `_u_3.png`) | Ver §2 |
| 06 | Barco e o encontro com a areia | **Aberto — arte** | `x_06_0..2`, `x_06b_0`, `x_06b_1` | Ganhou um anel de espuma na cheia. Na baixa o casco continua pousado reto na areia |
| 07 | Janela no estilo do jogo | **Aberto — arte** | `x_07_0`, `x_07_1` | Igual ao print |
| 08 | Lanterna mais alta e com acabamento | **Parcial** | `x_10e_2`, `x_10c_2` | Está a 2,0 m (confere na lista: y 2,0). Acabamento é arte |
| 09 | Cidade menos cartoon | **Parcial — arte** | `x_09_0..3` | Já está diferente do print: várias fileiras, mais desbotada, com névoa. Menos cartoon; se basta é julgamento dele |
| 10 | Porta com z-fighting na moldura; portais | **Não confirmo** | `x_10e_0`, `x_10c_0` | Parada, sem cintilação visível. Precisa ser vista andando |
| — | Sem pregos nos objetos de consertar | **Resolvido** | `x_10f_0..4`, `x_10e_0` | Nenhum prego nos 8 danos |
| D076 | Porta consertada abre e fecha | **Não testado** | `x_10c_0` | Consertada fica aprumada na moldura |
| D078 | Gaivotas e golfinho | **Parcial** | `x_mar_0_s0..s5`, `x_mar2_0..3` | Gaivotas: sim. Golfinho: não vi |

**Depende só da arte que não chegou:** caibros, barco, janela, acabamento da lanterna, cidade.

## 2. Itens no chão (D089)

- **A ferramenta de guardar no cais lê como buraco preto no piso.** O serrote em (9,76; −1,96) aparece como uma silhueta preta chapada sobre a tábua clara, igual ao print 05 do dono (`x_03c_1`, `x_03d_1`). Pela lista ele nasce a y 0,3 e pousa; não está enterrado. O que se vê é a casca escura permanente da ferramenta (a "borda escura sempre" do contorno) engolindo a peça de 2,4 cm de altura. **Para quem joga, é um item bugado no chão.** Programador: afinar ou tirar a casca escura em peça rasa, ou clarear no sol.
- Pela lista de posições dos dois contratos, nenhuma prova nasce em vão de porta nem dentro de obstáculo. Vi em captura: cacos, escamas, caixote, espinha, estopa, rede — todos sobre o piso.
- **Sem arremesso e sem andar o P inteiro, não posso dizer que o D089 está cumprido.** O teste automático do programador é quem cobre isso; eu não o rodei.

## 3. Regressões e novidades do r37

- **Língua de água do shader:** lê como água rasa entrando na areia, não como efeito estranho (`x_03b_0`, `x_03b_3`). As poças azul-claras na areia da baixa são um pouco saturadas, mas passam.
- **Gaivotas provisórias:** pontinhos brancos em V, longe; leem como aves e não atrapalham.
- **Golfinho:** não apareceu nas minhas janelas; sem opinião.
- Nada do que estava fechado no r32b reabriu nos ângulos repetidos.

## 4. Nota e veredito

Silhueta 8,5 · harmonia 8,5 · texel 8 · acabamento 8 · material 8,5 · função 8 · referência 8 → **83/100** (era 81; corte 85).

**Publicar o r37 para o dono? Sim, sem esperar a arte — com uma correção antes e um aviso.**
- **Antes:** a ferramenta preta no cais. É exatamente o que ele fotografou no print 05; se ele vir de novo, lê como "não corrigiram".
- **Aviso no cartão do build:** janela, barco, caibros, cidade e acabamento da lanterna ainda esperam a arte. Sem isso ele vai apontar os mesmos cinco de novo.
- **Pedir a ele que olhe:** z-fighting da porta e dos portais andando, a porta abrindo e fechando, e a vala reta.
