# Arte do Porto r2 (lote 2): armazém, o quente do cais, G0 do G e correções (25/11)

**Estado: gerado e medido pelo produtor. Não montado no jogo, não visto pelo dono, sem crítica isolada.** As notas da seção 7 são minhas, na luz de verão do lineup; valem como pré-filtro.

- **GLB:** `game/assets/modelos/porto/`, agora 31 (19 do lote 1 repintados + 12 novos). Água em `porto/agua/`, céu em `porto/fundo/`.
- **Refazer:** `bash projects/frame-and-deny-jam/constroi_porto_r1.sh` e `PORTO_RODADA=r2 bash projects/frame-and-deny-jam/lineups_porto_r1.sh`, na raiz da Forge.
- **Nesta pasta:** `lineup_verao_*.png` (14), `montado_verao_*.png` (14: 7 câmeras × 2 marés), `medidas/metricas.md`, `texturas.md`, `medidas.json`, `nos.json`.
- **Antes:** o lote 1 de verão está em `../r1/` (capturas e medidas).
- **Meshy:** não usei. 0 créditos, nada lançado no `custo.md`.

## 1. Resultado contra o pedido
| Pedido | Resultado | |
|---|---|---|
| Quente ≥ 25% com o azul predominante | **não cheguei.** Nas vistas abertas do cais o quente foi de 2–8% para **19–24%** (4 vistas entre 19 e 24%). Em 2 vistas debaixo do toldo passou do ponto (57–63%, o quente vira predominante). Dentro do armazém e de longe fica em 5–11% | parcial |
| Caixote × piso ΔL* ≥ 25 | **27** (era 20) | feito |
| Vinho × vermelho de boia | vinho novo `#5e1438` (rampa `vinho_porto`): ΔL* 28 contra o vermelho de boia (meta 25) e ΔL* 41 contra o piso (meta 30). A mancha em si é do lote das provas | cor entregue |
| I6 no vão, na varanda e no cais | **cais passa** (2,00 / 38). Varanda 2,86 / 47 e vão 3,51 / 64 **continuam falhando** | parcial |
| Mar × Moinho | mar fundo a **59°** de matiz do canal do Moinho (era 5°); mar raso a 44°. No PNG: matiz 270 contra 215 | feito no matiz |
| Peças de greybox que faltavam | trapiche, prancha e a coca que se pisa (convés, castelo com rampa, amurada) | feito, coca em caixa |
| Notas na luz de verão | seção 7 | feito |

**Por que o quente não fechou em 25%:** a cal e a tábua têm pouca croma e, com o ambiente azulado do verão, medem quase neutras. O que conta como quente na medida é telha, lona ocre, caixote e corda. O telhado só aparece de fora e de longe. Para subir sem pintar tudo de amarelo, o caminho é mais massa de lona e de telha na altura do olho (toldos nos 2 lados do cais, beiral baixo), ou ambiente menos azul. Isso é montagem e luz, não textura.

## 2. O que mudou na paleta (bloco do Porto, no `estilo_fd.py`)
| Material | Lote 1 (verão) | Lote 2 | Por quê |
|---|---|---|---|
| `cal` | `#dcd6c6` | `#e4d2aa` (0..5: `#746a54` `#a6987a` `#ccbc98` `#e4d2aa` `#f0e2c0` `#f8f0da`) | cal quente de verdade, C* ~22 |
| `tabua_sal` | `#9e9686` | `#aa926e` (`#4a3e30` `#6e5c44` `#8e785a` `#aa926e` `#bea682` `#d6c4a2`) | piso puxado para o quente |
| `caixa` | `#7c5e44` | `#684e36` (`#201812` `#382a1e` `#503c2a` `#684e36` `#826548` `#a68662`) | ΔL* 27 contra o piso |
| `mar` | turquesa `#1e6e7c` | azul profundo `#144876` (`#0c2c4e` `#144876` `#1c5e92` `#2a78aa` `#4a9cc4` `#f0ecdc`) | sair da família do canal do Moinho |
| `mar_raso` (novo) | era o tom 3 do `mar` | verde-claro `#40ac8c` (`#186a5c` `#24866e` `#30987e` `#40ac8c` `#68c8a8` `#f0ecdc`) | raso e fundo com matiz diferente |
| `telha_porto` (novo) | — | `#3a1c14` `#62301e` `#8a482c` `#b0623c` `#cc8254` `#e8ae80` | telhado |
| `lona_ocre` (novo) | — | `#4a3414` `#7a5820` `#a67c2e` `#c89a3e` `#deb65a` `#f0d68a` | toldo e lona da carga, com listra creme |
| `portao` (novo) | — | `#2c221c` `#4a3a2e` `#6a5440` `#866c52` `#a08666` `#c2aa88` | portão e amurada, com tinta turquesa desbotada por cima |
| `vinho_porto` (novo) | — | `#16040c` `#2e0a1c` `#46102a` `#5e1438` `#7c2450` `#b05a80` | prova: vinho mais escuro e mais roxo |

