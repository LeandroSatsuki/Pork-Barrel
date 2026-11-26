# Meta e gerenciamento entre contratos: o que faz o jogador voltar à dungeon (Pork Barrel)

Pesquisa do subagente isolado (`game-researcher` + teste de `coerencia-de-mecanicas`), 25/11/2026.
Estado: **pesquisa e proposta**. Não é decisão: o dono decide, e o que entrar passa por Change Request no GDD.
Nada aqui foi lido de `reserva/` nem de `frame-and-deny-proto`.

## O pedido, nas palavras do dono
> "o pessoal tá reclamando muito que só tem eu vou contrato em contrato. Então falta mecânicas extras, não de jogabilidade, mas de gerenciamento... E coisas que me façam ir mais em dungeons... que não seja também coisas separadas, mas que conversem com a mecânica central... Que desemboque em explorar as dungeons."

## Resumo (10 linhas)
1. Hoje, entre um contrato e outro, o jogador só decide **qual dos 2 contratos assinar** (normal ou arriscado), **1 de 3 cláusulas** e **em que nó gastar**. O cenário vem fixo pelo capítulo (`Cenario.da_semana`), então a Forja some depois da semana 2 e nunca mais volta.
2. Nos jogos pesquisados, a meta que devolve o jogador à run **cria uma necessidade que só uma dungeon específica atende**: o ingrediente do VIP do Dave the Diver, a pursuit do Dredge, a profecia do Hades, a lua do Lethal Company.
3. A meta que **não** puxa de volta é a cosmética ou a de recurso solto: a base do PowerWash 2 foi chamada de rasa, e a do Cult of the Lamb de trabalho de planilha.
4. Proposta central: **Quadro de Chamados**. Os cenários já abertos continuam na mesa, e o jogador escolhe para onde ir.
5. **Ordens do Barão:** 3 metas no quadro, cada uma apontando para um cenário ou acontecimento. A recompensa abre um contrato ou agravante novo, nunca um bônus solto.
6. **Achados e Perdidos com conjuntos:** o artefato levado inteiro pode ser vendido (conta para a cota) ou guardado (completa o conjunto do cenário). É o colecionável que o dono pediu, e custa a cota.
7. O Arquivo de Sinistros (bestiário) e a Apólice Agravada (ascension) **fundem** nas três acima. A Agenda da Semana (dias como recurso) é forte, mas mexe no esqueleto da semana: entra só se o simulador fechar.
8. Combo recomendado: **Quadro de Chamados + Ordens do Barão + Achados e Perdidos**. É um loop só: ordem → escolher o chamado → dungeon → artefato ou carimbo → recompensa → chamado novo.
9. Custo: P + P/M + M. Cabe até 18/12 sem tirar o Porto nem a Mansão do ROTEIRO, e a prateleira já tem vaga no dia 14/12 ("desbloqueios do escritório").
10. Ficam de fora: segunda moeda, precificação estilo Moonlighter, despachar funcionários e reputação que premia deixar prova. Elas viram um jogo separado ou brigam com o núcleo.

---

## 1. Os jogos (14)

Legenda da última coluna: o que dá para levar para um corretor medieval que apaga provas.

