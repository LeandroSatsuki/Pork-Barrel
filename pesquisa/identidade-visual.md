# Identidade visual por cenário — estudo de direção de arte (D054)

Pesquisador isolado, 25/11/2026. **Estudo e proposta: nada foi mudado no jogo nem nos modelos.** Segue `game-art-director`, `critico-de-arte` (com o `aprendizado.md`) e `composicao-de-cenario`.

**O que o dono pediu (D054):** cada cenário com cor predominante, cores de contraste, complementares e ambientação. A sala principal da Forja é a referência. O Moinho "só é cor de madeira... sua vista embaralha tudo". A Torre precisa de elementos decorativos. Lá fora não pode parecer o void. "Não tô falando pra gente mudar tudo, tô falando pra gente ver o que pode agregar."

**Resposta em 5 linhas:**
1. A Forja **não** funciona por ter muitas cores: 85% dela está num arco de 90° de matiz. Funciona porque tem **massas de valor**, **um foco só** (o fogo: 2,8% da tela, a única coisa clara) e **um contraponto frio** (11%).
2. O Moinho embaralha porque a textura fala mais alto que as massas: a parede dele tem **10× o contraste de pixel** da parede da Forja, 83% da tela é "agitada", 2% é descanso, 96% é quente e o acento é 0,0%.
3. A Torre tem o defeito oposto: identidade de matiz ela tem, mas 63% da tela é calma, 97% é escura (metade abaixo de L* 2) e o acento é 0,0%. Falta o que olhar.
4. O lado de fora da Forja já lê como mundo (vila, muro, céu pintado). O da Torre é uma cor só em 60% da tela: é o void do dono.
5. Dá para resolver agregando: um lote pequeno de arte por cenário, 4 ajustes de luz e textura do programador, e um "anel de mundo" de 3 PNG por cenário.

---

## 0. Como foi medido

- **Capturas:** jogo nativo (`BUILD r23c`), Godot 4.6.2, Movie Maker 640×360, luz do jogo, `--lab-jump=local --lab-cenario=<c> --lab-dia=2 --lab-seed=7 --lab-pos=…` e mira pelo LabProbe. Posições em `identidade-visual/capturas.json`; refazer com `identidade-visual/capturar.ps1`. Nada foi escrito em `game/`.
- **Medidas:** `identidade-visual/medir.py` (Pillow + NumPy), fora das caixas do HUD. Saída em `metricas.md` e `metricas.json`; captura com a faixa de cores em `identidade-visual/paletas/`.
- **Texturas:** `identidade-visual/medir_textura.py` lê os PNG de parede, piso e teto dos kits (`texturas.md`).

| Medida | O que diz |
|---|---|
| Arco de 30° / de 90° | % dos pixels com cor (C* > 8) dentro do maior arco de matiz. Mede "tudo no mesmo matiz" |
| Quente / frio | % dos pixels com cor em 330°–90° / em 150°–300° |
| Acento | % da tela com matiz a mais de 90° do dominante **e** saturado (C* > 25) |
| Escuro / médio / claro | % da tela com L* < 25 / 25–60 / ≥ 60 |
| Calmos / agitados | % dos blocos de 16 px com desvio de L* < 2,5 / > 8. Descanso × detalhe |
| Chiado | diferença média de L* entre pixels vizinhos |
| **Massas/textura** | variação de L* **entre** blocos ÷ variação **dentro** dos blocos. É o "apertar os olhos" em número: **abaixo de 1,0 a textura fala mais alto que as formas** |

**Limites da medida:** uma captura por ponto de vista, semente 7, tamanho G, 3 s depois de entrar. As provas (manchas, restos) estão na cena e entram na conta. A mão do jogador (≈1% da tela) também.

---

## 1. Diagnóstico por cenário

### Tabela geral (12 capturas)

| Captura | Matiz dominante | Arco 30° | Arco 90° | Quente/frio | Acento | L* p5/p50/p95 | Escuro/médio/claro | Calmos | Agitados | Chiado | Massas/textura |
|---|---|---|---|---|---|---|---|---|---|---|---|
| **Forja, oficina (referência)** | vermelho 3° | 68% | 85% | 81/11 | 1,3% | 0/9/34 | 89/10/1 | 25% | 29% | 1,28 | **1,49** |
| Forja, depósito | vermelho 5° | 75% | 93% | 89/3 | 0,3% | 0/11/56 | 81/17/2 | 24% | 34% | 1,79 | 2,14 |
| Forja, quintal (fora) | azul 243° | 29% | 48% | 34/49 | 3,0% | 0/10/67 | 66/21/13 | 51% | 29% | 1,19 | 3,86 |
| Forja, parede da janela | vermelho 0° | 89% | 95% | 93/5 | 0,2% | 0/4/39 | 92/8/0 | 62% | 11% | 0,46 | 3,20 |
| **Moinho, Casa da Roda** | laranja 23° | **94%** | 96% | **96/4** | **0,0%** | 21/47/70 | 11/**73**/16 | **2%** | **83%** | **4,71** | **0,83** |
| Moinho, meio da Casa da Roda | laranja 25° | 91% | 96% | 97/3 | 0,0% | 15/48/84 | 12/63/24 | 7% | 79% | 4,28 | 1,20 |
| Moinho, celeiro | laranja 26° | 87% | 98% | 99/1 | 0,0% | 6/51/90 | 18/41/40 | 7% | 76% | 3,03 | 1,69 |
| Moinho, terreiro (fora) | laranja 26° | 27% | 45% | 59/25 | 0,1% | 11/61/91 | 26/24/51 | 27% | 50% | 2,65 | 2,33 |
| **Torre, biblioteca (térreo)** | azul 246° | 66% | 78% | 21/79 | **0,0%** | 0/**2**/20 | **97**/3/0 | **63%** | **7%** | 0,52 | 2,03 |
| Torre, laboratório | violeta 268° | 45% | 88% | 10/83 | 1,2% | 1/8/34 | 88/11/1 | 31% | 20% | 1,38 | 1,83 |
| Torre, pátio (fora) | azul 240° | 85% | 97% | 1/99 | 0,2% | 1/10/24 | 96/4/0 | 56% | 24% | 1,16 | 1,32 |
| Torre, terraço e céu (fora) | azul 238° | **99%** | 99% | 1/99 | 0,3% | 1/10/26 | 94/6/0 | 61% | 23% | 0,99 | 1,49 |

