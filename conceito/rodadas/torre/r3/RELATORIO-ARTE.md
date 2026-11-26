# Arte da Torre r3 (D047/D048): o que o programador precisa (25/11)

Todos os GLB estão em `game/assets/modelos/torre/`; o telescópio fica em `torre/meshy/`. As unidades são metros.
- **Gerado por `scripts/torre_lajes.py`:** pisos, lajes, muretas, espiral e pátio. A UV é planar no mundo, as texturas repetem, o alpha é OPAQUE e nada é `doubleSided`. Não há quina pintada nem emenda.
- **Forge:** o resto.
- **Refazer tudo:** `bash projects/frame-and-deny-jam/constroi_torre_r3.sh`, na raiz da Forge.

Capturas de noite nesta pasta:
- `montado_noite_lajes_terreo_ao_terraco.png`
- `montado_noite_patio_jardim.png`
- `lineup_noite_espiral_mureta.png`
- `lineup_noite_pecas_sem_madeira.png`
- `lineup_noite_observatorio_relogio.png`
- `lineup_noite_janela_porta_poco.png`

As texturas que repetem, ampliadas, estão em `_tex_*.png`.

## 1. Espiral com mureta (D1): substitui os módulos voadores
| GLB | Medida (L×A×P) | Nós |
|---|---|---|
| `escada_espiral_08_mureta` | 1,38×1,80×1,70 | base (4,00, 0, 0) · topo (3,70, 0,80, 1,53) |
| `escada_espiral_suave_mureta` | 1,38×1,32×1,70 | base (4,00, 0, 0) · topo (3,70, 0,32, 1,53) |
| `escada_espiral_mureta` (1,0 m) | 1,38×2,00×1,70 | base (4,00, 0, 0) · topo (3,70, 1,00, 1,53) |
| `escada_enchimento` | 1,35×0,80×1,70 | — |

- **Encaixe:** o mesmo dos módulos antigos. Cada um ocupa 0° a 22,5° no eixo da torre; o topo de um é a base do próximo (gira 22,5°, sobe o módulo).
- **Degraus:** são maciços desde o pé do módulo (y 0), em r 3,55 a 4,45 m. Não há laje solta: de baixo, cada módulo é um bloco.
- **Mureta:** fica do lado do poço, em r 3,35 a 3,55 m. Tem 1,0 m acima de cada degrau e aro claro no topo (+3 cm de cada lado).
- **Colisão:** a face de dentro da mureta fica em r 3,35, e a de fora encosta no degrau (r 3,55). A colisão que já existe (r 3,5) fica dentro da mureta.
- **`escada_enchimento`:** é um bloco de pedra de 22,5° × 0,8 m, de r 3,35 a 4,45. Ele fecha o vão até a laje de baixo: empilhe sob cada módulo quantos precisar. Onde o andar de baixo tem parede, a mureta e o enchimento a encostam.

## 2. Pisos (D3)
| GLB | Medida | Observação |
|---|---|---|
| `piso_terreo` | 9,80×0,20×9,80 (topo em y 0) | disco inteiro, r 1,0 a 4,9. **Use este no lugar dos 12 `piso_setor`**: é uma peça só, com lajota contínua |
| `piso_setor` | 4,03×0,20×2,45 (topo em y 0) | compatível com o antigo (0 a 30°). A UV é planar no espaço do setor, então girado o desenho muda de setor para setor, mas sem linha clara |

- **Lajota:** 2 m por ladrilho a 32 px/m. Não diminui perto do poço.
- **Não fiz:** o desgaste no caminho porta→poço→escada. Com textura que repete, ele precisa de um decal ou de uma 2ª UV.

## 3. Lajes dos andares de cima (D4, D2, D6)
Cada GLB fica no eixo da torre, já na altura do andar (topo da laje no y do andar). Coloque em (0, 0, 0) **sem mover**.
- **Laje:** as máscaras copiam as condições de `_laje()` do r21, em células de 0,1 m × 0,5°.
- **Muretas:** copiam os `_arco()` do r21, com o mesmo raio, ângulos e altura. Têm 0,2 m de espessura, aro claro e corte radial, sem sobreposição: não piscam.

| GLB | Medida | Laje | Muretas (r, θ, altura) |
|---|---|---|---|
| `laje_galeria` | 7,07×1,25×3,98 (y 2,15–3,40) | y 2,4, 0,25 de espessura | r 1,65, −6..144°, 1,0 · r 3,5, 12..166°, 1,0 |
| `laje_laboratorio` | 6,63×1,25×4,08 (y 3,75–5,00) | y 4,0, 0,25 de espessura | poço r 1,35, 180..360°, 0,9 · vão da escadinha r 2,85 e r 1,47, 186..207° · vão das espirais r 3,2, 182..231° e 246,5..352° · borda reta em z −0,4 (x −2,975 com 0,55; x −1,475 com 0,25; x 2,275 com 1,85), 1,0 |
| `laje_terraco` | 9,76×1,30×9,76 (y 7,70–9,00) | y 8,0, 0,30 de espessura | poço r 1,35, 360°, 0,9 · parapeito r 4,65, 360°, 1,0, 0,4 de espessura (assenta no topo da parede) · borda do vão r 3,2, 154..206°, 1,0 |

