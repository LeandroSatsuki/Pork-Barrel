# Moinho, arte do passeio do dono no r36 (D088; D080/D081 para o isolamento de porta)

26/11. Forge e scripts diretos, sem Meshy (nada novo no `custo.md`).
Estado: **construído e visto em lineup com luz de dia; não montado no jogo, não jogado por uma pessoa.** Nada é "aceito": só o dono.
Não toquei em `game/scripts` nem em JSON.

Print do dono: `dono_01.png` (a ponte). Peças em `game/assets/modelos/moinho/`. Os GLB que mudei estão guardados em `antes/` nesta pasta (com o nome `pasta_arquivo.glb`).

## Resumo: o que entra sozinho e o que pede uma linha do programador

| Item | Entra sozinho (mesmo arquivo e contrato) | Pede montagem |
|---|---|---|
| 1 Parede clara demais | 9 paredes do kit e do r2, mais as minhas cascas, arco, pano sobre a janela, empena e oitão do celeiro | nada |
| 2 Sacos e fenos | `celeiro/sacos_alta`, `celeiro/sacos_baixa`, `celeiro/feno`, `r2/sacos_pilha`, `props/saco_rasgado` | nada |
| 3 Escada mais escura | `r2/escada_moinho`, `r2/escada_fecho`, `celeiro/escada_mezanino` | nada |
| 4 Lama | | **`exterior/chao_lama.glb`, `exterior/chao_lama_seca.glb`, `exterior/lama_borbulha_0..3.png`** (novos) |
| 5 Árvores distantes | `fundo/arvoredo.png` | nada |
| 6 Cais e ponte | `exterior/ponte.glb` (com a cerca) | **`exterior/cerca_ponte_3m.glb`, `exterior/cais_2x2.glb`** (novas) |
| 7 Água x plantação | | **`exterior/margem_barranco_4m.glb`, `exterior/margem_barranco_2m.glb`** (novas) |
| 8 Pilares por fora | | **`r2/esteio_moinho.glb`** (nova) |
| 9 Isolamento de porta | | **`props/barreira_sacos.glb`** (nova) |

## 1. Parede clara demais

Não refiz modelo nem pintura: **retintei a textura embutida** dos GLB, em cor de paleta (ferramenta nova `scripts/glb_retinta.py`, receita em `retinta_moinho_r36.sh`).
- A tábua (`madeira_clara`) e a cal (`reboco_m`) **desceram 2 passos na própria rampa**. Com 1 passo quase não se via, porque a rampa do Moinho calmo é comprimida.
- A estrutura escura, a pedra e o frechal não mudaram: o contraste com o enxaimel (D062) aumentou um pouco, a parede não virou "caixa de madeira".
- Vale para: `r2/parede_alta`, `parede_alta_porta`, `parede_alta_cal`, `parede_alta_cal_faixas`; `kit/parede_2x3`, `_b`, `_c`, `parede_janela_2x3`, `parede_porta_2x3`; e as minhas `r2/casca_2x3`, `casca_alta`, `arco_canal`, `sobre_janela`, `empena_moinho`, `telhado_celeiro` (o oitão).

Atenção: se alguém reconstruir essas peças pela Forge, elas voltam claras; rode o `retinta_moinho_r36.sh` de novo (ele parte sempre do original em `antes/`).
Evidência: `lineup_retinta.png` (parede de tábua antes e depois; cal antes e depois; casca; escada antes e depois; sacos antes e depois; feno; pilha).

## 2. Sacos e fenos: menos mancha branca

Mesma ferramenta, receita `teto`: toda cor mais clara que um teto de luminância vira a cor mais parecida **que já existe na textura** abaixo do teto. Some o pixel claro isolado que cintila de longe, sem inventar cor.
- sacos do celeiro (alta e baixa): teto 150; feno: teto 155 e limpeza de ponto isolado; pilha de sacos creme: teto 185; saco rasgado: teto 200.
- Não mexi em `props/saco_farinha.glb` (a farinha branca em cima dele é a marca da peça); se ele também cintilar, é a mesma receita.

## 3. Escada do mezanino mais escura

`r2/escada_moinho.glb`, `r2/escada_fecho.glb` e `celeiro/escada_mezanino.glb`: madeira 2 passos abaixo e teto de luminância (105 a 120). "A escada não funciona" é colisão: do programador.

## 4. Lama atrás do moinho