### Texturas de arquitetura (o PNG, sem luz)

| Textura | L* médio | Faixa de L* (p5–p95) | Contraste entre pixels vizinhos |
|---|---|---|---|
| Forja, parede | 18 | 7–42 (**35**) | **0,76** |
| Forja, piso | 21 | 10–29 (18) | 1,09 |
| Forja, teto | 21 | 11–34 (23) | 2,10 |
| **Moinho, parede baixa** | 44 | 16–82 (**66**) | **7,46** |
| **Moinho, parede alta** | 43 | 16–77 (**61**) | **8,18** |
| Moinho, piso | 50 | 31–77 (46) | 2,97 |
| Moinho, teto | 38 | 16–69 (53) | 4,41 |
| Torre, parede | 17 | 6–37 (32) | 0,91 |
| Torre, piso | 20 | 6–28 (23) | 3,34 |

### 1.1 Forja, oficina: por que funciona

![Forja, oficina](identidade-visual/paletas/forja_1_principal.png)

| Papel | Cor medida | Área | O que é |
|---|---|---|---|
| Descanso | `#0e050e` (L* 2) | 34% | sombra ameixa do teto, dos cantos e da boca da coifa |
| Predominante | `#340d0d` + `#63261c` | 33% + 12% | tijolo e madeira no mesmo vermelho, em dois valores |
| Subordinada | `#402630` (L* 19) | 14% | chão de ardósia e rodapé, mais frios e menos saturados |
| Contratemperatura | `#3b385c` (L* 25, azul 245°) | 5% | luar da janela no chão e no ferro da bigorna |
| Acento e foco | `#ef7129` (L* 64, C* 76) | 2,8% | o fogo: a **única** coisa clara e saturada, no centro, na linha do olhar |

1. **Um foco só, e ele é a função.** Só 1% da tela passa de L* 60, e é a boca da fornalha, o lugar aonde tudo volta. Forma, luz e mecânica dizem a mesma coisa (memória "forma vem da função").
2. **Valor em três massas** que sobrevivem ao apertar os olhos: sombra, vermelho, fogo. Massas/textura 1,49.
3. **A textura obedece.** A parede tem contraste de vizinho 0,76 e faixa de 35 L*. O tijolo aparece em manchas grandes, não em todo pixel.
4. **O frio existe e é pequeno:** 11% dos pixels com cor. É ele que separa o chão da parede (temperatura como separador de planos).
5. **A prova fica do outro lado da roda e do valor.** Gosma verde-limão (88°) contra vermelho (3°): 85° de matiz e ~50 pontos de L* acima do chão. A sujeira salta sem precisar de contorno.

**Defeito achado:** uma placa laranja chapada (`#f45b15`, C* 86) aparece à direita na oficina e toma 5,2% do depósito. É mais saturada que o fogo e rouba o foco. Parece ser uma peça de conserto do r24 ainda em greybox. Na regra do térreo da Torre (crítica r22): basta uma caixa lisa no quadro para a cena virar "bug".

### 1.2 Forja, salas secundárias

![Forja, depósito](identidade-visual/paletas/forja_2_deposito.png)

| Sala | O que os números dizem | Leitura |
|---|---|---|
| **Depósito** | arco de 90° em 93%; frio 3%; acento 0,3%; agitados 34% | É a oficina **sem o fogo e sem o frio**. Madeira em estante, caixote, barril, escada e viga, tudo no mesmo valor. O foco hoje é o greybox laranja. Está a meio caminho do Moinho |
| **Quintal** | arco de 90° em 48%; quente 34 / frio 49; 13% claro; calmos 51% | **Funciona.** Céu pintado, vila com fumaça, muro, cerca, carroça vermelha como acento. Três faixas de profundidade. É a referência para o lado de fora |

**O que agregar no depósito (barato):** uma poça de luar azul da janela no chão (já existe a janela; falta a luz ser lida), ferro e pedra em pelo menos um móvel grande (arca de ferro, bancada de pedra), e um foco próprio pequeno (lampião aceso em âmbar, que a D049 já prevê como conserto vivo).

### 1.3 Moinho: por que embaralha

![Moinho, Casa da Roda](identidade-visual/paletas/moinho_1_principal.png)

| Hipótese | Forja | Moinho | Veredito |
|---|---|---|---|
| Tudo no mesmo matiz | 85% num arco de 90° | 96% | **Verdade, mas não é a causa.** A Forja também é quase monocromática e lê |
| Tudo no mesmo valor | 89% escuro, foco de 1% claro | 73% médio, sem massa escura nem clara | **Causa.** Madeira `#9c7352` (L* 52), sombra de madeira (L* 31) e pedra `#686866` (L* 44) ficam todas no meio. **A pedra não se separa da madeira: 8 pontos de L*** |
| Sem massa de descanso | 25% de blocos calmos | **2%** | **Causa principal** |
| Textura de alto contraste em tudo | parede 0,76; faixa 35 | parede **7,5–8,2**; faixa 61–66 | **Causa principal.** 10× o contraste de pixel. Massas/textura **0,83**: a textura vence as formas |
| Sem acento complementar | 1,3% + fogo 2,8% | **0,0%** | **Causa.** O canal de água, que é a ideia do cenário ("uma linha d'água"), mal aparece: frio 3,6% |
| *(nova)* Luz sem direção | fogo + luar | ambiente ~0,55 + sol 0,9 (valores lidos em `sala.gd`; conferir qual ramo o Moinho usa) | **Causa.** Tudo aceso por igual: não há poça de luz nem sombra de descanso |
| *(nova)* Diagonais em todo painel | não há | X de enxaimel em cada módulo de parede | Soma linhas fortes em todas as direções. O olho não acha horizontal de descanso |

- **O celeiro já mostra o remédio.** A parede caiada à direita (`#d8c19e`, 23% da tela) faz o chiado cair de 4,71 para 3,03 e o massas/textura subir de 0,83 para 1,69. Falta levar isso à Casa da Roda.
- **O terreiro** lê como lugar (roda, trigal, morro). O que incomoda é o chão verde chapado à esquerda, a linha reta do horizonte e o céu lavado (S médio 0,25).
- **Prova fraca achada:** grão dourado (`#c49a3a`, L* 66) sobre o piso de tábua (L* 52) tem só 14 pontos de L* e o mesmo matiz. É a prova mais difícil de ver do jogo. A farinha (L* 91–95) passa.