- **Por baixo:** fundo e lados das lajes são de pedra, então a borda grossa aparece de lado e de baixo.
- **A esconder:** os `_arco`/`_laje` de greybox e a régua MADEIRA_T de y 5,0. As colisões ficam.
- **Se mudar uma máscara em `sala.gd`:** mude a mesma função em `torre_lajes.py` (`cond_galeria`, `cond_laboratorio`, `cond_terraco`) e rode de novo.

## 4. Sem madeira (D046): peças repintadas (mesmo modelo, mesmos nós)
- **Estantes** (`estante_curva`, `estante_alta`, `estante_selo`): caixa de pedra, prateleiras de ardósia (ferro escuro), cantoneiras de latão. Os livros dão a cor.
  - `estante_selo`: o eixo de latão à vista na dobradiça (nó `giro` em r 4,5) e o selo violeta.
  - Nós iguais: `lugar_livro_N` e `giro`.
- **`bancada`:** tampo e prateleira de ardósia, pés de ferro, aros de latão.
- **`escadinha_atalho`:** degraus de ferro e banzos de latão (escada de marinheiro). Nós `base`/`topo` iguais.
  - A forma é a de antes: sobe 1,6 m em 1 m, curta para a rampa de 56°. Se precisar de outra medida, me peça.
- **`parede_curva_porta`:** a moldura amarela virou cantaria de pedra clara. A folha da porta não existe no GLB.
- **`poco`:** o aro virou pedra clara chanfrada, sem a faixa bege que parecia tábua. As runas violeta ficam. Nó `boca` igual.
- **`meshy/telescopio`:** tripé e disco de ferro; tubo, forquilha e eixo de latão.
- **Barril do roubo → `bau_ferro`:** 0,82×0,56×0,58, pivô no centro da base, frente em +Z. Ferro, 2 cintas de latão, fecho e rebites. Sem nós.
- **Carroça:** fica como está (fora da torre).

## 5. Pátio-jardim (D048): refeito do zero
O referencial é o do jardim de `sala.gd` (centro na origem, chão em y 0). Aplique o mesmo `pivo`/`rot` de `torre.json → jardim`: (0, 11) e 124°.
- **`patio_sebes`** (7,29×1,15×7,66):
  - 3 sebes radiais (56/236/326°, r 2,6 a 4,45);
  - as 2 do corredor de chegada (146°, ±0,65 m);
  - o anel de dentro r 2,6, com as 4 passagens de 1 m abertas (meio ±11°).
  - Altura 1,15 e espessura 0,3, com folha em pixel grande (3 tons, sombra entre as folhas). Ciano e magenta só em pontos de 1 px.
- **`patio_sebe_portao`** (1,13×1,15×0,38): a sebe que sobe e fecha a passagem. Pivô no centro da base, ao longo de X. Troca a caixa `sebe_vis`.
- **`patio_canteiros`** (8,76×0,25×8,76): 4 canteiros nas faixas 161–236, 236–326, 326–416 e 56–131°, entre r 2,8 e 4,3, com borda de pedra de 0,25 m e terra escura (topo da terra em 0,12).
- **`patio_chao`** (10,40×0,20×11,40, **no mundo**, topo em y 0): cobre o retângulo do pátio (x −5,2..5,2, z 4,8..16,2).
  - Terra batida, mais caminho de lajota da porta (x ±0,65) até o anel em volta do relógio (r 1,3 a 2,5 em torno de (0, 11)).
  - Troca a caixa de terra.
- **`relogio_sol`** (2,70×0,16×2,70): disco de pedra com degrau, 12 marcas de latão, anel de latão e os 4 marcos de cor dos canteiros (violeta, vermelho, azul, pergaminho).
  - Pivô no centro: vai em (0, 11).
  - O ponteiro que gira continua sendo o `jardim/relogio_ponteiro.glb`, a 0,16 m de altura.

## 6. Observatório (o alto, 8 m)
| GLB | Medida | Nós (m) |
|---|---|---|
| `mesa_cartas` | 1,43×0,85×0,93 | lugar_carta_0..2: (−0,44 / 0 / 0,44; 0,85; 0,30) |
| `suporte_lentes` | 0,60×0,41×0,20 | lugar_lente_0..2: (−0,20 / 0 / 0,20; 0,29; 0) |
| `lente` (prova, guardar) | 0,29×0,03×0,18 (com o cabo) | — |
| `carta_estelar` (prova, guardar) | 0,50×0,08×0,19 | — |
| `astrolabio` | 0,42×0,52×0,39 | — |

