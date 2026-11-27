# Porto, lote r6 de arte (passeio do dono no r36: D075 a D078)

26/11. Forge e scripts diretos, 0 créditos de Meshy (nada novo no `custo.md`).
Estado: **construído e visto em lineup com o sol de verão do jogo (1,05) e numa cena de teste do armazém por dentro; não montado no jogo, não jogado por uma pessoa.** Nada é "aceito": só o dono.
Não toquei em `game/scripts` nem em `porto.json`.

Prints do dono: `conceito/rodadas/porto/passeio-r36/dono_01..10.png`. Tudo em `game/assets/modelos/porto/`.

## Resumo: o que entra sozinho e o que pede uma linha do programador

| Item | Entra sozinho (mesmo arquivo e contrato) | Pede montagem |
|---|---|---|
| 1 Caibros e telhado | `telhado_agua`, `tesoura`, `viga_6m`, `pilar` | nada (ver nota do pilar) |
| 2 Umidade na parede | `parede_2x3`, `parede_janela_2x3`, `parede_portao_2x3`, `parede_carroca_4x3`, `parede_1x3`, `parede_2x3_maresia` | nada |
| 3 Janela | `parede_janela_2x3` | nada |
| 4 Cidade | `fundo/fundo_casario_perto.png`, `fundo/fundo_casario_longe.png` | nada (mesmos tamanhos) |
| 5 Barco | `coca_conves` (pintura do casco) | **`coca_berco.glb`** (nova) |
| 6 Borda mar/areia | | **`borda_areia_4m`, `borda_areia_2m`, `borda_areia_lingua`** (novas) |
| 7 Lanterna | `lampiao_parede`, `lampiao_poste` | só a altura (o programador sobe para ~2,2 m) |
| 8 Gaivota e golfinho | | **`vida/gaivota_0..3.png`, `vida/golfinho_0..7.png`** (novos) |

## 1. Caibros e telhado por dentro (dono_02)

**O que o dono viu:** pontas que não encostam e tesoura que não fecha. **Confirmado, e havia um erro de geometria meu:** a linha da tesoura e a viga mestra ficavam *acima* do topo da parede e atravessavam o ripado junto das paredes; as mãos-francesas do pilar acabavam 16 cm antes da viga; os caibros paravam 6 cm antes da cumeeira.

O que mudou (mesmos pivôs: o jogo não muda nada):
- **`tesoura.glb`:** a linha desceu para debaixo do topo da parede (y 2,78 a 2,98 no mundo) e entra nas duas paredes; as pernas correm coladas no ripado e encaixam na linha, com calço; o pendural sobe até a viga de cumeeira; as escoras entram nas pernas.
- **`viga_6m.glb`:** virou a linha de uma tesoura igual às outras (pendural, pernas, escoras), de y 2,64 a 3,00. Antes era uma viga solta de 3,00 a 3,36 que furava o telhado.
- **`pilar.glb`:** acaba em 2,64 m (debaixo da viga) e as mãos-francesas **entram** 4 cm na face de baixo dela. A colisão do jogo continua uma caixa de 3,0 m; sobram 36 cm de colisão invisível acima do capitel, sem efeito.
- **`telhado_agua.glb`:** caibros até o eixo (encostam nos da outra água), meia viga de cumeeira sob o ripado (a outra metade vem do módulo girado) e uma terça a meio vão.
- **Madeira escura** (D075, "escureça a madeira pra madeira escura"): material novo `madeira_breu` (castanho escuro quente) no ripado, caibros, tesouras, viga, pilar, vergas e frechal das paredes. O forro (ripado) fica um passo acima das peças, para a estrutura se ler contra ele.

Evidência: `montado_telhado_dentro.png` e `montado_telhado_tesoura.png` (cena de teste com as posições do `porto_sala.gd`: módulos em x -9..1, tesouras em -10, -6 e 2, viga em -2, pilares em z -0,3 e 2,0).

## 2. Parede suja de umidade subindo (dono_02, 08, 10)

