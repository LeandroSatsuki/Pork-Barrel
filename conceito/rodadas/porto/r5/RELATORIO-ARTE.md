# Porto, lote r5 de arte (resposta à reauditoria do r32, 72/100)

26/11. Frente de arte do Porto. Tudo pela Forge, 0 créditos de Meshy (nada entrou no `custo.md`).
Estado de tudo aqui: **construído e visto em lineup com sol de verão 1,05; não montado no jogo, não jogado por uma pessoa.** Nada é "aceito": só o dono.

Não mexi em `game/scripts`, em `porto.json`, nos danos nem na chama (pedido do coordenador). O Keep do dono (chão, movimento da água, navios distantes) ficou intacto.

Arquivos do jogo em `game/assets/modelos/porto/` (72 GLB, conferidos byte a byte com o cache da Forge).
Medidas em `medidas.json`, nós em `nos.txt` / `nos.json` desta pasta.

## 1. Borda: pedras e espuma

**O que a reauditoria viu:** fila de bolas claras e espuma em dente de engrenagem.

**Pedras novas, para uso espaçado (não em fila):**

| GLB | Tamanho (L x A x P) | Tri | Leitura na maré |
|---|---|---|---|
| `pedra_borda_g.glb` | 1,90 x 1,02 x 1,14 m (0,85 acima do pivô) | 200 | topo fica 0,15 m acima da cheia |
| `pedra_borda_m.glb` | 1,26 x 0,76 x 0,85 m (0,60 acima) | 140 | some na cheia, aparece na baixa |
| `pedra_borda_p.glb` | 0,80 x 0,51 x 0,54 m (0,35 acima) | 120 | só na baixa |

- Cada uma são 2 ou 3 calhaus deitados, de planta elíptica, topo achatado, base enterrada 0,15 m.
- Cor: `pedra_molhada` (quase preta, L* baixo) com limo verde no topo e rachaduras. Deixaram de ser claras.
- **Onde vai:** pivô no centro, **y = -1,0 (patamar)**. Encostadas no pé do cais e no talude, com vão de 1,5 a 4 m entre grupos, giro em Y livre (0 a 360) e escala 0,85 a 1,15. Sugestão: 1 g a cada ~8 m, 2 m e 2 ou 3 p soltas entre elas; nunca duas iguais lado a lado com o mesmo giro.
- `borda_pedras_2m.glb` e `pedra_limo.glb` (lote r4) foram **só repintadas** no mesmo escuro molhado. A `borda_pedras_2m` continua mais em pé do que eu queria (ver lineup); recomendo trocar todas as ocorrências em fila pelas `pedra_borda_*` e guardar a `borda_pedras_2m` para 1 ou 2 cantos.

