# Estratégia de cenários: como o lugar muda o desafio (Pork Barrel)

Pesquisa do subagente `game-researcher`, 24/11/2026. Estado: **pesquisa**, não decisão. Quem decide é o dono.
Pedido do dono: *"os cenários eles mudem e eles aumentem a dificuldade... aumenta tamanho, dificuldade, estratégia"* e *"quando o ambiente muda, ele tem que mudar o desafio. A mecânica é a mesma, mas mudar o desafio."*
Pedido extra (24/11): um **jardim mágico** na Torre, *"que vai dar beleza, mas também vai dar confusão... a pessoa precisa estar bem atenta"*.

Lido no projeto: `GDD.md`, `ROTEIRO.md`, `BRIEF.md`, `conceito/moinho-r2.md`, `conceito/conceito-r3-acoes.md` (só os verbos), `niveis/forja.md`, `niveis/moinho.md`, `knowledge/licoes.md`, fichas `cozy-cleanup` e `extraction`.
Força das fontes: as de desenvolvedor (80.lv/FuturLab, Game Developer, GDC) são fortes. Wikis, guias e análises em vídeo são médias. Marquei as fracas no texto. Nenhum número de tabela aqui foi medido no jogo: são metas para o robô conferir.

---

## Resumo (10 linhas)
1. Com o verbo fixo, o lugar precisa ter **uma forma ou peça única**. A FuturLab diz isso do PowerWash: a limpeza é igual, então cada nível precisa de forma própria.
2. A dificuldade boa vem de **uma regra nova do espaço**, não de mais provas. O Moinho r18 já estoura o M e o G com 17–19 provas sobrando: lá, mais coisa virou só mais coisa.
3. Use **uma ideia de espaço por capítulo** em ordem de dimensão: Forja = ponto, Moinho = linha, Torre = coluna (vertical), Porto = superfície (o mar), Mansão = composição.
4. Dentro do capítulo, **P apresenta, M desenvolve, G torce** (o "kishōtenketsu" da Nintendo). A torção do G é onde entra o jardim mágico da Torre.
5. O tempo P/M/G é pin do dono (100/140/180 s). Então o custo do espaço novo **tem de ser pago tirando provas**, não somando.
6. Nunca: reskin, labirinto sem marco, subida que só custa tempo, punição invisível, ida e volta sem atalho, caminho único sem escolha.
7. Engaja: **duas rotas com custo diferente**, atalho que se abre, ralo que se vê de longe, e um "aha" que o jogador descobre sozinho.
8. **Torre do Mago:** recomendo "O Poço que Sobe" (o ralo é uma coluna de ar no centro) com "Estantes-Atalho" (guardar o livro-selo abre um atalho).
9. **Jardim mágico (G, no terraço do observatório):** o "Relógio de Flores". As sebes abrem e fecham num ciclo fixo, com aviso de 3 s. O atalho fecha, a volta longa nunca.
10. Riscos: o jardim da Mansão vira reskin do jardim da Torre; a escada vira fila; o Moinho já está denso demais antes da Torre.

---

## 1. Mesmo verbo, desafio novo: como os jogos fazem

