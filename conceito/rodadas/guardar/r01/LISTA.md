# Lote 2 (guardar r01): GLB, uso no jogo, tamanho e nos de encaixe

Pasta no jogo: `game/assets/modelos/guardar/`. Escala real (1 un = 1 m), pivo na base, textura embutida, filtro nearest, 64 px/m. Frente do modelo = +Z.

| GLB | Classe / uso | Tamanho X x Y x Z (m) | Nos de encaixe (posicao no espaco do modelo, m) |
|---|---|---|---|
| `estante.glb` | cenario (parede leste): estante de guardar: livro, panela, pote | 1.240 x 1.800 x 0.420 | `lugar_panela_1` (-0.36, 0.10, 0.205)<br>`lugar_panela_2` (+0.00, 0.10, 0.205)<br>`lugar_panela_3` (+0.36, 0.10, 0.205)<br>`lugar_pote_1` (-0.44, 0.52, 0.215)<br>`lugar_pote_2` (-0.22, 0.52, 0.215)<br>`lugar_pote_3` (+0.00, 0.52, 0.215)<br>`lugar_pote_4` (+0.22, 0.52, 0.215)<br>`lugar_pote_5` (+0.44, 0.52, 0.215)<br>`lugar_pote_6` (+0.42, 0.94, 0.215)<br>`lugar_livro_1` (-0.48, 0.94, 0.205)<br>`lugar_livro_2` (-0.40, 0.94, 0.205)<br>`lugar_livro_3` (-0.32, 0.94, 0.205)<br>`lugar_livro_4` (-0.24, 0.94, 0.205)<br>`lugar_livro_5` (-0.16, 0.94, 0.205)<br>`lugar_livro_6` (+0.16, 1.36, 0.205)<br>`lugar_livro_7` (+0.24, 1.36, 0.205)<br>`lugar_livro_8` (+0.32, 1.36, 0.205)<br>`lugar_livro_9` (+0.40, 1.36, 0.205)<br>`lugar_livro_10` (+0.48, 1.36, 0.205) |
| `painel_ferramentas.glb` | cenario (parede norte): painel de guardar: ferramenta | 1.300 x 0.800 x 0.100 | `lugar_ferramenta_1` (-0.42, 0.56, 0.030) forma tenaz<br>`lugar_ferramenta_2` (+0.00, 0.56, 0.030) forma serrote<br>`lugar_ferramenta_3` (+0.42, 0.56, 0.030) forma lima<br>`lugar_ferramenta_4` (-0.42, 0.23, 0.030) forma lima<br>`lugar_ferramenta_5` (+0.00, 0.23, 0.030) forma tenaz<br>`lugar_ferramenta_6` (+0.42, 0.23, 0.030) forma serrote |
| `livro_azul.glb` | livro: objeto de guardar (pegavel) | 0.067 x 0.260 x 0.194 | - |
| `livro_vermelho.glb` | livro: objeto de guardar (pegavel) | 0.067 x 0.260 x 0.194 | - |
| `livro_verde.glb` | livro: objeto de guardar (pegavel) | 0.067 x 0.260 x 0.194 | - |
| `tenaz.glb` | ferramenta: objeto de guardar (pegavel) | 0.347 x 0.026 x 0.102 | - |
| `lima.glb` | ferramenta: objeto de guardar (pegavel) | 0.300 x 0.037 x 0.037 | - |
| `serrote.glb` | ferramenta: objeto de guardar (pegavel) | 0.344 x 0.024 x 0.088 | - |
| `panela.glb` | panela: objeto de guardar (pegavel) | 0.236 x 0.134 x 0.341 | - |
| `caldeirao.glb` | panela: objeto de guardar (pegavel) | 0.316 x 0.170 x 0.276 | - |
| `pote_barro.glb` | pote: objeto de guardar (pegavel) | 0.171 x 0.216 x 0.180 | - |
| `pote_vidrado.glb` | pote: objeto de guardar (pegavel) | 0.163 x 0.226 x 0.163 | - |
| `carroca.glb` | cenario (fora da porta): destino do artefato (Sala.CARROCA) | 1.900 x 0.963 x 1.961 | - |

## Como encaixar

- O no `lugar_*` marca o **centro da base** do objeto encaixado. O objeto (pivo no centro da base) vai com o mesmo transform global do no. Cada no tem metadata (extras do glTF): `classe`, `forma`, `n`.
- **Estante**: pivo no chao, no centro da face de tras (encosta na parede em z = 0; a frente e +Z). Nos com rotacao identidade: livro em pe com a lombada para +Z (a sala), panela com o cabo para +Z.
- **Painel**: pivo na borda de baixo, no centro da face de tras; pendurar com a base a 0,90 m do chao (o greybox tinha o centro em y = 1,35). Nos com +90 graus em X: a ferramenta deitada (comprimento em X) fica pendurada sobre os 2 pregos com a face de baixo na tabua. A silhueta pintada de cada lugar e de uma ferramenta (`forma`); qualquer ferramenta encaixa, mas o desenho so bate com a da mesma forma.
- **Carroca**: pivo no chao, no centro do eixo; o brasao fica na tampa de +Z e os varais em -Z. No jogo, girar 180 graus em Y para o brasao olhar a porta (-Z).

## Diferencas para o greybox (o programador ajusta)

- Estante: 1,2 m de largura (greybox 1,9 m) e 1,8 m de altura (2,1 m); 19 lugares em 4 prateleiras (topos em 0,10 / 0,52 / 0,94 / 1,36 m): 3 panelas, 6 potes, 10 livros. Os SLOTS de `sala.gd` devem vir dos nos.
- Ferramentas tem ate 0,35 m (o `FORMA_GUARDAR` do greybox usa 0,45 m).
- O contorno translucido do greybox pode sair: o lugar ja esta pintado na madeira.