Na arquitetura, a estrutura de madeira subiu um tom, a estaca deixou de escurecer debaixo d'água e o ruído caiu (0,22 → 0,12), para acalmar a I6. A cal do vão agora descasca em madeira clara, não escura.

## 3. Peças novas, medidas e nós
| GLB | Medida L × A × P | Tri | px/m | Pivô | Nós |
|---|---|---|---|---|---|
| `parede_2x3` | 2,00 × 3,00 × 0,28 | 36 | 32 | centro da base; ao longo de X | — |
| `parede_janela_2x3` | 2,00 × 3,00 × 0,34 | 144 | 32 | idem | — |
| `parede_portao_2x3` | 2,00 × 3,00 × 0,32 | 240 | 32 | idem | — (folhas fechadas, vão de 1,24 × 2,3 m) |
| `telhado_agua` | 2,00 × 1,63 × 3,35 | 132 | 32 | eixo do galpão, no topo da parede (y 3,0); desce para −Z | — |
| `tesoura` | 0,16 × 1,2 × 6,0 | 72 | 32 | igual ao do telhado | — |
| `toldo_lona` | 4,06 × 2,36 × 2,6 | 312 | 64 | centro, no piso; frente (baixa) em −Z | — |
| `pilha_caixotes` | 2,1 × 0,88 × 0,81 | 432 | 64 | centro da base | — |
| `varal_rede` | 2,8 × 2,1 × 0,26 | 456 | 64 | centro, no piso; ao longo de X | — (a malha é recorte de alpha) |
| `rolo_corda` | 1,0 × 0,3 × 0,76 | 232 | 64 | centro da base | — |
| `trapiche` | 2,4 × 2,7 × 4,0 | 376 | 32 | centro do topo; ao longo de Z | `devolucao` (0,55; 0; −1,2) |
| `prancha` | 1,02 × 1,35 × 3,29 | 120 | 32 | meio da ponta de baixo; sobe para −Z | `base` (0; 0; 0), `topo` (0; 1,2; −3,29) |
| `coca_conves` | 4,43 × 3,6 × 10,4 | 432 | 32 | meio da popa, no nível do cais; proa em −Z | `portalo_1` (−2,2; 1,2; −1,5), `portalo_2` (−2,2; 1,2; −5,0), `devolucao` (1,2; 1,2; −3,0) |

- **Telhado:** uma água por módulo de 2 m. A outra água é a mesma peça girada 180°. Cumeeira 1,25 m acima do frechal, beiral em z ∓3,35.
- **Paredes:** rodapé de cantaria de 0,5 m, pano de cal com a base suja que clareia subindo, frechal de madeira. A janela tem moldura, peitoril e 2 barras de ferro.
- **Coca:** é a parte que se pisa, com casco em caixa até o patamar (−1,0). Convés a 1,2 m (4,1 × 5,85 m), castelo a 1,6 m (4,1 × 2,5 m), degrau de 0,4 m, rampa de 0,9 m a boreste, amurada de 1,0 m, 2 portalós de 1 m a bombordo, proa em bico. No mundo: (20,6; 0; −4,5). O casco de verdade continua no lote do G.
- **Prancha × planta:** a prancha tem 3,29 m de projeção e o vão entre o trapiche (x 18) e a coca (x 18,4) é de 0,4 m. Na cena de teste ela atravessa o trapiche. O conceito precisa dizer por onde ela corre (ao longo do trapiche?) ou encurtá-la.
- **Varal de rede:** o GLB sai com textura de alpha recortado; confira se o material importa como `alpha scissor`.

