# Provas lote 1 (Pork Barrel): GLB -> tipo de prova -> tamanho

GLB em `game/assets/modelos/provas/`. 1 unidade = 1 m, textura embutida, filtro nearest. Pivo no centro da
base (y = 0), salvo onde a tabela diz. Decais: quad a 2 mm do chao, alpha recortado (MASK), dupla face.
Danos: nos vazios `prego_0..N` (com a cabeca do prego dentro) marcam onde o anel aparece.

| GLB | Tipo de prova | Acontecimento | Nome no gerador | Tamanho X x Y x Z (m) | Pregos | Pivo |
|---|---|---|---|---|---|---|
| `lama_pegada_bota.glb` | mancha (esfregar) | roubo: trilha de pegadas | `p_mancha_roubo` | 0,340 x 0,000 x 0,600 | - | centro da base (decal, y = 0,002) |
| `lama_pegada_casco.glb` | mancha (esfregar) | gigante: pegadas de lama | `p_mancha_gigante` | 0,650 x 0,000 x 1,150 | - | centro da base (decal, y = 0,002) |
| `fuligem_a.glb` | mancha (esfregar) | dragao: fuligem | `p_mancha_dragao` | 1,000 x 0,000 x 1,000 | - | centro da base (decal, y = 0,002) |
| `fuligem_b.glb` | mancha (esfregar) | dragao: fuligem com brasinhas | `p_mancha_dragao` | 1,000 x 0,000 x 1,000 | - | centro da base (decal, y = 0,002) |
| `vinho.glb` | mancha (esfregar) | assassinato: mancha vermelha ('e vinho') | `-` | 1,000 x 0,000 x 0,900 | - | centro da base (decal, y = 0,002) |
| `oleo.glb` | mancha (esfregar) | geral: poca de oleo | `-` | 0,900 x 0,000 x 0,900 | - | centro da base (decal, y = 0,002) |
| `escama_pequena_a.glb` | resto (jogar fora) | dragao | `p_resto_dragao` | 0,280 x 0,050 x 0,224 | - | centro da base |
| `escama_pequena_b.glb` | resto (jogar fora) | dragao | `p_resto_dragao` | 0,250 x 0,050 x 0,220 | - | centro da base |
| `escama_pequena_c.glb` | resto (jogar fora) | dragao | `p_resto_dragao` | 0,268 x 0,050 x 0,240 | - | centro da base |
| `telha_quebrada.glb` | resto (jogar fora) | gigante | `p_resto_gigante` | 0,365 x 0,060 x 0,260 | - | centro da base |
| `tabua_quebrada.glb` | resto (jogar fora) | gigante | `p_resto_gigante_b` | 0,900 x 0,070 x 0,181 | - | centro da base |
| `cacos_ceramica.glb` | resto (jogar fora) | geral | `-` | 0,481 x 0,037 x 0,388 | - | centro da base |
| `prateleira_derretida.glb` | dano (consertar com anel) | slime | `p_dano_prateleira` | 0,900 x 0,216 x 0,320 | 4 | centro da base |
| `porta_chamuscada.glb` | dano (consertar com anel) | dragao | `p_dano_porta` | 0,900 x 1,800 x 0,106 | 4 | centro da base |
| `gaveta_arrombada.glb` | dano (consertar com anel) | roubo | `p_dano_gaveta` | 0,700 x 0,510 x 0,575 | 4 | centro da base |
| `cofre_arrombado.glb` | dano (consertar com anel) | roubo | `p_dano_cofre` | 0,562 x 0,610 x 0,588 | 3 | centro da base |
| `mesa_achatada.glb` | dano (consertar com anel) | gigante e outros | `p_dano_mesa` | 1,000 x 0,439 x 0,600 | 5 | centro da base |
| `cadeira_quebrada.glb` | dano (consertar com anel) | assassinato | `-` | 0,477 x 0,901 x 0,526 | 3 | centro da base |
| `goteira.glb` | goteira (consertar com anel, no teto) | slime | `p_goteira` | 0,400 x 0,050 x 0,400 | 2 | centro da face de cima (encosta no teto) |
| `pe_de_cabra.glb` | queimar | roubo | `p_queimar_cabra` | 0,655 x 0,049 x 0,106 | - | centro da base |
| `escama_grande.glb` | queimar | dragao | `p_queimar_escama` | 0,500 x 0,081 x 0,428 | - | centro da base |
| `carta_lacrada.glb` | queimar | assassinato: carta de ameaca | `-` | 0,220 x 0,018 x 0,150 | - | centro da base |
| `ovo_slime.glb` | artefato | slime | `art_slime` | 0,338 x 0,438 x 0,316 | - | centro da base |
| `dente_ouro_derretido.glb` | artefato | dragao | `art_dragao` | 0,268 x 0,220 x 0,220 | - | centro da base |
| `saco_tesouro.glb` | artefato | roubo (em cima do barril) | `art_roubo` | 0,400 x 0,260 x 0,346 | - | centro da base |
| `cartola_ggg.glb` | artefato | gigante | `art_gigante` | 0,500 x 0,450 x 0,500 | - | centro da base |
| `chinelo_casco.glb` | artefato | gigante (alternativa) | `-` | 0,180 x 0,156 x 0,320 | - | centro da base |
| `copinho_cafe_pb.glb` | artefato | Pork Barrel (logo PB) | `-` | 0,134 x 0,110 x 0,093 | - | centro da base |
