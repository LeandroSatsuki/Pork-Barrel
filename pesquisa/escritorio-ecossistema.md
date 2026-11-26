# O escritório como ecossistema entre as missões (Pork Barrel)

Pesquisa 2 do subagente isolado (`game-researcher` + teste de `coerencia-de-mecanicas`), 25/11/2026. Continua `pesquisa/meta-gerenciamento.md`, cujo combo o dono aprovou (D051: Quadro de Chamados, Ordens do Barão, Achados e Perdidos).
Estado: **pesquisa e proposta**. O dono decide, e o que entrar passa por Change Request no GDD.

## O pedido (D052), nas palavras do dono
> "Entre as missões, a gente vai para o escritório e faz a gerência do escritório... trabalhar com o dinheiro que a gente ganha extra... melhorar os equipamentos que nós temos... Fora da área incremental"
>
> "achar coisas escondidas, bem escondidas... não faça parte da gameplay para funcionar... exclusivas... como se fosse um pedestal... Stardew Valley... essas bobeirinhas que em um conjunto faz um ecossistema bacana"
>
> "Phasmophobia... você vai desbloqueando as coisas para você levar pro local, às vezes vai ficando mais difícil... construir realmente um ecossistema de um escritório"

## Resumo (10 linhas)
1. **Conflito a resolver primeiro:** os equipamentos que o dono quer "fora da árvore" já estão *dentro* dela. O ramo Almoxarifado tem Balde, Esfregão de Três Cabeças, Carrinho, Martelo Pesado, Fole de Bolso e Balde Sem Fundo, todos no código (`feel.gd`). A proposta é **tirar esse ramo da árvore e transformá-lo no Armário de Equipamentos**, com níveis. A árvore fica com Lábia e Escritório (12 nós), que são regra e gente, não ferramenta.
2. **Phasmophobia** funciona porque você **escolhe o que levar** e a casa pede uma coisa diferente a cada vez. Ele cansa porque os níveis viraram moagem, com itens que pouco mudam, e porque o lugar se repete. As duas reclamações aparecem nas fontes, e o próprio estúdio diz que a progressão "é conhecimento".
3. **Armário:** 6 equipamentos em 2 níveis agora (o 3º depois da jam). Cada nível é uma **troca**, não um "+%": ganha uma coisa e perde outra.
4. **Maleta:** esfregão, martelo e fole vão sempre. Há **2 vagas** para Balde, Carrinho de Mão, Lanterna ou Pé de Cabra. O jogador lê o chamado e escolhe. É a decisão Phasmophobia, e a UI é só 2 casas na folha do contrato.
5. **"Vai ficando mais difícil":** o nível 2 de cada ferramenta custa coroas e **Vales-Torresmo**, a moeda dos desafios (§8). No 1º rascunho, o portão era o carimbo de ouro; os vales o substituem. A ferramenta melhor pede ir à dungeon cumprindo desafios, e os agravantes e a cota seguem subindo.
6. **Escondidos:** 2 por cenário (10 até a Mansão), em **lugar fixo**, nunca sorteado. Cada um se esconde atrás de um verbo que já existe: conserto vivo, pulo, armário consertado, pé de cabra, lanterna. Não valem coroa nem poder.
7. **Exposição:** uma **Estante do Bart** só, para não ter duas prateleiras. Embaixo ficam os artefatos (Achados e Perdidos, custam a cota); no alto, o pedestal dos escondidos (custam tempo na fase).
8. **História:** o **Juninho é o curador** da estante. As etiquetas dele são precisas demais, uma pista justa como as da narrativa-r3 §5, mas nunca obrigatória. O Gato dorme sempre ao lado do escondido mais novo.
9. **O que puxa de volta:** cada escondido achado faz o Juninho soltar o **rumor** do próximo ("dizem que o moleiro esconde alguma coisa no alto da tremonha"). É uma lacuna com endereço, como as minhocas do Stardew e as páginas do Tunic.
10. **Escopo até 18/12:** Armário com 2 níveis, Maleta, Lanterna, 10 escondidos e a Estante. Modelos novos: 10 escondidos, a lanterna, o pé de cabra e ~5 variações de nível (recolor ou acessório). Depois da jam: o nível 3, um 3º escondido por cenário e a decoração do escritório.

**Parte 2, em 4 linhas** (os adendos do dono, §8–§10):
- **Desafios** acumulados ("limpe 50 manchas"), em que o jogador **pega 3 de 5**, numa camada própria. As Ordens do Barão encolhem para 1 carta lacrada por semana.
- **Moeda extra: Vale-Torresmo** (ENTRA SE). Só sai de desafios e só se gasta no Armário e nas Reformas do escritório, nunca na árvore nem na cota. O ramo Escritório da árvore vira o catálogo de Reformas, e a árvore fica com a Lábia.
- **O "tchan":** o escritório reage antes do clique (Bart sujo, vale caindo no pote, Juninho pondo o artefato na estante), com no máximo 2 momentos por volta.
- **Menus diegéticos no nível barato:** escritório 2D pintado, em que cada objeto abre um painel com moldura (quadro de cortiça, carta lacrada, quadro de giz, armário, estante, pote, calendário). Ajustes e pausa ficam fora do mundo. É direção de design para depois do estudo, não para agora.

---

## 1. O que leva para o local: loadout entre runs

