# Arte da Mansão r2 (lote 2) + calçamento do pátio + raso do Porto

Todas as peças estão em `game/assets/modelos/mansao/`, feitas na Forge (sem Meshy) com a paleta `A3ma`. Na A3ma só acrescentei, no fim de `estilo_fd.py`: louça, prata, vinho, papel creme e parquet. A unidade é o metro.
- Para refazer: `bash projects/frame-and-deny-jam/constroi_mansao_r1.sh [--sem-modelo] [ma_id ...]`, na raiz da Forge.
- Lineups em luz de gala: `lineup_gala_salao_lote2.png`, `lineup_gala_provas.png`, `lineup_gala_patio.png`.
- Medidas: `medidas.json`. Métricas: `metricas_lineup.md` (lineup) e `metricas_r30_jogo.md` (capturas do r30, no jogo).
- **Estado:** nada aqui está aceito. Quem aceita é o dono.

## 1. Medido no jogo (r30, `evidencias/greybox/r30_mansao_*`, com a arte do lote 1)
| Captura | arco 90° (I1: 75–90) | frio (I2: 8–20) | massas/textura (I3: ≥ 1,4) | calmos / agitados (I4) | maior cor |
|---|---|---|---|---|---|
| P salão | 52,5 ✘ | 12,5 ✔ | 1,39 (por pouco) | 20,4 ✔ / 30,7 ✔ | 30,5 |
| M salão | 54,5 ✘ | 12,0 ✔ | 1,36 (por pouco) | 19,9 / 30,9 ✔ | 31,9 |
| M cozinha | 69,2 | 22,8 (acima) | 3,69 ✔ | 51,4 / 25,2 | 25,7 |
| M em cima | 60,6 | 14,0 ✔ | 2,05 ✔ | 48,6 / 16,2 | 46,3 |
| M escada | 48,8 | 14,3 ✔ | 2,32 ✔ | 27,0 ✔ / 38,5 ✔ | 27,1 |
| M pátio | 76,5 ✔ | 76,5 (é a noite) | 3,45 ✔ | 44,7 / 20,9 | 27,5 |

**O que isso diz e o que corrigi:**
- **No salão, o frio já passa** (12%, vindo do luar e do vidro). O que falha é o arco de matiz (I1, 52–55%) e, por pouco, massas/textura (1,36–1,39).
- **A causa é o parquet** vermelho-laranja com linha em cada régua: um segundo matiz forte, a 130° do verde, cobrindo o chão inteiro, e chiado.
- **Correção:** `piso_parquet_2x2` com a rampa nova `parquet` (escura, de pouco croma). Ficou só a junta dos quadros de 0,4 m, e o sentido das réguas passou a um tom de diferença.
  - Efeito esperado: o arco sobe (o chão deixa de contar como cor) e massas/textura passa de 1,4.
  - **Ainda não medido no jogo:** o `capturar.ps1` do estudo não tem posições da Mansão. A próxima captura do r30 confirma.
- **Cozinha:** frio de 22,8%, pouco acima da faixa, por causa da água ciano e da sombra azul. Não mexi: a ficha quer a água como contraponto. Se passar a incomodar, baixo um tom do azulejo.
- **I5 (um foco):** no salão, a lareira com moldura dourada é o ponto mais claro e mais quente da cena ✔. Na cozinha, o foco é a água da pia ✔.

## 2. Peças novas do lote 2
| GLB | Medida | Pivô | Nós (m) | Onde entra |
|---|---|---|---|---|
| `parede_janela_alta_2x55` | 2,0 × 5,5 × 0,33 | canto inferior, frente +Z (grade do kit) | `vista` (1,0; 3,10; 0,125) | Salão, paredes leste e sul: troca 1 módulo de 2 m de parede (os 3 m de baixo e os 2,5 de cima). Vão de 1,4 × 2,6 m com peitoril de mármore a 1,8 m, caixilho de verniz em grade e vidro de luar. É ela que traz o frio. Use 2 a 4 |
| `cortina_veludo` | 2,70 × 4,55 (de y 0,30 a 4,85) × 0,22 | no chão, no centro do vão da janela, frente +Z | — | Na frente de cada janela alta, encostada na parede: par de panos verde-garrafa pesados, bando com franja dourada e prendedores a 2,1 m |
| `candelabro_parede` | 0,51 × 0,44 × 0,26 | centro da base da placa, na parede, frente +Z | `chama_0_no` (−0,20; 0,42; 0,175), `chama_1_no` (0,20; 0,42; 0,175) | 4 a 6 no salão, entre as janelas e os retratos, a 1,6 m. Emissivo nas malhas `chama_0..1`, sem luz nova (o lustre é a omni do salão) |
| `placa_funcionario` | 0,33 × 0,42 × 0,05 | no prego (centro de cima), na parede | — | Fileira de 3 a 5 na parede da cozinha ou do corredor de serviço, a 1,7 m: retratinho do Barão e plaquinha com o nome |
| `carruagem` | 3,85 × 1,90 × 1,48 (com os varais) | centro da base, ao longo de X, frente +X | — | Pátio, 1 ou 2 paradas junto do portão (fora do caminho da carroça). Verniz verde com filete dourado, janelinhas de luar |
| `piso_patio_2x2` | 2,0 × 0,1 × 2,0 (topo em y 0) | canto, grade do kit | — | **Troca o parquet provisório do pátio.** Paralelepípedos de pedra quente em fiadas desencontradas, repetindo a cada 2 m |