### 1.4 Torre

![Torre, térreo](identidade-visual/paletas/torre_1_principal.png)
![Torre, laboratório](identidade-visual/paletas/torre_2_laboratorio.png)

| Sala | Números | Leitura |
|---|---|---|
| **Biblioteca (térreo)** | azul em 78%; calmos **63%**; agitados **7%**; claro 0,1%; **L* p50 = 1,8**; acento 0,0% | Tem identidade de matiz (a pedra azul), como disse o dono. Falta todo o resto: metade da tela está abaixo de L* 2, não há poça de luz, e o único quente é um caixote de greybox (`#58473e`, 3,6%). O risco é ler "masmorra" (X-007: terror reprova; o jogo é cômico) |
| **Laboratório** | frio 83 / quente 10; escuro 88 / médio 11 / claro 1; calmos 31%; agitados 20%; chiado 1,38 | **É a Forja invertida e funciona.** Pedra fria em massa, um foco quente (o atanor). Os números batem quase um a um com a oficina (81/11 · 89/10/1 · 25% · 29% · 1,28) |
| **Pátio** | frio 99%; 85% num arco de 30° | Sebes e cristais leem. O céu é uma cor só e não há nada além do muro |
| **Terraço** | **99% num arco de 30°; uma cor (`#141443`) em 60% da tela** | O telescópio aponta para um céu sem estrelas. É o void |

**Conclusão:** o laboratório prova que a receita da Forja vale em outra paleta. O térreo precisa de **decoração** (subir os agitados de 7% para ~20%) e de **luz quente em poças** (subir o quente útil e o claro para ~1%).

---

## 2. A teoria que se aplica