- **`mesa_cartas`:** tampo de ardósia com o mapa do céu (índigo, estrelas em ponto e círculo de latão), pés de ferro, aro de latão.
- **`suporte_lentes`:** ferro com 3 forquilhas de latão; a lente fica em pé na forquilha.
- **`astrolabio`:** de latão, com 3 anéis e globo índigo, sobre pé de pedra.
- **Peças pequenas:** o astrolábio é peça de mesa e pode ir em cima da mesa de cartas. A lente e a carta são pequenas para o jogador ver de longe: considere o brilho de interação.

## 7. Janelas
- **`parede_curva_janela`:**
  - o vidro virou céu de lua (azul claro, mais claro que a parede, mais forte no alto), com estrelas em ponto;
  - caixilho de ferro em grade, com bandeira em arco;
  - parapeito de cantaria clara.
- Lê como janela, e não como a cápsula de antes.

## Não feito nesta rodada
- desgaste do piso no caminho (precisa de decal);
- folha de porta de ferro;
- remover as faces internas coincidentes de `parede_curva` (D2, achado menor: hoje escondidas);
- a captura no jogo nas posições c01–c10, que fica com o programador depois de montar.

## 8. Peças novas: escadinha em arco, estante e painel de guardar
| GLB | Medida | Nós (m) |
|---|---|---|
| `escadinha_atalho_arco` | 1,04×1,64×2,28 | base (−1,73; 0; 1,00) · topo (−1,80; 1,60; −0,88) |
| `estante_torre` | 1,24×1,80×0,42 | lugar_panela_1..3 · lugar_pote_1..6 · lugar_livro_1..10 |
| `painel_torre` | 1,30×0,80×0,10 | lugar_ferramenta_1..6 |

- **`escadinha_atalho_arco`:** sobe 1,6 m no arco de raio 2,0 m, de 150° a 206° (56°, ~1,95 m, ~39°), com 0,7 m de largura (r 1,65 a 2,35).
  - São 8 degraus vazados de chapa de ferro (espelho 0,20 m, chapa de 4 cm) e banzos de latão dos dois lados (r 1,61 e 2,39), uns 0,15 m acima do bico dos degraus.
  - O pivô fica no eixo da torre, no piso da galeria: coloque em (0; 2,4; 0) sem girar.
  - `base` está a 150°, r 2,0, y 0; `topo` está a 206°, r 2,0, y 1,6, rente à laje do laboratório.
  - Substitui a `escadinha_atalho` reta.
- **`estante_torre`:** é a `guardar/estante.glb` em pedra, com prateleiras de ardósia e cantoneiras de latão.
  - **Mesmas medidas, pivô e lugares**, com os mesmos nomes e posições, então a colisão de `_estante_arte()` serve como está: largura 1,24, altura 1,8, prateleiras com topo em 0,10 / 0,52 / 0,94 / 1,36 m, pivô no chão, no centro da face de trás, frente +Z.
  - Lugares, com as mesmas posições da `guardar/estante`:
    - `lugar_panela_1..3`: (−0,36 / 0 / 0,36; 0,10; 0,20);
    - `lugar_pote_1..5`: (−0,44..0,44; 0,52; 0,21);
    - `lugar_pote_6`: (0,42; 0,94; 0,21);
    - `lugar_livro_1..5`: (−0,48..−0,16; 0,94; 0,20);
    - `lugar_livro_6..10`: (0,16..0,48; 1,36; 0,20).
  - As classes e quantidades (livro 10, panela 3, pote 6) batem com `Sala.vagas()` com `arte_guardar`. A carta guarda como `livro` e a lente como `pote`, como está em `torre.json`.
  - Para usar: `torre.json → pecas.estante = res://assets/modelos/torre/estante_torre.glb`.
- **`painel_torre`:** é o `guardar/painel_ferramentas.glb` em ferro, com moldura, ganchos e rebites de latão.
  - Mesmas medidas, pivô (borda de baixo, centro da face de trás) e lugares: `lugar_ferramenta_1..6` em (±0,42 / 0; 0,56 e 0,23; 0,03).
  - Para usar: `pecas.painel = res://assets/modelos/torre/painel_torre.glb`.
- **As estantes curvas** (`estante_curva`, `estante_alta`, `estante_selo`) continuam com `lugar_livro_N` e `giro`, para a galeria e o selo. Quem guarda as classes da Torre é a `estante_torre`.
