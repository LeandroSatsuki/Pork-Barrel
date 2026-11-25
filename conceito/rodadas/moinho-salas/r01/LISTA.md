# Lote 6 (moinho-salas r01): celeiro, exterior com a roda d'agua e fundo

Pastas no jogo: `game/assets/modelos/moinho/celeiro/`, `.../exterior/` e `.../fundo/`. Escala real (1 un = 1 m), textura embutida, nearest, frente +Z, pivo no centro da base salvo onde a tabela diz.

| GLB | O que e | Pivo | Tamanho X x Y x Z (m) |
|---|---|---|---|
| `celeiro/sacos_baixa.glb` | pilha baixa de sacos de farinha (5 sacos, 2 camadas), modular | centro da base | 1.30 x 0.45 x 0.86 |
| `celeiro/sacos_alta.glb` | pilha alta de sacos de farinha (12 sacos, 4 camadas), modular | centro da base | 1.95 x 0.91 x 0.93 |
| `celeiro/feno.glb` | fardo de feno 1,0 x 0,46 x 0,48 m com 2 amarras, empilhavel | centro da base | 1.00 x 0.47 x 0.49 |
| `celeiro/carrinho_grao.glb` | carrinho de mao com monte de grao, roda na frente (+X) | centro da base | 1.54 x 0.72 x 0.76 |
| `celeiro/escada_mezanino.glb` | escada de degraus para o mezanino (so visual): 1 m de largura, sobe 2,6 m em 3 m, para -Z | centro da base (pe da escada em +Z) | 1.08 x 3.61 x 3.16 |
| `celeiro/forcado.glb` | forcado de 4 dentes, 1,56 m, em pe | centro da base | 0.21 x 1.56 x 0.05 |
| `celeiro/barril_agua.glb` | barril de agua aberto com concha, 0,62 x 0,8 m | centro da base | 0.63 x 0.78 x 0.67 |
| `exterior/roda_agua.glb` | roda d'agua de 4 m, 16 pas, 8 raios por lado; no 'eixo' na origem (face da parede), gira em Z | no eixo, na face da parede | 4.18 x 4.18 x 1.45 |
| `exterior/margem_riacho_4m.glb` | margem do riacho, modulo de 4 m em X: leito de pedra, taludes de terra com capim e pedras; canal de 2 m | x = 0, chao, meio do canal | 4.00 x 0.75 x 4.30 |
| `exterior/ponte.glb` | ponte de tabuas 3,2 x 1,4 m com corrimao, sobre o canal | centro da base | 3.20 x 1.07 x 1.46 |
| `exterior/caminho_terra.glb` | caminho de terra 2 x 2 m (trilha em Z, sulcos, farinha caida), 32 px/m, tileavel em Z | canto, topo em y = 0 | 2.00 x 0.10 x 2.00 |
| `exterior/carroca_grao.glb` | carroca do moleiro (a mesma da PB, sem brasao) carregada de sacos | centro da base | 1.90 x 0.96 x 1.96 |
| `fundo/trigal.glb` | trigal em cartoes 2 x 2 m (5 fileiras, 0,95 m, alpha), tileavel em X | canto (x 0-2, z 0-2) | 2.00 x 0.95 x 1.72 |
| `fundo/trigal_verde.glb` | o mesmo trigal ainda verde | canto (x 0-2, z 0-2) | 2.00 x 0.95 x 1.72 |
| `fundo/morro_vila.glb` | morro com a vila ao longe (10 casas, igreja com agulha), 92 m de diametro, modelado a 1/4 (4 px/m) | centro da base | 91.31 x 22.50 x 91.31 |
| `celeiro/lampiao.glb` | o lampiao de parede do lote 3 (no `luz`), reusado | centro da base | 0,16 x 0,42 x 0,28 |
| `exterior/ceu_manha.png` | ceu de manha 512 x 256 equiretangular (mesmo formato do de fim de tarde) | - | - |
| `exterior/agua_quadros.png` | agua em 3 quadros (192 x 96; cada quadro 64 x 96 = 2 x 3 m a 32 px/m) | - | - |
| `exterior/agua_quadro0.png` | o quadro 0 sozinho | - | - |

## Roda d'agua

- O no `eixo` e a ORIGEM do GLB: o centro do eixo na face externa da parede. A roda fica em +Z (centro das pas a 0.75 m da parede, 0.8 m de largura). Gire o no raiz da roda em Z.
- Ponha a origem na parede externa do moinho a 1.9 m do chao, alinhada com o eixo da engrenagem do kit. Com raio 2 m, a pa de baixo chega a -0,1 m e mergulha 0,15 m na agua do canal (agua a -0,25 m).
- O kit do moinho ainda nao estava no disco: conferir a altura do eixo da engrenagem quando ele chegar.

## Riacho e agua

- `margem_riacho_4m`: modulo de 4 m em X; canal de 2 m (z -1 a 1), leito a -0.55 m, taludes ate o chao em z = +-1.55 m e 0,6 m de plano em cada lado. Emende em x = 4 m.
- A agua e um `PlaneMesh` de 2 m (largura do canal) x o comprimento, a y = -0.25 m, com `agua_quadros.png`: UV com escala (1/3, comprimento/3 m) e offset U = quadro/3, trocando o quadro a cada ~0,2 s (a correnteza anda em V). Filtro nearest, repeat ligado. Ponha a roda numa parede rente ao canal.
- Ponte: girar 90 graus em Y para o vao cruzar o canal; as pontas apoiam no chao dos dois lados.
- Cerca: a do quintal (`modelos/quintal/cerca_2m.glb`, `portao_2m.glb`, `cerca_poste.glb`) serve aqui.

## Fundo do moinho

- Reuse do lote 5: arvores, pinheiro, casas, `campo_120m` (no exterior, desca o campo para y = -0,68 para nao cobrir o canal).
- Trigal em faixas de cartoes (2 x 2 m, tileavel em X) a 8-20 m; misture o maduro e o verde.
- Morro com a vila a 90-130 m (o oposto do morro do moinho visto da forja), base ~2 m abaixo do chao.
- Ceu: `ceu_manha.png` no PanoramaSkyMaterial, nearest; bruma clara (#a4acb8) de ~22 a ~170 m.

## Na montagem da comparacao

- Parede provisoria (kit da forja) com as costas em z = -5.6 m; a roda com o eixo em y = 1,9 m na face dela.
