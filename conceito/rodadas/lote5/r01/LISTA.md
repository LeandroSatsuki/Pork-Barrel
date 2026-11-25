# Lote 5 (fundo r01): fundo do quintal, vista da janela e ceu

Pasta no jogo: `game/assets/modelos/fundo/`. Escala real (1 un = 1 m), textura embutida, nearest, frente +Z, pivo no centro da base (o muro da rua no canto de tras-esquerda). Fumaca e vista da janela: alpha MASK / cartao de dupla face.

| GLB | O que e | Tamanho X x Y x Z (m) | Distancia do quintal |
|---|---|---|---|
| `casa_palha.glb` | casa vizinha de telhado de palha, enxaimel, chamine com fumaca (cartao) | 6.6 x 10.8 x 6.26 | 15-30 m |
| `casa_sobrado.glb` | sobrado de telha, 2 andares, janelas acesas, chamine com fumaca | 5.6 x 12.8 x 6.12 | 18-35 m |
| `casa_puxado.glb` | casinha de meia-agua (puxado), telha, chamine com fumaca | 4.7 x 9.1 x 4.41 | 12-25 m |
| `muro_rua_8m.glb` | muro de pedra da rua, modulo de 8 m (pivo no canto, frente +Z) | 8.0 x 1.9 x 0.60 | 12-16 m, em fileira |
| `arvore_redonda.glb` | arvore de copa facetada redonda, 6 m | 5.3 x 6.1 x 5.32 | 10-35 m |
| `arvore_dupla.glb` | arvore de copa dupla (galho lateral), 6,5 m | 5.7 x 6.5 x 4.78 | 10-35 m |
| `pinheiro.glb` | pinheiro de 4 camadas, 8 m | 4.1 x 8.1 x 4.07 | 10-40 m |
| `morro_moinho.glb` | morro de roças em gomos com o moinho no topo (prenuncio do capitulo 2), 80 m de diametro, 25 m ate a ponta da pa | 77.3 x 27.1 x 77.27 | 80-120 m, base ~2 m abaixo do chao |
| `janela_vista.glb` | cartao 4 x 3 m pintado: rua de pedra, casa da frente com enxaimel e janela acesa, telhados, ceu | 4.0 x 3.0 x 0.00 | 1,5-3 m atras de cada janela, base ~0,4 m |
| `fumaca.glb` | fumaca solta (2 cartoes cruzados, alpha), 1,6 x 5 m | 1.6 x 5.0 x 1.60 | em chamines extras ou no moinho |
| `campo_120m.glb` | chao de fundo 120 x 120 m (capim, manchas de terra, a rua de terra com sulcos em z -12,5 a -3), topo em y = -0,02 | 120.0 x 0.3 x 120.00 | centrado no quintal, por baixo dele |
| `ceu_fim_de_tarde.png` | ceu equiretangular 512 x 256 (faixas + nuvens em aglomerado), horizonte na metade | - | PanoramaSkyMaterial, filtro nearest |

## Como montar o anel (o mesmo da comparacao)

Coordenadas em metros a partir do canto do quintal (cerca em z = 0, quintal em z > 0, a rua para -Z). Rotacao Y em graus. Gire as casas para a frente (+Z) olhar o quintal.

| Peca | Posicao (x, y, z) | Rot Y |
|---|---|---|
| fd_muro_rua | (-9.0, 0.0, -14.0) | 0 |
| fd_muro_rua | (-1.0, 0.0, -14.0) | 0 |
| fd_muro_rua | (7.0, 0.0, -14.0) | 0 |
| fd_casa_palha | (-5.0, 0.0, -22.0) | 15 |
| fd_casa_sobrado | (5.0, 0.0, -25.0) | -10 |
| fd_casa_puxado | (13.0, 0.0, -19.0) | -30 |
| fd_casa_palha | (21.0, 0.0, -31.0) | -40 |
| fd_casa_sobrado | (-15.0, 0.0, -29.0) | 30 |
| fd_arvore_redonda | (-0.5, 0.0, -17.5) | 0 |
| fd_arvore_dupla | (10.0, 0.0, -32.0) | 40 |
| fd_pinheiro | (-10.0, 0.0, -18.0) | 0 |
| fd_pinheiro | (17.0, 0.0, -24.0) | 20 |
| fd_arvore_redonda | (25.0, 0.0, -15.0) | 60 |
| fd_arvore_dupla | (-17.0, 0.0, -15.0) | -20 |
| fd_pinheiro | (-12.0, 0.0, -4.0) | 0 |
| fd_arvore_redonda | (19.0, 0.0, -5.0) | 0 |
| fd_morro_moinho | (-28.0, -2.0, -100.0) | 20 |
| fd_campo | (3.0, 0.0, -10.0) | 0 |

- Faixas: muro da rua a 12-16 m (esconde o pe das casas), casas a 15-35 m, arvores entre elas e nas laterais (10-35 m), morro com moinho a 80-120 m com a base ~2 m abaixo do chao.
- As cores ja vem apagadas para a nevoa (A3f); com a nevoa do jogo, comece em ~18 m e feche em ~160 m. Janelas acesas ficam quentes de proposito (fim de tarde).
- Sem colisao: e cenario de fundo, fora do alcance do jogador.
- Vista da janela: um cartao por janela, 1,5-3 m atras da parede, centrado no vao, base ~0,4 m do chao (cobre o vao de 1,4-2,2 m visto de qualquer ponto da sala). Unshaded ou com luz fria fraca.
- Ceu: `PanoramaSkyMaterial` com a textura e filtro nearest; o horizonte fica na metade da imagem.