- **`exterior/chao_lama.glb`**: ladrilho de 2 x 2 m **no mesmo contrato do `quintal/chao_terra.glb`** (x 0..2, z 0..2, topo em y 0), sem emenda: lama molhada em 3 tons na cor da terra do quintal, poças pequenas com o céu refletido e fio de luz na margem, 2 sulcos de roda, pegadas de bota.
- **`exterior/chao_lama_seca.glb`**: a transição (lama rachando), para a borda da mancha.
- **Onde vai:** no `chao` do terreiro e da margem, trocando `"terra": "quintal/chao_terra"` pelos ladrilhos de lama na faixa atrás da casa (z -9,6 a -12, sugestão) e a lama seca numa fiada em volta. É JSON: do programador.
- **`exterior/lama_borbulha_0..3.png`** (16 x 16, e `lama_borbulha_folha.png` 64 x 16): a bolha nasce, incha, ganha um ponto de brilho e estoura em anel com 3 respingos. Quad de 0,3 x 0,3 m em pé (billboard) ou deitado a 1 cm da lama, 4 quadros em ~0,6 s, em pontos aleatórios das poças, uma a cada 2 a 5 s.

Evidência: `_tex_chao_lama_2x2_x4.png` (4 ladrilhos juntos), `_borbulha_x8.png`.

## 5. Árvores distantes

`fundo/arvoredo.png` refeito no mesmo tamanho (512 x 96, cartão de 64 x 12 m): copas em **massas de folha** (3 a 5 massas desiguais por árvore, contorno recortado, luz por cima e à esquerda, barra de sombra por baixo), galhos à vista entre as massas, troncos tortos em 2 tons, choupos em coluna de massas, arbustos no pé. Saíram as bolas.
Não refiz as árvores 3D que já existiam da Forja (`fd_arvore_*`); se o print do dono era delas e não do cartão, preciso saber qual.
Evidência: `_arvoredo_x3.png`.

## 6. Cais e ponte, com cerca no lugar do placeholder

- **`exterior/ponte.glb`** refeita no **mesmo contrato** (3,2 x 1,48 m ao longo de X, pivô no centro, piso em y 0,06; a antiga está em `antes/exterior_ponte.glb`): 2 longarinas escuras, 10 tábuas de piso com fresta e pontas desiguais em madeira média de 2 tons (sem ponto branco), e **a cerca dos dois lados**: 4 postes escuros chanfrados com cabeça, 2 réguas claras e escoras. Os barrotes pretos do print eram caixas do jogo: com a cerca no GLB, o programador só precisa desligar essas caixas visíveis (a colisão fica).
- **`exterior/cerca_ponte_3m.glb`**: só a cerca, 3,0 x 1,0 m, pivô no meio da base, réguas do lado -Z. Para qualquer outro guarda-corpo placeholder.
- **`exterior/cais_2x2.glb`**: estrado de 2 x 2 m (4 esteios com sapata de pedra, 2 vigas, 7 tábuas, testeira), piso em y 0,06, esteios descendo 0,7 m. Pivô no centro, no chão. Para o "cais" junto do riacho, se houver uma caixa ali; não sei onde ele fica na planta, então não dei coordenada.

Evidência: `lineup_ponte.png`.

## 7. Encontro da água com a plantação

**`exterior/margem_barranco_4m.glb`** e **`_2m.glb`**: barranco baixo de terra que desce 0,45 m para a água, com o alcance ondulando (0,4 a 0,9 m), terra seca e relva em cima, molhada e escura embaixo, tufos de capim no lombo e juncos com espiga dentro d'água (os juncos sobem até 1,3 m). Verde baixo, para não gritar ao lado do trigal.
- **Pivô no meio do comprimento, na aresta da terra, no nível do chão (y 0); +X aponta para a água; a peça corre ao longo de Z.**
- Onde: nas duas margens do riacho, por cima da linha reta entre a `margem_riacho_4m` e o chão do trigal, sobrepondo 10 cm entre peças e alternando 4 m e 2 m. Gire em Y para o +X da peça olhar para a água.

Evidência: `lineup_barranco.png`.

## 8. Pilares de sustentação por fora

**`r2/esteio_moinho.glb`** (0,4 x 3,6 x 1,46 m): esteio de 22 cm encostado na parede sobre sapata de pedra, com escora inclinada que nasce 1,25 m para fora num calço de pedra e entra no esteio a 2,7 m, travessa de amarração e cinta de ferro. Madeira escura do enxaimel.
- **Pivô no pé do esteio, na face de fora da parede; +Z = para fora.**
- Onde (Casa da Roda, paredes de x -3,6 e x 3,6 por fora): oeste em (-3,6; 0; z) com giro -90, para z = -7, -3 e 1; leste em (3,6; 0; z) com giro 90, para z = -7 e -5 (de z -1 a 3 fica o celeiro). São 5. Caem nas juntas dos módulos de 2 m.
- A escora ocupa 1,46 m no chão: confira se nenhuma cai em caminho do robô ou em vão de porta (a porta dos fundos é em x 2, z -9; não ponha esteio na parede norte).