## 4. Onde as peças novas entram (cena de teste, `porto_montagem.py`)
- **Armazém:** paredes em z −3 (x −9,5 e −2,5, dos lados do vão de carga), em z 3 (x −9..1, com 2 janelas e o portão em x −5, giradas 180°), em x −10 (z −2, 0, 2, giradas 90°) e uma em x 2. Telhado em x −9..1 de 2 em 2 m, y 3,0, nas 2 águas. Tesouras em x −6 e −2.
- **Cais:** toldo em (9; 0; 0,2) sobre o estrado, pilhas em (12,6; 0; −1,3) e (5,2; 0; 0,5), rolos em (5,6; 0; −2,1) e (11,4; 0; 0,6), varal em (14,6; 0; 0,7).
- **G:** trapiche em (16,8; 0; −5) e (16,8; 0; −9), coca em (20,6; 0; −4,5), pranchas giradas −90° com a base em (15,11; 0; −6) e (15,11; 0; −9,5).
- A cena não tem a rua: de fora, o armazém aparece sobre estacas. É a montagem de teste, não a peça.

## 5. Água e céu
- **Água:** mesmos arquivos e mesma ordem do lote 1 (`agua_mar_0..3`, `agua_raso_0..3`, folhas, `espuma_batida_0..3`); mudou a cor. Fundo azul profundo, raso verde-claro, brilhos e espuma em `#f0ecdc`. O `LEIA-ME.md` da pasta foi atualizado.
- **Céu:** o mesmo de verão; o mar abaixo do horizonte acompanhou as cores novas.
- **Lama × mar raso:** ΔL* 5. Separam por croma (9 × 39) e matiz (55°), não por valor. Só se encontram na virada da maré.

## 6. Medidas contra I1–I10 (14 capturas, luz `--lab-luz=verao`)
| Regra | Lote 1 (10 vistas, sem armazém) | Lote 2 (14 vistas) | |
|---|---|---|---|
| I1 arco de 90° (75–90%) | 1 de 10 | **7 de 14** (76–89%); 5 acima de 90%; 2 abaixo (toldo) | melhorou |
| I2 contratemperatura (8–20%) | 1 de 10 | **5 de 14**; mais 3 a 21–24% | melhorou |
| I3 massas/textura (≥ 1,4) | 10 de 10 | 14 de 14 (1,47–4,09) | passa |
| I4 calmos / agitados | 2 de 10 | **1 de 14**; agitados 23–58% | **não fechou** |
| I5 um foco | vermelho 0,5–2,7% | acento 0,6–16,6%; na faixa de 2–5% em 6 de 14, mas o acento agora inclui lona e telha | **não é um foco só** |
| I6 arquitetura | 3 falhavam | passam cais, carreira, trapiche, telhado, tesoura, lama; **falham** vão (3,51 / 64), varanda (2,86 / 47), prancha (2,40 / 42), paredes (faixa 50–58), coca (faixa 62) | parcial |
| I9 nenhuma cor > 35% | 8 de 10 | 12 de 14 | passa |
| I10 × outros cenários | 10 de 10 | azul ~210, L* p50 60–84 | passa |

- **I4:** o que agita é o mar longe (brilhos e marolas sem mipmap), as juntas do piso e a sombra do telhado e da grade no chão. Não testei com mipmap.
- **I5:** a brasa da caldeira é pequena na tela. Para ser o foco único ela depende do emissivo e da luz do programador; a textura não resolve.
- **I6 nas paredes:** a falha é de faixa de L*, não de ruído (vizinho 0,72–1,28): a cal clara e o frechal escuro estão no mesmo atlas. A regra foi calibrada em cenários escuros.

