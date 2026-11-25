# Moinho r01 (Pork Barrel): GLB -> tipo -> nos -> pivo -> tamanho

Kit em `game/assets/modelos/moinho/kit/` (32 px/m, paleta de cenario A3m, mesma grade e pivos do kit da forja, tileavel).
Moenda, props e provas em `game/assets/modelos/moinho/props/` (64 px/m, A3). 1 unidade = 1 m, nearest, textura embutida.
Pivo no centro da base, salvo onde a tabela diz. Decais: quad a 2 mm, alpha recortado, dupla face.

| GLB | Tipo | Nos | Pivo | Tamanho X x Y x Z (m) |
|---|---|---|---|---|
| `kit/parede_2x3.glb` | kit | - | canto inferior; frente +Z | 2,000 x 3,000 x 0,300 |
| `kit/parede_2x3_b.glb` | kit | - | canto inferior; frente +Z | 2,000 x 3,000 x 0,300 |
| `kit/parede_2x3_c.glb` | kit | - | canto inferior; frente +Z | 2,000 x 3,000 x 0,300 |
| `kit/parede_porta_2x3.glb` | kit | - | canto inferior; frente +Z | 2,000 x 3,000 x 0,325 |
| `kit/parede_janela_2x3.glb` | kit | - | canto inferior; frente +Z | 2,000 x 3,000 x 0,350 |
| `kit/piso_2x2.glb` | kit | - | canto; topo em y = 0 | 2,000 x 0,100 x 2,000 |
| `kit/piso_2x2_b.glb` | kit | - | canto; topo em y = 0 | 2,000 x 0,100 x 2,000 |
| `kit/teto_2x2.glb` | kit | - | canto; face de baixo das tabuas em y = 0 (vigas descem 0,3 m) | 2,000 x 0,400 x 2,000 |
| `kit/pilar.glb` | kit | - | canto inferior | 0,350 x 3,000 x 0,350 |
| `kit/rodape_2m.glb` | kit | - | canto inferior de tras; frente +Z | 2,000 x 0,150 x 0,060 |
| `kit/farinha_borda.glb` | kit | - | canto; borda z = 0 na parede | 2,000 x 0,000 x 0,400 |
| `props/moenda.glb` | prop | - | centro da base | 1,700 x 1,800 x 1,700 |
| `props/engrenagem_grande.glb` | prop | - | centro do cubo (eixo em Z) | 2,500 x 2,500 x 0,287 |
| `props/eixo_horizontal.glb` | prop | - | centro da ponta z = 0 (vai para -Z) | 0,277 x 0,277 x 4,000 |
| `props/tremonha.glb` | prop | - | centro da base | 1,000 x 1,611 x 1,000 |
| `props/balanca.glb` | prop | - | centro da base | 1,038 x 1,400 x 0,688 |
| `props/peneira.glb` | prop | - | centro da base | 0,550 x 0,075 x 0,536 |
| `props/saco_farinha.glb` | prop | - | centro da base | 0,512 x 0,656 x 0,375 |
| `props/pa_madeira.glb` | prop | - | centro da base | 1,331 x 0,052 x 0,362 |
| `props/farinha.glb` | prova | - | centro da base | 1,000 x 0,000 x 0,900 |
| `props/pegada_farinha_bota.glb` | prova | - | centro da base | 0,340 x 0,000 x 0,600 |
| `props/pegada_farinha_casco.glb` | prova | - | centro da base | 0,650 x 0,000 x 1,150 |
| `props/graos.glb` | prova | - | centro da base | 0,330 x 0,050 x 0,222 |
| `props/saco_rasgado.glb` | prova | - | centro da base | 0,637 x 0,081 x 0,463 |
| `props/engrenagem_quebrada.glb` | prova | prego_0..2 | centro da base | 0,700 x 0,131 x 0,700 |
| `props/engrenagem_ok.glb` | prova | prego_0..2 | centro da base | 0,700 x 0,131 x 0,700 |
| `props/pa_quebrada.glb` | prova | prego_0..1 | centro da base | 1,331 x 0,063 x 0,362 |
| `props/pa_ok.glb` | prova | prego_0..1 | centro da base | 1,331 x 0,063 x 0,362 |