Só pintura, nas 6 paredes de cal, **por dentro e por fora** (a mancha é calculada no volume, então as duas faces saem diferentes mas contínuas nas quinas):
- sobe do rodapé em línguas desiguais, de 0,6 a 1,5 m;
- cinza-bege de croma baixo (material novo `umidade`), mais escuro perto do chão, com manchas, uma franja mais escura no topo e pontos de reboco estourado;
- sem verde. O limo só existe na `parede_2x3_maresia`, já com o croma baixo do r5b.

Evidência: `lineup_parede_umidade.png`, `lineup_janela.png`.

## 3. Janela no estilo do jogo (dono_07)

`parede_janela_2x3.glb` (mesmo módulo e pivô; a abertura é a mesma):
- **umbral de pedra** saliente com fiadas, verga de pedra em trapézio com 2 juntas e **peitoril grosso** (12 cm, salta 10 cm);
- **caixilho grosso** de madeira escura em cruz (7 a 8 cm);
- **vidro em pixels grandes** (células de 11 cm), 2 tons por altura e um reflexo sutil em escada; saíram o risco branco diagonal e as barras finas de ferro.

Evidência: `lineup_janela.png`.

## 4. Cidade menos cartoon (dono_09)

Os dois cartões do casario foram redesenhados **no mesmo tamanho** (512 x 128 e 512 x 176): basta reimportar.
- reboco gasto em 7 tons pouco saturados (cal suja, ocre pálido, rosa velho, cinza), com desgaste em blocos, mais sujo no pé e remendos;
- sombra do beiral em 2 passos; telha de barro queimado em fiadas (sem laranja vivo);
- janela com moldura, vidro azul-escuro (não preto), montante, peitoril, escorrido embaixo; persiana aberta, fechada ou pano na janela;
- portas com umbral e arco, toldos listrados, varais com roupa entre casas vizinhas, chaminés;
- alturas variadas e uma **fila recuada** dentro do próprio cartão, mais fria e apagada, que aparece nos vãos e por cima dos telhados baixos.

Evidência: `_casario_r6_x3.png` (em cima a fila de longe, embaixo a de perto).
Limite: continua sendo cartão. De perto (a rua do fundo) ele não tem volume; se o dono chegar a menos de ~12 m, o próximo passo é low-poly em 2 ou 3 casas da frente.

## 5. Barco (dono_06)

- **Casco (`coca_conves.glb`, só pintura):** tábuas em fiadas de 19 cm com calafeto escuro e topos desencontrados a cada 1,9 m; obra viva em breu com cracas; faixa de limo na linha d'água da cheia e um fio de sal logo acima.
- **Tentei tirar o degrau do casco com 4 e 5 fiadas de geometria e não coube** no atlas de 1024 px a 32 px/m (as tampas internas de cada fiada gastam área). Ficaram as 3 fiadas. O casco continua lendo em degraus; isso é o limite desta peça na Forge e é candidato a Meshy (casco orgânico), se o dono quiser. Não gastei crédito.
- **Reflexo:** não há como pintar reflexo na peça; é do material da água (programador).
- **`coca_berco.glb` (nova), o encontro com o fundo:** 14 montes baixos de lama que seguem a planta do casco, 4 escoras de madeira com sapata. **Mesmo pivô da coca: ponha na mesma posição e giro** (mundo (20,6; 0; -4,5)). Os montes ficam no patamar (y -1,0): aparecem na maré baixa e somem na cheia.

Evidência: `montado_coca_berco.png`.

## 6. Borda mar/areia (dono_03)

Peças novas para cobrir a aresta reta do patamar (`baixio.glb`):

| GLB | Comprimento | Uso |
|---|---|---|
| `borda_areia_4m.glb` | 4,0 m | trechos longos |
| `borda_areia_2m.glb` | 2,0 m | completar |
| `borda_areia_lingua.glb` | 1,6 m, morre nas pontas | remates e trechos soltos |