**Espuma:** `agua/espuma_borda_0..3.png` e `agua/espuma_anel_0..3.png` refeitas com os mesmos nomes e tamanhos.
- Borda: traço fino (2 a 4 px), comprimento irregular, com falhas e 1 ou 2 respingos soltos; sem dentes.
- Anel (em volta de pedra e estaca): dois arcos finos quebrados em vez de coroa.
- Uso: como no r4 (quad deitado na linha d'água, 4 quadros a ~5 fps). Sugiro alfa 0,6 a 0,7 para ficar discreta.

Evidência: `lineup_verao_l5_pedras.png` (da esquerda: g, m, p novas; `borda_pedras_2m` e `pedra_limo` repintadas), `_folha_fx_x4.png`.

## 2. Coca

**Coube.** `coca_conves.glb` deixou de ser a caixa e virou barco inteiro, com o **mesmo nome de arquivo e o mesmo pivô** (meio da popa, y 0 = nível do cais, proa em -Z).

- Casco em 3 fiadas que abrem para cima (do patamar -1,0 ao convés 1,2), parte de baixo em breu com craca, popa chata e proa em bico com roda de proa.
- Convés da meia-nau a 1,2 m (igual ao anterior), castelo de proa a 1,6 m com rampa a boreste.
- Amurada de 1,0 m com faixa turquesa, 2 portalós de 1 m a bombordo (z -1..-2 e z -4,5..-5,5).
- Mastro de 9 m (topo em y 10,2) com cesto da gávea, verga de 5,4 m com vela ferrada, 4 ovéns e estai.
- Caixa: 5,4 x 11,2 x 11,0 m (casco 4,5 m de boca; 5,4 é a verga). 640 triângulos.
- **Onde vai:** no lugar da atual, mundo (20,6; 0; -4,5), sem giro novo.
- **Nós:** só `devolucao` (1,2; 1,2; -3,0) sai no GLB, como já era no r4. Os portalós não saem como nó; as posições locais são (-2,12; 1,2; -1,5) e (-2,17; 1,2; -5,0).
- **Atenção do programador:** a colisão antiga era uma caixa. A amurada e o castelo agora têm volume; se a colisão for feita à mão, o convés andável é x -2,0..2,0, z -0,1..-6,0 a y 1,2. Mastro em (0; -3,4), raio 0,17. Não testei andar em cima dela.

Evidência: `lineup_verao_l5_coca.png`.

## 3. Lampião estragado

**O que a reauditoria viu:** a peça inteira girada, lendo como erro de montagem.

Refeito em `lampiao_poste.glb` e `lampiao_parede.glb` (mesmos nomes, mesmos nós `estado_estragado`, `estado_consertado`, `chama`, `prego_0`):
- O poste (ou a placa de parede) fica **reto nos dois estados**.
- Estragado: o braço caiu 35 graus, a mão-francesa partiu (sobra um toco com ferrugem), a lanterna pende na vertical da ponta do braço, vidro apagado e escuro com rachadura em X e um pano faltando.
- Consertado: braço na horizontal, mão-francesa inteira, vidro âmbar aceso.
- O nó `chama` fica na posição do consertado: (0,42; 1,96; 0) no poste, (0; 0,23; 0,22) no de parede. Acenda a luz só no estado consertado.

Evidência: `lineup_verao_l5_lampiao.png` (cada par: estragado à esquerda, consertado à direita). O de parede, por ser pequeno (0,5 m), lê menos de longe; a diferença principal ali é vidro escuro x âmbar.

## 4. Fundo de terra

- **Segunda fileira:** `fundo/fundo_casario_longe.png` agora tem 512 x 176 px (antes 512 x 128): a 8 px/m dá um card de **64 x 22 m**. Alturas variadas (casas de 2 a 5 andares, um prédio estreito mais alto no meio, telhado de duas águas alternando com platibanda), dessaturada e mais fria que a fileira da frente para recuar. **Onde vai:** recuado, z 40 a 44, base em y 0, atrás do `fundo_casario_perto` (que fica em z 30 a 34). Se o card atual tem tamanho fixo no código, ele precisa passar de 16 m para 22 m de altura, senão a imagem achata.
- **Praça sem moiré:** `rua_fundo.glb` refeita com blocos de 4 m (ladrilho de 8 m) e contraste baixo entre pedras. O moiré vinha de textura fina vista rasante; além da textura, peço ao programador **mipmaps ligados e filtro anisotrópico** nesse material (ou `texture_filter = nearest_with_mipmaps`). Não medi o moiré no jogo; só em lineup.
- **Objetos baratos para a praça (todos GLB que já existem, 0 peça nova):**

| Peça | Onde (mundo, sugestão) | Obs. |
|---|---|---|
| `pilha_caixotes.glb` | (6; 0; 14) e (-10; 0; 18) | giros diferentes |
| `barril_porto.glb` x3 | grupo em (12; 0; 12) | um deitado |
| `toldo_lona.glb` | (0; 0; 20), encostado no casario | mancha quente |
| `banca_peixe.glb` | (-4; 0; 13) | segunda banca, girada 90 |
| `lampiao_poste.glb` x2 | (-14; 0; 11) e (16; 0; 11) | estado consertado fixo |
| `carroca.glb` (de `guardar/`) | (9; 0; 22) | parada, sem interação |

As coordenadas são sugestão a partir de `niveis/porto.md`; quem conhece a rota do jogador é o programador.

Evidência: `_folha_fundo.png`.

## 5. Parede leste por fora

Peça nova `parede_2x3_maresia.glb` (2,0 x 3,0 x 0,28 m, 36 tri, mesmo pivô e encaixe da `parede_2x3`):
- Rodapé de pedra de 0,6 m, cal acima, capa escura no topo.
- Manchas de maresia: escorridos verticais saindo do topo e limo subindo do rodapé com ferrugem pontual.
- **Onde vai:** face de fora da parede leste do armazém, alternando com `parede_2x3` lisa na razão 1:1 ou 2:1 para não repetir a mancha. Para a abertura alta use `parede_janela_2x3.glb` (já existe) em 1 a cada 3 ou 4 módulos; a portinhola é a `dano_portinhola` do r4, que não toquei.
- Fraqueza: o limo ficou verde saturado demais em lineup; se gritar no jogo eu baixo o croma (é só textura).

Evidência: `lineup_verao_l5_parede_maresia_empena.png`.

## 6. Óculo

`empena.glb` repintada (geometria igual à do r4, 184 tri): o óculo ganhou **moldura de pedra** em anel, vidro azul-céu e cruzeta escura. Antes era um disco chapado na cal. Mesmo arquivo, mesma posição.

Evidência: mesma imagem do item 5 (a empena está deitada no lineup por causa do pivô; no jogo fica em pé).

## O que ficou fraco ou não foi feito

- Nada disto foi visto dentro do jogo. O julgamento com sol 1,05 foi no `lineup --lab-luz=verao`, não na cena do Porto.
- I1 a I10 não foram remedidos neste lote (as peças são pontuais); a pendência de quente abaixo de 25% em vista aberta e de I4/I5 continua como no r4.
- `borda_pedras_2m` continua em pé demais; a solução proposta é substituir pelo trio novo.
- Coca: colisão e portalós não testados; pode haver encaixe a ajustar com a prancha.
- Lampião de parede lê pouco de longe.
- Moiré da praça: corrigido na textura, mas depende de mipmap no material; sem medir no jogo.

## Para o programador (resumo de montagem)

1. Trocar a fila de pedras por `pedra_borda_g/m/p` espaçadas, y -1,0, giro livre.
2. Espuma: nada a mudar no código, só os PNG novos; baixar o alfa se ainda chamar atenção.
3. `coca_conves.glb`, `lampiao_poste.glb`, `lampiao_parede.glb`, `empena.glb`, `rua_fundo.glb`: mesmos nomes, basta reimportar. Rever a colisão da coca.
4. Card da segunda fileira: 64 x 22 m, z 40 a 44.
5. Parede leste por fora: `parede_2x3_maresia` alternada com `parede_2x3` e `parede_janela_2x3`.
6. Praça: 6 objetos da tabela do item 4, mipmap no chão.

## Reproduzir

Na Forge (`E:\Pixel Art\noct-asset-forge-3d-bb-v2\projects\frame-and-deny-jam`):
`PORTO_RODADA=r5 bash constroi_porto_r1.sh po_pedra_g po_pedra_m po_pedra_p po_parede_maresia po_coca po_empena po_lampiao_poste po_lampiao_parede`, depois `PORTO_RODADA=r5 bash lineups_porto_r1.sh lote5`. Sprites: `scripts/porto_fx.py`; fundo: `scripts/porto_fundo.py`.

## Adendo r5b (depois da reauditoria 81/100): fumaça e limo

- **Fumaça escura** (`fogo/fumaca_0..3.png`, mesmos nomes, mesmo 32 x 48): lia como coluna de cruzes porque cada quadro tinha 4 bolas empilhadas e o jogo já sobe e cresce cada sprite. Agora cada quadro é **uma baforada irregular** que ocupa quase o quadro todo, feita de 4 a 5 gomos desiguais, miolo com alfa 150 e borda rala com alfa 80 (pontilhada na última linha), sem furo. Nada muda no `chama.gd`. Evidência: `_fumaca_x6.png`. Não vista no jogo.
- **Limo da `parede_2x3_maresia.glb`:** croma baixado. O verde vivo virou `limo_seco` (cinza-esverdeado, entrada nova no meu bloco do `estilo_fd.py`), dois tons mais escuro e com menos área. Evidência: `lineup_verao_l5b_parede_maresia.png` (ao lado da `parede_2x3` lisa).