| # | Jogo | Mecânica de meta | Como devolve o jogador à run (a necessidade que cria) | O que adaptar ao Pork Barrel |
|---|---|---|---|---|
| 1 | **Hades** | Espelho da Noite (perks), Contratante da Casa (reformas com gemas e diamantes), Pacto do Castigo (Heat: o jogador liga condições que endurecem a run em troca de recompensa), Lista de Profecias Menores (objetivos comprados do Contratante, com recompensa) ([rpgsite](https://rpgsite.net/feature/10287-hades-pact-of-punishment-heat-modifiers-and-how-to-maximize-your-rewards); [saschb2b](https://saschb2b.github.io/game-mechanics/games/hades/meta-progression); [Kotaku](https://kotaku.com/everything-you-need-to-know-about-hades-endgame-1845239105); [ScreenRant](https://screenrant.com/hades-unlock-fated-list-minor-prophecies-guide/); [TheGamer](https://www.thegamer.com/hades-best-rewards-fated-list-minor-prophecies/)) | A lista diz *o que fazer* na próxima run; o Heat diz *como* a próxima run vai ser mais difícil e pagar mais. Diamantes só saem de chefes, então uma reforma pede uma run inteira | **Ordens do Barão** (a lista) e o **contrato arriscado com agravante nomeado** (o Heat). Fazer a lista ser a cara do Barão, que grita metas |
| 2 | **Dead Cells** | Plantas (blueprints) caem na run, mas só valem se você **sair vivo** com elas até o Colecionador; depois, gasta células para liberar o item no sorteio ([fórum Steam](https://steamcommunity.com/app/588650/discussions/0/1750106661716473499); [wiki](https://deadcells.wiki.gg/wiki/Cells); [GamersDecide](https://gamersdecide.com/articles/dead-cells-best-blueprints)) | O item novo só aparece *dentro* da run; e carregar a planta até o fim é um risco | O **artefato inteiro** já é isso: levar até a carroça sem quebrar. A diferença é o destino: entra na coleção e abre algo na próxima ida |
| 3 | **Rogue Legacy 2** | Mansão com upgrades pagos em ouro; o ouro que não foi gasto **se perde** para o Caronte ao entrar; cada upgrade encarece os outros ([Gamepur](https://gamepur.com/?p=344987); [Xbox Wire](https://news.xbox.com/en-us/2022/04/29/rogue-legacy-2-tips-and-tricks/amp/)) | Pressão de gastar antes de entrar | Nada novo: a árvore já faz isso. Lição: **gastar antes da run** é uma decisão boa; o Pork Barrel já tem |
| 4 | **Moonlighter** | O saque da dungeon vira estoque da loja; o preço é descoberto pela reação do cliente; o ouro da loja paga a vila e o equipamento ([PC Gamer](https://www.pcgamer.com/being-a-hero-aint-cheap-in-shopkeeping-action-rpg-moonlighter); [Destructoid](https://www.destructoid.com/review-moonlighter/); [CGM](https://www.cgmagonline.com/?p=134725); [GamesRadar, Moonlighter 2](https://www.gamesradar.com/games/roguelike/moonlighter-2s-shop-system-solves-the-age-old-rpg-issue-of-your-bag-being-filled-with-useless-tat)) | "Me falta X para vender, então volto à dungeon que dá X" | **Vender ou guardar o artefato.** A precificação por reação fica de fora (UI pesada e um segundo jogo) |
| 5 | **Dave the Diver** | Mergulho de dia, restaurante de noite. VIPs pedem um prato único com prazo; servir o prato o deixa no cardápio para sempre. O ingrediente do VIP vive num lugar específico do mar ([CommonSenseGamer](https://commonsensegamer.com/dave-the-diver-how-to-get-sea-grapes/); [NoobFeed](https://noobfeed.com/articles/dave-the-diver-all-recipes); [Gamepressure](https://gamepressure.com/dave-the-diver/how-to-use-the-dispatch-command/z410d78); [Epic](https://store.epicgames.com/news/dave-the-diver-five-things-we-adore)) | **O pedido aponta um lugar.** Você mergulha *para* aquele peixe | A **ordem com endereço**: "um laudo limpo de dragão no Moinho". O "Despachar funcionário" fica de fora |
| 6 | **Cult of the Lamb** | Cruzadas trazem seguidores e recursos; a base gasta, e o culto pede comida, ritual e limpeza ([GamesRadar](https://www.gamesradar.com/have-you-tried-cult-of-the-lamb-a-cult-sim-thats-animal-crossing-meets-hades); [Game Informer](https://gameinformer.com/review/cult-of-the-lamb/follow-the-leader); [PC Gamer](https://pcgamer.com/cult-of-the-lamb-followers)) | Cada cruzada muda a base, e a base pede outra cruzada. A crítica: o recurso acaba virando planilha | Só a lição: a base tem que **pedir a dungeon**, não só gastar. Não copiar a manutenção |
| 7 | **Darkest Dungeon** | Hamlet com prédios melhorados por relíquias (heirlooms) que saem das expedições; o estresse dos heróis se trata na vila; cada expedição é escolhida pela região e pela duração ([wiki](https://darkestdungeon.wiki.gg/wiki/Expedition); [SegmentNext](https://segmentnext.com/darkest-dungeon-building-upgrades); [Game Informer](https://www.gameinformer.com/b/features/archive/2016/01/21/darkest-dungeon-survival-guide.aspx)) | Você escolhe **qual região** e **quanto tempo** com base no que a vila precisa | O **quadro de chamados** com regiões; a duração (P/M/G) já existe |
| 8 | **Loop Hero** | O acampamento cresce com recursos da expedição; sair no tile do acampamento guarda 100%, sair fora dele guarda 60%, e morrer guarda 30% ([Twinfinite](https://twinfinite.net/guides/loop-hero-return-to-camp-how/); [ProGameGuides](https://progameguides.com/loop-hero/all-camp-buildings-in-loop-hero/)) | O prédio que você quer pede o recurso X, que vem do tile Y | Lição da **saída com porcentagem**: o sino já faz isso (comissão menos o que sobra) |
| 9 | **Slay the Spire** | Ascension: cada nível vencido destrava o próximo e soma um modificador permanente ([PocketGamer](https://www.pocketgamer.com/slay-the-spire/ascension-guide); [Destructoid, StS2](https://www.destructoid.com/all-ascension-levels-in-slay-the-spire-2-and-how-they-work/)) | "Venci, agora com mais um peso" | **Por cenário**: vencer o arriscado de um lugar abre o agravante seguinte daquele lugar. Funde no contrato arriscado |
| 10 | **PowerWash Simulator 1 e 2** | Carreira por lista de serviços, cada um abre o próximo; o 2 ganhou base, mapa de serviços e lembranças numa prateleira para rejogar ([bloxodes](https://bloxodes.com/wiki/powerwash-simulator-1/career-jobs); [Gamepressure](https://www.gamepressure.com/newsroom/powerwash-simulator-location-list-and-how-to-unlock-them/z34762); [Wikiwand, PWS2](https://www.wikiwand.com/en/articles/PowerWash_Simulator_2); [PC Gamer, PWS2](https://www.pcgamer.com/games/sim/powerwash-simulator-2-review)) | O mapa mostra **onde** há sujeira nova. A base cosmética foi criticada por não puxar nada ("no limiar da diversão e nunca melhora", PC Gamer) | **Mapa de chamados** e **lembrança na prateleira**. Fugir da base só cosmética |
| 11 | **Viscera Cleanup Detail** | Bater o ponto a qualquer hora; o relatório volta ao escritório como **papéis espalhados** com o que ficou para trás; relatório de incidente melhora a nota ([wiki, Punchomatic](https://viscera-cleanup-detail.fandom.com/wiki/Punchomatic); [Wikipedia](https://en.wikipedia.org/wiki/Viscera_Cleanup_Detail)) | A nota baixa pede refazer | Já temos o sino e o laudo. Lição: o que ficou para trás **vira papel no escritório** (a bronca da Rosana, D031) |
| 12 | **Lethal Company** | Cota a cada 3 dias de coleta; a cota sobe a cada ciclo; luas caras pagam mais e são destravadas pelas baratas ([wiki, Profit Quota](https://lethal-company.fandom.com/wiki/Profit_Quota); [Twinfinite](https://twinfinite.net/guides/what-the-max-quota-is-in-lethal-company/)) | **Qual lua** e **vender agora ou guardar** | A cota já existe. Falta a **escolha do lugar** com risco e preço diferentes |
| 13 | **Dredge** | Enciclopédia de peixes com onde e como pescar; Research Parts destravam varas que abrem profundidades novas, onde estão os peixes que as pursuits pedem ([Gameranx](https://gameranx.com/features/id/457477/article/dredge-how-to-obtain-research-parts-tips-tricks/); [PC Gamer](https://www.pcgamer.com/dredge-recording-rarities-fish-locations); [GamesRadar](https://gamesradar.com/dredge-abyssal-hadal-collect-all-samples/&utm_campaign=socialflow)) | **Lacuna na enciclopédia + pedido com endereço** | O **Arquivo de Sinistros**: uma grade cenário × acontecimento com carimbo. Funde com as Ordens |
| 14 | **Balatro** e **Inscryption** | Balatro: coleção conta descobertas, e marcos de coleção abrem baralhos; stakes são dificuldade por baralho ([games.gg](https://games.gg/pt-BR/balatro/guides/desbloqueie-tudo-em-balatro-guia-rápido/); [saschb2b](https://saschb2b.github.io/game-mechanics/games/balatro/decks-and-stakes)). Inscryption: perder vira uma *death card* que volta em runs futuras; puzzles da cabana dão cartas ([wiki](https://inscryption.fandom.com/wiki/Deathcard); [GameSpot](https://gamespot.com/articles/inscryption-beginners-tips/1100-6497415/)) | **Marco de coleção abre conteúdo**; a derrota deixa uma marca que volta | Marco de coleção → **contrato especial**. A "death card" vira, no máximo, uma piada no laudo (fora do escopo) |
| 15 | **Shop Titans** e **Potion Craft** | Shop Titans: heróis em missão trazem material, a loja fabrica e vende ([wiki](https://shop-titans.fandom.com/wiki/Shop_Titans)). Potion Craft: o cliente descreve o problema, e a reputação muda quem entra na loja ([Steam](https://store.steampowered.com/app/1210320); [HackerNoon](https://hackernoon.com/a-look-at-potion-craft-an-alchemist-simulator)) | Pedido do cliente → ingrediente → lugar | Lição: **o cliente com problema** é o chamado. A reputação por cliente fica adiada (ver §5) |
| — | **Dungeon Clawler** (alerta) | Desbloqueios entre runs. Reclamação: meta rala, e o desbloqueio dilui o sorteio ([Vaporlens](https://vaporlens.app/app/2356780/dungeon_clawler); [indie-games.eu](https://www.indie-games.eu/?p=40666)) | Pouco | **Não diluir:** tudo o que for aberto precisa aparecer na mesa no dia seguinte |

**Lacunas honestas:**
- não achei fonte que confirme que as profecias do Hades miram armas específicas. Uso só "lista de objetivos com recompensa";
- os números da cota do Lethal Company e os preços das rotas variam entre versões;
- os dados de Dungeon Clawler vêm de resenhas, não do desenvolvedor.

---

## 2. Famílias de mecânica

| Família | Jogos | O que puxa de volta à run | Já existe no Pork Barrel? | Encaixe |
|---|---|---|---|---|
| **Coleção** (álbum, bestiário, troféus) | Dredge, Balatro, PowerWash 2, Dead Cells | lacuna visível que só um lugar preenche | não (adiado em D032: Achados e Perdidos, Manual da Rosana, presentes do Gato) | **alto**, se a lacuna tiver endereço |
| **Pedido com endereço** (cliente VIP, profecia, pursuit) | Dave, Hades, Dredge, Potion Craft | "vá ali e faça assim" | só as dicas de bônus do escritório (narrativa-r3 §1) | **alto** |
| **Cliente e reputação** | Potion Craft, Shop Titans | o cliente certo só vem com fama | segurados existem (3 por cenário), sem memória | médio: briga com o núcleo (§5) |
| **Economia de loja** (vender o que se traz) | Moonlighter, Dave, Lethal | falta estoque | o artefato vira moeda na hora | médio: só o **vender ou guardar** |
| **Base que cresce com o saque** | Hades (Contratante), Darkest, Cult, Loop Hero | o prédio pede o recurso da dungeon X | a árvore cresce com moeda genérica | baixo: pede uma segunda moeda |
| **Modificadores e ascension** | Hades (Heat), Slay the Spire, Balatro (stakes) | "venci, agora mais difícil e paga mais" | o contrato arriscado e as cláusulas | médio: **fundir** no arriscado |
| **Cota e dívida** | Lethal, Rogue Legacy | prazo e meta | cota semanal +15% | já existe: é a pressão que dá custo às outras escolhas |
| **Mapa com lugares que se abrem** | PowerWash 2, Lethal, Darkest | escolher **onde** | não: o cenário é fixo por capítulo | **alto e barato** |
| **Item recuperado vira ferramenta** | Dead Cells, Inscryption | o item vira opção na próxima run | não | médio: funde na coleção (troféu com efeito pequeno) |

---

## 3. As propostas (6) com o teste de coerência

Cartas do jogo que as propostas tocam: **contrato** (a folha na mesa), **cenário**, **acontecimento** (slime, dragão, roubo), **tamanho** (P/M/G), **provas** e os 5 verbos, **artefato**, **laudo**, **cota**, **cláusula**, **árvore**, **economias**, **escritório** e o elenco (Barão, Rosana, Juninho, Gato), **capítulo**.

### M1. Quadro de Chamados (os cenários abertos ficam na mesa)
- **O que é:** a mesa passa de 2 para **3 chamados**:
  - um é sempre do cenário do capítulo (a história continua mandando);
  - os outros dois vêm de **qualquer cenário já aberto**, cada um com o acontecimento e o tamanho visíveis;
  - um dos três continua sendo o **arriscado** que já existe.

  Cenário novo abre pelo capítulo (D037), e o velho **não some**.
- **Adaptado de:** PowerWash 2 (mapa de serviços), Lethal Company (escolher a lua), Darkest Dungeon (escolher a região).
- **Novo nosso:**
  - a escolha é de **estratégia de limpeza**, não de nível. O jogador sabe que a Forja tem um ralo só, que o Moinho joga tudo na água e que a Torre é andar. Ele escolhe o lugar em que o acontecimento do dia é mais fácil *para ele*;
  - o mesmo slime fica diferente na linha d'água e na espiral (D038).
- **Decisão entre contratos:** onde ir, sabendo o pedido, o acontecimento e o tamanho, com a cota apertando.
- **Desemboca em dungeon:** sim, e direto. Os cenários prontos (Forja, Moinho, Torre e depois o Porto) passam a ser jogados a semana toda, não só nas 2 semanas do capítulo deles.
- **Tela:** a mesa do escritório, com as mesmas folhas de contrato e o carimbo do cenário no canto. **Sem UI nova.**
- **Custo: P.**
  - `contratos_da_mesa()` sorteia o cenário dos chamados 2 e 3 entre os já abertos, em vez de `Cenario.da_semana`;
  - salvar a lista de "cenários abertos".
- **Coerência:**
  - **2+:** alimenta contrato, cota, Ordens (M2) e Arquivo (M5); é alimentado por capítulo e cenário. Passa;
  - **remoção:** sem ela, as Ordens não têm como mirar num lugar. Passa;
  - **decisão:** tem custo, porque pedido e risco mudam por lugar. **Risco de opção dominante:** sempre o cenário mais fácil. A saída é o pedido escalar com a dificuldade medida pelo robô (r21–r23) e as Ordens premiarem o lugar difícil;
  - **ficção:** a seguradora atende o reino inteiro, e o segurado bobo continua sofrendo desastre. Passa;
  - **contradição a resolver:** o nó **Contrato Duplo** (árvore r2, "3 contratos em vez de 2") vira "um 4º chamado, duplo".
- **Veredito: ENTRA.**

### M2. Ordens do Barão (3 metas com endereço)
- **O que é:** no quadro do escritório, **3 ordens** do Barão ficam pregadas como post-its. Cada uma diz **onde**, **o quê** e **como**. Exemplos:
  - "Um dragão no Moinho, laudo com 0 provas";
  - "Traga 2 artefatos inteiros da Torre";
  - "Conserte 3 tochas na Forja (consertos vivos, D049)";
  - "Queime 10 restos sem largar o fole".

  Cumprida, a ordem é trocada por outra no fim da semana.
- **A recompensa nunca é bônus solto.** Ela **abre conteúdo que volta à mesa**:
  1. um **chamado especial** de um segurado nomeado, feito à mão, com pedido alto. Ex.: "Dona Gertrudes: a bigorna tem que voltar inteira" (Dave, VIP);
  2. um **agravante novo** naquele cenário para o contrato arriscado (M6);
  3. uma **cláusula nova** no conjunto sorteável;
  4. uma **página do Manual** ou um **presente do Gato** (os colecionáveis bobos da D031).
- **Adaptado de:** Hades (lista de profecias), Dredge (pursuits), Dave the Diver (VIP com ingrediente de um lugar).
- **Novo nosso:**
  - as ordens são **piada de chefe ganancioso**, escritas pelo Barão no tom da D009 ("Quero o Moinho SEQUINHO, Pança");
  - elas usam as **regras do lugar** como alvo (o ralo, a água, o andar, a tocha), o que ensina a estratégia de cada cenário sem tutorial.
- **Decisão entre contratos:**
  - qual ordem perseguir;
  - pegar o chamado da ordem (mais longe, mais difícil) ou o chamado fácil que garante a cota.
- **Desemboca em dungeon:** cada ordem aponta para um cenário e cada recompensa cria um chamado novo. O loop fecha sozinho.
- **Tela:** o quadro do escritório, ao lado da árvore. São **3 post-its**, o mesmo material da árvore (D021). No laudo, uma linha "Ordem cumprida!" com o carimbo.
- **Custo: P/M.**
  - um JSON de ~20 ordens (cenário × verbo × condição), contadores no laudo e o sorteio no fim da semana: 1–1,5 dia;
  - os chamados especiais são contratos com semente fixa e texto: +0,5 dia para os primeiros 3.
- **Coerência:**
  - **2+:** lê laudo, verbos, cenário e artefato; alimenta Quadro de Chamados, cláusulas, agravantes e colecionáveis. Passa forte;
  - **remoção:** sem ela, o M1 vira "escolha o mais fácil". Passa;
  - **ensino:** o Barão apresenta a primeira ordem na 1ª visita ao quadro (narrativa-r3 §6 já dá a ele o papel de apresentar as metas). Passa;
  - **elo que se mata:** se a ordem dá poder permanente, as próximas ficam fáceis. A saída: recompensa é **conteúdo**, não força;
  - **pilar D026 (história fora da fase):** a ordem é lida no escritório; na fase só conta. Passa.
- **Veredito: ENTRA SE** o M1 entrar (sem a escolha do lugar, a ordem não tem como ser perseguida).

### M3. Achados e Perdidos com conjuntos (vender ou guardar o artefato)
- **O que é:** o artefato levado **inteiro** à carroça chega ao escritório. No laudo, o jogador escolhe:
  - **vender:** a coroa entra na comissão e conta para a cota, como hoje (teto ~25%, D012);
  - **guardar:** vai para a **prateleira do Juninho** (narrativa-r3 §6).

  Cada cenário tem um **conjunto de 3 artefatos**. Completar o conjunto dá um **troféu** e abre o **chamado especial do cenário**, o contrato "difícil e bem pago" daquele lugar. O troféu pode ter um efeito pequeno e local, como "na Forja, a fornalha arrota +1 moeda".
- **Artefato com dono** (as pistas do CSI, D029/D030) vai para a **mesma prateleira**, com etiqueta. O sistema de pistas que já existe vira uma linha da coleção, e não um segundo sistema.
- **Adaptado de:**
  - Dead Cells (sair inteiro com a planta);
  - Lethal Company e Moonlighter (vender agora ou guardar);
  - PowerWash 2 (lembrança na prateleira);
  - Balatro (marco de coleção abre conteúdo).
- **Novo nosso:** **guardar custa cota.** O colecionável não é de graça: na semana apertada você vende o ovo de dragão; na folgada, guarda. Isso usa a regra de quebra que já existe (D044: na mão é seguro, jogado quebra) como o "sair vivo" do Dead Cells.
- **Decisão entre contratos:** vender ou guardar cada artefato, contra a cota; em que cenário buscar a peça que falta.
- **Desemboca em dungeon:** a peça que falta tem endereço (ex.: "o Caneco da Forja só aparece no roubo"). O conjunto completo abre o especial, que é mais uma ida àquele cenário.
- **Tela:**
  - laudo: 2 botões no lugar da linha do artefato;
  - escritório: uma prateleira desenhada no fundo, com as peças aparecendo. Clicar numa peça mostra o nome. É o único desenho novo.
- **Custo: M.**
  - código: 1 dia (a escolha no laudo, a prateleira e os conjuntos em JSON);
  - **arte:** hoje há **um artefato por acontecimento** (`art_<sinistro>` no `gerador.gd`), não por cenário. São ~3 modelos novos por cenário (9–12 até o Porto). É peça volumosa, em que o Meshy rende bem (DEVLOG, lição de 24/11), com retextura nossa (D040);
  - o ROTEIRO já reserva 14/12 para "desbloqueios do escritório".
- **Coerência:**
  - **2+:** lê artefato, cota e cenário; alimenta Quadro de Chamados, pistas do CSI e escritório. Passa;
  - **redundância:** sem a fusão, "artefato com dono" e "coleção" seriam duas prateleiras. **Fundir é condição**;
  - **economia:** o artefato tem fonte (o contrato) e sumidouro (vender ou guardar). Ele é relevante do começo ao fim, porque cada cenário novo traz conjunto novo;
  - **porta:** perder o artefato (quebrou, ou o relógio acabou) não trava nada. O conjunto espera.
- **Veredito: ENTRA SE**
  - (a) os modelos de artefato por cenário couberem no lote de arte (Meshy + retextura);
  - (b) as pistas do CSI forem para a mesma prateleira.

### M4. Agenda da Semana (os dias são o recurso)
- **O que é:** a semana deixa de ser "segunda P, quarta M, sexta G" e passa a ter **6 dias úteis**:
  - o P gasta 1 dia, o M gasta 2 e o G gasta 3;
  - o jogador monta a semana: 6 Ps rápidos, 3 Ms, P+M+G, ou 2 Ps + 1 G...
  - a cota continua igual.
- **Adaptado de:** Lethal Company (3 dias por cota), Darkest Dungeon (duração da expedição).
- **Novo nosso:** mais contratos na semana é literalmente "ir mais em dungeons". Mais Ps também trazem mais artefatos e mais ordens, contra menos pedido por dia.
- **Decisão entre contratos:** quantos contratos, de que tamanho, sabendo quantos dias faltam.
- **Desemboca em dungeon:** sim; dobra o número de idas por semana para quem quer.
- **Tela:** um calendário de 6 casas no escritório. É **UI nova** (o dono adiou a UI, D050).
- **Custo: M/G.**
  - mexe no esqueleto `semana`/`dia` do `jogo.gd`, na cota, no `economia.json` e no `pacing-sim`;
  - as cláusulas passam a sair a cada contrato, o que dá cláusula demais nos Ps.
- **Coerência:**
  - **2+:** passa;
  - **decisão:** risco de **opção dominante** (6 Ps com o robô rendem mais que P+M+G?). Só o simulador diz;
  - **pilar:** a escalada P→M→G da semana, que ensina o cenário em ordem, deixa de ser garantida;
  - **custo:** alto para a etapa.
- **Veredito: ADIA.** Volta se o dono escolher este caminho no lugar do M3, e só depois de o `pacing-sim` mostrar que não há combinação dominante.
- **Versão leve, que cabe:** a **Hora Extra do sábado**. Depois do G, um 4º chamado P **opcional**, só para quem não bateu a cota ou quer completar uma ordem. Custo P. Pode entrar junto do M1.

### M5. Arquivo de Sinistros (a grade dos carimbos)
- **O que é:** uma grade **cenário × acontecimento** (hoje 3 × 3), em que cada casa recebe o carimbo do melhor laudo: prata com até 2 provas restantes, ouro com 0, o Carimbo de Ouro da árvore. Casa vazia = "nunca negado aqui".
- **Adaptado de:** a enciclopédia do Dredge, a coleção do Balatro e as estrelas do PowerWash.
- **Teste:**
  - **sozinha, é ilha:** uma grade que só se olha;
  - **remoção:** nada quebra;
  - ela pede uma tela nova.
- **Como fundir:**
  - **no chamado (M1):** o carimbo aparece no canto da folha. "Nunca negado aqui" é uma marquinha que chama;
  - **nas ordens (M2):** as ordens são sorteadas preferindo as casas vazias.

  A informação fica, e a tela some.
- **Custo:** P, como parte do M1/M2.
- **Veredito: FUNDE** com o M1 (o carimbo na folha) e o M2 (o sorteio das ordens).

### M6. Apólice Agravada (ascension por cenário)
- **O que é:** o contrato **arriscado** que já existe (`tornar_arriscado`: mais provas e pedido maior) ganha um **agravante com nome**, sorteado da lista daquele cenário:
  - "O Fiscal chega 20 s antes";
  - "Vizinho fofoqueiro: a 1ª prova que ele vê vale o dobro";
  - "Chuva no Moinho: a água sobe".

  Vencer o arriscado de um cenário destrava o agravante seguinte dele.
- **Adaptado de:** o Heat do Hades, a Ascension do Slay the Spire e as stakes do Balatro (por baralho = por cenário).
- **Novo nosso:** o agravante é uma piada de seguradora e usa a regra do lugar (o canal, a espiral, a tocha).
- **Teste:**
  - **redundância:** sozinho, repete o arriscado e as cláusulas;
  - fundido, dá nome e progressão ao que hoje é só "mais".
- **Custo:** P para 2 agravantes por cenário com regras simples (tempo, multiplicador, uma prova extra de um tipo). Agravante que muda o cenário (a água sobe) é M e fica para depois.
- **Veredito: FUNDE** com o contrato arriscado. Os agravantes novos vêm como recompensa do M2.

---

## 4. Vereditos

| Mecânica | Família | Adaptado de | Custo | Tela | Decisão entre contratos | Veredito |
|---|---|---|---|---|---|---|
| M1 Quadro de Chamados | mapa | PowerWash 2, Lethal, Darkest | **P** | mesa (folhas que já existem) | para onde ir | **ENTRA** |
| M2 Ordens do Barão | pedido com endereço | Hades, Dredge, Dave | **P/M** | quadro (3 post-its) + 1 linha no laudo | qual meta perseguir, e o fácil ou o da ordem | **ENTRA SE** o M1 entrar |
| M3 Achados e Perdidos | coleção + loja | Dead Cells, Lethal, Moonlighter, Balatro | **M** (arte) | laudo (2 botões) + prateleira no escritório | vender (cota) ou guardar (conjunto) | **ENTRA SE** houver artefatos por cenário e as pistas forem para a prateleira |
| M4 Agenda da Semana | cota/tempo | Lethal, Darkest | M/G | calendário (UI nova) | quantos e quais contratos | **ADIA** (a Hora Extra do sábado, P, pode entrar) |
| M5 Arquivo de Sinistros | coleção | Dredge, Balatro, PowerWash | P | nenhuma (carimbo na folha) | — | **FUNDE** com o M1 e o M2 |
| M6 Apólice Agravada | ascension | Hades, StS, Balatro | P | folha do arriscado | aceitar o agravante | **FUNDE** com o contrato arriscado; os agravantes vêm do M2 |

### O que não fazer (cortes)
| Ideia | Por que não | Veredito |
|---|---|---|
| **Segunda moeda** (sucata, relíquias, como o Contratante do Hades e os heirlooms do Darkest) | duplica a moeda (teste da redundância); a ficha de management manda deixar várias moedas para depois; a árvore já é a "base que cresce" | **CORTA** |
| **Precificação estilo Moonlighter** (adivinhar o preço pela cara do cliente) | é um segundo jogo com UI própria; o dono adiou a UI | **CORTA** |
| **Despachar funcionários** (mandar o Juninho limpar outro lugar, como o Dispatch do Dave) | vira gerenciamento sem dungeon, que é o contrário do pedido. Ainda pode estragar a revelação do Juninho | **CORTA** |
| **Reputação por segurado** (o cliente renova a apólice se você pagou parte) | premia **deixar prova**, contra o núcleo (D010) e contra a bronca da Rosana (D031) | **ADIA** (só volta se virar piada de laudo, sem efeito na economia) |
| **Escritório que muda só no visual** | a base do PowerWash 2 foi criticada por isso; não puxa para a dungeon | **CORTA** como sistema; o visual vem de graça com a prateleira (M3) e as compras da árvore |
| **Death card estilo Inscryption** (o contrato perdido volta) | bom, mas pede escrita e regra nova; o fim da semana já pune | **ADIA** |

---

## 5. Combo recomendado: M1 + M2 + M3 (com o M5 e o M6 fundidos)

```
            ┌──────────── Ordens do Barão (M2) ◄──── casas vazias do Arquivo (M5)
            │   "um dragão no Moinho, 0 provas"            ▲
            ▼                                               │ carimbo
   Quadro de Chamados (M1) ── escolhe o lugar ──► DUNGEON (contrato: verbos, laudo)
   3 folhas, cenários abertos   ▲                          │
            ▲                   │                          ├─► artefato inteiro ──► vender (cota) ou guardar
            │                   │                          │                           │
            │            cota da semana                    │                           ▼
            │        (dá custo a cada escolha)             │            Achados e Perdidos (M3): conjunto
            │                                              ▼                           │
            └──── chamado especial / agravante novo (M6) ◄─ recompensa da ordem ◄──────┘
```

**Por que esse trio fecha o loop:**
- **o M1 dá a escolha de lugar.** Sem ele, nada aponta para uma dungeon;
- **o M2 dá o motivo para escolher um lugar específico**, e não o mais fácil;
- **o M3 dá o colecionável que o dono pediu**, e ele custa cota, então é gerenciamento de verdade;
- **todas as recompensas viram chamados novos** (especial, agravante), que voltam ao M1. Nada acaba numa tela parada.

**Como uma semana fica para o jogador (exemplo):**
1. Segunda: a mesa tem Forja/slime/P, Moinho/dragão/P (arriscado: "vizinho fofoqueiro") e Torre/roubo/P. Uma ordem pede "dragão no Moinho, 0 provas", e o Moinho mostra "nunca negado aqui". Ele vai ao Moinho.
2. Leva o artefato inteiro. A cota está folgada, então ele guarda: é a 2ª peça do conjunto do Moinho.
3. Quarta: a ordem cumprida abriu um chamado especial na Forja. Ele pesa o especial contra um M seguro na Torre.
4. Sexta: a cota apertou, e ele vende o artefato do G em vez de guardar.

É a decisão de "contrato em contrato" virando gerenciamento, e todas as escolhas terminam numa dungeon.

**Ordem e calendário (cabe até 18/12):**
| Quando | O quê | Custo |
|---|---|---|
| junto do Porto (até 08/12) | **M1** (+ carimbo do M5 na folha) | ~1 dia |
| até 11/12 | **M2** com ~20 ordens e 3 chamados especiais; agravantes do M6 (2 por cenário) | ~2 dias |
| 14/12 (vaga de "desbloqueios do escritório") | **M3**: prateleira, vender ou guardar, conjuntos; fundir as pistas do CSI | 1 dia de código + lote de artefatos (Meshy, retextura) |
| antes de cada etapa | `pacing-sim`: o pedido por cenário não pode deixar um lugar dominante; a cota continua fechando com o mediano | — |

---

## 6. Problemas e contradições (do mais grave ao mais leve)
1. **Cenário fixo por capítulo × Quadro de Chamados.** `Cenario.da_semana` hoje força o cenário do capítulo. A saída: o 1º chamado continua do capítulo (a história de D037 não muda), e os outros vêm dos abertos.
2. **Opção dominante "o cenário mais fácil".** Se o pedido não escalar com a dificuldade do lugar, todo mundo volta à Forja. A saída: o pedido por cenário sai das medições do robô (r21–r23), e as Ordens premiam o difícil.
3. **Artefato é por acontecimento, não por cenário** (`"art_" + sin` em `gerador.gd`). Sem modelos novos, o conjunto por cenário não existe. Alternativa barata: o conjunto é "um artefato de cada acontecimento naquele cenário" (os mesmos 3 modelos, com etiqueta do lugar). Funciona, mas é menos colecionável.
4. **O nó Contrato Duplo** (árvore r2) conta com 2 contratos na mesa. Com o M1 ele passa a ser o 4º chamado.
5. **Cláusula × agravante:** os dois modificam o contrato. A regra para não confundir: a **cláusula vale a semana e é sua** (boa); o **agravante vale um contrato e é do Barão** (ruim e bem pago).
6. **D031 × M3:** a prateleira do Juninho foi registrada como "colecionável que não vira o foco". O M3 dá a ela um efeito na economia (custa a cota). Isso pede o OK do dono.

## 7. O que é forte e não deve ser cortado
- A **cota semanal**: é ela que dá custo a toda escolha nova.
- O **contrato arriscado**: já é a semente da ascension (M6).
- O **artefato inteiro** com a regra de quebra (D044): já é o "sair vivo" do Dead Cells.
- A **ideia de espaço por cenário** (D038): é o que torna a escolha de lugar uma decisão de estratégia, não de nível.
- **A história só nas pausas** (D026): as três propostas moram no escritório e no laudo.

## 8. Perguntas ao dono (a opção recomendada primeiro)
1. Os cenários já abertos continuam aparecendo na mesa depois que o capítulo deles acaba? **Sim (M1)** / Não, um por capítulo como hoje.
2. O Barão deixa ordens no quadro, e a recompensa é um contrato novo? **Sim (M2)** / Sim, mas a recompensa é moeda / Não.
3. O artefato pode ser guardado para a coleção em vez de virar coroa, mesmo apertando a cota? **Sim, custa a cota (M3)** / Sim, sem custo (só colecionável) / Não.
4. Os artefatos por cenário: **3 modelos novos por cenário pelo Meshy, com a nossa textura** / reusar os 3 de hoje, com etiqueta do lugar.
5. A semana com dias como recurso (M4): **depois da jam** / testar agora no simulador.

## Fontes
- Hades: [rpgsite](https://rpgsite.net/feature/10287-hades-pact-of-punishment-heat-modifiers-and-how-to-maximize-your-rewards) · [saschb2b](https://saschb2b.github.io/game-mechanics/games/hades/meta-progression) · [Kotaku](https://kotaku.com/everything-you-need-to-know-about-hades-endgame-1845239105) · [ScreenRant](https://screenrant.com/hades-unlock-fated-list-minor-prophecies-guide/) · [TheGamer](https://www.thegamer.com/hades-best-rewards-fated-list-minor-prophecies/)
- Dead Cells: [Steam](https://steamcommunity.com/app/588650/discussions/0/1750106661716473499) · [wiki](https://deadcells.wiki.gg/wiki/Cells) · [GamersDecide](https://gamersdecide.com/articles/dead-cells-best-blueprints)
- Rogue Legacy 2: [Gamepur](https://gamepur.com/?p=344987) · [Xbox Wire](https://news.xbox.com/en-us/2022/04/29/rogue-legacy-2-tips-and-tricks/amp/)
- Moonlighter: [PC Gamer](https://www.pcgamer.com/being-a-hero-aint-cheap-in-shopkeeping-action-rpg-moonlighter) · [Destructoid](https://www.destructoid.com/review-moonlighter/) · [CGM](https://www.cgmagonline.com/?p=134725) · [GamesRadar](https://www.gamesradar.com/games/roguelike/moonlighter-2s-shop-system-solves-the-age-old-rpg-issue-of-your-bag-being-filled-with-useless-tat)
- Dave the Diver: [CommonSenseGamer](https://commonsensegamer.com/dave-the-diver-how-to-get-sea-grapes/) · [NoobFeed](https://noobfeed.com/articles/dave-the-diver-all-recipes) · [Gamepressure](https://gamepressure.com/dave-the-diver/how-to-use-the-dispatch-command/z410d78) · [Epic](https://store.epicgames.com/news/dave-the-diver-five-things-we-adore)
- Cult of the Lamb: [GamesRadar](https://www.gamesradar.com/have-you-tried-cult-of-the-lamb-a-cult-sim-thats-animal-crossing-meets-hades) · [Game Informer](https://gameinformer.com/review/cult-of-the-lamb/follow-the-leader) · [PC Gamer](https://pcgamer.com/cult-of-the-lamb-followers)
- Darkest Dungeon: [wiki](https://darkestdungeon.wiki.gg/wiki/Expedition) · [SegmentNext](https://segmentnext.com/darkest-dungeon-building-upgrades) · [Game Informer](https://www.gameinformer.com/b/features/archive/2016/01/21/darkest-dungeon-survival-guide.aspx)
- Loop Hero: [Twinfinite](https://twinfinite.net/guides/loop-hero-return-to-camp-how/) · [ProGameGuides](https://progameguides.com/loop-hero/all-camp-buildings-in-loop-hero/)
- Slay the Spire: [PocketGamer](https://www.pocketgamer.com/slay-the-spire/ascension-guide) · [Destructoid](https://www.destructoid.com/all-ascension-levels-in-slay-the-spire-2-and-how-they-work/)
- PowerWash Simulator: [bloxodes](https://bloxodes.com/wiki/powerwash-simulator-1/career-jobs) · [Gamepressure](https://www.gamepressure.com/newsroom/powerwash-simulator-location-list-and-how-to-unlock-them/z34762) · [Wikiwand, PWS2](https://www.wikiwand.com/en/articles/PowerWash_Simulator_2) · [PC Gamer, PWS2](https://www.pcgamer.com/games/sim/powerwash-simulator-2-review)
- Viscera Cleanup Detail: [wiki](https://viscera-cleanup-detail.fandom.com/wiki/Punchomatic) · [Wikipedia](https://en.wikipedia.org/wiki/Viscera_Cleanup_Detail)
- Lethal Company: [wiki](https://lethal-company.fandom.com/wiki/Profit_Quota) · [Twinfinite](https://twinfinite.net/guides/what-the-max-quota-is-in-lethal-company/)
- Dredge: [Gameranx](https://gameranx.com/features/id/457477/article/dredge-how-to-obtain-research-parts-tips-tricks/) · [PC Gamer](https://www.pcgamer.com/dredge-recording-rarities-fish-locations) · [GamesRadar](https://gamesradar.com/dredge-abyssal-hadal-collect-all-samples/&utm_campaign=socialflow)
- Balatro: [games.gg](https://games.gg/pt-BR/balatro/guides/desbloqueie-tudo-em-balatro-guia-rápido/) · [saschb2b](https://saschb2b.github.io/game-mechanics/games/balatro/decks-and-stakes)
- Inscryption: [wiki](https://inscryption.fandom.com/wiki/Deathcard) · [GameSpot](https://gamespot.com/articles/inscryption-beginners-tips/1100-6497415/)
- Shop Titans: [wiki](https://shop-titans.fandom.com/wiki/Shop_Titans)
- Potion Craft: [Steam](https://store.steampowered.com/app/1210320) · [HackerNoon](https://hackernoon.com/a-look-at-potion-craft-an-alchemist-simulator)
- Dungeon Clawler: [Vaporlens](https://vaporlens.app/app/2356780/dungeon_clawler) · [indie-games.eu](https://www.indie-games.eu/?p=40666)
- Laboratório: `knowledge/generos/ccgs/chipsets/management-tycoon.md` (várias moedas e pesquisa ficam para depois) e `action-roguelite.md` (meta entre runs).