Evidência: `lineup_esteio.png`.

## 9. Isolamento de porta (D080/D081)

**`props/barreira_sacos.glb`** (1,32 x 0,91 x 0,62 m): 7 sacos de farinha em 3 fiadas desencontradas, com carimbo azul, e uma tábua atravessada na frente presa por 2 cunhas. Fecha um vão de até 1,0 m. Pivô no centro da base; ponha no meio do vão, com a tábua (+Z) virada para o lado de onde o jogador chega. Saco em massa lisa de 2 tons, sem pixel claro solto.

Evidência: `lineup_barreira.png`.

## O que ficou fraco

- **Nada visto no jogo.** O "claro demais" do dono foi julgado na luz da manhã do jogo; eu baixei 2 passos e conferi em lineup de dia. Se ainda estiver claro, a receita aceita 3.
- **Retinta é pós-processo:** não está nos pintores da Forge (os do Moinho são de outra frente e não os editei). Reconstruir a peça desfaz; o script refaz.
- **Lama:** o ladrilho de 2 m repete o desenho das poças; em faixa larga dá para notar. Uma segunda variante resolveria (é 1 textura).
- **Barranco e esteio:** as posições são proposta minha lendo o `moinho.json`; quem conhece a rota é o programador.
- **Capim do barranco:** são tufos em cone facetado; de perto leem como pirâmide. Servem de longe e de passagem; se o dono parar ali, viram cartões cruzados de folha.
- I1 a I10 não medidos.

## Reproduzir

Na raiz da Forge (`E:\Pixel Art\noct-asset-forge-3d-bb-v2`):
- `bash projects/frame-and-deny-jam/constroi_ph.sh ph_mo_ponte ph_mo_cerca_ponte ph_mo_cais ph_mo_barranco_4m ph_mo_barranco_2m ph_mo_esteio ph_mo_barreira_sacos`
- `bash projects/frame-and-deny-jam/retinta_moinho_r36.sh` (paredes, escadas, sacos, feno)
- `py -3.12 projects/frame-and-deny-jam/scripts/moinho_passeio.py <saida> <ceu_manha.png>` (lama, borbulha, arvoredo)
- Ferramentas novas: `scripts/glb_retinta.py` (retinta textura embutida de GLB em cor de paleta) e `scripts/glb_cores.py` (lista as cores de um GLB e a que material/tom pertencem).

---

## Adendo (27/11, auditoria r38: "a madeira de dentro continua laranja-clara no sol")

- **Mais escura e menos laranja, sem perder o desenho.** Tentei primeiro o pedido literal (3 passos na própria rampa) e descartei: os tons escuros se juntavam e a parede virava um pano marrom liso, que é a "caixa de madeira" da D062. O que ficou: a tábua (`madeira_clara`) das 15 peças de parede passa para a **rampa da madeira do piso, um tom acima dele**. Fica mais escura do que os 2 passos de antes (luminância média da rampa: 125 no original, cerca de 98 agora), **dessaturada** (o laranja era o que o crítico via no sol) e com os 6 tons separados, então o enxaimel claro continua desenhado. A cal continua 2 passos abaixo. Rodei o `retinta_moinho_r36.sh` de novo a partir dos originais de `antes/`: os GLB do jogo já estão trocados. Evidência: `lineup_retinta_3passos.png` (original, parede nova, janela do kit, cal, casca e o piso do kit ao lado, para comparar). Não visto no jogo.
- **Risco:** a parede ficou perto do tom do piso (um passo acima). No jogo o piso leva sombra e a parede leva sol, o que separa; se colarem, volto um passo.
- **Mezanino e tremonha "em caixas" (O2 do inventário, repetido na r38):** o crítico viu em capturas reduzidas. Eu já refiz os dois duas vezes (a 2ª versão do mezanino, com borda fina, frestas e mãos-francesas compridas, é de 26/11 à tarde). **Antes de refazer de novo preciso saber qual versão o r38 tinha**: se o programador confirmar que são os GLB atuais de `r2/mezanino.glb` e `props/tremonha.glb` que estão instanciados e ainda assim leem caixa, refaço com mais recorte (tábuas soltas e desalinhadas, vazios maiores, escora em X). Não refiz às cegas para não trocar uma peça que talvez nem estivesse na captura.