## 7. Notas peça a peça na luz de verão (do produtor)
| Peça | Nota | Observação |
|---|---|---|
| `regua_mare` | 88 | lê de longe; a cal quente separa do céu |
| `boia_sino` | 87 | |
| `bote` | 86 | o rombo lê; casco cinza-azulado ficou menos pesado |
| `estacas_fita`, `estacas_cabo` | 86, 86 | |
| `caldeira_breu` | 85 | de dia a brasa perde força; precisa do emissivo |
| `caixote`, `caixote_marcado` | 86, 86 | agora separam do piso |
| `pilha_caixotes` | 85 | a lona lê; os caixotes de baixo são simples |
| `toldo_lona` | 84 | lona reta, sem barriga |
| `varal_rede` | 85 | malha recortada funciona; boias de vidro azuis demais |
| `rolo_corda` | 82 | 3 discos empilhados; de perto não lê como corda enrolada |
| `parede_2x3`, `parede_janela_2x3` | 84, 85 | base suja boa; pano liso demais |
| `parede_portao_2x3` | 85 | tinta desbotada lê |
| `telhado_agua` | 85 | fiadas em degrau leem de longe |
| `tesoura` | 83 | correta e simples |
| `varanda`, `carreira`, `cais` | 85, 85, 84 | |
| `vao_carga` | 84 | pau de carga lê; cal descascada ainda manchada |
| `grade_varanda` | 83 | fina de longe |
| `lampiao_poste`, `lampiao_parede` | 85, 83 | |
| `ponto_devolucao`, `estrado_carga` | 85, 84 | |
| `trapiche`, `prancha` | 84, 83 | |
| `coca_conves` | 74 | **reprovada como arte:** é caixa. Serve de greybox na medida; o casco vem no lote do G |
| `baixio`, água, céu | 84, 84, 86 | a água não foi vista em movimento |

Abaixo de 85: toldo, rolo, parede lisa, tesoura, cais, vão, grade, lampião de parede, estrado, trapiche, prancha, baixio, água e a coca. Vão e grade já tiveram 2 voltas no lote 1: a 3ª depende do dono.

## 8. O que ficou fraco ou por fazer
1. **Quente em 19–24%, não 25%.** Depende de montagem e de luz (seção 1).
2. **I4 e I5 não fecharam.**
3. **Vão e varanda ainda falham a I6.**
4. **Coca em caixa** e **prancha que não cabe** entre o trapiche e a coca.
5. **Cena de teste sem a rua e sem pilares** entre as naves.
6. **Nada visto no jogo;** a luz do lineup é uma aproximação (sol 1,0 a 64°, ambiente azulado 0,6).
7. Ainda faltam do conceito: piso próprio do armazém (usei o módulo do cais), pilar e viga, banca, guindaste, barris, painel de ganchos, provas, escondidos, gaivota, mastro e casco da coca.

## Linhas para o DEVLOG
- **Arte do Porto, lote 2:** 12 GLB novos em `game/assets/modelos/porto/`: 3 paredes de cal com rodapé de pedra (lisa, janela, portão), água de telhado de telha de barro, tesoura, toldo de lona ocre, pilha de caixotes com lona, varal de rede com boias, rolo de corda, trapiche, prancha e a coca que se pisa (casco em caixa). Sem Meshy: 0 créditos.
- **Paleta do Porto r2:** cal e tábua mais quentes, caixote mais escuro (ΔL* 27 contra o piso), mar fundo azul profundo e raso verde-claro (59° e 44° de matiz do canal do Moinho), mais telha, lona ocre, portão e o vinho novo das provas `#5e1438` (ΔL* 28 contra o vermelho de boia). As 19 peças do lote 1 foram repintadas pelo script.
- **Medida do lote 2:** 14 capturas da cena montada. I1 passou de 1 para 7 vistas e I2 de 1 para 5; I3, I9 e I10 passam. O quente ficou em 19–24% nas vistas do cais (meta 25%); I4 e I5 não fecharam; vão, varanda, prancha, paredes e coca falham a I6. Nada montado no jogo nem visto pelo dono. Relatório em `conceito/rodadas/porto/r2/RELATORIO-ARTE.md`.
- **Pendência de conceito:** a prancha de 3,5 m não cabe no vão de 0,4 m entre o trapiche e a coca.
