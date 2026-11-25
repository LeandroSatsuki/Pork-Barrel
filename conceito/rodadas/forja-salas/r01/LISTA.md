# Lote 3 (forja-salas r01): deposito e quintal

Pastas no jogo: `game/assets/modelos/deposito/` e `game/assets/modelos/quintal/`. Escala real (1 un = 1 m), textura embutida, nearest, frente +Z, paleta de cenario A3c, 64 px/m (o chao do quintal a 32 px/m, como o piso do kit).

| GLB | Uso | Pivo | Tamanho X x Y x Z (m) | Nos |
|---|---|---|---|---|
| `deposito/prateleira_alta.glb` | deposito: prateleira alta (encosta na parede) | pivo no canto de tras-esquerda, no chao (x de 0 a L, costas em z = 0, frente +Z) | 2.01 x 2.40 x 0.50 | - |
| `deposito/caixote_p.glb` | deposito: caixote pequeno empilhavel | pivo no centro da base | 0.50 x 0.50 x 0.54 | - |
| `deposito/caixote_g.glb` | deposito: caixote grande empilhavel | pivo no centro da base | 1.00 x 0.60 x 0.64 | - |
| `deposito/caixote_g_pb.glb` | deposito: caixote grande com carimbo PB | pivo no centro da base | 1.00 x 0.60 x 0.64 | - |
| `deposito/saco_carvao.glb` | deposito: saco de carvao | pivo no centro da base | 0.48 x 0.66 x 0.40 | - |
| `deposito/saco_farinha.glb` | deposito: saco de farinha | pivo no centro da base | 0.48 x 0.66 x 0.40 | - |
| `deposito/tonel.glb` | deposito: tonel grande | pivo no centro da base | 0.99 x 1.17 x 0.99 | - |
| `deposito/escada.glb` | deposito: escada de mao (encostar inclinada ~15 graus) | pivo no centro da base | 0.50 x 2.40 x 0.07 | - |
| `deposito/barras_ferro.glb` | deposito: pilha de barras de ferro | pivo no centro da base | 1.06 x 0.25 x 0.42 | - |
| `deposito/lampiao.glb` | deposito: lampiao de parede (fonte de luz) | pivo no centro da base do lampiao, chapa de parede com as costas em z = 0 | 0.16 x 0.42 x 0.28 | `luz` (0.0, 0.17, 0.2) |
| `quintal/chao_terra.glb` | quintal: chao de terra batida 2 x 2 (tileavel) | pivo no canto, topo em y = 0 (igual ao piso_2x2) | 2.00 x 0.10 x 2.00 | - |
| `quintal/chao_terra_grama.glb` | quintal: variacao com grama rala (tileavel) | igual ao chao_terra | 2.00 x 0.10 x 2.00 | - |
| `quintal/cerca_2m.glb` | quintal: cerca modular 2 m | pivo no canto de tras-esquerda, no chao (x de 0 a L, costas em z = 0, frente +Z); poste em x = 0 e no meio | 2.00 x 1.14 x 0.16 | - |
| `quintal/cerca_poste.glb` | quintal: poste avulso para fechar a ponta da cerca | pivo no centro da base | 0.11 x 1.14 x 0.11 | - |
| `quintal/portao_2m.glb` | quintal: portao 2 m (modulo da cerca) | pivo no canto de tras-esquerda, no chao (x de 0 a L, costas em z = 0, frente +Z); poste em x = 0 | 1.96 x 1.14 x 0.23 | - |
| `quintal/muro_2m.glb` | quintal: muro baixo de pedra 2 m | pivo no canto de tras-esquerda, no chao (x de 0 a L, costas em z = 0, frente +Z) | 2.00 x 0.82 x 0.40 | - |
| `quintal/poco.glb` | quintal: poco | pivo no centro da base | 1.64 x 2.20 x 1.29 | - |
| `quintal/lenha.glb` | quintal: pilha de lenha | pivo no centro da base | 1.30 x 0.75 x 0.56 | - |
| `quintal/bigorna_velha.glb` | quintal: bigorna velha abandonada (decoracao) | pivo no centro da base | 0.64 x 0.63 x 0.39 | - |
| `quintal/poste_tocha.glb` | quintal: poste com tocha (fonte de luz) | pivo no centro da base | 0.22 x 2.22 x 0.35 | `luz` (0.0, 2.08, 0.16) |
| `quintal/mato.glb` | quintal: mato em cartao 2D (3 cartoes cruzados, alpha MASK) | pivo no centro da base | 0.52 x 0.42 x 0.45 | - |

## Notas para montar

- **No `luz`** (lampiao e tocha): no vazio na raiz da cena, no centro da chama, em metros no espaco do modelo; extras `tipo` e `cor: quente`. Pendure ali a OmniLight3D. O lampiao: com a chapa encostada na parede, a chama fica 0,20 m a frente dela; pendurar com a base a ~1,7 m do chao.
- **Cerca e portao**: cada modulo traz o poste da esquerda (x = 0); emende o proximo modulo em x = 2 m e feche a ponta da fileira com `cerca_poste.glb` em x = 2 m (ele e centrado).
- **Chao do quintal**: 2 x 2 m, pivo no canto, topo em y = 0, 0,1 m de espessura; os padroes repetem a cada 2 m, entao modulos lado a lado (terra e grama misturados) nao mostram costura.
- **Escada**: modelada reta; encostar girando ~15 graus em X (topo para a parede).
- **Mato**: 3 cartoes cruzados com alpha MASK e dupla face; espalhar com rotacao Y aleatoria.
- **Caixotes**: empilham pelo topo (0,5 m e 0,6 m de altura).
- A bigorna velha e decoracao: silhueta diferente da aprovada (bloco de pedra, chifre curto, ferrugem).