- Corte: deita ~0,45 m em cima do patamar, lombo de 5 cm, e praia que desce 1,0 m até sumir na água; o alcance ondula de 0,8 a 1,8 m, então a linha d'água deixa de ser reta.
- Areia clara em cima (casa com o patamar), escurecendo molhada para baixo, marcas de maré, poças escuras e seixos.
- **Pivô no meio do comprimento, na aresta do patamar, no topo dele (y -1,0); +X aponta para a água; a peça corre ao longo de Z.** Gire em Y conforme o lado: por exemplo, na beira do canal em z -10,5 (o patamar ao sul da água) gire 90 graus para o +X da peça virar -Z.
- Onde: toda a beira do canal (z -10,5, x -10..12), as duas beiras da vala do bote (x ±0,6, z -7..-10,5) e a dobra a leste. Sobreponha 10 a 20 cm entre peças e alterne os tipos e o lado (espelhar em Z com giro de 180 não serve: vira para terra; use a língua para variar).

Evidência: `lineup_borda_areia.png`.

## 7. Lanterna (dono_08)

`lampiao_parede.glb` e `lampiao_poste.glb` (mesmos nós: `estado_estragado`, `estado_consertado`, `chama`, `prego_0`):
- a lanterna agora tem argola, chaminé, telhadinho em pirâmide com beiral, 4 quinas de ferro, 4 vidros, fundo e pingente (antes eram 5 blocos empilhados);
- a de parede cresceu de 0,50 para 0,75 m, com espelho de ferro, 2 rosetas e braço com voluta;
- estragada: braço cedido, mão-francesa partida, lanterna mais baixa, vidro escuro e rachado; o espelho/poste continua a prumo.
- `chama` (de parede): (0; 0,38; 0,32). A peça tem 0,75 m: com a base a 1,6 m do chão a lanterna fica a ~2,2 m.

Evidência: `lineup_lampiao_parede.png`, `lineup_lampiao_poste.png`.

## 8. Gaivotas e golfinho (D078)

Em `game/assets/modelos/porto/vida/`:
- **`gaivota_0..3.png`** (32 x 16) e `gaivota_folha.png` (128 x 16): silhueta azul-escura com 2 pixels claros de barriga, 4 quadros (asa em cima, meio, embaixo, meio). Cartão de ~1,6 x 0,8 m, a 40 a 120 m, 6 a 8 quadros por segundo; 3 a 5 gaivotas em círculos largos sobre o mar e o cais.
- **`golfinho_0..7.png`** (64 x 40) e `golfinho_folha.png` (512 x 40): salto em arco em 8 quadros com respingo na saída e na entrada; a linha d'água do quadro é a linha 34 (as 6 de baixo ficam vazias). Cartão de 4,0 x 2,5 m com a linha 34 no nível da água, a 60 a 150 m, ~10 quadros por segundo, uma vez a cada tanto, em x aleatório.

Evidência: `_folha_vida_x3.png`.

## O que ficou fraco

- **Nada visto no jogo.**
- **Telhado:** no lineup a estrutura escura se lê bem contra o forro um passo mais claro, mas ali o ambiente é forte; no jogo, com menos luz dentro do armazém, pode fechar demais. Se fechar, a correção é subir um passo o forro, não as vigas.
- **Casco da coca em degraus** (item 5).
- **Borda de areia:** julgada sobre um chão azul liso, não sobre o baixio com a água do jogo; a costura com a textura do patamar pode pedir ajuste de tom.
- **Golfinho:** lê de longe; de perto é um borrão de 24 px.
- I1 a I10 não remedidos neste lote.

## Reproduzir

Na raiz da Forge (`E:\Pixel Art\noct-asset-forge-3d-bb-v2`):
- `PORTO_RODADA=r6 bash projects/frame-and-deny-jam/constroi_porto_r1.sh po_telhado po_tesoura po_pilar po_viga po_parede_janela po_lampiao_poste po_lampiao_parede po_coca po_coca_berco po_borda_areia_a po_borda_areia_b po_borda_areia_c` e, com `--so-textura`, as paredes e vergas.
- Cidade: `scripts/porto_fundo.py` (`casario_r6`). Gaivota e golfinho: `scripts/porto_vida.py`.
- Cena do telhado: `scripts/porto_montagem_telhado.py` + `foto_montado_porto.sh`; lineups avulsos: `lineup_porto_avulso.sh`.
