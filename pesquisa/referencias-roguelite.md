# Referências: roguelite, limpeza, upgrades e atmosfera — Frame & Deny (jam)

Pesquisa do subagente `game-researcher`, 22/11/2026. Fonte: busca web; cada afirmação tem o link ao lado. Nada aqui foi lido de `projetos/frame-and-deny`, `frame-and-deny-proto` ou `reserva/`.
Estado: **pesquisa**, não é decisão. Quem decide é o dono, pelo GDD.

Lacunas da busca (honestas):
- **"Quest Cleaners" (Magma Dev)** não apareceu em nenhuma busca. Os mais próximos foram *Mess Quest* ([Steam](https://store.steampowered.com/app/4405270)) e *Clean Sweep* ([itch](https://fresh-start-studios.itch.io/clean-sweep)). Se o dono tiver o link do vídeo, vale rodar `tools/video-watch` nele.
- **Iron Lung** (David Szymanski, 2022): a busca não trouxe fonte; o que digo dele vem de conhecimento geral, não verificado nesta sessão.

---

## 1. O que faz um roguelite (e como isso vira Frame & Deny)

Linha divisória do gênero: progressão que persiste fora da run ([GMTK, transcrição](https://amara.org/subtitles/7doGHxwrhRpX/en/1/download/Roguelikes%20Persistency%20and%20Progression%20%20Game%20Makers%20Toolkit.en.txt); [PSU](https://www.psu.com/news/roguelike-vs-roguelite-core-differences/)). O GMTK resume a vantagem: quase toda run ganha sentido; e o risco: se a força carregada é grande demais, vencer deixa de depender da habilidade.

| Elemento | Como as referências fazem | Proposta concreta para Frame & Deny |
|---|---|---|
| **Run curta** | Dome Keeper: 30–60 min por run ([Escapist](https://escapistmagazine.com/?p=126341)). R.E.P.O.: quase nenhum tempo morto entre missões ([Sirus](https://sirusgaming.com/r-e-p-o-early-access-review/)); reclamação de jogador: sem limite de tempo, espera-se o colega para sempre ([Steam](https://steamcommunity.com/id/python-b5/recommended/3241660/)). Vampire Survivors: 30 min fixos. | **Um contrato = 2–4 min, com relógio visível** ("o perito da guilda chega em 3:00"). A primeira run dura 60–90 s e é impossível de perder feio. Relógio resolve o problema do R.E.P.O. e dá tensão sem combate. |
| **Aleatoriedade** | Delver monta o calabouço com salas pré-feitas sorteadas ([retrohandhelds](https://retrohandhelds.gg/delver-a-roguelike-like-they-used-to-make/)). Lethal Company sorteia lua e sucata ([Wikipedia](https://en.wikipedia.org/wiki/Lethal_Company)). | **Contrato = 3 sorteios combinados**: *causador* (dragão, golem, bardo, gnomo) × *local* (taverna, celeiro, moinho) × *agravante* (testemunha bêbada, chuva, vizinho fofoqueiro). Cada causador espalha um tipo de pista diferente (fuligem, pegadas gigantes, purpurina mágica). Locais pré-montados à mão, pistas sorteadas por cima. |
| **Fim de run com perda** | Lethal Company: não bater a cota encerra a run, e "é para bater na parede" ([Steam](https://steamcommunity.com/app/1966720/discussions/0/4038103682228231024)). Dead Cells: não guarda o dinheiro ao morrer ([GMTK](https://amara.org/subtitles/7doGHxwrhRpX/en/1/download/Roguelikes%20Persistency%20and%20Progression%20%20Game%20Makers%20Toolkit.en.txt)). | **A run é uma "temporada" de 3–5 contratos com cota da Seguradora** que sobe (estilo Lethal). Errar um laudo não mata: reduz o valor negado. Não bater a cota = demitido, perde o dinheiro da temporada, mas mantém os *Selos* (moeda meta). A perda é cômica: carta de demissão com carimbo. |
| **Meta-progressão** | Hades usa a meta como narrativa ([saschb2b](https://saschb2b.github.io/game-mechanics/games/hades/)); variedade desbloqueada vale mais que bônus de status ([feedme.design](https://www.feedme.design/why-we-cant-stop-playing-these-roguelites)). Dome Keeper desbloqueia **opções**, não força ([Escapist](https://escapistmagazine.com/?p=126341)). Slay the Spire: "desbloquear variedade, não força" ([saschb2b](https://saschb2b.github.io/game-mechanics/games/slay-the-spire/design-tensions)). Ball x Pit: a vila entre runs é onde o personagem cresce ([AOL](https://www.aol.com/articles/ball-x-pit-review-003153390.html)), mas a meta lenta foi criticada ([Game8](https://game8.co/articles/reviews/8718)). | **Escritório do corretor = hub e árvore.** Ramos desbloqueiam *ferramentas, ajudantes, tipos de contrato e cláusulas*; só um ramo pequeno dá +%. O escritório muda visualmente a cada compra (estilo Hades/Cult of the Lamb): mesa nova, quadro de "sinistros negados", troféus roubados das cenas. |
| **Build por run** | Vampire Survivors: evolução = arma no máximo + passivo certo + baú ([PC Gamer](https://pcgamer.com/vampire-survivors-evolve-weapons-evolutions-guide)). Brotato: 6 armas simultâneas, itens com contrapartida ([bloxodes](https://bloxodes.com/wiki/brotato/items)). Slay the Spire: relíquias com desvantagem ([saschb2b](https://saschb2b.github.io/game-mechanics/games/slay-the-spire/design-tensions)). | **Entre contratos da temporada: escolha 1 de 3 "Cláusulas"** (cartas-pergaminho) que valem só nesta temporada. Ex.: "Cláusula do Fogo Natural: fuligem conta como 'desgaste' e não como pista, mas testemunhas valem o dobro". |
| **Sinergias** | Balatro: coringas sinergizam com palavras-chave amplas, não com outros coringas específicos ([LocalThunk, dev](https://lr.sudovanilla.org/r/balatro/comments/1czo9g0/guidelines_for_joker_design)); ordem esquerda→direita importa ([saschb2b](https://saschb2b.github.io/game-mechanics/games/balatro/jokers)). Nova Drift: encadear módulos ([Steam](https://store.steampowered.com/app/858210)). | **Poucas palavras-chave amplas**: *Fogo, Mágico, Pesado, Testemunha, Papel, Bagunça*. Toda pista, objeto e upgrade tem 1–2 tags. Upgrades citam tags, nunca outro upgrade pelo nome. Ex.: "objetos *Pesados* escondidos rendem +1 Selo" + "golem ajudante carrega *Pesado*" = sinergia emergente. |
| **Desbloqueios** | Dome Keeper: cada vitória abre 1 opção ([Escapist](https://escapistmagazine.com/?p=126341)). StS 2: jogadores pediram "coisa nova!" quando reduziram o conjunto ([PC Gamer](https://www.pcgamer.com/games/roguelike/slay-the-spire-2-dev-says-an-early-idea-was-to-actually-reduce-the-card-pool-but-players-hated-it-we-need-new-stuff/)). | **Novo causador/local entra por marco** ("negue 3 sinistros de fogo → libera o Dragão-Ancião"). Cada desbloqueio aparece no próximo contrato, nunca fica só numa lista. |
| **Extraction (Lethal/R.E.P.O.)** | R.E.P.O.: o elogio central é a física de carregar: carrinho com momento que derrama tudo na rampa; peças de piano a cerâmica frágil ([dev.to](https://dev.to/dayu2333jinyul/i-died-47-times-in-repo-so-you-do-not-have-to-12-monster-tactics-that-actually-work-4hbg); [PC Gamer](https://www.pcgamer.com/games/horror/r-e-p-o-is-my-new-favourite-co-op-horror-game-which-combines-lethal-companys-looting-loop-with-content-warnings-zany-monsters)). Lethal: vender cedo paga menos; tensão entre guardar e gastar ([dotesports](https://dotesports.com/indies/guides/how-to-sell-scrap-and-items-in-lethal-company)). | **Artefatos da cena (ovo de dragão, coroa derretida) podem ir para a carroça e virar dinheiro extra ou troféu no escritório**, mas carregar é físico, lento e quebrável. Dilema: gastar o tempo limpando (garante o laudo) ou levando o tesouro (ganho arriscado). |

---

## 2. Jogos de limpeza: de onde vem o prazer

- **PowerWash Simulator** — o diretor de design atribui o apelo à gratificação visual: o resultado da ação é instantâneo e impactante; a palavra que mais ouvem é "satisfatório" ([Kotaku](https://kotaku.com/powerwash-sim-devs-on-making-cleaning-fun-advanced-cro-1847319502)). Sujeira restante destacada em laranja + % no canto ([GamesRadar](https://gamesradar.com/powerwash-simulator-is-helping-me-unwind-one-clean-surface-at-a-time)). Cada parte fecha com um "ding" a ~99,5% de limpeza, não 100% ([Kotaku](https://kotaku.com/powerwash-simulator-xbox-game-pass-steam-goat-clean-1849200259)); essa folga corta a caça ao pixel ([Scientific Gamer](https://scientificgamer.com/thoughts-powerwash-simulator)). Dor: jogadores presos em 97–99% no fim da fase ([Steam](https://steamcommunity.com/app/1290000/discussions/0/3821906878982244099)).
- **Viscera Cleanup Detail** — a física do esfregão responde à entrada na hora e liga o jogador ao mundo ([Game Developer](https://gamedeveloper.com/design/how-i-viscera-cleanup-detail-i-teaches-physics-with-a-bloody-mop)). Rotina: balde de risco biológico → incinerador ([Steam](https://store.steampowered.com/app/246900/Viscera_Cleanup_Detail/)). **"Bater o ponto" a qualquer hora** com relatório em percentil, e um formulário sobre o que aconteceu que dá pontos por acerto ([Wikipedia](https://www.wikipedia.org/wiki/Viscera_Cleanup_Detail)). Dor: a física vira inimiga; colisões erradas, balde que mal cabe nada ([Backloggd](https://rawg.io/reviews/68855)).
- **Goblin Cleanup** (Crisalu/Team17, EA 18/09/2025) — goblin faxineira que repõe armadilhas, recarrega baús e ressuscita monstros depois dos aventureiros; "muito positivo" com ~1.300–1.600 análises ([Steam](https://store.steampowered.com/app/2748340/Goblin_Cleanup/); [SteamDB](https://steamdb.info/app/2748340)). Ensina: limpar não é só remover, é **restaurar o estado "como se nada tivesse acontecido"**, exatamente o nosso tema.
- **Unpacking** — ~14.000 arquivos de som; o plano era 500 objetos × 15 superfícies × 10 variações; há sons diferentes por velocidade de interação, e objetos compostos têm duas camadas (cerâmica + moedas no cofrinho) ([Game Developer, GDC 2022](https://www.gamedeveloper.com/marketing/auditory-tales-from-the-making-of-zen-puzzler-unpacking); [NME](https://www.nme.com/news/unpacking-features-over-14000-sound-effect-files-3087521); [Audiokinetic](https://blog.audiokinetic.com/en/unpacking-the-fun-behind-the-foley/)). A arte esparsa deixou espaço para o som carregar o detalhe.
- **House Flipper / Lawn Mowing Simulator** — não achei fonte útil nesta busca; ficam como referência de gênero sem números.

**Padrões de feel a copiar (princípio, não asset):**
1. Feedback no mesmo quadro da ação (mancha some enquanto o botão está apertado).
2. Progresso em % por objeto e por cena, fechando com "ding" antes de 100% (alvo: 95–98% por objeto).
3. Destaque do que falta (contorno/realce) comprável ou como ferramenta, nunca o tempo todo.
4. Som com variação por superfície e por velocidade; camada extra em objetos especiais.
5. "Bater o ponto" a qualquer momento + relatório: o fim de contrato é **escolha do jogador**, como no Viscera.
6. Física que ajuda: objetos leves obedientes; caos físico só onde é piada (pilha de barris), nunca na ação básica.

---

## 3. Upgrades que se SENTEM

O que as referências mostram:
- **Balatro**: coringas que mudam regra (sequência com buraco) rodam antes dos que somam ponto ([dev.to](https://dev.to/michi/rule-changing-poker-game-balatro-recreated-in-javascript-behind-the-code-42bg)); efeitos curtos, sobre palavras-chave amplas, geram sinergia que o autor não planejou ([LocalThunk](https://lr.sudovanilla.org/r/balatro/comments/1czo9g0/guidelines_for_joker_design)).
- **Vampire Survivors**: a evolução troca a arma por outra visivelmente maior; a abertura do baú é espetáculo de caça-níquel ([NWR](https://www.nintendoworldreport.com/review/64583); [AV Club](https://avclub.com/vampire-survivors-is-an-addictive-castlevania-parody-1848883748)).
- **Nova Drift**: módulos encadeados mudam o comportamento da nave (build de granadas que vira chuva de estilhaços) ([Steam](https://store.steampowered.com/app/858210)).
- **A Dark Room**: jogo "que se desdobra": cada opção nova é uma mudança de capacidade do protagonista; fogo → construtor → vila → mapa ([Mechanics of Magic](https://mechanicsofmagic.com/2026/05/14/critical-play-a-dark-room-2/); [GDC 2021](https://media.gdcvault.com/GDC+2021/ArthurDavis_ADarkRoomNarrativeReview.pdf)). Incrementais "de desdobramento" revelam mecânicas em vez de só subir número ([itch](https://itch.io/post/11441041)).
- **Brotato**: item quase sempre com contrapartida ([bloxodes](https://bloxodes.com/wiki/brotato/items)); excesso de itens fracos dilui a loja ([Steam](https://steamcommunity.com/app/1942280/discussions/0/3493130356499869128)).
- **Ball x Pit**: fusão de bolas é o que mais muda o jogo ([Game8](https://game8.co/articles/reviews/8718)).

Regra prática: cada upgrade muda **um verbo, uma regra, um visual ou uma tag**. +% só como degrau entre dois desses.

### 25 upgrades para o corretor (tags entre colchetes)

**Ferramentas (mudam o verbo)**
1. **Esfregão de Cabo Longo** — limpa em faixa de 3 m; o personagem gira o esfregão como bastão. [Bagunça]
2. **Balde Sem Fundo** — balde vira portal: o que entra some direto (adeus viagens ao incinerador), mas faz "gloop" que testemunhas ouvem. [Bagunça, Testemunha]
3. **Pá de Carvoeiro** — fuligem vira "carvão" vendável; limpar fogo dá dinheiro. [Fogo]
4. **Tapete Enrolável** — esconda qualquer mancha embaixo de um tapete; laudo aceita, mas tapete torto é pista. [Bagunça]
5. **Pincel de Retoque** — em vez de limpar, pinta a parede queimada de "cor original" (mais rápido, falha se chover). [Fogo]
6. **Carrinho de Mão Rangente** — carrega 4 objetos pesados de uma vez, com física de momento estilo R.E.P.O. [Pesado]
7. **Lupa Invertida** — realça pistas restantes por 5 s (o "laranja" do PowerWash como item). [Papel]

**Lábia (mudam regras com pessoas)**
8. **"Sempre Foi Assim"** — clique numa testemunha: ela passa a jurar que o celeiro sempre teve aquele buraco. Uma vez por contrato. [Testemunha]
9. **Suborno em Hidromel** — testemunha bêbada esquece o que viu, mas canta alto e atrai outra. [Testemunha]
10. **Diploma Falso de Perito** — testemunhas obedecem a "Não é nada, circulando!" e saem da cena. [Testemunha, Papel]
11. **Culpar o Gato** — 1 pista vira "dano por animal doméstico", cláusula excluída do seguro. [Papel]

**Papelada (muda o laudo)**
12. **Carimbo Dourado** — cada carimbo no laudo dá 1 s de animação com som de martelo e +10% do valor negado; vira o "ding" final da run. [Papel]
13. **Letra Miúda** — no fim, pistas não limpas viram "Força Maior Mágica" se forem tag Mágico. [Papel, Mágico]
14. **Formulário 27-B em Triplicata** — o perito chega 30 s mais tarde (lendo). [Papel]
15. **Cláusula do Fogo Natural** — fuligem passa a ser "desgaste" e não conta como pista. [Fogo, Papel]
16. **Laudo Antecipado** — "bater o ponto" antes de 1 min dá bônus de pressa (Viscera + speedrun). [Papel]

**Ajudantes (adicionam um segundo corpo)**
17. **Aprendiz Goblin** — segue você e esfrega o que você já marcou; desastrado, derruba 1 objeto por contrato. [Bagunça]
18. **Golem Estagiário** — carrega tudo Pesado sozinho até a carroça; lento, pisa nas pegadas e cria pegadas novas (piada sistêmica). [Pesado]
19. **Corvo Contador** — mostra o % de limpeza flutuando sobre cada cômodo. [Papel]
20. **Bardo Contratado** — canta uma balada distraindo testemunhas num raio; quanto mais ele canta, mais mente a letra. [Testemunha]

**Regras de mundo / artefatos (mudam a cena)**
21. **Chuva Encomendada** — compra chuva no início: apaga fogo, mas espalha lama. [Fogo, Bagunça]
22. **Ovo de Dragão de Estimação** — levado para o escritório, choca depois de 5 contratos: um dragãozinho que queima provas de papel na próxima cena. [Fogo, Mágico]
23. **Coroa Derretida** — troféu no escritório: +1 Selo por contrato com tag Fogo; brilha mais a cada uso. [Fogo]
24. **Espelho da Ilusão** — coloca uma ilusão de "parede intacta" sobre o buraco; some se alguém encostar. [Mágico]
25. **Contrato Duplo** — a temporada passa a oferecer dois sinistros na mesma cena (taverna queimada *e* golem sentado); dobra pistas e prêmio. [todos]

Combos que saem sozinhos: 3+15+21 (build de fogo que lucra com fuligem); 8+10+20 (build de lábia, quase não limpa); 6+18+22 (build de extração, leva tudo para casa).

---

## 4. Comédia sistêmica

- **Goat Simulator**: a equipe só corrigiu bugs de crash; "o resto é hilário e fica"; a física descontrolada foi recurso desde o início ([Game Developer](https://gamedeveloper.com/business/q-a-the-weird-wacky-success-that-is-i-goat-simulator-i-); [Game Informer](https://gameinformer.com/games/goat_simulator/b/pc/archive/2014/04/01/goat-simulator-review-game-informer)). Mas resenhas notam que irrita ([trustedreviews](https://www.trustedreviews.com/goat-simulator-review)). Lição: caos físico em objetos de piada, não no controle.
- **Untitled Goose Game**: a lista de tarefas é o único texto do jogo; ela arma a piada e o jogador a entrega ([ACMI](https://www.acmi.net.au/stories-and-ideas/untitled-goose-player-comedians/)); a comédia vem do jogar, não de diálogo ([GDC 2020, paper](https://media.gdcvault.com/gdc2020/GameNarrativeReview/MaryArroz-UntitledGooseGame-paper.pdf)). Parentesco com *Hitman*: objetivo fixo, método livre.
- **Papers, Please**: a estrutura rígida da burocracia casa com mecânica; regras especiais entram aos poucos até ficar "devidamente enlouquecedor"; humor sutil passa pela cabine ([Game Developer](https://www.gamedeveloper.com/design/designing-the-bleak-genius-of-i-papers-please-i-); [Game Informer](https://www.gameinformer.com/2024/01/02/papers-please-10-years-later)).
- **Lethal Company / R.E.P.O.**: a "Empresa" impessoal e a cota que sobe são a piada; R.E.P.O. ganha risada com física de carga e monstros bobos ([PC Gamer](https://www.pcgamer.com/games/horror/r-e-p-o-is-my-new-favourite-co-op-horror-game-which-combines-lethal-companys-looting-loop-with-content-warnings-zany-monsters)).
- **Cult of the Lamb**: arte fofa permite conteúdo horrível sem pesar ([Game Developer](https://gamedeveloper.com/design/interview-corralling-the-inherent-cuteness-of-cult-of-the-lamb)). Para nós: medieval fofo permite fraude descarada.

**Como gerar humor por sistema:**
1. **Contraste de registro**: o contrato fala juridiquês sério sobre um absurdo. "Sinistro nº 0412. Natureza: golem sentou. Duração do assento: indeterminada."
2. **Lista de tarefas que arma a piada** (Goose): "☐ Explicar a cauda do dragão no telhado".
3. **Regras burocráticas que viram absurdo ao se combinar** (Papers, Please): cláusulas cumulativas na temporada.
4. **Consequência física de objeto de piada**: barril que rola, galinha que volta, ovo que choca.
5. **Testemunhas com uma frase cada**, que mudam conforme o que você fez ("Eu juro que vi um... não, era um pato.").
6. **Laudo final gerado** dos fatos da run: "Causa: desgaste natural. Observação: perito encontrou dragão; dragão negou."

**Fórmula de contrato curto (≤ 25 palavras):** `[Segurado com título ridículo]` + `[causador]` + `[verbo doméstico]` + `[local]` + `[valor absurdo]` + `[detalhe que vira pista]`.
Ex.: "Mestre-Cervejeiro Odo declara: dragão *espirrou* na taverna. Pede 4.000 moedas. Obs.: o dragão deixou o chapéu."

---

## 5. Atmosfera visual (3D low-poly com textura pixelada)

| # | Referência | URL | Princípio |
|---|---|---|---|
| 1 | **Delver** | [Steam](https://store.steampowered.com/app/249630) / [retrohandhelds](https://retrohandhelds.gg/delver-a-roguelike-like-they-used-to-make/) | Ambiente 3D blocado + inimigos/NPCs em sprite 2D; meta do artista: "como seria no SNES se rodasse 3D". Sprites resolvem personagens baratos. |
| 2 | **Dusk** | [Wikipedia](https://wikipedia.com/wiki/DUSK) / [PC Gamer](https://pcgamer.com/games/fps/f-it-lets-go-all-the-way-with-this-how-a-small-side-project-for-dusk-snowballed-into-a-complete-overhaul-of-the-games-visuals) | Textura baixa resolução **e paleta limitada** + luz moderna por cima. O remaster mudou a *densidade de texel*: é o parâmetro principal do estilo. |
| 3 | **Lunacid** | [RPGFan](https://www.rpgfan.com/review/lunacid/) / [PC Gamer](https://www.pcgamer.com/lunacid-brings-fromsoftwares-original-rpg-series-into-the-21st-century) | Dithering + low-poly + névoa no estilo King's Field; filtros opcionais. |
| 4 | **Signalis** | [Indie Graze, entrevista](https://indiegraze.com/?p=989) | **Tudo renderizado em 640×360 e ampliado**: resolução interna fixa unifica 3D e pixel art. |
| 5 | **Iron Lung** (não verificado nesta busca) | [Steam](https://store.steampowered.com/app/1846170/Iron_Lung/) | Ver o mundo só por fotos de baixa resolução; a limitação vira mecânica e medo. |
| 6 | **Resurgência PS1** | [GamesRadar](https://www.gamesradar.com/uk/exploring-the-resurgence-of-the-low-fi-3d-visual-style-of-the-ps1-era/) / [GamesRadar, devs](https://www.gamesradar.com/games/survival-horror/indie-devs-discuss-why-low-poly-works-so-well-for-horror-i-actually-think-those-limitations-encourage-weird-unique-compromises) | Limitação gera compromissos estranhos e únicos; névoa nasceu como disfarce de distância de desenho ([NME](https://www.nme.com/features/the-resurgence-of-the-ps1-horror-game-3076237)). |
| 7 | **Godot PSX Style Demo** | [GitHub](https://github.com/MenacingMecha/godot-psx-style-demo) | Shader pronto para Godot: vertex snapping, mapeamento afim, dithering, névoa. Ponto de partida técnico. |
| 8 | **Shader PS1 (godotshaders)** | [godotshaders](https://godotshaders.com/shader/ps1-psx-model/) | Snap no espaço de recorte = grade fixa na tela; intensidade do afim como parâmetro. Usar **fraco** (comédia, não terror). |
| 9 | **Lospec — paletas** | [Lospec](https://lospec.com/palette-list) | Paletas de 8–16 cores ligadas a jogos (ex.: Loop Hero #loam8). Escolher uma paleta e quantizar texturas nela. |
| 10 | **Darkest Dungeon** | [GameSpot](https://www.gamespot.com:443/articles/the-gothic-sensibilities-of-darkest-dungeon/1100-6424880/) | Textura de pergaminho gasto **une a paleta inteira**; o jogo "parece velho como o tempo em que se passa". |
| 11 | **Cult of the Lamb** | [Kotaku](https://kotaku.com/best-game-box-art-2022-final-fantasy-cult-of-the-lamb-1849871501/5) | Três cores de contraste (branco, preto, vermelho) para fofo × sinistro. |

**Números sugeridos (a validar com o dono e no `FEEL.md`/arte):** densidade de **16–32 px por metro** (paredes 32 px/m, chão e props grandes 16 px/m; personagem/sprite um pouco mais denso para leitura); filtro *nearest*; resolução interna 640×360 ou 480×270 ampliada inteira; paleta de 16–32 cores; névoa de cor quente para cenas de fogo; luz por vértice ou poucas luzes fortes (lareira, lampião) em vez de muitas suaves.

---

## 6. UI de contratos e pergaminhos

- **Papers, Please**: o documento *é* a mecânica; regras novas chegam como papel novo ([Game Developer](https://www.gamedeveloper.com/design/designing-the-bleak-genius-of-i-papers-please-i-)). Princípio: **o contrato é um objeto que se manipula**, não uma janela.
- **Inscryption**: UI diegética; balança e velas na mesa são interface ([DiGRA](https://dl.digra.org/index.php/dl/article/download/2474/2467/2503); [GameSpot](https://gamespot.com/reviews/inscryption-review-house-of-cards/1900-6417788/)). Crítica: difícil de navegar e sem desfazer ([Backloggd](https://www.backloggd.com/u/AlexTheGerman/review/951317)). Princípio: diegético sim, mas com atalho e confirmação claros.
- **Cult of the Lamb**: 36 cartas de tarô como buffs da cruzada ([gamepressure](https://www.gamepressure.com/cult-of-the-lamb/tarot-cards/zc101d6)); interface descrita como limpa e direta ([Softonic](https://en.softonic.com/articles/cult-of-the-lamb-review)). Princípio: carta = 1 ilustração + 1 frase.
- **Darkest Dungeon**: pergaminho gasto e traço gótico unem a paleta; o diretor de arte desenha a própria UI ([GameSpot](https://www.gamespot.com:443/articles/the-gothic-sensibilities-of-darkest-dungeon/1100-6424880/); [Game Developer](https://gamedeveloper.com/design/how-a-theme-of-a-road-trip-from-hell-would-shape-darkest-dungeon-ii)).
- **Balatro**: carta com número grande, efeito em uma linha, animação de pontuação que "conta" na frente do jogador ([saschb2b](https://saschb2b.github.io/game-mechanics/games/balatro/patterns)).

**Princípio para nós:** o contrato chega como pergaminho na mesa do escritório; 3 linhas (quem, o quê, quanto) + 1 detalhe-pista; descrição longa só no hover (preferência registrada do dono). Assinar = arrastar o selo. Laudo final = mesmo pergaminho com carimbos que caem um a um contando o dinheiro (estilo Balatro).

---

## Recomendações para o protótipo (priorizadas)

1. **Primeiro minuto roteirizado e impossível de errar:** contrato fixo (dragão espirrou na taverna), 5 pistas, 60–90 s no relógio, termina com carimbo e dinheiro. Só depois o sorteio.
2. **Um verbo de limpeza com feedback no quadro** (mancha some enquanto segura) + **% por cômodo com "ding" a ~97%** (PowerWash).
3. **"Bater o ponto" a qualquer hora + laudo cômico gerado dos fatos** (Viscera + Goose). É o fim da run e a principal piada.
4. **Relógio do perito** como única pressão (2–4 min). Sem combate.
5. **Contrato = causador × local × agravante** com tags amplas (Fogo, Pesado, Testemunha, Papel, Mágico, Bagunça) desde o início, para upgrades sinergizarem sem código especial (Balatro).
6. **Temporada de 3 contratos com cota crescente**; demissão perde dinheiro, mantém Selos (Lethal Company).
7. **Escolha 1 de 3 Cláusulas entre contratos** — o "build" da run, em pergaminhos.
8. **Árvore no escritório que desbloqueia verbos e ajudantes, não %**; cada compra muda o escritório visualmente (Hades/Dome Keeper). No protótipo bastam ~8 nós: 3 ferramentas, 2 lábias, 2 papeladas, 1 ajudante.
9. **Um artefato carregável com física** por cena (ovo de dragão), levado à carroça ou deixado: dilema tempo × lucro (R.E.P.O.).
10. **Visual:** resolução interna fixa (640×360), *nearest*, paleta de 16–32 cores, 16–32 px/m, névoa quente; personagens e testemunhas como sprites (Delver). Shader PS1 só leve.
