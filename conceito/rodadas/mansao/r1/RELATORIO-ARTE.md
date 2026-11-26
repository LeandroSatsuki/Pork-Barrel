# Arte da Mansão r1 (lote 1: greybox do P e do M, mansao-r2.md)

São 34 GLB em `game/assets/modelos/mansao/`, todos feitos na Forge com a paleta nova `A3ma` (só acrescentada ao fim de `estilo_fd.py`). A unidade é o metro. Para refazer, rode `bash projects/frame-and-deny-jam/constroi_mansao_r1.sh [--sem-modelo] [ma_id ...]` na raiz da Forge.

- **Meshy:** não usei. A ferramenta não está nesta sessão, e gerar precisaria do sim do dono. O lustre e o relógio saíram na Forge, e o busto fica para o próximo lote. Nenhum crédito gasto, nada no `custo.md`.
- **Lineups em luz de jogo** ("gala": luar fraco no ambiente e luz quente de vela): `lineup_gala_salao.png`, `lineup_gala_superficies.png`, `lineup_gala_cozinha.png`, `lineup_gala_patio.png` e `lineup_gala_escadas_escritorio.png`.
- **Métricas:** `metricas_lineup.md`. Medidas: `medidas.json`.

## Superfícies (kit; mesma grade e pivôs do kit da Forja: canto inferior, frente +Z)
| GLB | Medida | O que é |
|---|---|---|
| `parede_2x3`, `parede_porta_2x3`, `parede_janela_2x3` | 2,0 × 3,0 × 0,30–0,35 | Salão: lambri verde-garrafa em almofadas até 1,2 m, friso dourado, papel de parede um tom abaixo com damasco em losango (ouro só em pontos) e cornija de verniz escuro em cima |
| `parede_sup_2x25` | 2,0 × 2,5 × 0,33 | Faixa de cima do salão. Empilhe em y 3,0 sobre a de 3 m para chegar aos 5,5 m. Papel e cornija |
| `parede_cozinha_2x3`, `parede_cozinha_porta_2x3` | 2,0 × 3,0 | Ardósia escura até 1,2 m, friso de cobre, azulejo creme em cima (só acima de 1,2 m, como pede a ficha) e cornija escura |
| `piso_parquet_2x2` | 2,0 × 0,1 × 2,0 (topo em 0) | Salão e andar de cima: parquet escuro em quadros de 0,4 m |
| `piso_ardosia_2x2` | idem | Cozinha: lajes de 0,5 m |
| `teto_2x2` | 2,0 × 0,4 × 2,0 | Caixotão verde com borda dourada fina entre 2 vigas de verniz escuro (lição D062: a estrutura tem contraste próprio) |
| `laje_cima` | 7,0 × 0,3 × 3,5 (topo em 0; pivô no canto x 0, z 0) | Galeria + escritório, a 3,0 m. Parquet em cima e caixotão verde embaixo |

## Salão
| GLB | Medida | Pivô | Nós (m) | Onde entra |
|---|---|---|---|---|
| `lareira_gala` | 2,6 × 2,6 × 0,62 | centro da base, costas em z 0 | `boca` (0; 0,40; 0,40) · `fogo` (0; 0,20; 0,23) · `console` (0; 1,20; 0,25) · `copinho` (0,80; 1,20; 0,35) | Parede norte do salão, x 0,8..3,2 (centro em x 2,0). É o único fogo da casa: mármore com veios, brasas pintadas na lenha e espelho com moldura dourada |
| `mesa_banquete` | 4,0 × 0,76 × 1,2 | centro da base | — | No meio do salão. Toalha verde com filete dourado |
| `escadaria_gala` | 4,43 × 4,06 (corrimão) × 1,33 | `pe` | `pe` (0; 0; 0,65) · `topo` (−4,40; 3,00; 0,65) | Parede norte: pé em x 0,4, sobe para −X até a parede oeste (3,0 m em 4,4 m, 34,3°, 17 degraus de 0,176 m). Base fechada, degraus de mármore com passadeira verde e varetas douradas, balaustrada do lado aberto (+Z) |
| `balaustrada_1m` | 1,0 × 1,0 × 0,15 | centro da base, ao longo de X | — | Borda da galeria (módulos de 1 m) |