| Princípio | O que diz | Onde aparece nos números | Fonte |
|---|---|---|---|
| **60-30-10** | Predominante ~60%, subordinada ~30%, acento ~10%. É guia, não lei. O acento tem de sobreviver em escala de cinza | Forja: 59% vermelho / 34% sombra / 5% frio + 3% fogo | [itch.io: 60-30-10](https://itch.io/blog/478705/a-short-recommendation-color-palettes-and-the-60-30-10-rule) · [itch.io: paleta do jogo](https://itch.io/blog/1039646/picking-the-perfect-color-palette-for-your-game) |
| **Massas de valor (notan)** | Reduzir a cena a 2–4 valores; uma família de valor ocupa ~2/3. Apertar os olhos | Massas/textura: Forja 1,49 × Moinho 0,83 | [Draw Paint Academy: notan](https://drawpaintacademy.com/notan/) · [Virtual Art Academy: notan](https://www.virtualartacademy.com/notan/) · [massas e 2/3](https://onlineartlessons.com/?p=248302) |
| **Gama limitada (gamut mask)** | Escolher um pedaço da roda de cores e ficar nele dá unidade; o que fica fora vira acento | Arco de 90° em 78–88% nas salas que funcionam | [Gurney Journey](https://gurneyjourney.blogspot.com/2013/02/digital-gamut-mapping-tool-for-windows.html) · [EPFL, gamut masking](https://infoscience.epfl.ch/record/196312) |
| **Temperatura separa planos** | Quente avança, frio recua; luz por plano (frente, meio, fundo) evita que os objetos se fundam | Forja 11% frio; laboratório 10% quente; Moinho 4% | [Game Developer: iluminação básica](https://gamedeveloper.com/art/basic-illumination-for-games-part-1-applying-art-concepts-on-interactive-media) · [MY.GAMES: luz e cor](https://medium.com/my-games-company/using-light-and-color-in-game-development-a-beginners-guide-400edf4a7ae0) · [RedShark: profundidade em camadas](https://www.redsharknews.com/production/item/4878-creating-depth-with-layered-lighting) |
| **Descanso × detalhe** | Cada objeto soma detalhe **e** ruído; agrupar o detalhe dá ao olho onde pousar. Regra prática 70/30: 30% do espaço com 70% do detalhe. Área clara pede mais detalhe, sombra pede menos | Calmos: Forja 25%, Moinho 2%, Torre 63% | [80.lv: Andres Rodriguez](https://80.lv/articles/andres-rodriguez-environment-art-interview/) · [80.lv: 70/30 (Leyendecker)](https://80.lv/articles/environment-design-modularity-color-composition/) · [80.lv: geometria, espaço, luz](https://80.lv/articles/environment-done-right-geometry-space-light/) · [Game Developer: composição](https://gamedeveloper.com/design/composition-in-level-design) |
| **Ruído de textura** | Ruído de alta frequência tira a atenção das formas; pouco detalhe fino + grandes áreas de descanso agrada mais | Parede do Moinho 7,5–8,2 × Forja 0,76 | [Velan Studios: estilizado em PBR](https://medium.com/velan-studios/tip-of-the-brush-creating-stylized-art-in-a-pbr-world-b803b91c082f) · [80.lv: Dishonored 2, "tirar o ruído"](https://80.lv/articles/asset-material-production-in-dishonored-2/) |
| **Color script** | Uma faixa com a cor de cada cena, para ver o arco inteiro de uma vez e planejar o ritmo | `identidade-visual/color_script.png` (seção 4) | [MoMA: Pixar](https://www.moma.org/audio/playlist/192/2581) · [AWN: Ralph Eggleston](https://www.awn.com/animationworld/ralph-eggleston-talks-inside-out) |

### Como outros jogos dão identidade por lugar

| Jogo | O que ensina (o princípio, não o molde) | Fonte |
|---|---|---|
| **Hades** | Cada região tem tema de cor próprio **e** regra de espaço própria (Asphodel = ilhas na lava). O mundo é escuro para que as cores de jogo (dádivas) saltem | [Shacknews](https://shacknews.com/article/122029/shacknews-best-art-style-of-2020-hades) · [Kotaku: level design](https://kotaku.com/hades-level-design-is-less-random-than-it-seems-1845254545) · [MCV: arte do Hades](https://mcvuk.com/business-news/behind-the-art-of-hades-we-value-artistic-integrity-and-excellence-in-artistic-craft-at-supergiant-however-were-first-and-foremost-a-game-design-lead-team/) |
| **Valheim** | Textura de baixa resolução + luz, névoa e clima modernos. Quem carrega o visual é a atmosfera, não a textura | [Screen Rant](https://screenrant.com/valheim-good-graphics-lighting-low-resolution-textures/) |
| **A Short Hike** | Paleta tirada de fotos de referência de um lugar e de uma estação; baixa resolução deixa o mundo "cheio" e perdoa asset simples de longe | [GDC Vault](https://gdcvault.com/play/1026613/Independent-Games-Summit-Crafting-A) · [80.lv](https://80.lv/articles/gdc-a-short-hike-postmortem) · [PlayStation Blog](https://blog.playstation.com/2021/08/05/crafting-a-tiny-open-world-a-look-behind-the-scenes-at-the-creation-of-a-short-hike/) |
| **Dishonored** | Direção de arte "como pintura", com ordem expressa de tirar ruído das superfícies; pesquisa de lugar real antes de desenhar | [GDC: Raising Dunwall](https://gdcvault.com/play/1019134/World-of-Dishonored-Raising) · [80.lv](https://80.lv/articles/asset-material-production-in-dishonored-2/) |
| **Dread Delusion** | A limitação do PS1 força arte simples e eficaz; o mundo é reconhecível pela cor do céu e pelas silhuetas | [RPG Site: James Wragg](https://rpgsite.net/interview/16267-dread-delusion-creative-director-speaks-on-how-flying-islands-helped-development-why-ps1-games-are-timeless) · [GamesRadar: estilo PS1](https://www.gamesradar.com/uk/exploring-the-resurgence-of-the-low-fi-3d-visual-style-of-the-ps1-era/) |
| **Dusk** | A coesão vem de repetir uma ideia de lugar ao longo do episódio (o rural da Pensilvânia) | [Game Developer](https://www.gamedeveloper.com/design/more-than-a-throwback-how-i-dusk-i-nails-the-best-parts-of-90s-fps-games) · [TheGamer](https://www.thegamer.com/dusk-postmortem-interview/) |
| **Thief** | Luz e sombra são informação de jogo: o jogador lê o lugar por poças de luz | [Game Developer: o stealth de Thief](https://gamedeveloper.com/design/building-the-original-i-thief-s-i-revolutionary-stealth-system) |
| **Delver, Lunacid** | **Leitura minha, sem fonte que explique a arte:** masmorra quase monocromática, com tocha colorida como único acento e objeto grande em sala pequena. É a receita da oficina da Forja | [Delver na Steam](https://store.steampowered.com/app/249630) · [PC Gamer: Lunacid](https://www.pcgamer.com/lunacid-brings-fromsoftwares-original-rpg-series-into-the-21st-century) |

Não achei fonte primária com as paletas por região do Hades, nem texto de desenvolvedor sobre a cor em Delver, Dusk ou Lunacid. O que está na tabela para eles é princípio geral ou observação minha.

### Como fechar o mundo sem parecer void

| Técnica | O que é | Custo no Web (GL Compatibility) | Fonte |
|---|---|---|---|
| **Céu pintado** | Panorama no fundo; sem paralaxe, lê como infinitamente longe. "Um bom skybox não chama atenção" | 1 textura, 0 draw call extra. **O jogo já faz isso na Forja** (`ceu_fim_de_tarde.png`) | [Wikipedia: skybox](https://en.wikipedia.org/wiki/Skybox_(video_games)) · [Reach for the skybox](https://www.johnsto.co.uk/blog/reach-for-the-skybox/) |
| **Geometria distante fora do alcance** | Poucas peças 3D além da área jogável dão paralaxe e escala | Já existe: casas, morro, pinheiros | idem |
| **Barreira com motivo** | Vegetação, muro, água, penhasco. Misturar os tipos, para não ser "um penhasco em volta de tudo" | Peças que já existem (`muro_rua_8m`, cerca, sebe) | [Unity: esconder a borda do mundo](https://discussions.unity.com/t/creative-ways-to-hide-the-edge-of-the-game-world/704297) |
| **Silhueta na cor da névoa** | Objeto distante pintado na cor da névoa funde com o horizonte | Material sem luz; 1 draw call por faixa | [Game Developer: fingir distância no mobile](https://gamedeveloper.com/production/fake-it-til-you-make-it-faking-extended-draw-distance-in-mobile-games) |
| **Névoa de distância** | Fecha a borda e dá perspectiva atmosférica | Névoa de profundidade e de altura funcionam no Compatibility. **Já ligada** | [Godot: renderizadores](https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html) · [Godot: limites do 3D](https://docs.godotengine.org/en/stable/tutorials/3d/3d_rendering_limitations.html) |
| **Luz ao longe** | Janela acesa, farol, fogueira: diz "tem gente lá" | 1 quad emissivo, sem luz real | (prática comum; leitura minha) |

---

## 3. Regras de identidade do Pork Barrel

Medidas com `medir.py` numa captura 640×360, com a luz do jogo, **da porta de entrada olhando para o foco** da sala. As faixas saem das duas salas que funcionam (oficina da Forja e laboratório da Torre).

| # | Regra | Como medir | Faixa | Forja | Moinho | Torre térreo |
|---|---|---|---|---|---|---|
| I1 | **Uma família de matiz manda, sem ser tudo.** | arco de 90° | **75–90%** dos pixels com cor | 85 ✔ | 96 ✘ | 78 ✔ |
| I2 | **Contratemperatura pequena e presente.** Se a sala é quente, 8–20% é frio, e vice-versa | quente/frio | **8–20%** na temperatura oposta | 11 ✔ | 4 ✘ | 21 ✘ (o quente é greybox) |
| I3 | **As massas vencem a textura.** | massas/textura | **≥ 1,4** | 1,49 ✔ | 0,83 ✘ | 2,03 ✔ |
| I4 | **Descanso e detalhe em equilíbrio.** | blocos calmos / agitados | calmos **20–40%**; agitados **15–35%** | 25/29 ✔ | 2/83 ✘ | 63/7 ✘ |
| I5 | **Um foco, e ele é a função da sala.** Uma área de 2–5% com L* ≥ 55 e C* ≥ 45 no ponto para onde o jogador volta (fogo, água, atanor). Nenhum greybox ou enfeite mais saturado que o foco | cor dominante mais clara; olhar a captura | **2–5%**, 1 lugar | 2,8% fogo ✔ (✘ placa laranja) | não há ✘ | não há ✘ |
| I6 | **Arquitetura um passo abaixo.** Parede, piso e teto: contraste de vizinho ≤ 2,5 e faixa de L* ≤ 40 no PNG. Objeto pode mais | `medir_textura.py` | **≤ 2,5 · ≤ 40** | 0,76 · 35 ✔ | 7,5–8,2 · 61–66 ✘ | 0,91 · 32 ✔ |
| I7 | **Nenhum material passa de 55% sem uma massa de outro.** A segunda massa (pedra, cal, tecido, água, ferro) tem ≥ 20% e fica a ≥ 15 L* da primeira | cores dominantes (k = 6) | **≤ 55% · ≥ 20% · ΔL* ≥ 15** | ✔ (sombra 34%) | madeira 74%; pedra a 8 L* ✘ | pedra ~90% ✘ |
| I8 | **A prova contrasta com a ficha.** Toda prova fica a ≥ 90° de matiz do predominante **ou** a ≥ 30 L* da superfície onde pousa. Cor de prova e de magia é reservada: enfeite não usa (R-003) | hex da prova × hex do apoio | **≥ 90° ou ΔL* ≥ 30** | gosma 85° + ΔL* 50 ✔ | farinha ΔL* 40 ✔; **grão ΔL* 14 ✘** | poção ΔL* 55 ✔ |
| I9 | **Lá fora tem três faixas.** Em toda vista para fora: barreira perto, silhueta no meio, horizonte e céu. Nenhuma cor única passa de 35% da vista | maior cor dominante da captura de fora | **≤ 35%**, 3 faixas | 3 faixas ✔ (escuro da parede à parte) | 29% ✔, 2 faixas | **60% ✘**, 1 faixa |
| I10 | **Cada cenário é reconhecível numa miniatura.** Dois cenários diferem em ≥ 40° de matiz predominante **ou** ≥ 25 de L* p50 | `medir.py` entre cenários | **≥ 40° ou ≥ 25 L*** | — | × Forja: 20°, mas 38 L* ✔ | × Forja: 117° ✔ |

Notas:
- I1 a I5 valem para a sala principal. Sala secundária pode ter foco menor, mas não pode ficar sem I2 e I3.
- Estas regras somam às do crítico de arte (R-009: hierarquia de valor em cena; X-008: objeto que se mistura com o fundo reprova). Se o dono aprovar, vão para o `aprendizado.md` do crítico com este arquivo como evidência.

---

## 4. Ficha de identidade por cenário

![Faixa de cor dos 5 cenários](identidade-visual/color_script.png)

Cada linha: sombra, predominante, subordinada, contratemperatura, acento; o chip à direita é a cor da prova, que tem de saltar sobre todo o resto. Os hex são das rampas A3 da Forge (`estilo_fd.py`), salvo onde diz **proposta**.

| | **Forja** | **Moinho** | **Torre** | **Porto** *(proposta)* | **Mansão** *(proposta)* |
|---|---|---|---|---|---|
| **Frase** | noite de fogo | manhã de farinha | noite de lua | tarde de maresia | noite de gala |
| **Ideia de espaço** | um ponto | uma linha d'água | andares | o mar inteiro | tudo junto |
| **Predominante** | tijolo vermelho-ameixa `#62283a` `#86383c` | madeira-palha `#8a6448` `#b08a62` (cai de 74% para ≤ 50%) | pedra azul `#28324e` `#3a4866` | verde-mar `#245460` `#3a7e88` | verde-garrafa `#1c4030` `#2c5a40` |
| **Subordinada** | madeira escura `#5c3438` e ardósia `#4a2e30` | cal `#c6bea8` e pedra-areia `#7e776c` (≥ 25%) | tecido bordô `#562a2e` `#8a2c32` e livros | tábua cinza de sal `#494244` `#625a59` | madeira nobre `#3a2024` `#52302c` |
| **Contratemperatura** | ferro `#5a5468` e luar `#3b385c` | **água do canal** `#3a7e88` | vela âmbar `#ffb83a` em poças | lona e corda creme `#b4aa98` `#d8d0ba` | luar nas janelas altas `#34508a` |
| **Acento** | fogo `#ff7a14` `#ffb83a` | pano azul desbotado `#3a5a8a` (carimbo dos sacos, cortina, bandeirola) | latão e ouro `#a8822e` `#d0aa48` | vermelho de boia `#d24030` e ferrugem `#a04a2a` | ouro `#d89a2a` `#f4cc4a` |
| **Reservado (não é enfeite)** | verde-limão (gosma), laranja de brasa no chão | branco puro (farinha), dourado de grão | ciano (poção), magenta (erva), violeta (runa) | vinho, ocre | vinho, branco de louça |
| **Luz-chave** | fogo âmbar (1900 K), luz que pulsa | sol da manhã em feixes pela veneziana (`luz_janela` já existe) | lua fria de cima, pelo poço | sol baixo filtrado, branco-frio | candelabro dourado |
| **Luz de preenchimento** | luar azul fraco | sombra azulada fraca (ambiente mais baixo que hoje) | velas pequenas | lanternas âmbar | luar azul |
| **Valor (L* p50)** | escuro (~9) | **claro (~45)** | escuro (8–12; hoje 2) | médio (~35) | escuro-médio (~18) |
| **Material que quebra a monotonia** | ferro e pedra da fornalha | cal, pedra, água, saco de pano | latão, tecido, vidro | lona, corda, ferro oxidado | papel de parede, mármore, moldura dourada |
| **Elementos que contam o lugar** | ferraduras e tenazes na parede · tina de têmpera com água · correntes da coifa · fole · escudo encomendado | sacos empilhados com carimbo azul · peneiras e pás na parede · polia com corda e gancho · feixes de trigo pendurados · gato do moleiro | tapeçaria de constelações · estandarte do mago · candelabro de parede · tapete circular · globo celeste | redes com boias de vidro · caixotes carimbados · âncora e cabrestante · mastros e cordame contra o céu · farol ao longe | retratos do Barão com moldura dourada · candelabro central · cortinas pesadas · relógio de pêndulo · armadura no corredor |
| **Som** | crepitar, martelo distante, fole | roda rangendo, água, mó girando, pombos | vento na seteira, tique do astrolábio, coruja | ondas, gaivotas, madeira rangendo, sino de boia | pêndulo, lareira, piano abafado ao longe |
| **Partícula** | fagulha subindo, fumaça | pó de farinha no feixe de sol | poeira de estrela no poço (já existe) | respingo e névoa baixa | poeira à luz de vela |
| **Provas e o contraste (I8)** | gosma `#78c620`: 85° do vermelho e ΔL* 50 ✔ | farinha `#f4f0e6` sobre piso ≤ L* 45 ✔; **grão precisa de piso mais escuro ou mais frio** | poção `#3cd8d8`, pergaminho, erva magenta ✔; nada de enfeite ciano | **a "escama" azul (`#3e58a0`) some no verde-mar**: usar vinho `#8e1e3a`, piche, lama ocre | vinho `#8e1e3a`: complementar do verde ✔; louça clara ✔ |
| **Hora do dia** | anoitecer | manhã | noite alta | tarde nublada | noite |

- **Por que Porto e Mansão nessas cores:** os três primeiros já ocupam vermelho escuro, palha clara e azul escuro. Sobram verde-mar em valor médio e verde-garrafa escuro com ouro. Cada um passa na I10 contra todos os outros.
- **O que não sei:** as provas do Porto e da Mansão ainda não estão definidas no que li. As linhas de prova dessas duas colunas são restrições para quando forem.

---

## 5. Moinho: o que agregar sem refazer

Meta medida na Casa da Roda (mesma captura): arco de 90° ≤ 90% · frio ≥ 8% · calmos ≥ 20% · agitados ≤ 40% · massas/textura ≥ 1,4 · madeira ≤ 50% · um foco.

| # | O que | Por que (número que mexe) | Quem | Custo |
|---|---|---|---|---|
| 1 | **Baixar o contraste da textura de tábua** das paredes (`moinho/kit/parede_2x3*` e `moinho/r2/parede_alta*`): faixa de L* de 61–66 para ≤ 40; juntar as tábuas em 3–4 manchas largas de valor, em vez de variar a cada tábua | I6, I3. É a maior causa. Sozinho deve levar massas/textura acima de 1,0 | arte (Forge: repintar o mesmo UV) | **P** |
| 2 | **Luz com direção:** ambiente de 0,55 para ~0,35 e mais frio; manter o sol em feixes. Cria sombra de descanso no teto e nos cantos e poças de sol no chão | I4, I5. Sem peça nova | programador (`sala.gd`) | **P** |
| 3 | **Caiar a parede comprida do lado leste** (onde bate o sol) do rodapé de pedra até a viga: variante `parede_alta_cal` em `reboco_m` (`#aaa292`–`#c6bea8`), com a base suja que clareia subindo (X-007, X-008). O enxaimel fica só como viga vertical, sem o X | I7, I4: dá a massa de descanso (≥ 20% da tela) e separa madeira de parede | arte | **M** |
| 4 | **A água vira a faixa fria:** canal mais saturado e mais claro que hoje (`#3a7e88` com brilho `#68b4b8`), 2–3 reflexos de sol animados na parede ao lado, limo verde só na borda | I2, I5: o ralo passa a ser o foco, como a fornalha na Forja | programador (cor e reflexo) + arte (limo na borda) | **P** |
| 5 | **Escurecer e esfriar a pedra** do rodapé e das bordas do canal para L* ≤ 35 (hoje 44, a 8 pontos da madeira) | I7: pedra passa a se separar da madeira | arte (rampa `pedra_areia` um passo abaixo) | **P** |
| 6 | **Piso mais escuro que a parede** (L* ~40, menos amarelo) | I8: salva o grão (ΔL* de 14 para ~28) e reforça a farinha | arte ou programador (modular o albedo) | **P** |
| 7 | **Pano azul:** carimbo azul nos sacos, uma cortina de saco tingida na porta do celeiro, bandeirolas na viga | Acento (I1 cai para < 90%) e conta "moinho de alguém" | arte (2–3 peças pequenas) | **P** |
| 8 | **Sacos de farinha empilhados** como massa clara e lisa contra a parede escura do fundo (pilha de 6–8, um modelo, 2 rotações). **Não brancos:** creme `#c6bea8`. Branco é da prova | I4: massa de descanso com forma | arte (as peças `sacos_alta`/`sacos_baixa` já existem: reposicionar e recolorir) | **P** |
| 9 | **Ferragens escuras:** cintas e eixo de ferro na roda e nas mós, polia com corrente, dobradiças | Material que quebra; pontos de valor escuro que ancoram | arte | **M** |
| 10 | **Pó de farinha no feixe de sol** (partícula lenta, só dentro do feixe) | Ambientação; mostra a luz | programador | **P** |
| 11 | **Som:** roda, água, mó, pombos | Ambientação | áudio | **P** |

- **Ordem:** 1, 2, 4 e 6 primeiro. São baratos e não criam peça. Medir de novo. Só então 3, 5, 7 e 8.
- **O que não fazer:** trocar a madeira por outro material em tudo (seria refazer), pôr branco no chão (briga com a farinha), acrescentar props de madeira (piora a I7).
- **Risco:** cal demais vira "casa nova" (X-005). A cal entra suja, com a base escura.

---

## 6. Torre: os elementos decorativos que faltam

Dentro da D046 (sem tábua: pedra, latão, ferro, tecido, vidro). Meta no térreo: agitados de 7% para 15–25% · claro ≥ 1% em poças · L* p50 de 2 para 8–12 · um foco quente.

| # | Elemento | Onde | O que resolve | Cor (A3t) | Quem | Custo |
|---|---|---|---|---|---|---|
| 1 | **Céu de estrelas** no panorama, com lua e uma faixa de nebulosa | terraço, pátio e janelas | o void (I9); dá sentido ao telescópio | `ceu_lua` `#0c1430`–`#d4e2f4` (a rampa já existe) | arte (1 PNG) + programador | **P** |
| 2 | **Velas e candelabros de parede** em latão, 4–6, com poça âmbar pequena e sem sombra | entre as janelas do térreo e na espiral | luz em poças, contratemperatura (I2), caminho da escada | latão `#a8822e`; chama `#ffb83a` | arte (1 peça) + programador (luz) | **P** |
| 3 | **Tapeçaria de constelações** (pano comprido, 1 × 2,5 m) | 2–3 trechos de parede cega do térreo, acima de 1,5 m | massa subordinada (I7), detalhe agrupado (I4) | bordô `#562a2e`–`#8a2c32`, bordado em latão | arte | **M** |
| 4 | **Estandarte do mago** pendurado no vão do poço, visível de todos os andares | centro, acima do poço | marco vertical; liga os andares | índigo `#1e2a62` com símbolo dourado | arte | **P** |
| 5 | **Tapete circular** gasto em volta do poço, ou meia-lua na entrada | térreo | quebra o piso (63% calmo); mostra o caminho porta → poço | bordô escuro com borda de latão. **Cuidado:** não cobrir área de prova de chão | arte (decalque no piso) | **P** |
| 6 | **Constelações pintadas no teto** ou na face de baixo das lajes: pontos e linhas em latão | de baixo da galeria e do laboratório | o jogador olha para cima pelo poço e vê desenho, não laje lisa | latão sobre pedra azul | arte (textura das lajes) | **M** |
| 7 | **Globo celeste ou armilar** grande, em pedestal de pedra | térreo, oposto à porta | o foco que falta ao térreo (I5); escala cartoon 1,2–1,5× | latão | arte, ou Meshy (memória "Meshy para modelo difícil") | **M** |
| 8 | **Nichos com frascos e crânios de bicho**, vidro com brilho frio | parede do laboratório e da galeria | detalhe agrupado em 30% da parede (regra 70/30) | vidro `#3a7e88`. **Sem ciano de poção** | arte (`estante_frascos` já existe: usar mais) | **P** |
| 9 | **Hera e ciprestes** atrás do muro do pátio | pátio | faixa do meio do lado de fora (I9) | `folha_noite` `#123036`–`#2c6060` | arte (reusar `pinheiro` recolorido) | **P** |
| 10 | **Trocar o caixote e o barril da Forja** que aparecem no térreo (crítica r22, D8) por ânfora ou baú de ferro | térreo | tira a madeira e o falso foco | cerâmica ou ferro | arte (`bau_ferro` já existe) | **P** |

- **Ordem:** 1, 2, 10 (baratos e de maior efeito), depois 3, 4, 5, depois 6, 7.
- **Regra de cor:** o enfeite da Torre é **quente** (latão, bordô, âmbar). Ciano, magenta e violeta ficam para poção, erva e runa.
- **Não fazer:** clarear a pedra inteira (perde a noite). A sala clareia por poças, como a Forja.

---

## 7. O lado de fora: o "anel de mundo"

Um kit reutilizável de 4 faixas. A Forja já tem as faixas 1, 2 e 4; o que falta é a 3 e levar o conjunto aos outros.

| Faixa | Distância | O que é | Técnica barata no Web | Peças |
|---|---|---|---|---|
| **1. Barreira** | 0–12 m | O que impede de sair, com motivo: muro com hera, cerca, sebe, margem do rio, parapeito | 3D com colisão. Peças que já existem | 0–1 nova por cenário |
| **2. Meio** | 15–50 m | Fileira de árvores ou casas em 2 linhas defasadas | Os modelos low-poly de `fundo/` (`pinheiro`, `arvore_redonda`, `arvore_dupla`, casas) em MultiMesh, sem sombra, recoloridos por cenário. **1 draw call por tipo** | 0 novas (recolorir) |
| **3. Horizonte** | 80–160 m | Silhueta contínua de morros, floresta ou serra, já pintada na cor da névoa, em 2 tons | **Um anel** (cilindro aberto de 16–24 lados em volta do mapa), sem luz, com alpha de recorte (não de mistura), textura 1024×128 que repete na horizontal. **1 draw call, 1 malha para todos os cenários** | 1 PNG por cenário |
| **4. Céu** | infinito | Panorama pintado, com a cor do horizonte igual à da névoa | `PanoramaSkyMaterial` (já usado na Forja), 1024×512, filtro nearest | 1 PNG por cenário |
| **+ Luz ao longe** | 40–150 m | 2–4 pontos quentes: janela acesa, fogueira, farol | Quad emissivo pequeno, sem luz real | 0 (procedural) |

**Custo técnico por cenário:** +3 a 4 draw calls, 2 PNG novos (~100–250 KB), nenhuma luz nova, nenhuma transparência de mistura. A névoa de profundidade já está ligada; o programador só iguala a cor da névoa à do horizonte.

| Cenário | Barreira (1) | Meio (2) | Horizonte (3) | Céu (4) | Luz ao longe | Arte nova | Custo |
|---|---|---|---|---|---|---|---|
| **Forja** (anoitecer) | muro e cerca (existem) | **floresta de pinheiros escuros** fechando atrás das casas e dos dois lados: 20–30 instâncias de `pinheiro` | serra de floresta em ameixa-azulado | existe | 2–3 janelas acesas (as casas já têm) | 1 PNG de horizonte | **P** |
| **Moinho** (manhã) | cerca e margem (existem); trocar o chão verde chapado por pasto com textura | choupos ao longo do rio, 2 casas com fumaça (existem) | **morros azulados claros** (mais frios e claros que o trigal: perspectiva atmosférica), com o rio sumindo neles | céu da manhã com mais cor (hoje S 0,25) | — | 2 PNG (horizonte e céu) + 1 textura de pasto | **P–M** |
| **Torre** (noite) | parapeito e muro do pátio com hera | ciprestes atrás do muro; copas de árvore abaixo do terraço | **serra em silhueta + mar de névoa** abaixo (um plano com gradiente em y −6), porque do terraço se olha para baixo | **estrelas, lua, nebulosa** | **as luzes da vila da Forja lá embaixo** (liga os cenários num mundo só) | 2 PNG (horizonte e céu) + plano de névoa | **M** |
| Porto | cais e amurada | mastros, armazéns | linha do mar com ilhas | céu nublado | farol girando | 2 PNG | P |
| Mansão | muro e portão de ferro | jardim formal, alameda | colina com a vila | noite com lua | janelas da vila | 2 PNG | P |

- **Total para a jam (3 cenários prontos):** 5 PNG de horizonte e céu, 1 textura de pasto, 1 malha de anel (código), recolorir 3 modelos que já existem. **Custo M no conjunto.**
- **Sobre cartões 2D de árvore:** não recomendo para a faixa do meio. A memória do dono diz "2D só em efeitos", e o jogo já tem árvores low-poly que fazem o serviço em MultiMesh. Cartão 2D só entraria na faixa 3, onde já é pintura de horizonte.
- **Medida de aceite:** refazer as 3 capturas "fora" e passar na I9 (nenhuma cor acima de 35%, 3 faixas visíveis).

---

## 8. Ordem de execução até 18/12

| Quando | O que | Quem | Mede com |
|---|---|---|---|
| **26–27/11** | **Rodada barata do Moinho:** itens 1, 2, 4, 6 da seção 5. Tirar a placa laranja da Forja (ou pintá-la). Céu de estrelas da Torre (item 1 da seção 6) | arte (1 repintura, 1 PNG) + programador | `medir.py`: Moinho massas/textura ≥ 1,4; Torre terraço ≤ 35% numa cor |
| **28/11** | **Portão do dono:** antes e depois do Moinho e do céu da Torre, lado a lado, no jogo | dono | veredito dele; Keep/Avoid |
| **29/11–02/12** | **Lote Moinho** (itens 3, 5, 7, 8, 9: cal, pedra, pano azul, sacos, ferragens) e **lote Torre A** (velas, estandarte, tapete, troca do caixote) | arte, crítico isolado | I1–I8 no Moinho e no térreo da Torre |
| **03–06/12** | **Anel de mundo:** malha do anel + horizontes de Forja, Moinho e Torre; floresta de pinheiros na Forja; mar de névoa e luzes da vila na Torre | programador + arte (5 PNG) | I9 nas 3 capturas de fora |
| **07–10/12** | **Lote Torre B** (tapeçaria, constelações nas lajes, globo celeste) e depósito da Forja (luar, ferro, lampião) | arte | I4 e I5 no térreo |
| **11–14/12** | Partículas e som de ambientação (pó de farinha, fagulha, vento). Porto e Mansão, **se entrarem na jam**, nascem pela ficha da seção 4 | programador, áudio | ficha |
| **15–18/12** | Congelado. Só correção | — | — |

**Fica para depois da jam:** variação de clima e de hora por contrato; vegetação que balança; nuvens que andam; segundo jogo de horizonte por tamanho (P/M/G); color script da campanha inteira com a curva emocional dos capítulos; `medir.py` como passo fixo do crítico de arte.

**Dependência:** a arte é sempre com portão do dono (memória "produção contínua": arte nunca em produção contínua). Os itens de programador das datas 26–27/11 e 03–06/12 podem andar entre portões.

---

## 9. Perguntas fechadas ao dono

A opção recomendada vem primeiro.

1. **Moinho, por onde começar?**
   - **(a)** Só o barato primeiro (textura mais calma, luz com direção, água mais viva, piso mais escuro), eu jogo e decido o resto. *(recomendada)*
   - (b) Já fazer o lote inteiro (cal, pano, sacos, ferragens) de uma vez.
2. **A parede caiada do Moinho:**
   - **(a)** Só a parede comprida onde bate o sol. *(recomendada)*
   - (b) As duas paredes compridas.
   - (c) Nenhuma: resolver só com textura e luz.
3. **O acento do Moinho:**
   - **(a)** A água do canal como cor fria principal, com pano azul em detalhes. *(recomendada)*
   - (b) Verde (musgo, hera, trepadeira).
   - (c) Vermelho de telha e de tijolo.
4. **O térreo da Torre, quanto mais claro?**
   - **(a)** Continua noite, com 4–6 velas fazendo poças de luz quente. *(recomendada)*
   - (b) Mais lua entrando pelo poço, sem vela.
   - (c) Fica como está, só com os enfeites.
5. **O enfeite da Torre é quente (latão, bordô, âmbar) e o ciano, o magenta e o violeta ficam só para poção, erva e runa?**
   - **(a)** Sim. *(recomendada)*
   - (b) Não: quero enfeite em violeta também.
6. **O que se vê do alto da Torre?**
   - **(a)** Estrelas, lua, um mar de névoa e as luzes da vila da Forja lá embaixo. *(recomendada: liga os cenários num mundo só)*
   - (b) Só estrelas, lua e serra.
   - (c) Floresta escura em volta, sem vila.
7. **A faixa de árvores do lado de fora:**
   - **(a)** As árvores low-poly que já temos, repetidas em volta. *(recomendada)*
   - (b) Cartões 2D pintados (mais leves, mas são 2D no mundo).
8. **A floresta em volta da Forja:**
   - **(a)** Pinheiros escuros fechando atrás das casas e dos lados; a vila continua visível. *(recomendada)*
   - (b) Floresta fechada em toda a volta, sem vila.
9. **Porto em verde-mar com vermelho de boia e Mansão em verde-garrafa com ouro?**
   - **(a)** Sim, as duas. *(recomendada)*
   - (b) Porto sim; a Mansão eu quero em vinho/bordô (fica perto do vermelho da Forja).
   - (c) Deixa para decidir quando chegarmos lá.
10. **As 10 regras da seção 3 viram régua do crítico de arte?**
    - **(a)** Sim, depois que eu jogar o Moinho corrigido e concordar com o que as regras apontaram. *(recomendada)*
    - (b) Sim, já.
    - (c) Não: ficam só como guia deste estudo.

---

## Arquivos

| Caminho | O que é |
|---|---|
| `pesquisa/identidade-visual/*.png` | 12 capturas com a luz do jogo (4 por cenário) |
| `pesquisa/identidade-visual/paletas/*.png` | cada captura com a faixa das 6 cores dominantes |
| `pesquisa/identidade-visual/metricas.md` · `metricas.json` | todos os números |
| `pesquisa/identidade-visual/texturas.md` | contraste das texturas de arquitetura |
| `pesquisa/identidade-visual/medir.py` · `medir_textura.py` | as medidas |
| `pesquisa/identidade-visual/capturar.ps1` · `capturas.json` · `cenarios_captura/` | refazer as capturas nas mesmas posições |
| `pesquisa/identidade-visual/color_script.png` · `color_script.py` | a faixa de cor dos 5 cenários |