| Jogo | Como o lugar muda o desafio | Por que funciona | Onde falha | Fonte |
|---|---|---|---|---|
| **PowerWash Simulator** | Cada nível tem uma forma ou peça única. A sujeira dura (ferrugem) vem por baixo da fácil e chega num nível escolhido para ela (o carro antigo). Escada, andaime e banquinho limitam o alcance | O verbo nunca muda; muda o **acesso** (altura, ângulo) e a **camada** de sujeira | Veículos se parecem (rodas, portas, vidros) e são os níveis mais difíceis de diferenciar. Sujeira com pouco contraste ou parte de baixo inalcançável gera dúvida | [80.lv, FuturLab](https://80.lv/articles/level-design-of-powerwash-simulator) |
| **Overcooked** | Mais tarefas que cozinheiros; a cozinha muda no meio da fase; começa simples e chega a cozinhas divididas em caminhões que andam | A **planta força papéis**: quem fica de cada lado, onde é o gargalo. A estratégia sai da geometria | Plataforma móvel que "não registra" o objeto frustra. Cada mudança de mecânica pediu refazer fases e todas as notas | [Wikipedia](https://en.wikipedia.org/wiki/Overcooked), [PC Gamer](https://www.pcgamer.com/overcooked-review), [Game Developer (IGF)](https://www.gamedeveloper.com/design/road-to-the-igf-ghost-town-games-i-overcooked-i-), [Superjump](https://superjumpmagazine.com/overcooked-how-design-creates-teamwork), [TrueAchievements, fraca](https://www.trueachievements.com/game/Overcooked/walkthrough/7) |
| **Viscera Cleanup Detail** | Na DLC espacial, a área era enorme e quase inalcançável; a solução foi um **novo jeito de descartar** (o farol do laser), "viável, mas temperamental" | A melhor peça nasce de **resolver um problema** do lugar | Sem história, "uma cena é quase igual à outra"; fases grandes demais para uma sessão | [Game Developer](https://www.gamedeveloper.com/design/designing-new-exciting-places-to-clean-up-gore-in-i-viscera-cleanup-detail-i-s-new-dlc), [wiki, fraca](https://viscera-cleanup-detail.fandom.com/wiki/Viscera_Cleanup_Detail) |
| **Untitled Goose Game** | Cada área (jardim, rua, quintais, pub) tem moradores com **rotina e objetos que importam a eles**. Ser pego não é derrota: o ganso solta o objeto e foge. Alguns moradores tiram tudo o que é estranho da área deles | O desafio é **ler quem cuida do quê**. O ambiente "vivo" é previsível | — | [Wikipedia](https://en.wikipedia.org/wiki/Untitled_Goose_Game), [GamesRadar](https://gamesradar.com/untitled-goose-game-preview), [wiki, fraca](https://untitledgoosegame.fandom.com/wiki/Characters) |
| **Hitman** | Mapas abertos com **espaços sociais legíveis**: público, público com regra (igreja), privado de trabalho (cozinha), privado pessoal (raro, "especial"). Um guia linear apoia o sandbox sem mandar nele | O jogador lê as regras do lugar pelo próprio lugar | — | [Game Developer](https://www.gamedeveloper.com/design/mapping-out-the-subtle-social-cues-throughout-i-hitman-i-s-level-design), [GDC Vault](https://gdcvault.com/play/1023849/Level-Design-in-HITMAN-Guiding) |
| **Unpacking** | Um verbo (tirar da caixa e escolher o lugar) em ~8 casas. Arte, nível e narrativa não se separam | O **lugar novo** dá o desafio novo: onde as mesmas coisas cabem agora | — | [Game Developer, GDC 2022](https://www.gamedeveloper.com/gdc2022/gdc-2022-unpacking-a-narrative-through-1-000-household-items), [Game Developer](https://www.gamedeveloper.com/design/unpacking-the-design-pillars-of-a-chill-puzzle-game) |
| **R.E.P.O. / Lethal Company** | Lethal: relógio duro e cota que sobe até a run acabar. R.E.P.O.: sem relógio, mas o nível piora quanto mais você fica; a partir do nível 3 as plantas ficam mais elaboradas | A pressão vem do **caminho de volta** com a carga frágil | Mapa com muitos fins de run solo vira reclamação (Headman Manor) | [IIT TechNews](https://technews.iit.edu/?p=966), [Dot Esports](https://dotesports.com/indies/news/all-maps-in-r-e-p-o), [Steam, fraca](https://steamcommunity.com/app/3241660/discussions/0/597396968629664379) |
| **Goblin Cleanup** | Fases ficam mais difíceis com armadilhas a desarmar | O perigo do lugar entra na limpeza | Solo fraco; bug que trava a fase | [Gematsu](https://www.gematsu.com/games/goblin-cleanup), [Gaming.net](https://www.gaming.net/reviews/goblin-cleanup-review-pc/), [Prima](https://primagames.com/featured/goblin-cleanup-fun-dont-play-alone) |
| **Quest Cleaners** | Não achei fonte (já era lacuna em `referencias-roguelite.md`). O parecido *Mess Quest* recebe a queixa de "repetitivo" e de **ida e volta tediosa** nas fases finais | — | ida e volta sem atalho | [Gamebrain, fraca](https://gamebrain.co/game/mess-quest) |

**O padrão que se repete:** o verbo fica, e o que muda é **acesso, gargalo, camada e regra do lugar**. Quando a fase só traz mais área e mais sujeira, a crítica é "repetitivo" ou "tedioso".

---

## 2. Curva de dificuldade entre capítulos

### 2.1 Introduzir, desenvolver, torcer, concluir
Na leitura do Game Maker's Toolkit sobre o Super Mario 3D World (diretor Koichi Hayashida), cada fase:
1. **apresenta** uma ideia num lugar seguro;
2. **desenvolve** a ideia;
3. **torce** a ideia numa direção inesperada;
4. **conclui** e larga a ideia, sem arrastá-la para a fase seguinte.

Fontes: [Engadget](https://www.engadget.com/2015/03/17/super-mario-3d-world-design/), [MCV](https://www.mcvuk.com/development/video-nintendos-level-design-secrets-in-four-steps). Ressalva: o nome "kishōtenketsu" é leitura de crítico, não doutrina escrita da Nintendo.

**Aplicação direta.** Se a semana for o capítulo, ela já tem a forma certa:
| Dia | Tamanho | Papel | Exemplo no Moinho |
|---|---|---|---|
| segunda | P | apresenta a ideia de espaço com pouca pressão | o canal: jogue fora de qualquer margem |
| quarta | M | desenvolve: a mesma regra, mais longe | o celeiro seco: tudo dali volta ao canal |
| sexta | G | **torce**: uma regra nova do lugar, que conversa com a primeira | o riacho inteiro é ralo, mas a carroça fica além da ponte |
| laudo e fim da semana | — | conclui | o próximo capítulo traz outra ideia |

A Forja G não tem torção (o quintal é só mais chão). Vale olhar depois.

### 2.2 O que escalar e em que ordem
Spelunky sobe a densidade de monstros em 3 faixas **dentro** da área, e Derek Yu quer que a dificuldade sirva a decisões difíceis ([Kotaku](https://kotaku.com/how-spelunky-went-from-pixel-game-to-console-classic-1766257956), [PC Gamer](https://pcgamer.com/playing-difficult-games-is-like-eating-spicy-food-says-spelunky-creator)). Zelda 1 faz cada sala do caminho crítico fazer **uma pergunta nova**, sem repetir arranjo ([Game Developer](https://www.gamedeveloper.com/design/learning-from-the-masters-level-design-in-i-the-legend-of-zelda-i-)). Dead Cells usou o Esgoto como bioma que define o tom dos seguintes ([AUB](https://graduateschool.aub.ac.uk/top-news/the-dead-cells-toxic-sewers-level-is-hard-but-it-doesn-t-er-stink.html)).

Regra proposta: **cada capítulo abre um eixo novo e mantém os anteriores em dose baixa.**
| Capítulo | Eixo novo | Por quê nesta ordem |
|---|---|---|
| Forja | **distância** até um ponto (a volta) | o mais fácil de ler: tudo vai para o fogo |
| Moinho | **travessia** (gargalo) e 1 desnível pequeno | a linha d'água cria escolha de margem |
| Torre | **altura** (andares) e, no G, **ritmo** (o jardim) | subir custa; o jardim muda com o tempo |
| Porto | **incerteza legível** (vento e maré devolvem) | o ralo é enorme, mas a mira passa a importar |
| Mansão | **combinação** das regras, em ondas | é o final: só junta o que o jogador já domina |

Ameaça (Fiscal, criaturas) entra por último e em dose baixa. O jogo não é de combate, e o GDD diz que o erro custa tempo ou valor, nunca uma prova de outro tipo.

### 2.3 Como não virar "mais coisas"
- O tempo é pin do dono. Logo, **o espaço novo tem de ser pago com menos provas**. O Moinho r18 mostra o problema: o robô sobra 19 provas no M do dragão e 17 no G do slime.
- Meça a **carga em segundos**, não em provas: segundos de verbo + segundos de caminho. A distância é carga também.
- Troque contagem por **camada**, como a ferrugem do PowerWash: uma prova que pede outra ordem de ações vale mais que três provas iguais.
- Meta para o robô ótimo: fechar em **70–85% do relógio**. Acima de 90% um jogador mediano não fecha; abaixo de 60% fica fácil (a queixa do dono de 22/11).

---

## 3. O que nunca fazer

| Erro | Sintoma | Fonte | Teste no Pork Barrel |
|---|---|---|---|
| **Reskin** | "a pessoa vê e vê que é só um reskin" | dono, 24/11; [Viscera](https://www.gamedeveloper.com/design/designing-new-exciting-places-to-clean-up-gore-in-i-viscera-cleanup-detail-i-s-new-dlc); `knowledge/licoes.md` (24/11) | a tabela "o que muda contra os outros" tem ao menos 3 linhas diferentes: formato, ralo, queima, volta |
| **Labirinto confuso** | o jogador não sabe onde está nem onde fica o ralo | [Hitman, GDC](https://gdcvault.com/play/1023849/Level-Design-in-HITMAN-Guiding); [Zelda 1](https://www.gamedeveloper.com/design/learning-from-the-masters-level-design-in-i-the-legend-of-zelda-i-) (caminho crítico quase linear) | de qualquer ponto, um marco (ralo, queima ou porta) é visível ou a no máximo 1 curva |
| **Subida que só custa tempo** | a escada é pedágio, não escolha | [Freedom251, fraca](https://freedom251.com/dark-souls-level-design-how-tight-routes-create-constant-pressure/) ("altura mostra espaço sem dar acesso") | todo andar tem algo que só se resolve lá ou um jeito de descer rápido (poço, calha, atalho) |
| **Punição invisível** | "pegadinha": dano sem aviso nem pista | [Kate Plays](https://kateplays.substack.com/p/telegraphing-danger?r=2j96gg); [Game Developer, ARPG](https://gamedeveloper.com/blogs/designing-for-difficulty-readability-in-arpgs) | todo efeito do lugar tem aviso de 2 sentidos (imagem e som) pelo menos 2 s antes |
| **Ida e volta chata** | voltar pelo mesmo corredor sem decisão | [Campbell, Game Developer](https://www.gamedeveloper.com/design/loopy-design-encourages-longer-play-sessions); [Mess Quest, fraca](https://gamebrain.co/game/mess-quest) | toda sala do M e do G tem 2 saídas ou um atalho que se abre |
| **Caminho único** | só uma rota; a otimização some | Campbell: "beco sem saída diz pare, laço diz vá" | entre a porta e o ralo há 2 rotas com custo diferente |
| **Gimmick que falha no controle** | o objeto "não registra" na plataforma que se move | [TrueAchievements, fraca](https://www.trueachievements.com/game/Overcooked/walkthrough/7) | nada que se move recebe objeto; o que se move só abre e fecha passagem |
| **Gimmick que fica para sempre** | a fase seguinte repete a regra e cansa | [Engadget (Mario)](https://www.engadget.com/2015/03/17/super-mario-3d-world-design/) | a regra-torção do G não volta no capítulo seguinte (só na Mansão) |

---

## 4. O que engaja

1. **Decisão de rota.** Duas rotas com custos diferentes: a curta com gargalo, a longa sempre aberta. No Overcooked, a geometria distribui os papéis ([Wikipedia](https://en.wikipedia.org/wiki/Overcooked)).
2. **Risco e recompensa visíveis.** Na extração, o valor da carga fica à vista e ficar mais um pouco é escolha do jogador (ficha `extraction`). No Pork Barrel isso já existe no artefato que quebra acima de 3,5 m/s.
3. **Atalhos que se abrem.** Laço e atalho transformam o voltar em progresso ([Campbell](https://www.gamedeveloper.com/design/loopy-design-encourages-longer-play-sessions)). Em Zelda 1, o atalho de bomba faz o jogador se sentir esperto ([Game Developer](https://www.gamedeveloper.com/design/learning-from-the-masters-level-design-in-i-the-legend-of-zelda-i-)).
4. **Legibilidade.** Contraste entre limpo e sujo e peça com nome de lugar ("Porta da Frente") acabam com a caça à última mancha ([80.lv](https://80.lv/articles/level-design-of-powerwash-simulator)). Espaços com regra que se lê pelo próprio lugar ([Hitman](https://www.gamedeveloper.com/design/mapping-out-the-subtle-social-cues-throughout-i-hitman-i-s-level-design)).
5. **Um gimmick por fase que conversa com todos os verbos.** Teste: a regra do lugar muda pelo menos 4 dos 6 verbos. Se muda só 1, é enfeite.
6. **O momento "aha".** A regra se aprende num lugar seguro (P) e se usa a favor no G. Segredos de Zelda seguem regras que o jogador aprende e lembra ([Anatomy of Games, arquivo](https://www.quaddicted.com/webarchive/www.anatomyofgames.com_20170315/index.html%3Fp=5791.html)).

### 4.1 Ambientes "vivos" que confundem sem ser injustos (pedido do jardim)
| Técnica | Exemplo | Por que é justo | Fonte |
|---|---|---|---|
| **Caminho que engana, guiado por som** | Lost Woods (Ocarina): a música fica mais cheia no túnel certo e mais fraca no errado | a confusão tem **uma pista constante** que se aprende | [Zelda Wiki](https://zeldawiki.wiki/wiki/Lost_Woods), [Game Rant](https://gamerant.com/ocarina-time-step-step-guide-traversing-lost-woods/) (média) |
| **Criatura que mexe nos objetos** | Ganso: moradores perseguem quem leva o objeto deles; o vizinho arrumado tira tudo o que é estranho da área dele | o jogador **vê** a criatura agir e sabe o que ela quer | [wiki, fraca](https://untitledgoosegame.fandom.com/wiki/Characters), [GamesRadar](https://gamesradar.com/untitled-goose-game-preview) |
| **Lugar que muda no meio da fase** | Overcooked: a cozinha se rearranja | a mudança é **anunciada** e igual em toda tentativa | [Superjump](https://superjumpmagazine.com/overcooked-how-design-creates-teamwork) |
| **Pista em camadas** | 1 pista grátis ao entrar, mais pistas para quem olha, a última ao tocar | ignorar pista clara é culpa do jogador | [Kate Plays](https://kateplays.substack.com/p/telegraphing-danger?r=2j96gg) |
| **Planta como ferramenta** | Hogwarts Legacy: plantas de combate fixas que agem sozinhas no alcance | o alcance é fixo e visível | [GamesRadar](https://gamesradar.com/hogwarts-legacy-venomous-tentacula-dogweed-deathcap) (média) |

Não verifiquei nesta sessão: Little Nightmares, Control (prédio que se rearranja), Witchbrook e Spiritfarer. As buscas não trouxeram fonte de design sobre a confusão nesses jogos.

**Regra que sai disso:** confusão justa = **regra fixa + aviso + pista constante + sem prisão**. Aleatório sem aviso é a "pegadinha".

---

## 5. Aplicação direta

### 5.1 A ideia de espaço por dimensão
| Capítulo | Ideia | O ralo é | A volta é |
|---|---|---|---|
| Forja | ponto | a boca da fornalha | em torno da sala, sempre para o mesmo lugar |
| Moinho | linha | o canal (qualquer ponto da margem) | escolher a margem; cruzar em 2 tábuas |
| **Torre** | **coluna** | **o poço central, em todos os andares** | **subir é caro, descer é barato** |
| Porto | superfície | o mar inteiro | mirar contra o vento e a maré |
| Mansão | composição | um de cada, por sala | ondas que juntam as regras |

### 5.2 Torre do Mago: três ideias de espaço
O roteiro: P biblioteca, M + laboratório de poções, G + observatório no topo. Muito "guardar". Atenção: o Moinho já tem "resto grande entala a tremonha". A Torre não deve repetir isso.

#### Ideia A — "O Poço que Sobe" (recomendada como base)
O centro da torre é um poço aberto do chão ao teto. Uma corrente de ar mágica **sobe** por ele. Cada andar é um anel em volta do poço, ligado ao de cima por uma escada em espiral encostada na parede.
- **Ralo:** jogar o resto no poço, de qualquer ponto do parapeito. Ele sobe girando, visível, e some lá em cima com um "puf" de estrelas e moedas. O ralo é um anel em cada andar.
- **Queima:** o **atanor** (forno de alquimista). No P fica num nicho da biblioteca, longe do poço. Do M em diante fica no laboratório, no andar de cima. É fogo que faz sentido numa torre de alquimia.
- **A virada:** jogar fora é fácil em qualquer andar. O caro é **subir**: queimar e levar o artefato pedem escada.

| Verbo | O que muda na Torre |
|---|---|
| esfregar | manchas também no parapeito e nos degraus da espiral. Limpar a escada no caminho é eficiência |
| jogar fora | qualquer ponto do parapeito serve. O resto **sobe** pela coluna: lá de cima ele não volta |
| consertar | degraus e parapeito quebrados. Um degrau quebrado não bloqueia (o corpo passa), mas o conserto conta |
| guardar | estantes curvas de 2 alturas. A prateleira alta se alcança pela galeria do andar de cima: guardar decide a ordem dos andares |
| queimar | no atanor, num lugar fixo. Leve todas as provas de fogo numa ida só |
| artefato | a carroça fica embaixo. Descer a espiral segurando, a 2,7 m/s; correr na descida passa dos 3,5 m/s e quebra |

#### Ideia B — "Estantes-Atalho" (recomendada como desenvolvimento, dentro da A)
Alguns livros têm o **selo do mago** (1 no P, 2 no M, 2 no G). Guardar um livro-selo no contorno certo gira uma estante e abre um atalho:
- uma passagem para a sala ao lado;
- ou um **escorregador** de volta ao térreo (só desce).

**O "aha":** guardar deixa de ser só limpeza e vira **chave de rota**. Gastar 6 s agora economiza 15 s depois. É o atalho que se abre (Campbell, Zelda), dado por um verbo que o dono já pediu muito.
- **Legível:** o selo brilha à distância de 8 m (o mesmo alcance do contorno, `conceito-r3-acoes.md`). A estante que vai girar tem o mesmo selo.
- **Risco:** se o atalho for obrigatório, vira chave e porta. Ele precisa ser **sempre opcional**.

#### Ideia C — "O Elevador do Mago" (alternativa)
Uma plataforma levita no poço num ciclo fixo de 12 s: sobe, para 3 s e desce. A escada está sempre lá, mas é mais lenta.
- **Ralo:** a calha de lixo encostada na parede, com uma boca por andar. O que se joga desce até o porão.
- **Queima:** atanor no laboratório.
- **Decisão:** esperar a plataforma ou subir a pé. Leva o artefato sem risco de quebrar.
- **Por que é a 3ª opção:** é decisão de espera, e o Overcooked mostra que objeto em plataforma móvel frustra. Plataforma só leva o jogador, nunca recebe objeto.

**Recomendação:** A como ideia de espaço do capítulo, B como desenvolvimento do M, e o jardim como torção do G. C fica de reserva se a escada virar fila.

### 5.3 O jardim mágico
**Onde entra:** no **G**, como a sala ao ar livre que o roteiro já prevê para todo G. Proponho o **terraço do topo**, em volta do observatório: um jardim suspenso sob o céu da noite, com o telescópio no centro. Assim o dono não perde o observatório e o jardim fica no lugar mais bonito da torre.
- Alternativa avaliada: o jardim **na base**, em volta da torre, com a carroça. Ele seria o caminho do artefato. Perde o "topo", e um jardim no térreo se parece com o quintal da Forja e o terreiro do Moinho (risco de reskin). Por isso recomendo o terraço.
- Por que não no P ou no M: o jardim é uma **regra nova** (torção). No P o jogador ainda está aprendendo o poço; no M ele aprende o atalho. Uma regra por tamanho.

#### A mecânica: "Relógio de Flores"
Os relógios de flores existem de verdade (canteiros que abrem em horas certas). Aqui ele é mágico.
- O terraço tem **4 canteiros** em volta do telescópio, separados por **sebes vivas**. Há um caminho em anel na borda, sempre aberto, e passagens curtas entre os canteiros pelo meio.
- A cada **15 s**, o relógio "vira" (ciclo de 60 s): **uma passagem curta fecha** (a sebe cresce) e **outra abre**. A ordem é fixa e igual em toda tentativa.
- O canteiro que "dorme" fecha as folhas sobre as provas que estão nele. A prova continua visível por um brilho entre as folhas, mas não pode ser trabalhada até o canteiro acordar.
- **Aviso:** 3 s antes da troca, três sinais juntos:
  1. as pétalas da passagem que vai fechar se dobram;
  2. toca um sino de vento;
  3. o ponteiro do relógio (no chão, em volta do telescópio) aponta a próxima passagem.
- **Sem prisão:** a sebe nunca fecha em cima do jogador (ela empurra devagar para fora), e o anel da borda nunca fecha. **O atalho fecha, a volta longa nunca.**
- **A confusão que o dono quer** vem de ler o ritmo, não de sorte. O jardim é bonito parado e engana quem não olha o relógio. Quem olha planeja.

| Verbo | Como conversa com o Relógio de Flores |
|---|---|
| esfregar | manchas no canteiro que vai dormir: corra ou deixe para o próximo ciclo |
| jogar fora | o ralo do terraço é o poço, que chega ao topo. Do outro lado das sebes, a rota curta pode estar fechada: espere ou dê a volta |
| consertar | vasos, treliças e a cerca do terraço. Um dano num canteiro dormindo espera 15 s |
| guardar | ferramentas do jardineiro e mudas fora do vaso, com contorno na bancada de plantio. Ritmo e contorno juntos: "onde fica, e quando chego lá" |
| queimar | **não há fogo no jardim** (plantas mágicas). A erva daninha que só sai no fogo desce ao atanor, no laboratório. É a única descida obrigatória do G |
| artefato | nasce no terraço, o mais longe da carroça. Escolher a hora: sair com a passagem aberta e descer a espiral sem correr |

#### Alternativas ao Relógio de Flores (para o dono comparar)
| Alternativa | Regra | Prós | Riscos |
|---|---|---|---|
| **Pega-ladra** | um pássaro mágico leva objetos brilhantes **ainda não guardados** para o ninho, que fica à vista. Antes de levar, ele pousa 3 s ao lado e canta | criatura viva, cômica, legível (como os moradores do ganso) | desfaz trabalho, o que irrita. Só pode levar o que ainda não foi guardado, nunca criar prova |
| **Flores-miragem** | algumas manchas são ilusão: não têm sombra e tremem. Esfregar uma custa 1 s | "atenção" pura | perto da punição invisível. Em luz baixa, "sem sombra" pode não se ler. Só com teste do dono |
| **Plantas que crescem sobre o que sobrou** | a cada 20 s, a trepadeira cobre uma prova esquecida, que passa a pedir mais esfregadas | simples | é "prova que cresce", e o slime e o dragão já têm isso. Vira mais coisa |

Recomendo o **Relógio de Flores**. É a única que muda 6 de 6 verbos e não desfaz trabalho.

#### Atmosfera (proposta; a direção de arte é da skill `game-art-director` e do dono)
| | Forja | Moinho | **Torre / jardim** |
|---|---|---|---|
| Hora | dia de trabalho, interior | manhã | **noite limpa, lua alta** |
| Paleta | laranja, ferro, carvão | madeira clara, farinha, palha | **índigo, violeta e pedra azul fria; latão velho como acento** |
| Luz-chave | fogo quente (~2.000 K) | sol da manhã (~5.500 K) | **lua fria (~7.500 K)**; velas e atanor só como poças quentes pequenas |
| Jardim | — | — | **brilho próprio nas plantas: ciano e magenta, em pontos pequenos, nunca em área grande** |
| Partículas | faíscas, fuligem | pó de farinha | **20–40 vaga-lumes ou esporos visíveis por vez; poeira de estrela subindo pelo poço a ~0,2 m/s** |

Lembretes do dono que valem aqui: *atmosfera antes de polimento*; *2D só em efeitos*; manchas despojadas. As provas precisam de contraste sobre a pedra fria e escura. Teste o contraste com a luz do jogo, não na bancada (PowerWash trocou uma mesa cinza-escuro por creme por isso).

### 5.4 Riscos
1. **O jardim da Mansão vira reskin do jardim da Torre.** O roteiro põe "+ jardim" no G da Mansão. Sugestão: o jardim da Mansão é formal e "sem mágica", ou o G da Mansão vira outra sala.
2. **Escada como fila.** Se a espiral for o único caminho de subida, ela vira pedágio. Mitigação: escorregador (B) ou elevador (C), e o poço para descer o lixo.
3. **O robô não sobe escada** (`niveis/moinho.md`: a grade dele é 2D). A Torre inteira é vertical. Sem o robô em 3D, o "tempo do robô contra o relógio" não se mede. É trabalho de ferramenta antes do greybox da Torre.
4. **O Moinho já está denso.** Com 17–19 provas sobrando no M/G, a Torre vai herdar o problema se copiar a contagem.
5. **Jardim com 2 regras.** Ritmo + ilusão + ladrão é demais. Uma regra só.
6. **Selo e contorno brilhando juntos** podem poluir a tela. O selo tem de ser outra cor ou forma.
7. **Carregar e descer.** O artefato quebra acima de 3,5 m/s, e descer escada a pé tende a acelerar. Medir a velocidade na espiral antes de fixar.
8. **Prazo.** A Torre está marcada para 04/12 e o Moinho já atrasou para 01–02/12. Três peças novas (poço, espiral, jardim com sebes) é muito. Se faltar tempo, corte C e as alternativas do jardim.

### 5.5 Tabela de escalada dos 5 cenários
Áreas da Forja e do Moinho medidas pelas coordenadas de `niveis/`. Provas: **estimativa** a partir do GDD (kit do acontecimento + guardar + artefato); confira no gerador antes de usar. Tempo: pin do dono, igual em todos.

| Cenário | Ideia | Salas P/M/G | m² P/M/G | Travessias obrigatórias (P/M/G) | Desníveis | Provas por contrato P/M/G | Tempo P/M/G |
|---|---|---|---|---|---|---|---|
| Forja | ponto | 1 / 2 / 3 | 36 / 52 / 100 | 1 / 2 / 2 (portas) | 0 | ~16 / ~24 / ~32 *(est.)* | 100 / 140 / 180 s |
| Moinho | linha | 1 / 2 / 3 | 72 / 88 / ~175 | 2 tábuas / +1 vão / +ponte = 3 | 1 (mezanino 1,8 m) | **proposta: ~15 / ~20 / ~27** (hoje estoura) | 100 / 140 / 180 s |
| Torre | coluna | 1 / 2 / 3 | ~60 / ~110 / ~190 | 0 / 1 escada / 1 escada + sebes | 1 (galeria 2,4 m) / 2 (andar a ~4 m) / 3 (topo a ~8 m) | **~14 / ~19 / ~25** | 100 / 140 / 180 s |
| Porto | superfície | 1 / 2 / 3 | ~70 / ~140 / ~200 | 1 / 2 pranchas / +convés que balança | 1 (cais ↔ barco) | ~14 / ~19 / ~25 | 100 / 140 / 180 s |
| Mansão | composição | 1 / 2 / 3 | ~80 / ~130 / ~200 | 2 / 3 / 4 | 1–2 | ~15 / ~20 / ~26, em 2–3 ondas | 100 / 140 / 180 s |

Como ler a tabela:
- **A área e o desnível sobem; as provas descem.** Essa é a forma de crescer sem virar "mais coisas" com o tempo fixo.
- **Densidade cai:** Forja P ~0,44 prova/m², Torre G ~0,13. O jogador anda mais e decide mais.
- **Meta do robô ótimo:** fechar em 70–85% do relógio em todo cenário. Se fechar abaixo, aumente uma prova de **camada** (ordem de ações), não de contagem.
- A Mansão pode subir as provas por ondas: o segundo grupo aparece só depois que o primeiro fecha. A carga fica alta sem a tela cheia.

---

## Regras para os próximos cenários
1. **Uma ideia de espaço por capítulo**, escrita numa frase antes da planta (ponto, linha, coluna, superfície, composição).
2. **Tabela contra os anteriores:** formato, ralo, queima e volta. Pelo menos 3 das 4 linhas diferem. Senão é reskin.
3. **P apresenta, M desenvolve, G torce.** No máximo **uma regra nova por tamanho**. A torção do G não volta no capítulo seguinte.
4. **A regra do lugar muda pelo menos 4 dos 6 verbos.** Se muda menos, é enfeite.
5. **O tempo não muda** (pins). Espaço novo entra com menos provas. Meta: o robô ótimo fecha em 70–85% do relógio.
6. **Duas rotas** entre a porta e o ralo, com custos diferentes. A longa nunca fecha.
7. **Toda sala do M e do G tem 2 saídas** ou um atalho que se abre.
8. **De qualquer ponto, um marco** (ralo, queima ou porta) fica visível ou a 1 curva.
9. **Todo efeito do lugar avisa** com imagem e som, pelo menos 2 s antes, sempre na mesma ordem. Nada aleatório sem aviso.
10. **Nada que se move recebe objeto.** O que se move só abre ou fecha passagem.
11. **O erro custa tempo ou valor, nunca uma prova de outro tipo** (GDD, CR-03). Nenhuma criatura desfaz trabalho já fechado.
12. **Fogo e ralo têm razão de estar ali** (função antes da forma): atanor na torre de alquimia, nada de fornalha no moinho, nada de fogo no jardim.
13. **Andar novo tem uma razão própria** (algo que só se resolve lá) e um jeito rápido de descer.
14. **O robô prova o nível**, inclusive o vertical. Sem medida, o nível não passa do greybox.

---

## Fontes
Abertas nesta sessão (lidas):
- FuturLab no 80.lv, level design do PowerWash Simulator: https://80.lv/articles/level-design-of-powerwash-simulator
- Game Developer, Road to the IGF, Overcooked: https://www.gamedeveloper.com/design/road-to-the-igf-ghost-town-games-i-overcooked-i-
- Game Developer, novos lugares no Viscera Cleanup Detail: https://www.gamedeveloper.com/design/designing-new-exciting-places-to-clean-up-gore-in-i-viscera-cleanup-detail-i-s-new-dlc
- Game Developer, Hitman e a navegação não linear (resumo da palestra): https://www.gamedeveloper.com/design/video-how-i-hitman-i-guides-players-through-non-linear-level-design
- Game Developer, espaços sociais do Hitman: https://www.gamedeveloper.com/design/mapping-out-the-subtle-social-cues-throughout-i-hitman-i-s-level-design
- Game Developer, level design de The Legend of Zelda: https://www.gamedeveloper.com/design/learning-from-the-masters-level-design-in-i-the-legend-of-zelda-i-
- Game Developer, Campbell, "Loopy design": https://www.gamedeveloper.com/design/loopy-design-encourages-longer-play-sessions
- Game Developer, pilares do Unpacking: https://www.gamedeveloper.com/design/unpacking-the-design-pillars-of-a-chill-puzzle-game
- Engadget, o método em 4 passos do Mario 3D World: https://www.engadget.com/2015/03/17/super-mario-3d-world-design/
- IIT TechNews, R.E.P.O. contra Lethal Company: https://technews.iit.edu/?p=966
- Kate Plays, "Telegraphing Danger": https://kateplays.substack.com/p/telegraphing-danger?r=2j96gg

Vistas só pelo resumo da busca (média ou fraca):
- GDC Vault, Level Design in HITMAN: https://gdcvault.com/play/1023849/Level-Design-in-HITMAN-Guiding
- MCV, os 4 passos da Nintendo: https://www.mcvuk.com/development/video-nintendos-level-design-secrets-in-four-steps
- Wikipedia, Overcooked: https://en.wikipedia.org/wiki/Overcooked
- PC Gamer, review do Overcooked: https://www.pcgamer.com/overcooked-review
- Superjump, Overcooked e trabalho em equipe: https://superjumpmagazine.com/overcooked-how-design-creates-teamwork
- TrueAchievements, Overcooked capítulo 5: https://www.trueachievements.com/game/Overcooked/walkthrough/7
- Wiki do Viscera Cleanup Detail: https://viscera-cleanup-detail.fandom.com/wiki/Viscera_Cleanup_Detail
- Wikipedia, Untitled Goose Game: https://en.wikipedia.org/wiki/Untitled_Goose_Game
- GamesRadar, prévia do Untitled Goose Game: https://gamesradar.com/untitled-goose-game-preview
- Wiki do Untitled Goose Game, personagens: https://untitledgoosegame.fandom.com/wiki/Characters
- Game Developer, GDC 2022, Unpacking: https://www.gamedeveloper.com/gdc2022/gdc-2022-unpacking-a-narrative-through-1-000-household-items
- Dot Esports, mapas do R.E.P.O.: https://dotesports.com/indies/news/all-maps-in-r-e-p-o
- Steam, discussão do R.E.P.O.: https://steamcommunity.com/app/3241660/discussions/0/597396968629664379
- Gematsu, Goblin Cleanup: https://www.gematsu.com/games/goblin-cleanup
- Gaming.net, review do Goblin Cleanup: https://www.gaming.net/reviews/goblin-cleanup-review-pc/
- Prima Games, Goblin Cleanup solo: https://primagames.com/featured/goblin-cleanup-fun-dont-play-alone
- Gamebrain, Mess Quest: https://gamebrain.co/game/mess-quest
- Kotaku, Spelunky: https://kotaku.com/how-spelunky-went-from-pixel-game-to-console-classic-1766257956
- PC Gamer, Derek Yu e a dificuldade: https://pcgamer.com/playing-difficult-games-is-like-eating-spicy-food-says-spelunky-creator
- AUB, o Esgoto do Dead Cells: https://graduateschool.aub.ac.uk/top-news/the-dead-cells-toxic-sewers-level-is-hard-but-it-doesn-t-er-stink.html
- Freedom251, verticalidade no Dark Souls (fraca): https://freedom251.com/dark-souls-level-design-how-tight-routes-create-constant-pressure/
- Game Developer, legibilidade em ARPG: https://gamedeveloper.com/blogs/designing-for-difficulty-readability-in-arpgs
- Anatomy of Games, segredos de Zelda (arquivo): https://www.quaddicted.com/webarchive/www.anatomyofgames.com_20170315/index.html%3Fp=5791.html
- Zelda Wiki, Lost Woods: https://zeldawiki.wiki/wiki/Lost_Woods
- Game Rant, Lost Woods: https://gamerant.com/ocarina-time-step-step-guide-traversing-lost-woods/
- GamesRadar, plantas do Hogwarts Legacy: https://gamesradar.com/hogwarts-legacy-venomous-tentacula-dogweed-deathcap

Lacunas: Quest Cleaners, Little Nightmares, Control, Witchbrook e Spiritfarer não renderam fonte de design. A matéria do PC Gamer sobre Sapienza (Hitman) e a da GamesRadar sobre o Lost Woods não abriram.