## Cozinha
| GLB | Medida | Pivô | Nós (m) | Onde entra |
|---|---|---|---|---|
| `bancada_pia_a` | 2,1 × 1,8 (com o azulejo de trás) × 0,9 | centro da base, costas em z 0, ao longo de X | `agua_no` (0; 0,86; 0,45) · `boca_linha` (1,05; 0,86; 0,45) · `saida` (−1,05; 0,86; 0,45) | Pia corrida: armário de verniz, tampo de ardósia e calha de cobre com a água (malha `agua`; ponha o material de água do canal do Moinho). A saída fica na ponta −X, junto do monta-pratos |
| `bancada_pia_b` | 1,6 × 1,8 × 0,9 | idem | os mesmos, em ±0,80 | Depois da passagem do meio |
| `monta_pratos` | 0,9 × 5,5 × 0,85 | centro da base, frente +Z | `boca_baixo` (0; 0,90; 0,55) · `boca_cima` (0; 3,90; 0,55) · `tampa_no` (0; 4,48; 0,77) · `moldura_no` (0; 1,50; 0,85) | Ponta oeste da pia (x ≈ −11,1). Duto de verniz com as 2 bocas emolduradas em latão: a de baixo na cozinha (0,9 m) e a de cima no escritório (piso a 3,0 m, boca a 3,9 m) |
| `fogao_fechado` | 1,65 × 2,8 (chaminé) × 0,86 | centro da base | `chapa_no` (−0,25; 1,00; 0,40) · `panela_vapor` (0,35; 1,25; 0,40) | Cozinha, contra a parede. Ferro escuro com panela de cobre |
| `escada_servico` | 4,4 × 3,0 × 1,0 | `pe` | `pe` (0; 0; 0,5) · `topo` (−4,40; 3,00; 0,5) | Atrás da parede norte da cozinha, sobe para −X |
| `quadro_campainhas` | 0,95 × 0,65 × 0,13 | centro da base, na parede, frente +Z | `lampada_1..3_no` (−0,275 / 0 / 0,275; 0,38; 0,11) · `plaquinha_1..3_no` (mesmo x; 0,15; 0,07) | Na cozinha, à vista da porta. As 3 lâmpadas grandes (Ø 0,24 m) são as malhas `lampada_1..3`: ponha emissivo por estado da ala |
| `porta_onda_100`, `_160`, `_200` | vão de 1,0 / 1,6 / 2,0 × 2,4 (com trilho e batentes: 2,21 / 3,41 / 4,21 × 2,66) | centro da base do vão, ao longo de X | `folha` (anime: a folha corre para +X) · `fresta_luz` (0; 0,0125; 0) · `sineta` (−metade do vão − 0,05; 2,58; 0) · `lampada_no` (0; 2,60; 0,11) | Portas de onda do M. Folha de verniz com almofadas e vidro fosco em cima. A fresta de luz (malha `fresta`) e a lâmpada (malha `lampada`) são para emissivo |

## Consertos vivos (nós irmãos `estado_estragado` e `estado_consertado`; alterne o `visible`)
| GLB | Medida | Estragado | Consertado | Nós (m) |
|---|---|---|---|---|
| `aparador_cristaleira` | 1,85 × 1,90 × 0,54 | porta direita de vidro pendurada torta na dobradiça | portas fechadas; as prateleiras têm filete dourado | `porta` (0,40; 1,375; 0,41) · `dobradica` (0,80; 1,625; 0,41) · `lugar_prata_1..4` (±0,40; 1,20 e 1,50; 0,225), **só no consertado** |
| `lustre_gala` | 1,51 × 1,27 × 1,50 (desce do gancho) | torto 12°, 8 velas apagadas com pavio escuro | reto, 8 chamas (malhas `chama_0..7`: emissivo) | `velas` (0; −0,81; 0). O pivô fica no gancho do teto: pendure no centro do salão a ~5,3 m |
| `guincho_lustre` | 0,47 × 0,50 × 0,30 | (peça única) | | `manivela` (0,175; 0,25; 0,16). Parede oeste do salão, a 1,2 m |
| `retrato_barao` | 1,02 × 1,62 (inclui a queda do torto) × 0,19 | torto 20° no prego, com um canto da moldura caído | no prumo | `moldura` (0; −0,65; 0,075) · `prego` (0; 0; 0,02). Pivô no prego, a ~2,4 m: o quadro fica para baixo. Parede oeste, junto do aparador |
| `relogio_pendulo` | 0,65 × 2,20 × 0,76 (com a porta aberta) | parado, porta do pêndulo aberta | porta de vidro fechada; anime o nó `pendulo` (gira em Z) | `pendulo` (0; 1,50; 0,25) · `porta` (0,20; 1,05; 0,36). Parede sul, junto da porta da frente |