| Jogo | Como funciona | Por que puxa de volta | O que cansa ou falha | O que levar ao Pork Barrel |
|---|---|---|---|---|
| **Phasmophobia** | Cada equipamento tem 3 níveis (de 22 para 60 itens na Ascension, v0.9). Desbloquear o nível custa caro e pede nível de jogador; levar o item ao contrato custa o mesmo em qualquer nível ([Kinetic Games](https://kineticgames.co.uk/news/phasmophobia-ascension); [Dot Esports](https://dotesports.com/general/news/phasmophobia-ascension-new-item-tier-system-explained); [Shacknews](https://shacknews.com/article/136693/phasmophobia-update-v09-patch-notes)) | Você escolhe o kit pela casa e pelo fantasma; o nível novo muda o jeito de investigar | Moagem longa por itens fracos ([Push Square](https://www.pushsquare.com/reviews/ps5/phasmophobia); [Vaporlens](https://vaporlens.app/app/739630/phasmophobia)); "repetitivo depois de uma semana" ([Gamebrain](https://gamebrain.co/game/phasmophobia)). O CEO diz que a progressão "é conhecimento" e que não vai mudar ([PCGamesN](https://www.pcgamesn.com/phasmophobia/live-service-interview)) | **Escolher o kit pelo lugar.** Níveis curtos (2, não 3) e cada nível uma **troca**. O lugar novo (D038) é o que mata a repetição |
| **Lethal Company** | Loja da nave (lanterna 15, pá 30, teleporte 375...), paga com os mesmos créditos que contam para a cota ([Destructoid](https://www.destructoid.com/how-to-buy-tools-in-lethal-company/); [Prima](https://primagames.com/gaming/lethal-company-all-items-and-how-to-use-them)) | Comprar ferramenta **come a cota** | Item que não paga o preço | O nosso Armário usa as **economias** (fora da cota). O que come a cota já é o artefato guardado (D051) |
| **Darkest Dungeon** | Provisões compradas a cada expedição (tocha, comida, pá, chave), escolhidas pela região ([GameSkinny](https://www.gameskinny.com/tips/darkest-dungeon-provisioning-guide/); [Gamepressure](https://www.gamepressure.com/darkestdungeon/provisions/z38425)) | A região pede o kit: chave nas Ruínas, antídoto no Weald | Gastar demais com margem de segurança | **O chamado pede o kit:** a Torre à noite pede lanterna, e o G com o artefato longe pede carrinho |
| **Dave the Diver** | Traje (profundidade), tanque (oxigênio) e arpão (peixe grande), comprados no app; o arpão pede o traje e o tanque ([Escapist](https://www.escapistmagazine.com/best-early-upgrades-in-dave-the-diver/); [PC Gamer](https://pcgamer.com/dave-the-diver-upgrade-weapons)) | O equipamento **abre lugar**: mais fundo, peixe novo | A moagem por dinheiro nos níveis altos | O equipamento abre **esconderijo** (lanterna, pé de cabra), não abre cenário. O cenário abre pela história |
| **PowerWash Simulator 1 e 2** | Lavadoras e bicos (inclusive triplo), sabão por lavadora ([Epic](https://store.epicgames.com/news/everything-you-need-to-know-about-powerwash-simulator-2-s-tools-upgrades-and-more); [Prima](https://primagames.com/tips/how-soap-works-in-powerwash-simulator-2)) | Ferramenta nova = sujeira difícil fica gostosa | — | O **esfregão** com bico próprio por nível |
| **Dredge** | Barco com grade de espaço; motores, varas, redes e luzes ocupam vagas; luz contra o pânico ([ProGameGuides](https://progameguides.com/dredge/dredge-all-boat-upgrades-and-how-to-get-them/); [wiki](https://dredge.wiki.gg/wiki/Items)) | Vagas limitadas = escolher | — | **Vagas limitadas na maleta** (2), sem grade (a grade é UI demais) |
| **Hades** | A arma é escolhida antes da run, e cada arma tem aspectos; o Espelho dá talentos com duas versões alternáveis ([saschb2b](https://saschb2b.github.io/game-mechanics/games/hades/meta-progression)) | Trocar de arma muda a run inteira | — | **Nível como troca** (as duas faces do Espelho): ninguém fica sempre com o "melhor" |
| **Viscera Cleanup Detail** | O kit é o mesmo; a pontuação volta ao escritório como papéis espalhados ([wiki](https://viscera-cleanup-detail.fandom.com/wiki/Punchomatic)) | — | — | Só confirma: o escritório é onde a consequência se vê |

**Lições para o Armário:**
1. **Escolher o kit é a decisão; o nível é tempero.** O Phasmophobia cansou quem jogou uma semana porque o kit não mudava e o lugar se repetia.
2. **Poucos níveis, cada um com troca** (Hades). Item que só soma é item que se compra e se esquece.
3. **Equipamento que abre algo no lugar** (Dave, Dredge) puxa de volta à dungeon. Equipamento que só acelera, não.

## 2. Colecionável escondido que vira exposição

| Jogo | Como esconde | Como expõe | Lição |
|---|---|---|---|
| **Stardew Valley** | "Minhocas" no chão marcam o ponto de artefato; cavar revela ([Destructoid](https://destructoid.com/stardew-valley-full-artifacts-list-and-where-to-find-them-all)) | O museu do Gunther; doar abre prêmios por quantidade (5, 10, 15... 90), e há a estátua por 15 artefatos ([wiki](https://stardewvalleywiki.com/Stardew_Valley_Museum_%26_Library)) | **Um sinal no mundo diz "aqui tem algo"**; a contagem tem marcos |
| **Animal Crossing** | Fóssil enterrado; precisa da avaliação antes de doar ([Nookipedia](https://nookipedia.com/wiki/Museum); [iMore](https://www.imore.com/animal-crossing-new-horizons-fossil-guide)) | Museu do Blathers, com salas; repetido não entra e pode ser vendido | **Doar ou vender** (o nosso artefato, D051); a peça repetida tem outro destino |
| **Hollow Knight** | Diários e selos atrás de parede quebrável ou porta trancada ([Fextralife](https://hollowknight.wiki.fextralife.com/Wanderer's+Journal); [game-checklists](https://game-checklists.com/hollow-knight/journals-checklist/)) | Não expõe: vende ao Lemm (200 geo por diário); não conta para a conclusão ([wiki](https://hollowknight.wiki/w/Relic_Seeker_Lemm)) | **Parede quebrável = o lugar avisa**. O Lemm mostra o risco: virou moeda, perdeu a graça de coleção |
| **Tunic** | A câmera fixa esconde caminhos óbvios para o personagem; as páginas do manual dão dicas de outras ([Unity blog](https://blog.unity.com/games/smoke-mirrors-and-scrolling-textures-behind-the-scenes-of-tunic); [GameSpot](https://Www.Gamespot.com/articles/tunics-in-game-manual-gives-mechanical-importance-to-collectibles/1100-6509945/); [Superjump](https://superjumpmagazine.com/tunic-hides-its-secrets-in-plain-sight)) | As páginas no manual | **Nada é impossível antes de saber; só não se sabe que é possível.** A dica de um segredo vem de outro |
| **Outer Wilds** | Nada é trancado por item; o diário de bordo liga rumores ([Game Developer](https://gamedeveloper.com/design/outer-wilds-critical-analysis); [Super Jump](https://medium.com/super-jump/outer-wilds-reinvented-video-game-progression-74ec5e5fdd5)) | O modo rumor: um quadro de cartas ligadas | **Rumor com endereço.** O nosso quadro de investigação já é assim |
| **A Short Hike** | Penas em baús e penhascos; a maioria vem de pedidos de NPC ([Wikipedia](https://en.wikipedia.org/wiki/A_Short_Hike); [Switchblade](https://www.switchbladegaming.com/cozy-games/a-short-hike-guide/)) | Não há prêmio pelos 100% ([GameSpew](https://www.gamespew.com/2021/11/a-short-hike-review/)) | **Achar já é o prêmio**, quando o lugar é gostoso de olhar |
| **Untitled Goose Game** | Listas secretas ("To Do (As Well)") que só aparecem quando você cumpre a primeira tarefa delas ([Nintendo Life](https://nintendolife.com/news/2020/05/guide_untitled_goose_game_walkthrough_-_puzzle_solutions_and_to-do_list_objectives); [DBLTAP](https://www.dbltap.com/posts/untitled-goose-game-secret-to-do-list-how-to-unlock-01dpm36yxndy)) | A lista riscada; a coroa ao completar | **A coleção se revela ao ser achada**: a casa vazia aparece com o primeiro achado |
| **Hitman (WoA)** | Desafios e descobertas por mapa; maestria até 20 por mapa, que abre pontos de partida e ferramentas ([PocketGamer](https://www.pocketgamer.com/hitman-3/how-to-reach-level-20-on-each-map); [Gamepressure](https://www.gamepressure.com/hitman/mission-summaries-challenges-mastery-levels/z88880)) | Lista de desafios por mapa | **Por mapa**, e a descoberta abre **ferramenta e ponto de partida**: o equipamento volta ao lugar |

**O que torna um esconderijo bom** (síntese das fontes, aplicada ao nosso jogo):
1. **O lugar avisa sem apontar.** A parede rachada do Hollow Knight, a minhoca do Stardew. Aqui: o quadro torto, o armário que range, a tábua solta, a fresta com luz.
2. **Usa um verbo que o jogador já sabe** (Tunic). Aqui: consertar, pular, guardar, queimar, esfregar. Nenhum verbo novo, só um uso novo.
3. **Lugar fixo** (Hitman, Tunic). Esconderijo sorteado não se aprende e não vira conversa entre jogadores.
4. **A dica de um vem de outro** (Tunic, Outer Wilds). Aqui: o rumor do Juninho.
5. **Achar é o prêmio** (A Short Hike). Não pagar em coroa, ou vira Lemm.

## 3. Base com identidade que muda com o que se traz

| Jogo | O que muda | Lição |
|---|---|---|
| **Hades** (a Casa) | O Contratante vende reformas, a maioria cosmética, e algumas funcionais (a Lista de Profecias, uma mesa melhor que abre obras maiores), pagas em gemas e diamantes ([PC Invasion](https://www.pcinvasion.com/hades-guide-house-of-hades-house-contractor-upgrades/3)) | A casa muda **de acordo com o que você fez**. O cosmético é barato e o funcional é raro |
| **Cult of the Lamb** | A base gasta o que a cruzada trouxe; o culto pede manutenção ([GamesRadar](https://www.gamesradar.com/have-you-tried-cult-of-the-lamb-a-cult-sim-thats-animal-crossing-meets-hades)) | Manutenção vira planilha: **não copiar** |
| **Darkest Dungeon** | Os prédios sobem com relíquias da expedição ([SegmentNext](https://segmentnext.com/darkest-dungeon-building-upgrades)) | Bom, mas pede segunda moeda (cortada na pesquisa 1) |
| **Dredge** | O barco muda com o que se pesca e pesquisa | O equipamento é a "casa" que se leva |
| **Persona 5** | O quarto do sótão começa sujo e se arruma aos poucos; a decoração vem de amigos e da máquina de garra, e algumas peças abrem eventos ([Samurai Gamers](https://samurai-gamers.com/persona-5/room-decorations-list/); [Twinfinite](https://twinfinite.net/guides/persona-5-clear-out-attic-how/)) | **Cada objeto tem quem deu**: a decoração conta a relação |
| **PowerWash Simulator 2** | Base com móveis e prateleira de lembranças que permite rejogar o serviço ([Wikiwand](https://www.wikiwand.com/en/articles/PowerWash_Simulator_2)); crítica: rasa ([PC Gamer](https://www.pcgamer.com/games/sim/powerwash-simulator-2-review)) | Prateleira com **"rejogar daqui"** = a estante abre chamado |

**Lição:** o escritório ganha identidade com **objetos que vieram de um lugar e de alguém**, como a Persona e a Casa do Hades. A decoração livre, que não puxa para nada, fica para depois da jam.

---

## 4. A proposta: o ecossistema do escritório

O escritório tem 4 móveis. Cada um recebe algo da dungeon e manda o jogador de volta a ela:

| Móvel (escritório) | Recebe | Devolve | Quem apresenta (D031) |
|---|---|---|---|
| **Mesa** (Quadro de Chamados, D051) | cenários abertos, ordens cumpridas, conjuntos completos | **o chamado**: lugar, acontecimento, tamanho, luz | Barão |
| **Quadro** (Ordens do Barão + árvore Lábia/Escritório) | o laudo | metas com endereço | Barão |
| **Armário de Equipamentos** (novo; ex-ramo Almoxarifado) | economias + carimbos de ouro | **o kit da maleta** | (sugestão) o próprio Bart, ou o Primo Marceneiro |
| **Estante do Bart** (Achados e Perdidos, D051 + pedestal dos escondidos) | artefatos guardados + escondidos achados | chamado especial (conjunto) + **rumor do próximo escondido** | Juninho (curador) |

### 4.1 Equipamentos: o Armário e a Maleta

**Regra geral:**
- **sempre vão:** esfregão, martelo e fole. São os verbos do núcleo (D019);
- **maleta com 2 vagas** para os opcionais. Uma 3ª vaga pode ser nó da árvore (Escritório) depois;
- **cada nível custa economias (coroas) e Vales-Torresmo** (§8). Os vales só saem de desafios cumpridos nas dungeons; no 1º rascunho, o portão era o carimbo de ouro. O **nível 3, depois da jam**, pede ainda um desafio de **arriscado com agravante** (M6). É o "vai ficando mais difícil" do Phasmophobia: a ferramenta boa vem de ir à dungeon e cumprir o difícil;
- **nível é troca:** o nível de cima ganha uma coisa e perde outra, e o jogador pode **voltar ao nível de baixo** no Armário, de graça (as duas faces do Espelho do Hades).

| Equipamento | Vai | Nível 1 (hoje) | Nível 2 (troca) | Nível 3 (depois da jam) | Já no código? |
|---|---|---|---|---|---|
| **Esfregão** | sempre | o de hoje | **Três Cabeças:** pincel 2× mais largo, **mas** 20% mais lento no mexer (não pega canto fino com a mesma pressa) | Espuma Teimosa: continua limpando 3 s onde passou | 2× sim (`esfregao3_mult`); a lentidão é nova |
| **Martelo** | sempre | o de hoje (anel 0,8 s, ±0,06/±0,15) | **Pesado:** 2 pregos por martelada perfeita, **mas** a janela "bom" cai de ±0,15 para ±0,10 | Latão: o anel nunca erra o "bom", mas não há "perfeito" | 2 pregos sim (`martelo_pesado`); a janela é nova |
| **Fole** | sempre | o de hoje (8 bombadas, −10%/s parado) | **De Bolso:** metade das bombadas, **mas** o fogo cai 2× mais rápido parado | Queima em qualquer tocha/lampião | sim (`fole_bolso_mult`, `fogo_extra_raio`); separar os dois efeitos |
| **Balde** | vaga | carrega 3 restos | **Balde de Ferro:** 4 restos e arroto triplo, **mas** andar −10% com ele cheio | Sem Fundo | sim (`balde_cap`, `balde_bonus`, `balde_sem_fundo`) |
| **Carrinho de Mão** | vaga | artefato em velocidade normal | **Reforçado:** aguenta 2× a batida e leva **1 resto** junto, **mas** não sobe a espiral rápido (Torre) | leva 2 coisas | sim (`carrinho_quebra_mult`) |
| **Lanterna** (nova) | vaga | cone de luz quente na noite (Torre, Porto, G ao ar livre); **luz emissiva, sem omni nova** (limite do Web, consertos-vivos) | **Lanterna Furta-Fogo:** a 2 m de um esconderijo, a fresta brilha (sinal, não seta) | mostra a prova "invisível" do Porto (se existir) | não: 1 modelo + shader |
| **Pé de Cabra** (novo, opcional) | vaga | abre tábua pregada, caixote lacrado e alçapão: só esconderijos e atalhos, **nunca prova** | — | — | não: 1 modelo + 1 gesto (reusa o "segurar" do artefato) |

**A decisão entre contratos:** a folha do chamado já diz o lugar, o acontecimento, o tamanho e, com este sistema, **se é de noite**. Duas vagas para quatro opcionais: na Torre de noite, **lanterna + carrinho**; no Moinho de dia com roubo, **balde + carrinho**; para caçar o escondido da Forja, **pé de cabra + balde**. Não há kit dominante enquanto cada cenário pedir uma coisa (o teste fica para o robô, §7).

**Tela:**
- **Armário:** a placa escura da árvore, reusada como aba ("Metas" | "Armário"). Os 6 equipamentos ficam em fila, com 2 níveis cada. É o mesmo código de nó e post-it: **sem UI nova de verdade**;
- **Maleta:** **2 casas na folha do chamado**, e clicar troca o ícone. Nada mais.

**O que sai da árvore:** o ramo Almoxarifado inteiro. A árvore fica com **Lábia** (Lupa, Culpar o Gato, Relógio de Bolso, Letra Miúda, Carimbo de Ouro, Contrato Duplo) e **Escritório** (Café, Rato, Juninho Ajudante, Corvo, Primo, Lareira), que é o "incremental" de regras e gente. A Lareira pode virar "+1 vaga na maleta" no lugar de "+1 cláusula", se o dono quiser.

### 4.2 Escondidos: as bobeirinhas do pedestal

**O que são:**
- **bobeirinhas do reino**, uma por história boba do lugar, no tom da D009;
- **não valem coroa, não dão poder e não contam para a cota**. Achar é o prêmio (A Short Hike), e a peça vai para o pedestal;
- **2 por cenário agora** (10 até a Mansão), **lugar fixo por cenário**, sempre no mesmo canto, em qualquer contrato daquele cenário;
- alguns só existem na sala do M ou do G. Isso empurra o jogador a pegar o contrato maior.

**Como se escondem** (sempre um verbo que o jogador já sabe e um sinal no lugar):

| Truque | Sinal no lugar | Verbo | Exemplo |
|---|---|---|---|
| **Atrás do conserto vivo** (D049) | o quadro torto, a porta fora da dobradiça | consertar | o quadro volta ao prumo e mostra um nicho na parede |
| **No alto** | um caixote ou barril encostado, como degrau | pular (D045, 0,5 m) | em cima do armário da Forja, sobre a viga do Moinho |
| **Dentro do armário consertado** | o armário que range (destrava o guardar, consertos-vivos) | consertar, depois guardar | ao guardar a 1ª prova, a porta revela o fundo falso |
| **Debaixo da fuligem ou da farinha** | uma mancha "que não é prova": sem contorno, cor diferente | esfregar | esfregar revela um desenho ou a marca de um alçapão |
| **Atrás da tábua pregada** | a tábua com prego torto e luz na fresta | pé de cabra | o alçapão do celeiro |
| **No escuro** | um canto sem luz, à noite | lanterna | a fresta da escada da Torre |

**Primeira lista** (a escrita e a arte confirmam; o tom é bobo e cada peça é de alguém do lugar):

| Cenário | Escondido 1 | Escondido 2 |
|---|---|---|
| **Forja** | a **dentadura de ferro** do Mestre Ulrich (no nicho atrás do quadro torto) | o **diário de rimas ruins** do Bodo (em cima do armário, pelo caixote) |
| **Moinho** | o **pão em forma de rosto** da Dona Mafalda (debaixo da farinha, no mezanino) | a **coleção de pedrinhas** do Pipo (no alçapão do celeiro, pé de cabra; só no M) |
| **Torre** | a **varinha de brinquedo** do Mestre Ambrósio (na fresta escura da espiral, lanterna) | a **carta de amor** da Selene ao jardineiro (fundo falso da estante consertada) |
| **Porto** | o **pato de borracha do capitão** (no alto dos caixotes, pulo; só no G) | a **garrafa com mensagem** (debaixo da maresia) |
| **Mansão** | o **retrato do Barão bebê** (atrás do quadro torto) | a **meia do Gato** (no escuro, lanterna) |

**Exposição: a Estante do Bart (uma só)**
- **Prateleiras de baixo:** os **artefatos guardados** (Achados e Perdidos, D051), em conjuntos de 3 por cenário. **Custam a cota.**
- **Pedestal no alto:** os **escondidos**, em casas que só aparecem depois do primeiro achado daquele cenário (Untitled Goose Game). **Custam tempo na fase.**
- Clicar na peça mostra a etiqueta do curador (Juninho) e o nome de quem perdeu.
- Ao completar os 2 escondidos de um cenário, o escritório ganha **uma lembrança à vista** (a âncora do Porto na parede, o moinhozinho na mesa). É a Casa do Hades e o quarto da Persona, sem loja de decoração.

**Como puxa de volta à dungeon:**
1. **Rumor do Juninho:** cada escondido achado faz o Juninho comentar o próximo, sem dar o lugar exato ("Dizem que a Dona Mafalda faz pão com cara de gente... e que ninguém varre o mezanino"). O rumor fica numa linha da estante. É o Outer Wilds e o Tunic com a voz do estagiário.
2. **O chamado mostra a casa vazia:** a folha do chamado marca "escondido: ?" quando o cenário ainda tem um. É só um ícone.
3. **As Ordens podem pedir um escondido** (raramente, 1 em cada 10), com recompensa de agravante ou chamado especial, como na D051.

**Conversa com a história (D029/D030), sem pista obrigatória:**
- O **Juninho é o curador** ("Eu cuido, adoro organizar!", narrativa-r3 §6). As etiquetas dele são **precisas demais**: ele sabe de quem é cada coisa antes de alguém contar, como as dicas da narrativa-r3 §5 (pista justa nº 1). Ninguém comenta. No final, quem releu as etiquetas entende.
- O **Gato dorme sempre ao lado do escondido mais novo** do pedestal. Ele marca "onde está o poder", como a pista justa nº 3.
- **Regra:** nenhum escondido é prova do culpado, e o final não pede nenhum. Quem não achar nada vê a mesma história (D026: a história fica nas pausas).

### 4.3 O mapa do ecossistema

```
                       ┌───────────────────────── economias ◄──── comissão (laudo)
                       ▼                                              ▲
            ARMÁRIO (nível 1/2) ◄── Vales-Torresmo ◄── DESAFIOS (§8) ◄┤
                       │                                              │
                       ▼                                              │
   MESA: chamado ──► MALETA (2 vagas) ──► DUNGEON ─────────────────────┤
   (lugar, noite,      ▲                    │  verbos + lanterna,      │
    acontecimento,     │                    │  pé de cabra, pulo       │
    "escondido: ?")    │                    ├─► artefato inteiro ──► vender (cota) │ guardar
        ▲  ▲  ▲        │                    │                               │
        │  │  │   o chamado pede o kit      ├─► escondido ──► PEDESTAL ──► rumor do Juninho ──┐
        │  │  │                             │                     │                          │
        │  │  └── conjunto de artefatos ◄───┘   ESTANTE (Achados) ◄┘                          │
        │  │       completo (chamado especial)                                                │
        │  └──── ORDENS DO BARÃO (recompensa: especial ou agravante) ◄── laudo, escondido     │
        └──────────────────────────────────────────── "escondido: ?" na folha ◄───────────────┘
   COTA (sobe +15%/semana) ── aperta: vender ou guardar; o kit seguro ou o de caça
```

**Ciclos de reforço (o que segura o jogador além da semana):**
1. **Kit:** desafio cumprido na dungeon → Vales-Torresmo → nível 2 → kit melhor → desafio mais difícil (agravante).
2. **Caça:** rumor → chamado daquele cenário → kit de caça (lanterna, pé de cabra) → escondido → rumor seguinte.
3. **Coleção:** artefato guardado (custa a cota) → conjunto → chamado especial → mais artefato.

Os três passam pela **Mesa**. Nenhum termina numa tela parada.

---

## 5. Teste de coerência

### 5.1 Cartas e vereditos
| Carta | Tipo | Entra de | Sai para | Teste decisivo | Veredito |
|---|---|---|---|---|---|
| **Armário (2 níveis)** | ferramenta/upgrade | economias, Vales-Torresmo | maleta, verbos | **2+** passa; **redundância** com o ramo Almoxarifado: **resolvida tirando o ramo da árvore** | **ENTRA SE** o Almoxarifado sair da árvore |
| **Nível como troca** | regra | — | decisão do kit | **decisão:** sem troca, o nível 2 é dominante e o Armário vira "compre e esqueça" (o Phasmophobia) | **ENTRA** |
| **Maleta (2 vagas)** | sistema | chamado | dungeon | **decisão:** só há escolha se cada cenário pedir um opcional diferente. Medir com o robô | **ENTRA SE** o robô mostrar que nenhum par de opcionais é o melhor em todos os cenários |
| **Lanterna** | ferramenta | maleta | escondidos, noite | **2+:** serve a noite (Torre, Porto) e os escondidos. Sem noite, seria só detector de segredo | **ENTRA** |
| **Pé de Cabra** | ferramenta | maleta | escondidos, atalhos | **ilha:** serve só ao escondido. Passa no 2+ se também abrir **atalhos** (a tábua que fecha um corredor), como a escadinha do selo da Torre (D041) | **ENTRA SE** abrir 1 atalho por cenário; senão **CORTA** (o escondido de tábua vira de conserto) |
| **Escondidos (2 por cenário)** | recurso/colecionável | dungeon (verbos) | pedestal, rumor, ordens, chamado | **economia:** não é recurso, é coleção; não precisa de sumidouro. **Porta:** não trava nada. **Ensino:** o primeiro (Forja, atrás do quadro) fica no caminho do 1º conserto vivo | **ENTRA** |
| **Estante do Bart** | UI/registro | artefatos, escondidos | chamado especial, rumor | **redundância:** duas prateleiras viram uma | **FUNDE** Achados e Perdidos (D051) com o pedestal |
| **Rumor do Juninho** | evento narrativo | escondido achado | chamado (endereço) | **leitura múltipla:** etiqueta precisa demais, mas nunca acusa. Passa se nunca nomear o Juninho como suspeito | **ENTRA** |
| **Lembrança à vista no escritório** | UI/cosmético | 2 escondidos de um cenário | — | **remoção:** nada quebra. É enfeite, mas barato e é o "à mostra" que o dono pediu | **ENTRA SE** for 1 sprite por cenário; a decoração livre **ADIA** |
| **Nível 3 dos equipamentos** | upgrade | agravante vencido | — | **custo:** dobra o balanceamento antes da jam | **ADIA** |
| **Consumível pago por contrato** (Darkest, Lethal) | recurso | economias | dungeon | **redundância** com a cota e o artefato; vira papelada, contra a D052 ("não papelada") | **CORTA** |
| **Decoração livre do escritório** (Persona, PWS2) | cosmético | economias | — | **ilha** (a base rasa do PowerWash 2) | **ADIA** |

### 5.2 Problemas (do mais grave ao mais leve)
1. **O Almoxarifado está no código e no `economia.json` como árvore.** Tirar o ramo muda o ritmo da árvore (D034/D036: os primeiros nós baratos eram Balde 150, Lupa 200, Café 150). Saída:
   - o nível 1 dos opcionais (balde, carrinho) já vem de graça;
   - o nível 2 custa o que o nó custava (250–700);
   - a árvore r2 perde 6 nós, e o `pacing-sim` recalibra a meta de "8 a 10 semanas".
2. **Kit dominante.** "Balde + carrinho" pode ser o melhor em todo lugar. Saída: a noite (lanterna) e os escondidos (pé de cabra, lanterna) disputam a vaga. O robô mede o tempo de cada par nos 3 cenários.
3. **O nível 2 deixa o jogo fácil demais?** As medições do robô já fecham em 70–85% sem ferramenta. Saída:
   - a troca de cada nível;
   - a cota +15% por semana;
   - os agravantes (D051).

   Medir: o robô com o kit nível 2 não pode passar de 85% de tempo de folga no M.
4. **Escondido + relógio:** caçar custa tempo do contrato. É de propósito (a troca é o prêmio), mas a primeira peça precisa estar perto do caminho, senão ninguém descobre que o sistema existe.
5. **Lugar fixo × gerador procedural.** As provas são sorteadas sobre as superfícies. O escondido usa as **âncoras** que o `cenario.json` já tem, e o gerador não pode pôr prova em cima do esconderijo. É uma regra nova no `gerador.gd`.
6. **Noite:** a Torre já tem salas com `"luz": "noite"`. A lanterna precisa de luz emissiva ou de um cone sem luz omni nova (o limite do Web, consertos-vivos).

### 5.3 O que é forte e não deve ser cortado
- A **escolha do kit pela folha do chamado**: é a decisão Phasmophobia, e a UI é mínima.
- **Esconderijo com verbo que já existe**: zero mecânica nova, só lugar e sinal.
- **O Juninho como curador**: amarra a coleção à história sem obrigar ninguém.
- **Uma estante só**: os artefatos custam cota e os escondidos custam tempo. São dois custos diferentes no mesmo móvel.

---

## 6. Escopo até 18/12

| Quando | O quê | Código | Modelos novos |
|---|---|---|---|
| **com o M1 da D051** (até 08/12) | **Armário com 2 níveis**: mover o Almoxarifado para a aba "Armário" da placa da árvore, separar os efeitos que hoje são um nó só (fole: bombadas × tocha) e pôr a troca em cada nível | 1–1,5 dia | **~5 variações de nível** (esfregão de 3 cabeças, martelo pesado, fole de bolso, balde de ferro, carrinho reforçado): recolor ou acessório na Forge |
| junto | **Maleta** (2 casas na folha do chamado) + a regra "o chamado diz se é noite" | 0,5 dia | ícones 2D das ferramentas (6) |
| até 11/12 | **Lanterna** (cone emissivo, sinal a 2 m) e **Pé de Cabra** (1 atalho por cenário) | 1 dia | **2** (lanterna, pé de cabra), viewmodel |
| cenário a cenário, junto da arte de cada um | **2 escondidos por cenário** em âncoras fixas + o sinal no lugar (quadro torto, fresta, caixote) | 0,5 dia por cenário | **10** peças pequenas (Meshy rende em peça volumosa; as pequenas também podem sair da Forge) |
| 14/12 (vaga de "desbloqueios do escritório") | **Estante do Bart**: os artefatos (D051) + o pedestal + a etiqueta do Juninho + o rumor + o Gato dormindo + 1 lembrança por cenário | 1 dia | estante 2D (1), 10 ícones de escondido, 5 lembranças 2D |
| antes de cada etapa | `pacing-sim` sem o ramo Almoxarifado; o robô com cada par de opcionais | — | — |

**Total de modelos 3D novos:**
- **~17:** 10 escondidos, a lanterna, o pé de cabra e ~5 variações de nível;
- somam-se aos **15 artefatos da D051** (3 por cenário);
- **2D:** estante, 10 ícones de escondido, 6 de ferramenta e 5 lembranças.

**Depois da jam:**
- o nível 3 dos equipamentos (preso a agravante vencido);
- o 3º escondido por cenário;
- a decoração livre do escritório;
- a vaga extra da maleta como nó;
- a "listinha secreta" que aparece ao achar o 1º escondido de um cenário (Untitled Goose Game);
- a semana com dias como recurso (adiada na D051).

---

# Parte 2 (adendos do dono): desafios, moeda extra, o "tchan" e menus diegéticos

> "a pessoa pega desafios. Por exemplo, limpe sei quantas manchas... são meio que contratos extras... fora dos contratos, que desbloqueariam coisas ou dariam coisas extras. Então, talvez a criação de uma moeda extra... falta a gente dar esse tchan."
>
> "começar a trabalhar também com menus mais diegéticos"

## 8. Desafios e a moeda extra

### 8.1 Referências
| Jogo | Como funciona | Lição |
|---|---|---|
| **Hades**, Lista de Profecias | Objetivos acumulados entre runs; a recompensa é resgatada à mão na lista ([TheGamer](https://www.thegamer.com/hades-best-rewards-fated-list-minor-prophecies/); [ScreenRant](https://screenrant.com/hades-unlock-fated-list-minor-prophecies-guide/)) | Resgatar à mão é um **momento**; a lista atravessa runs |
| **Hitman (WoA)** | Desafios por mapa (morte, descoberta, variados); a maestria abre pontos de partida e ferramentas; um desafio às vezes exclui outro, o que pede rejogar ([PocketGamer](https://www.pocketgamer.com/hitman-3/how-to-reach-level-20-on-each-map); [Gamepressure](https://www.gamepressure.com/hitman/mission-summaries-challenges-mastery-levels/z88880)) | **Desafio que muda o jeito de jogar o mesmo mapa**, e a recompensa volta como ferramenta |
| **Deep Rock Galactic**, assignments | O jogador **pega** a tarefa: cadeias de missões; o Weekly Core Hunt tem 3 missões semanais, cada uma com um prêmio. Crítica de jogador: tarefa que força um tipo de missão sem poder trocar ([wiki](https://deeprockgalactic.wiki.gg/wiki/Assignment); [Gamepressure](https://www.gamepressure.com/deep-rock-galactic/weekly-missions/z4d4c9); [fórum Steam](https://steamcommunity.com/app/548430/discussions/9/1629663905412318312)) | **Escolher qual pegar** e poder **trocar 1** são o que evita a obrigação |
| **Phasmophobia**, tarefas | Tarefas diárias e semanais renomeadas de "desafios" para "tarefas"; a semanal paga $5.000 e 5.000 XP ([SteamDB](https://steamdb.info/patchnotes/10645006); [GINX](https://www.ginx.tv/en/?p=43431)) | Pagar a tarefa na moeda comum a dilui. **A recompensa precisa ter destino próprio** |
| **PowerWash Simulator** | Conquistas e serviços bônus com regra própria ([TrueAchievements](https://www.trueachievements.com/game/PowerWash-Simulator/walkthrough/4)) | Tarefa que pede outro jeito de limpar o mesmo lugar |
| **Dave the Diver** | Pedidos de VIP com prato e ingrediente de lugar fixo ([CommonSenseGamer](https://commonsensegamer.com/dave-the-diver-how-to-get-sea-grapes/)) | Já usado nas Ordens (endereço) |
| **Hades**, gemas (o Contratante) | Uma moeda separada da do Espelho, que paga as reformas da casa, a maioria cosméticas ([PC Invasion](https://www.pcinvasion.com/hades-guide-house-of-hades-house-contractor-upgrades/3)) | **O precedente da moeda extra:** fonte diferente, gasto diferente, e o gasto **se vê na base** |

### 8.2 Desafios × Ordens do Barão: camada própria, com as Ordens encolhendo
| | **Desafios** (novo) | **Ordem do Barão** (M2, D051) |
|---|---|---|
| Quem escolhe | **o jogador pega** (até 3 de 5 oferecidos; troca 1 por semana) | o Barão impõe |
| Escopo | **acumulado** entre contratos: "limpe 50 manchas", "queime 10 sem o fogo cair", "conserte 5 tochas", "leve 3 artefatos sem quebrar" | **um contrato com endereço**: "um dragão no Moinho, 0 provas" |
| Recompensa | **Vales-Torresmo** (a moeda extra) | **conteúdo**: chamado especial ou agravante |
| Ritmo | progride sozinho enquanto se joga | 1 por semana |
| Objeto (§10) | quadro de giz com riscos de contagem | carta lacrada na mesa |

**Veredito:**
- os desafios ficam numa **camada própria**, porque pagam outra coisa e têm outro ritmo;
- para não ter duas listas de 3, as **Ordens encolhem para 1 por semana**: a carta lacrada do Barão. Os desafios ficam com o volume.

**Regras dos desafios:**
- todo desafio é **sobre um verbo ou uma regra de lugar** que já existe (esfregar, consertar, guardar, queimar, levar, pular, a água do Moinho, a espiral da Torre). Nunca "jogue X horas";
- ~1/3 dos desafios **pedem um cenário** ("10 restos na água do Moinho"), o que puxa à dungeon como as Ordens, sem endereço exato de contrato;
- alguns **pedem o kit** ("conserte 3 sem o Martelo Pesado"), à moda do Hitman: é o mesmo lugar jogado de outro jeito;
- **nenhum desafio pede deixar prova**, o que brigaria com o núcleo (D010).

### 8.3 A moeda extra, reavaliada: Vales-Torresmo
**Nome:** **Vale-Torresmo** (EN: *Crackling Voucher*). A piada é a ficção:
- a Pork Barrel nunca paga em dinheiro de verdade, nem ao funcionário;
- o bônus do Barão é um vale de torresmo da cantina;
- o vale fica num **pote de vidro na mesa**, que enche à vista.

Alternativa sóbria: **Selo do Barão** (*Baron's Seal*). Evitar "carimbo", que já é o Carimbo de Ouro da Lábia.

**Hipótese testada:** moeda só de desafios, gasta só no escritório (equipamentos e reformas), nunca na árvore.

| Teste | Resultado |
|---|---|
| **Redundância** (o motivo do corte na pesquisa 1) | O corte valia para uma moeda que **duplicava** a coroa: mesma fonte, mesmo destino. Os vales têm **fonte própria** (desafios, nunca o laudo) e **destino próprio** (Armário e reformas, nunca a árvore nem a cota). Não duplicam. **Passa** |
| **2+** | Entra de desafios (que leem verbos e cenários); sai para o Armário, as reformas do escritório e o pote à vista. **Passa** |
| **Decisão** | Gastar no nível da ferramenta (muda o jogo) ou numa reforma (muda o escritório e dá uma pequena regra). **Passa**, se as reformas tiverem efeito pequeno além do visual (ver abaixo) |
| **Economia: fonte, sumidouro, relevância até o fim** | **Risco real:** 6 ferramentas × 1 nível = poucos itens, e o vale morre na semana 5–6. Saídas: (a) as **reformas** como 2º sumidouro (~8 itens), à moda das gemas do Hades; (b) o nível 3 depois da jam. Com (a), o vale vive até o fim da jam |
| **Ficção** | O vale de torresmo é a cara do Barão (D009, D025). **Passa forte** |
| **Ensino** | A Rosana entrega o primeiro vale ("Bônus? Isso aqui é um VALE.") e o Primo mostra o catálogo. Um encontro basta |
| **Pilar "não competir com a cota"** | A cota é em coroas; o vale não entra nela nem sai dela. **Passa** |
| **Custo** | Contador, desafios em JSON, pote com 3–4 estados, catálogo de reformas. **P/M** |
| **Elo que se mata** | Se o nível 2 deixa tudo fácil, os desafios ficam triviais. Saída: o desafio da semana seguinte sobe (como a cota) |

**Veredito: ENTRA SE**
1. a única fonte for o desafio. Nada de vale por laudo, senão vira coroa 2;
2. houver **dois sumidouros**: Armário (com coroas) e Reformas (só vales);
3. o vale **nunca aparecer no HUD da fase**. Ele existe no escritório, no pote;
4. o `pacing-sim` modelar as duas moedas e mostrar que o vale não sobra antes da semana 8.

**Reformas do escritório** (o 2º sumidouro, do catálogo do Primo Marceneiro). Cada uma **se vê** e quase todas têm uma regra pequena:

| Reforma | Vales | Visível | Regra pequena |
|---|---|---|---|
| Cafeteira de cobre | 3 | a cafeteira fumega na mesa | os primeiros 5 s do contrato com corrida turbinada (ou funde com o Café da árvore) |
| Quadro de giz maior | 4 | o quadro cresce | **4º desafio ativo** |
| Cabideiro da maleta | 5 | a maleta fica pendurada, de couro | **3ª vaga na maleta** |
| Vitrine do pedestal | 4 | vidro e luz no pedestal | o rumor do Juninho fica mais preciso |
| Tapete do Barão (falsificado) | 2 | tapete com o porco bordado | nenhuma (piada) |
| Cama do Gato | 3 | o Gato passa a dormir nela, não na mesa | o Gato traz um presente por semana (D031) |
| Lareira | 6 | fogo aceso | 4 cláusulas para escolher (já existe como nó; **move-se** para cá) |
| Placa "Funcionário do Mês" | 2 | retrato do Bart na parede, com expressão nova | nenhuma (piada) |

**Contradição a resolver:** a Lareira e o Café já são nós da árvore (Escritório). Ou o ramo Escritório da árvore vira o catálogo de reformas (a árvore fica só com Lábia), ou as reformas só repetem o visual. **Recomendo mover**: a árvore fica Lábia (regra de laudo, paga em coroas), o Armário fica com as ferramentas (coroas + vales) e as Reformas com o escritório (vales). Três móveis, três funções, sem duplicata.

## 9. O "tchan": voltar ao escritório é um evento, não um menu

O princípio vem do Hades e da Persona: **o lugar reage ao que você acabou de fazer, antes de você clicar em qualquer coisa.** Tudo curto, sem texto que explica o óbvio (preferência do dono: descrição só no hover).

| Momento | O que acontece (2–4 s, pulável) | Custo |
|---|---|---|
| **Chegada** | O Bart entra pela porta com a sujeira do acontecimento: verde de slime, fuligem do dragão. O retrato dele no HUD do escritório fica sujo até a semana virar | P (tinta no retrato) |
| **O artefato chega** | Se foi guardado, o Juninho atravessa a sala, põe na estante e gira a etiqueta | P (2 frames + tween) |
| **Escondido achado** | Uma luz desce no pedestal, a casa vazia acende e o Gato muda de lugar e deita do lado | P |
| **Desafio cumprido** | O giz risca sozinho o último traço, sobe o som do giz e **cai um vale no pote** (tilintar) | P |
| **Laudo ruim** | A Rosana aparece na porta (D031); papéis com as provas esquecidas ficam **espalhados na mesa** até o próximo contrato (Viscera) | P |
| **Laudo perfeito** | O Barão passa e carimba o laudo na parede ("NEGADO!"), e o carimbo fica pregado | P |
| **Carta lacrada nova** | Segunda de manhã, a carta do Barão já está na mesa, com o lacre de porco intacto | P |
| **Reforma comprada** | O Primo entra, martela 3 vezes (o mesmo som do anel do conserto) e a reforma aparece | P/M |
| **Cenário novo aberto** | Uma ficha nova é pregada no quadro de cortiça com o martelinho, e a moldura do cenário aparece | P |

**Regra:** no máximo **2 momentos tocam na volta**, em fila e na ordem da tabela. O resto acontece em silêncio (a coisa só aparece). Sem isso, o tchan vira espera.

## 10. Menus diegéticos: o escritório é o menu

### 10.1 Referências
| Jogo | O que faz | Lição para nós |
|---|---|---|
| **Dead Space** | Vida e estase no traje, inventário projetado no mundo ([Game Developer](https://gamedeveloper.com/design/diegesis-and-designing-for-immersion); [Giant Bomb](https://www.giantbomb.com/profile/gamer_152/blog/markers-i-a-deep-dive-into-dead-spaces-ui/249377/)) | Tudo diegético pede câmera e arte feitas para isso: **caro** |
| **Metro 2033** | O relógio mostra o filtro e a visibilidade ([Game Developer](https://gamedeveloper.com/design/user-interface-design-in-video-games)) | Um objeto só, com uma função só, lido de relance |
| **Firewatch** | O mapa é de papel, na mão, e tapa a vista ([Game Developer](https://gamedeveloper.com/design/how-firewatch-s-ui-enhances-player-immersion)) | **O objeto abre um papel**: é o nosso nível barato |
| **Papers, Please** | A mesa é a interface: documentos se arrastam e se carimbam ([Game Developer, toy-like interfaces](https://www.gamedeveloper.com/design/building-context-toy-like-interfaces-in-games); [Inverse](https://inverse.com/article/17657-papers-please-her-story-cibele-ace-attorney-story-driven-games)) | Já temos o contrato com carimbo (D027). **A mesa é o hub** |
| **Return of the Obra Dinn** | O livro de bordo é o único menu ([Emily Short](https://emshort.blog/2019/06/06/return-of-the-obra-dinn-lucas-pope/)) | Livro = registro que se folheia (o Manual da Rosana) |
| **Inscryption** | A cabana e a mesa simulam o ritual físico; os objetos da sala são o sistema ([DiGRA](https://dl.digra.org/index.php/dl/article/download/2474/2467/2503)) | Os objetos na mesa são o jogo |
| **Hades** e **Darkest Dungeon** | A Casa e o Hamlet: cada função é um lugar ou personagem; o clique leva a um painel com moldura ([PC Invasion](https://www.pcinvasion.com/hades-guide-house-of-hades-house-contractor-upgrades/3); [wiki](https://darkestdungeon.wiki.gg/wiki/Districts)) | **O nível certo para a jam:** objeto no lugar + painel 2D com moldura temática |
| **Phasmophobia** | A van tem o quadro branco, o diário e o caminhão com os itens à vista ([Kinetic](https://kineticgames.co.uk/news/phasmophobia-ascension)) | O equipamento **à vista** no armário: ver o que se tem sem abrir |

**Risco** (Game Developer, Substack [Diegetic Dilemma](https://indieklem.substack.com/p/19-the-diegetic-dilemma-benefits)): o diegético mal feito confunde e limita a informação. Por isso cada objeto tem **realce e nome no hover**, e o painel aberto é claro e 2D.

### 10.2 Função por função
| Função | Objeto | Gesto | O que se vê **sem abrir** |
|---|---|---|---|
| **Quadro de Chamados** (D051) | quadro de cortiça com 3 fichas presas por tachas | clicar na ficha → a folha do contrato que já existe (pergaminho, D020/D027) | as 3 fichas, a moldura do cenário, a lua (noite), o alfinete vermelho "escondido: ?", a tacha dourada do arriscado |
| **Ordem do Barão** | carta lacrada com lacre de cera em forma de focinho | clicar → quebra o lacre (som) → a carta; depois ela fica pregada aberta no canto do quadro | lacre intacto = ordem nova; carta pregada = em curso; carimbo "FEITO" = cumprida |
| **Desafios** | quadro de giz "Metas da Semana" | clicar → close-up; clicar num desafio oferecido o circula com giz (até 3) | os 3 desafios ativos com **riscos de contagem** (IIII IIII = 37/50) |
| **Vales-Torresmo** | pote de vidro na mesa | hover mostra o número | o nível do pote (4 estados) |
| **Armário** (equipamentos) | armário de ferramentas que range | clicar → a porta abre (2 frames) → painel com as 6 ferramentas penduradas e os 2 níveis | pela porta entreaberta, a cor do nível de cada ferramenta |
| **Maleta** | maleta aberta no chão, junto da porta | clicar → as 2 vagas; clicar numa ferramenta no armário a põe ali | o que já está na maleta, aparecendo pela boca |
| **Árvore** (Lábia) | o "Quadro de Metas da Pork Barrel", placa escura com post-its (mantém a D020) | clicar → o painel da árvore que já existe | quantos post-its estão pregados |
| **Estante do Bart** | estante com o pedestal no alto | clicar numa peça → a etiqueta do Juninho | **tudo**: os artefatos, os escondidos e as casas vazias acesas |
| **Reformas** | o catálogo do Primo sobre a mesa | clicar → o catálogo (painel 2D) | as reformas já compradas estão na sala |
| **Cota da semana** | calendário de parede com a cota em tinta vermelha | hover mostra o número | dias riscados, a cota e o quanto falta |
| **Sair para o contrato** | a porta | clicar depois de assinar | a porta brilha quando há contrato assinado |
| **Ajustes e pausa** | **não diegético** (menu normal, Esc) | — | — |

Os ajustes ficam fora do mundo de propósito: acessibilidade e teclado (skill `opengame-accessibility`, menus por teclado). Todo objeto também tem foco por **Tab** e realce, para quem não vai caçar hotspot.

### 10.3 Nível certo para a jam
| Nível | Como é | Custo | Risco no Web | Recomendação |
|---|---|---|---|---|
| **A. Escritório 2D pintado com hotspots** (Papers, Please, Darkest Dungeon, Hades): os objetos têm 2–4 estados; o clique dá um zoom falso (tween de escala) e abre um **painel 2D com moldura temática** (papel, madeira, giz) | 1 fundo em pixel art + ~12 objetos com estados + molduras | **P/M** (o escritório já é 2D, e as telas da árvore e do contrato já existem como painéis) | nenhum | **ESTE** |
| **B. Escritório 3D com a câmera indo ao objeto** (Inscryption) | sala 3D, câmera em trilho, painéis 2D | **M/G** | luz e performance a mais numa cena que não é a fase | depois da jam, se o dono quiser |
| **C. UI 100% no mundo 3D** (Dead Space) | os textos e botões vivem em superfícies 3D | **G** | texto pequeno ilegível no Web (a Press Start 2P, D050, sofre em superfície inclinada) | **não** |

**Recomendo o nível A:** é Papers, Please com o hamlet do Darkest Dungeon. Ele aproveita o contrato com carimbo, o laudo e a placa da árvore, que já existem e foram aprovados (D020, D027), e coloca tudo num lugar só. **É direção para depois do estudo**: o dono adiou a revisão de UI (D050), e nada disso se constrói agora.

### 10.4 Coerência da Parte 2
| Carta | Veredito | Motivo |
|---|---|---|
| Desafios (pegar até 3 de 5, trocar 1 por semana) | **ENTRA** | 2+ (verbos, cenários, kit → vales); a escolha tem custo (só 3 vagas); puxa à dungeon |
| Ordem do Barão reduzida a 1 por semana | **FUNDE** (ajusta o M2) | evita duas listas de 3 com a mesma cara |
| Vales-Torresmo | **ENTRA SE** (as 4 condições do §8.3) | fonte e destino próprios; morre cedo sem as reformas |
| Reformas do escritório | **ENTRA SE** o ramo Escritório sair da árvore | senão duplica Café e Lareira |
| Momentos de chegada (§9) | **ENTRA**, com teto de 2 por volta | é o "tchan" e custa quase só animação 2D |
| Escritório diegético nível A | **ENTRA** depois do estudo e da rodada de UI | reusa telas aprovadas; o nível C **CORTA** |

**Como a árvore fica com tudo isso:**
- **árvore** = Lábia (coroas). Regras de laudo e papelada, o "incremental" de regras;
- **Armário** = ferramentas (coroas + vales);
- **Reformas** = escritório (vales).

Cada moeda tem dois destinos, e nenhum se repete. Recalibrar no `pacing-sim`.

### 10.5 Escopo da Parte 2 até 18/12
| O quê | Código | Arte |
|---|---|---|
| Desafios (~20 em JSON, contador, quadro de giz) | 1 dia | quadro de giz 2D (2 estados) |
| Vales e pote | 0,5 dia | pote 2D (4 estados) |
| Reformas (6–8) | 1 dia | 6–8 objetos 2D no escritório |
| Momentos de chegada (no máximo 6 dos 9) | 1 dia | frames 2D do Juninho, Primo e Gato; o retrato sujo do Bart |
| Escritório nível A (fundo + hotspots + molduras) | 1,5 dia (na rodada de UI) | 1 fundo, ~12 objetos com estados, 3 molduras |

Tudo é **2D**: não soma modelos 3D aos ~17 da Parte 1. Se o prazo apertar, a ordem de corte é: as reformas sem regra, depois os momentos 6–9, depois o nível A (fica o escritório 2D de hoje, só com os objetos novos).

---

## 11. Perguntas ao dono (a opção recomendada primeiro)

**Parte 1: equipamentos e escondidos**
1. Os equipamentos saem da árvore e viram o **Armário** (Balde, Esfregão, Carrinho, Martelo, Fole e as novas Lanterna e Pé de Cabra), e a árvore fica com Lábia e Escritório? **Sim, o Almoxarifado sai da árvore** / Não, ficam os dois (árvore e Armário).
2. Quantos níveis por equipamento até 18/12? **2 agora, o 3º depois da jam** / 3 agora.
3. O nível de cima é uma **troca** (ganha uma coisa e perde outra, e dá para voltar)? **Sim, troca** / Não, só melhora.
4. O nível 2 custa coroas e Vales-Torresmo (os vales só saem de desafios)? **Sim, coroas + vales** / Coroas + carimbo de ouro (sem moeda nova) / Só coroas.
5. A maleta leva quantos opcionais? **2 vagas** / 3 vagas / todos (sem escolha).
6. Quantos escondidos por cenário agora? **2 (10 no jogo)** / 3 (15) / 1 (5).
7. O escondido dá alguma coisa além de ir ao pedestal? **Nada: achar é o prêmio, mais a lembrança no escritório ao completar o cenário** / Um pouco de coroa / Um bônus pequeno.
8. Artefatos e escondidos ficam na **mesma estante** (artefatos embaixo, escondidos no pedestal)? **Sim, uma estante só** / Dois móveis.
9. O **Juninho é o curador**, com etiquetas precisas demais (pista justa, nunca obrigatória)? **Sim** / Não, a estante não fala.
10. O **Pé de Cabra** entra (abre esconderijo e 1 atalho por cenário)? **Sim** / Não, o esconderijo de tábua vira de conserto.

**Parte 2: desafios, moeda, "tchan" e menus**

11. Desafios: o jogador **pega até 3 de 5** oferecidos e pode trocar 1 por semana? **Sim** / Todos os desafios ativos de uma vez / O Barão impõe os 3.
12. Com os desafios, as Ordens do Barão passam a ser **1 carta lacrada por semana**? **Sim, 1 por semana** / Continuam 3.
13. A moeda extra: **Vale-Torresmo** (EN *Crackling Voucher*), só de desafios, gasta no Armário e nas Reformas, nunca na árvore nem na cota? **Sim, Vale-Torresmo** / Sim, com o nome Selo do Barão / Não, sem moeda nova (o nível 2 pede carimbo de ouro).
14. O ramo Escritório da árvore (Café, Rato, Juninho Ajudante, Corvo, Primo, Lareira) vira o **catálogo de Reformas** pago em vales, e a árvore fica só com a Lábia? **Sim** / Não, a árvore fica como está e as Reformas são só visuais.
15. Na volta ao escritório, tocam **no máximo 2 momentos** (o resto aparece em silêncio)? **Sim, no máximo 2** / Todos, sempre / Nenhum.
16. O escritório diegético: **2D pintado, com objetos que abrem painéis com moldura** (Papers, Please, Darkest Dungeon), depois da rodada de UI? **Sim, 2D com painéis** / Escritório 3D com a câmera indo ao objeto (Inscryption), depois da jam / Manter o escritório de hoje.

## Fontes
- Phasmophobia: [Kinetic Games, Ascension](https://kineticgames.co.uk/news/phasmophobia-ascension) · [Dot Esports](https://dotesports.com/general/news/phasmophobia-ascension-new-item-tier-system-explained) · [Shacknews](https://shacknews.com/article/136693/phasmophobia-update-v09-patch-notes) · [Sirus Gaming](https://sirusgaming.com/phasmophobia-all-equipment-and-tiers-guide) · [Push Square](https://www.pushsquare.com/reviews/ps5/phasmophobia) · [Vaporlens](https://vaporlens.app/app/739630/phasmophobia) · [Gamebrain](https://gamebrain.co/game/phasmophobia) · [PCGamesN](https://www.pcgamesn.com/phasmophobia/live-service-interview)
- Lethal Company: [Destructoid](https://www.destructoid.com/how-to-buy-tools-in-lethal-company/) · [Prima](https://primagames.com/gaming/lethal-company-all-items-and-how-to-use-them)
- Darkest Dungeon: [GameSkinny](https://www.gameskinny.com/tips/darkest-dungeon-provisioning-guide/) · [Gamepressure](https://www.gamepressure.com/darkestdungeon/provisions/z38425) · [SegmentNext](https://segmentnext.com/darkest-dungeon-building-upgrades)
- Dave the Diver: [Escapist](https://www.escapistmagazine.com/best-early-upgrades-in-dave-the-diver/) · [PC Gamer](https://pcgamer.com/dave-the-diver-upgrade-weapons)
- PowerWash Simulator: [Epic, ferramentas do PWS2](https://store.epicgames.com/news/everything-you-need-to-know-about-powerwash-simulator-2-s-tools-upgrades-and-more) · [Prima, sabão](https://primagames.com/tips/how-soap-works-in-powerwash-simulator-2) · [Wikiwand, PWS2](https://www.wikiwand.com/en/articles/PowerWash_Simulator_2) · [PC Gamer, PWS2](https://www.pcgamer.com/games/sim/powerwash-simulator-2-review)
- Dredge: [ProGameGuides](https://progameguides.com/dredge/dredge-all-boat-upgrades-and-how-to-get-them/) · [wiki](https://dredge.wiki.gg/wiki/Items)
- Hades: [saschb2b](https://saschb2b.github.io/game-mechanics/games/hades/meta-progression) · [PC Invasion, Contratante](https://www.pcinvasion.com/hades-guide-house-of-hades-house-contractor-upgrades/3)
- Viscera Cleanup Detail: [wiki](https://viscera-cleanup-detail.fandom.com/wiki/Punchomatic)
- Stardew Valley: [wiki, museu](https://stardewvalleywiki.com/Stardew_Valley_Museum_%26_Library) · [Destructoid, artefatos](https://destructoid.com/stardew-valley-full-artifacts-list-and-where-to-find-them-all)
- Animal Crossing: [Nookipedia](https://nookipedia.com/wiki/Museum) · [iMore](https://www.imore.com/animal-crossing-new-horizons-fossil-guide)
- Hollow Knight: [Fextralife](https://hollowknight.wiki.fextralife.com/Wanderer's+Journal) · [wiki, Lemm](https://hollowknight.wiki/w/Relic_Seeker_Lemm) · [game-checklists](https://game-checklists.com/hollow-knight/journals-checklist/)
- Tunic: [Unity blog](https://blog.unity.com/games/smoke-mirrors-and-scrolling-textures-behind-the-scenes-of-tunic) · [GameSpot](https://Www.Gamespot.com/articles/tunics-in-game-manual-gives-mechanical-importance-to-collectibles/1100-6509945/) · [Superjump](https://superjumpmagazine.com/tunic-hides-its-secrets-in-plain-sight)
- Outer Wilds: [Game Developer](https://gamedeveloper.com/design/outer-wilds-critical-analysis) · [Super Jump](https://medium.com/super-jump/outer-wilds-reinvented-video-game-progression-74ec5e5fdd5)
- A Short Hike: [Wikipedia](https://en.wikipedia.org/wiki/A_Short_Hike) · [Switchblade](https://www.switchbladegaming.com/cozy-games/a-short-hike-guide/) · [GameSpew](https://www.gamespew.com/2021/11/a-short-hike-review/)
- Untitled Goose Game: [Nintendo Life](https://nintendolife.com/news/2020/05/guide_untitled_goose_game_walkthrough_-_puzzle_solutions_and_to-do_list_objectives) · [DBLTAP](https://www.dbltap.com/posts/untitled-goose-game-secret-to-do-list-how-to-unlock-01dpm36yxndy)
- Hitman WoA: [PocketGamer](https://www.pocketgamer.com/hitman-3/how-to-reach-level-20-on-each-map) · [Gamepressure](https://www.gamepressure.com/hitman/mission-summaries-challenges-mastery-levels/z88880)
- Persona 5: [Samurai Gamers](https://samurai-gamers.com/persona-5/room-decorations-list/) · [Twinfinite](https://twinfinite.net/guides/persona-5-clear-out-attic-how/)
- Cult of the Lamb: [GamesRadar](https://www.gamesradar.com/have-you-tried-cult-of-the-lamb-a-cult-sim-thats-animal-crossing-meets-hades)
- Deep Rock Galactic: [wiki, Assignment](https://deeprockgalactic.wiki.gg/wiki/Assignment) · [Gamepressure](https://www.gamepressure.com/deep-rock-galactic/weekly-missions/z4d4c9) · [fórum Steam](https://steamcommunity.com/app/548430/discussions/9/1629663905412318312)
- Phasmophobia, tarefas: [SteamDB](https://steamdb.info/patchnotes/10645006) · [GINX](https://www.ginx.tv/en/?p=43431)
- PowerWash Simulator, serviços bônus: [TrueAchievements](https://www.trueachievements.com/game/PowerWash-Simulator/walkthrough/4)
- UI diegética: [Game Developer, diegese](https://gamedeveloper.com/design/diegesis-and-designing-for-immersion) · [Game Developer, UI em jogos](https://gamedeveloper.com/design/user-interface-design-in-video-games) · [Game Developer, Firewatch](https://gamedeveloper.com/design/how-firewatch-s-ui-enhances-player-immersion) · [Giant Bomb, Dead Space](https://www.giantbomb.com/profile/gamer_152/blog/markers-i-a-deep-dive-into-dead-spaces-ui/249377/) · [Diegetic Dilemma](https://indieklem.substack.com/p/19-the-diegetic-dilemma-benefits) · [Game Developer, interfaces de brinquedo](https://www.gamedeveloper.com/design/building-context-toy-like-interfaces-in-games) · [Inverse, Papers, Please](https://inverse.com/article/17657-papers-please-her-story-cibele-ace-attorney-story-driven-games) · [Emily Short, Obra Dinn](https://emshort.blog/2019/06/06/return-of-the-obra-dinn-lucas-pope/) · [DiGRA, Inscryption](https://dl.digra.org/index.php/dl/article/download/2474/2467/2503) · [wiki Darkest Dungeon, distritos](https://darkestdungeon.wiki.gg/wiki/Districts)
- Do projeto: `game/scripts/feel.gd` (custos e efeitos do ramo Almoxarifado), `conceito/arvore-r2.md`, `conceito/consertos-vivos.md`, `conceito/narrativa-r3.md` §5–§6, `pesquisa/meta-gerenciamento.md`.

**Lacunas:**
- não confirmei os preços exatos de nível no Phasmophobia (a tabela da Sirus Gaming estava embaralhada);
- os números de recompensa do museu do Stardew variam entre versões;
- a crítica "repetitivo depois de uma semana" ao Phasmophobia vem de agregadores e fóruns, não de uma resenha formal. Ela bate com o que o dono viveu.