## 3. Provas próprias e artefatos (§8 do r2)
| GLB | Medida | Verbo, destino | Cor (I8) | Nós |
|---|---|---|---|---|
| `prato` | 0,53 × 0,05 | guardar → despensa | louça branca (reservada) com manchas de vinho | — |
| `taca` | 0,19 × 0,25 | guardar → despensa | cristal | — |
| `taca_quebrada` | 0,28 × 0,12 | jogar fora → lareira, pia ou boca | cristal (pé + 3 cacos) | — |
| `bandeja` | 0,45 × 0,04 × 0,30 | guardar → despensa | prata | — |
| `castical` | 0,17 × 0,27 | guardar → aparador | prata, vela creme | — |
| `talher` | 0,42 × 0,02 × 0,12 | guardar → aparador | prata, fita vinho | — |
| `pasta_apolices` | 0,33 × 0,07 × 0,24 | guardar → estante de pastas | creme, fita e lacre vinho | — |
| `bengala` | 0,95 × 0,07 | guardar → bengaleiro | madeira, castão de latão | — |
| `pano_chamuscado` | 0,40 × 0,02 × 0,30 | queimar → lareira | creme xadrez verde, borda queimada com brasa | — |
| `guardanapo_queimado` | 0,25 × 0,02 × 0,25 | queimar → lareira | creme, borda queimada | — |
| `papelada` | 0,47 × 0,04 × 0,25 | queimar → lareira | creme com linhas, um canto chamuscado | — |
| `trofeu` | 0,38 × 0,35 × 0,26 | artefato | ouro, pedestal de verniz | `etiqueta` (0; 0,05; 0,12) |
| `busto_barao` | 0,33 × 0,49 × 0,20 | artefato | ouro (cartola e bigode escuros), pedestal de mármore | `etiqueta` (0; 0,0375; 0,10) |
| `apolice_emoldurada` | 0,35 × 0,45 × 0,17 | artefato (Apólice nº 0001) | moldura de ouro, papel creme, selo vinho | `etiqueta` (0; 0,075; 0,025) |

- **Contraste (I8):** a louça branca e o papel creme sobre o parquet novo (L* ~10–15) ficam a ΔL* ≥ 50. O vinho fica sobre creme ou prata, e o ouro sobre verde. Só confirmado no lineup; falta medir no jogo.
- **Vinho derramado e cacos de louça:** seguem por reuso (`provas/vinho.glb`, `provas/cacos_ceramica.glb`), como pede o r2.

## 4. Os 3 pontos fracos do lote 1
- **Lateral da escadaria:** agora é painel almofadado como o lambri (moldura escura, almofada um tom acima), sem a linha de emenda de cada degrau. A escada de serviço também.
- **Espelho da lareira:** menor (1,2 × 1,0 m), com a moldura dourada larga em volta (0,28 m de cada lado).
- **Pedra da fachada:** blocos 2× maiores e variação só para baixo. No lineup do pátio, os agitados caíram de **22,1% para 13,5%**, e massas/textura subiu de 2,91 para 3,76.

## 5. Porto: o raso mais verde (D066, teste `porto_agua_x_moinho`)
- **Cor:** só mudei a cor. Acrescentei no fim de `estilo_fd.py` a rampa `mar_raso`, girada −14° no CIELAB, com L* +2. Os scripts `porto_*` não foram editados.
- **Arquivos:** rodei o `porto_agua.py` sem mudança e copiei só os `agua_raso*.png` para `game/assets/modelos/porto/agua/`. O `agua_mar*` saiu byte a byte igual.
- **Na textura** (todos os 4 quadros): matiz **170,2° → 156,2°**, L* **61,1 → 63,1**.
  - Na captura em que tu mediste 166° e L* 70, a captura dava ~4° a menos e 9 L* a mais que a textura.
  - Com o mesmo desvio, o esperado no jogo é ~152° e L* ~72: ≤ 160° ✔ e ≥ 70 ✔. A diferença para o canal do Moinho (188°) vai de ~22° para ~36°.
- **Falta confirmar:** o teste `porto_agua_x_moinho` na captura lado a lado.
- **Antes:** os PNG antigos ficaram em `raso_antes/`.
- **Se o raso entrar assado num GLB:** o `porto_montagem.py` lê do cache dele, então a frente do Porto precisa rodar a montagem de novo.

## 6. O que ficou fraco (1 volta de crítica)
- **Taça:** o cristal usa a rampa `vidro` do A3, que sai verde-água. Lê como vidro, mas é menos cristal do que eu queria.
- **Candelabro e placa:** pequenos (0,5 e 0,4 m). Na parede de 5,5 m, eles precisam estar em grupo para contar.
- **Cortina:** é escura (veludo verde sobre papel verde). O bando dourado a separa da parede, mas o volume dos panos depende da luz.
- **Carruagem:** forma de caixa (sem curva de mola nem lanterna). Para o pátio de fundo, basta.
- **Parquet novo:** ainda não visto no jogo. Se ficar escuro demais para as provas escuras (bengala, cartola do busto), subo um tom.

## Para o programador
- Montar as peças do §2 nos lugares indicados. O piso do pátio troca o parquet provisório.
- Emissivo: `chama_*` dos candelabros e o vidro da `parede_janela_alta` (luar leve; opcional, a cor já é fria).
- Provas: os 14 GLB novos do §3 nas listas de prova da Mansão. Os artefatos têm o nó `etiqueta`.