## Guardar e escritório
| GLB | Medida | Nós (m) | Onde entra |
|---|---|---|---|
| `bengaleiro` | 0,50 × 1,77 × 0,48 | `lugar_bengala_1..3` (raio 0,15, y 0,075) | Salão, junto da porta |
| `escrivaninha_barao` | 1,65 × 1,24 × 0,80 | `artefato` (0; 0,785; 0,40) · `copinho` (−0,50; 0,785; 0,55) · `abajur` (0,55; 1,19; 0,20) | Escritório, **contra a parede**. Abajur verde: estragado com a cúpula caída no tampo, consertado com a cúpula no lugar (emissivo na `cupula`) |
| `estante_pastas` | 1,65 × 1,80 × 0,41 | `lugar_pasta_1..4` (±0,35; 0,65 e 1,20; 0,20) | Escritório. Verniz escuro com filete dourado. Feita nova, no lugar do reuso da `guardar/estante.glb` |

## Pátio de chegada (sem provas)
| GLB | Medida | Nós (m) | Onde entra |
|---|---|---|---|
| `fachada` | 8,2 × 6,5 × 0,53 | `janela_1..4_no` (±2,40; 2,25 e 4,75; 0,42) · `porta_no` (0; 0; 0,25) | Frente do salão vista do pátio (centro em x 0, z 3,5, frente +Z). Pedra quente em blocos, porta de verniz e 4 janelas douradas: as malhas `janela_1..4` são para emissivo |
| `portao` | 3,67 × 2,92 × 0,38 | — | Na entrada do pátio (vão de 3 m) |
| `lampiao` | 0,30 × 2,75 × 0,30 | `luz` (0; 2,45; 0) | Pátio, 1 ou 2. O vidro é dourado: emissivo, sem luz real (o pátio não tem omni) |

## Métricas no lineup (luz de gala, `metricas_lineup.md`)
| Lineup | maior cor % | calmos / agitados % | massas/textura | L* p50 |
|---|---|---|---|---|
| salão | 45,5 | 81 / 11 | 2,93 | 9,6 |
| superfícies | 37,4 | 77 / 5 | 3,18 | 9,6 |
| cozinha | 41,5 | 81 / 8 | 4,14 | 9,7 |
| pátio | 49,5 | 55 / 22 | 2,91 | 11,2 |
| escadas e escritório | 41,7 | 80 / 5 | 2,02 | 9,6 |

- **O lineup não é a sala:** mais da metade da tela é chão e céu de cor única. A "maior cor" e o quente/frio (0–3% de frio, por causa da luz quente do lineup) só valem medidos no jogo, com o luar pelas janelas.
- **O que o lineup já mostra:** massas largas (massas/textura ≥ 2), poucos agitados e ouro só em fio e ponto. O acento está bem abaixo de 10%.
- **I5, um foco:** a lareira acesa é a área mais clara e mais saturada do salão.

## O que ficou fraco (1 volta de crítica)
1. **Verniz:** com as massas grandes, a madeira saía laranja e manchada como camuflagem. Corrigi: tirei as massas dos móveis e baixei a madeira um tom. Ainda assim, a alma da escadaria lê como tábuas verticais (um bloco por degrau). Se incomodar, uma lateral lisa resolve.
2. **Vidro e espelho:** saíam em manchas. Agora têm reflexo em faixa diagonal, o que lê melhor, mas o espelho da lareira é grande e escuro.
3. **Lustre e relógio da Forge:** a forma é simples (braços em barra, caixa reta). Se o dono liberar o Meshy, são os primeiros candidatos, como o r2 já prevê.
4. **Fachada:** a pedra tem muito contraste de bloco a bloco. É o lineup mais agitado (22%) e pode baixar um tom.
5. **Quadro de campainhas:** os 3 nós `lampada_*_no` ficaram 0,01 m abaixo do centro das lâmpadas (aumentei o raio depois). Sem efeito para o emissivo, que vai na malha.
6. **Não feito neste lote:**
   - prioridade 1 do r2: `janela_alta`, carruagem, busto, provas próprias, cortina de veludo, candelabro de parede, placas "Funcionário do Mês";
   - reuso retexturizado de terceiros: `deposito/prateleira_alta`, `quintal/muro_2m` e `chao_terra` (não são meus; o portão e o lampião foram feitos novos).

## Para o programador
- Emissivo nas malhas `chama_*` (lustre consertado), `lampada_*` (quadro e portas), `fresta`, `cupula` (abajur), `janela_*` (fachada) e `vidro` (lampião). Respeitar o teto de 5 omni da casa.
- Água: a malha `agua` da bancada recebe o material de água animada do canal do Moinho.
- Estados: alternar `estado_estragado` e `estado_consertado`. No aparador, os `lugar_prata_*` só existem no consertado.
