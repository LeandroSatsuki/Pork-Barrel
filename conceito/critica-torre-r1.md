# Crítica isolada: Torre do Mago r1 (Pork Barrel, cenário 3)

Crítico: subagente isolado, 24/11. Não escrevi o conceito.
Métodos: `critica-de-jogabilidade` e `coerencia-de-mecanicas`. Os `aprendizado.md` das duas skills estão vazios, então não houve regra do dono para conferir.
Objeto: `conceito/torre-r1.md`. Contexto: o estudo de cenários, o GDD, o conceito r3, o Moinho (r2 e o nível), o BRIEF e as decisões D038 e D039.
Estado: **crítica de papel.** Nada foi construído nem jogado. Todos os segundos abaixo são contas minhas sobre os números do projeto: andar 4,5 m/s, correr 6,5 m/s, carregar o artefato 2,7 m/s, alcance 2,2 m, um objeto na mão por vez (o Balde só leva restos).

## Veredito
- A Torre tem uma ideia de espaço clara (a coluna) e não é reskin no capítulo. O poço central é a melhor peça: um ralo lindo, visível de todo lugar.
- Mas a frase "subir é caro" **não fecha nas contas**. Numa torre de 9 m, uma espiral de um quarto de volta sobe 4 m em ~7 m de rampa: ~1,6 s andando. O custo real é outro: **cada objeto de fogo é uma viagem**, porque só cabe um na mão. O documento ainda diz "leve tudo numa ida só", e isso é impossível.
- O atalho do M ajuda na direção errada: ele acelera a descida, que já é barata.
- O Relógio de Flores, como está, **faz o jogador esperar** mais do que o confunde. A sebe fechada custa 1 a 2 s. O canteiro dormindo trava até 15 s.
- O terraço não tem descida rápida (regras 7 e 13). Falta também a regra do que acontece com uma prova de fogo jogada no poço. Hoje ela é um atalho que apaga o verbo queimar.

---

## 1. As 14 regras do estudo

| # | Regra | Estado | Motivo |
|---|---|---|---|
| 1 | Uma ideia de espaço por capítulo, numa frase | **OK** | "A Torre é uma coluna: jogar fora é fácil em qualquer andar, subir é caro." A frase existe, mas a segunda metade não fecha nas contas (§2). |
| 2 | Tabela contra os anteriores, 3 de 4 linhas diferentes | **OK** (com ressalva) | No capítulo, as 4 linhas diferem. No tamanho P, porém, a Torre se parece com o Moinho P: ralo ao longo de uma borda (canal ou parapeito), um mezanino com escada curta (1,8 m ou 2,4 m) e a queima no fundo, oposta à porta. |
| 3 | P apresenta, M desenvolve, G torce; uma regra nova por tamanho | **FALHA** | O M traz duas novidades, não uma: o atanor sobe (queimar passa a pedir escada) e o atalho. O G também traz duas regras dentro do relógio: a passagem que fecha e o canteiro que dorme. |
| 4 | A regra do lugar muda 4 dos 6 verbos | **OK** (coluna) / **FALHA** (relógio) | A coluna muda jogar fora, guardar, queimar e artefato. Esfregar e consertar só mudam de lugar (degraus e parapeito). O relógio, de verdade, muda esfregar, consertar e guardar. Jogar fora e artefato mudam pouco, porque o anel nunca fecha e a sebe custa ~1–2 s. Queimar não muda pelo relógio, e sim pela torre. A tabela "6 de 6" é inflada. |
| 5 | O tempo não muda; espaço novo entra com menos provas; o robô fecha em 70–85% | **OK no papel**, não medido | 100/140/180 s e ~14/19/25 provas. Nenhum número foi medido, e o robô não sobe escada. |
| 6 | Duas rotas da porta ao ralo, com custos diferentes | **FALHA** (no espírito) | O ralo está em toda parte, então a regra fica vazia para o jogar fora. No eixo caro, que é subir, há **uma rota só** (a espiral). O atalho só desce. |
| 7 | Toda sala do M e do G tem 2 saídas ou um atalho que se abre | **FALHA** | O laboratório passa: tem a espiral e o escorregador. O **terraço** tem uma saída só, a espiral. |
| 8 | De qualquer ponto, um marco visível | **OK** | O poço central se vê de todo o anel, em todo andar. No jardim, isso depende da altura das sebes, que não foi especificada. Com sebe acima de 1,6 m, o terraço vira labirinto e esconde o telescópio. |
| 9 | Todo efeito avisa com imagem e som, ≥2 s antes, na mesma ordem | **OK** (com ressalva) | Há 3 s de aviso e 3 sinais. Mas o sino não diz **qual** passagem vai fechar, se não for som espacial. As pétalas e o ponteiro não se veem enquanto o jogador está focado no anel dos pregos ou esfregando, de costas. |
| 10 | Nada que se move recebe objeto | **FALHA** | A sebe cresce sobre a passagem. Não está dito o que acontece com um resto, um livro ou o artefato largado ali. A sebe "empurra devagar" o jogador, que pode estar com o artefato na mão (risco de quebrar) ou esfregando com o cursor preso. |
| 11 | O erro custa tempo ou valor; nada desfaz trabalho fechado | **OK** | O canteiro dormindo só trava. Falta dizer o que acontece com uma prova **no meio do trabalho** quando o canteiro dorme (pregos já pregados, barra de esfregar). Se zerar, desfaz trabalho. |
| 12 | Fogo e ralo têm razão de estar ali | **OK** | O atanor numa torre de alquimia, a chaminé mágica, nada de fogo no jardim. Está bem resolvido. |
| 13 | Andar novo com razão própria e jeito rápido de descer | **FALHA** (G) | O laboratório tem razão (o atanor) e descida (o escorregador, depois de aberto). O terraço tem razão (o jardim e o artefato) e **nenhuma** descida rápida. |
| 14 | O robô prova o nível, inclusive o vertical | **FALHA** | O robô tem grade 2D (`niveis/moinho.md` r18) e não sobe escada. A Torre é vertical já no P, por causa da galeria. O próprio conceito admite isso. |

Resultado: **7 OK** (3 deles com ressalva) e **7 FALHA**, contando a regra 4 pelo relógio.

---

## 2. Jogabilidade: o jogador de primeira vez

### Conta de base da espiral (não está no documento)
- A torre tem raio interno de 4,5 m. Uma escada de 1 m de largura encostada na parede vai de r 3,5 a r 4,5.
- O corpo não sobe degrau, então a escada é uma rampa, como no Moinho (37° e limite de 45°).
- Para a borda interna ficar em 37° ou menos, a subida de 4 m pede ~87° de volta (um quarto de volta) e ~7,3 m de rampa.
- Tempo de 0 a 4 m: **~1,6 s andando, ~1,1 s correndo, ~2,7 s com o artefato.** Até o topo (8 m), o dobro.
- **Conclusão:** a escada não é cara em segundos. O custo da coluna vem do número de viagens, porque só cabe um objeto na mão. Uma viagem completa do térreo ao atanor e de volta (~15 m por trecho, mais as 8 bombadas do fole) leva **~9 s por prova de fogo.** Com 3 provas de fogo no térreo, são ~27 s de 140. Esse custo é real, mas é o mesmo da estufa do Moinho, em outra direção.

### P: a Biblioteca (100 s, ~14 provas, ~60 m²)
- **0–5 s:** o jogador entra e vê o poço no centro, com a poeira subindo. É o marco perfeito.
- **5–15 s:** joga o primeiro resto e o vê subir girando. É o melhor "aha" do conceito, e é grátis.
- **Problema 1, fácil demais no ralo:** o parapeito tem raio de 1 m numa sala de raio 4,5 m. Nenhum ponto do chão fica a mais de ~3,5 m do ralo, então jogar fora quase não custa caminho. É o ralo **mais fácil** do jogo até aqui, no 3º capítulo, quando o dono pediu dificuldade subindo.
- **Problema 2, guardar em parede redonda:** "é aqui que se guarda muito". Numa sala redonda, metade das estantes está sempre às costas, e o contorno da prateleira alta fica a 2,4 m, acima da linha do olhar. O dono já disse em 23/11 que "ache o contorno dele não ficou intuitivo". O sinal ruim previsto: o jogador gira no lugar por **5–10 s** com um livro na mão, procurando.
- **Problema 3, mezanino repetido:** a galeria com "escada curta" é o mezanino do Moinho com outra cor. O P não ensina a espiral, que é a peça do capítulo.
- **Se sobra tempo ou falta:** sem medida. Com o ralo central, o robô provavelmente fecha abaixo de 60% do relógio. O P fica fácil, e era a queixa do dono de 22/11.

### M: + o Laboratório (140 s, ~19 provas, 2 andares)
- **0–15 s:** o jogador entra no mesmo térreo do P, com a prova de fogo na mão, e vai ao nicho onde o atanor estava na segunda-feira. **O nicho está vazio.** Nada diz que o atanor subiu. É punição sem entender: **10–15 s perdidos** procurando, a menos que o brilho do atanor se veja de baixo através do poço.
- **15–60 s:** ele descobre a espiral e sobe. Só cabe uma prova de fogo na mão, então ele **volta** para buscar a segunda. Isso contradiz o texto "leve tudo numa ida só". O jogador sente que errou, quando a regra é que só leva uma.
- **O livro-selo:** se ele está no térreo, o jogador guarda o livro (vale pontos de qualquer jeito) e a estante gira **no andar de cima, fora da vista**. O "aha" acontece onde ninguém está olhando. Se ele guarda depois da última subida, o atalho não serve para nada.
- **O que o atalho economiza:** a descida pela espiral custa ~1,6 s e o escorregador talvez ~1 s. Guardar o livro custa ~6 s. **O atalho não se paga** nas contas, e só desce, que é a direção barata.

### G: + o Terraço com o Jardim (180 s, ~25 provas, 3 andares, topo a 8 m)
- **0–60 s:** térreo e laboratório, como no M. O jogador sobe ao terraço lá pelo segundo 60–100. Sobram ~80–120 s, ou seja, 1,5 a 2 ciclos do relógio.
- **Chegada:** de noite, com lua fria, ele sai da espiral no anel da borda. O ponteiro do relógio fica no chão, em volta do telescópio, a ~3–4 m, visto de lado e no escuro. **Na 1ª vez ele não lê o relógio.**
- **A 1ª troca:** uma sebe cresce. Sem saber a regra, ele acha que é um bug ou um obstáculo. Se estava na passagem, é empurrado. Se estava esfregando com o cursor preso (pedido do dono), o empurrão quebra o gesto.
- **O custo da sebe fechada:** canteiro a canteiro pelo meio dá ~2 m. Pelo anel da borda (r 4, 90°), ~8 m. A diferença é **~1,3 s andando, ~2,3 s com o artefato.** Ninguém percebe isso como confusão.
- **O custo do canteiro dormindo:** até **15 s** sem poder trabalhar as provas dele. Se o que falta no terraço está nesse canteiro, o jogador **espera parado**, porque descer e voltar custa quase o mesmo.
- **A erva daninha:** ela tem de descer 4 m até o atanor e, se ainda houver provas no terraço, voltar. É a única decisão de verdade do terraço, e não está ligada ao relógio.
- **O artefato:** nasce no terraço e desce 8 m pela espiral a 2,7 m/s, em ~5–6 s de rampa mais o térreo até a carroça. A frase "correr na descida quebra" não vale: carregando, não se corre (2,7 m/s). Pelo conceito r3, o que quebra é **bater** acima de 3,5 m/s. O risco real é outro: na espiral, o jogador raspa a parede curva o tempo todo (§5).

### Notas por eixo (0–3)
| Eixo | Nota | Evidência |
|---|---|---|
| Loop e propósito | 2 | A coluna é clara. O "subir é caro" vira "uma viagem por objeto", que precisa ser dito e medido. |
| Interdependência | 1 | O atalho desce, sendo que o caro é subir. O relógio não conversa com o poço, o queimar nem o artefato. Falta a regra do poço para o que não é resto. |
| Fluidez e atrito | 2 | Bom: o poço tira a ida e volta do lixo. Ruim: a espera no canteiro dormindo e o nicho vazio no M. |
| Intuição e ensino | 1 | O atanor que sobe não é ensinado. O atalho abre fora da vista. O relógio é lido no escuro, no chão. |
| Diversão e emoção | 2 | O poço que sobe e o terraço de noite têm beleza. A confusão pedida pelo dono quase não existe. |
| Desafio e clareza da falha | 1 | O P fica fácil. No G, a perda vem de esperar, não de errar. |
| Progressão | 2 | A ordem P → M → G está certa. A regra nova de cada tamanho é que está errada. |
| Vontade de voltar | 2 | O relógio com ordem fixa recompensa quem volta e planeja, se a escolha existir (§3). |

### A teia (quem alimenta quem)
- Guardar (livro-selo) → atalho → menos tempo de descida → **ponta solta:** a descida já é barata.
- Poço → jogar fora barato em todo andar → sobra tempo para subir → **ponta solta:** sem regra para prova de fogo jogada no poço.
- Relógio → trava canteiro → espera → **ponta solta:** não alimenta queimar nem artefato.
- **O ciclo que falta:** o canteiro dorme → o jogador vai queimar a erva → volta quando o canteiro acorda. Esse é o ciclo que faria o relógio conversar com a torre.

---

## 3. Relógio de Flores

### Ele entrega "confusão com atenção"?
**Como está, não. Ele faz esperar.**
- A **passagem fechada** é a parte "confusa", mas custa ~1–2 s, porque o anel da borda está a poucos metros. Não muda decisão nenhuma.
- O **canteiro dormindo** é a parte que pesa: até 15 s de trava num terraço de ~64 m², sem outra coisa para fazer ali. Isso é espera, não atenção.
- São **duas regras** num evento só (passagem e sono), e o texto não diz se o canteiro que dorme é o da passagem que fecha. O jogador não consegue aprender o que o designer não escreveu.
- A beleza está entregue (noite, pontos de brilho, vaga-lumes). A confusão justa pede, pelo próprio estudo: regra fixa, aviso, pista constante e nada de prisão. Hoje faltam a **pista constante** (um ponteiro no chão, no escuro) e a **consequência que vale olhar**.

### Ele conversa com os 6 verbos?
| Verbo | De verdade | Força |
|---|---|---|
| Esfregar | a mancha no canteiro que vai dormir: fazer agora ou depois | forte |
| Consertar | o anel de 3–5 pregos (~3–4 s) pode ser cortado pelo sono; falta a regra | forte, se a regra existir |
| Guardar | mudas e ferramentas na bancada de plantio, com hora para chegar | média |
| Jogar fora | o poço fica no centro; a sebe custa ~1–2 s | fraca |
| Queimar | não há fogo no jardim; a erva desce por causa da torre, não do relógio | **nula** hoje |
| Artefato | o anel nunca fecha; a diferença é ~2 s | fraca |

São 3 de 6 de verdade, e não "6 de 6".

### Veredito: **ENTRA SE**
Ajuste exato:
1. **Uma regra só.** A cada 15 s, **um canteiro dorme**: ele fecha as folhas sobre as provas dele **e** a sebe da passagem dele. A ordem é fixa, no sentido horário. Há sempre 3 canteiros acordados (15 s dormindo, 45 s acordado).
2. **O sono tem o que fazer.** A erva daninha nasce num canteiro. A ida e volta terraço → atanor → terraço é medida em **≤ 15 s**, então "o canteiro dormiu, vou queimar a erva" é a jogada que o relógio ensina. Assim o queimar entra no relógio.
3. **A escolha existe.** As provas ficam divididas entre os 4 canteiros, com diferença de no máximo 1. O jogador que lê o ponteiro começa pelo **próximo a dormir**. Isso é atenção recompensada, não sorte.
4. **O progresso nunca zera.** Os pregos já pregados e a barra de esfregar ficam guardados. A prova que está na mão termina mesmo que o canteiro durma.
5. **A sebe não empurra.** Se o jogador está na passagem, a sebe **espera** ele sair. O canteiro dorme na hora, mas a geometria espera. As passagens não têm provas, e um objeto largado ali vai com um "puf" para o anel.
6. **O sinal certo.** O sino toca **na passagem** que vai fechar (som 3D), e não no terraço todo. O ponteiro e a borda do canteiro que vai dormir brilham, emissivos, legíveis com a luz da lua do jogo.
7. **Sebes de 1,1–1,2 m.** Elas bloqueiam o corpo, mas não escondem o telescópio nem o poço (regra 8).

Se o prazo apertar, o próprio conceito já prevê 3 canteiros. Com 3, o ciclo vira 45 s, e o resto continua igual.

---

## 4. Estantes-atalho e poço

### Estantes-atalho: **FUNDE** (com a galeria do P, e virando atalho de **subida**)
- **Teste decisivo:** remoção e decisão. Tirando o escorregador, quase nada quebra: a descida custa ~1,6 s. Ele resolve um problema que o jogo não apresenta, e o pitch diz que o caro é subir.
- **Teste do ensino:** a estante gira fora da vista de quem guardou o livro.
- **Como fica fundido:**
  - o livro-selo é guardado **na galeria** (2,4 m), que o P já ensinou;
  - a estante da galeria gira e abre uma **escada curta da galeria ao laboratório** (de 2,4 a 4 m);
  - o jogador vê a estante girar **de onde está**;
  - o atalho é opcional (a espiral fica).
- **Condição para valer:** no M, o guardar cruza andares (livros do laboratório que vão para a biblioteca e frascos que sobem), para que o jogador faça pelo menos 2 subidas por contrato. Medida: o atalho economiza pelo menos o dobro do que custa (~6 s para guardar) numa rodada do robô.
- **O escorregador que só desce** muda de lugar: ele vira a descida rápida do **terraço** (regras 7 e 13), e o artefato não passa por ele. Uma barreira só para quem carrega, como a barreira do jogador no canal do Moinho.

### Poço: **ENTRA SE**
- **Testes:** ele passa no 2+ (alimenta jogar fora em todos os andares, o marco visual e a atmosfera), na ficção e no pilar. É a carta mais forte do conceito.
- **Condição 1, o que não é resto:** o documento não diz o que acontece com uma prova de fogo, um livro, a erva ou o artefato jogados no poço. Hoje, jogar a erva ou o pé de cabra no poço **apaga o queimar**. Esse é o maior furo de coerência.
  - Regra: a corrente só leva **restos**. O resto volta ao parapeito do mesmo andar em ≤ 2 s, como a roda do Moinho devolve o que não é lixo.
  - O artefato jogado no poço conta como batida: quebra e vira cacos.
- **Condição 2, o P fica fácil demais:** com o ralo a ≤ 3,5 m de qualquer ponto, o P precisa da carga em **camada**, não em contagem. Isso quer dizer mais guardar na galeria e queimar no nicho, e o robô medindo 70–85%.

---

## 5. Riscos de produção

| Risco | O que pode dar errado | Saída |
|---|---|---|
| **Espiral com colisão** | O corpo não sobe degrau, então a colisão tem de ser rampa helicoidal. Numa hélice, a inclinação muda com o raio: com 30° na borda externa, fica ~37° na interna. Com mais aperto, passa do limite de 45° e o corpo trava na beira. Restos largados na rampa **rolam** até o térreo. O piso do laboratório precisa de um vão sobre a escada (pé-direito ≥ 2 m), e a borda desse vão vira lugar de prender o corpo. | A rampa é gerada por script (`projetos/<jogo>/tools/`, regra 12 do laboratório), com a inclinação máxima medida nos dois raios. A escada não tem provas soltas, e o resto parado nela vai com um "puf" para o pé. O tour do robô sobe e desce 10 vezes sem travar. |
| **Artefato na espiral** | Na descida, o jogador raspa a parede curva o tempo todo. Se a quebra mede a velocidade total, e não a de impacto, o artefato quebra raspando. Na rampa, 2,7 m/s horizontal a 35° dá ~3,3 m/s em 3D, perto do limite de 3,5. | A quebra usa só a componente **normal** do impacto. Teste fixo: descer 8 m encostado na parede sem quebrar, e quebrar ao bater de frente acima de 3,5 m/s. |
| **Robô vertical** | A grade 2D não sobe. Uma navmesh 3D é trabalho grande. | Mais barato: uma grade 2D por andar, ligada por **portais** (pé e topo da espiral, atalho, escorregador), e a espiral como caminho fixo de pontos. Isso vira ferramenta de laboratório (`tools/godot-lab/`), porque o Porto e a Mansão também têm desnível. |
| **Prazo** | O Moinho fecha em 01–02/12 e a Torre está marcada para ~04/12: sobram 2–3 dias. A Torre pede bem mais que as ~6 peças do Moinho: parede curva (o kit da Forja é reto), poço com corrente e partículas, espiral, galeria, anel do laboratório com vão, atanor, estante que gira, terraço com parapeito, telescópio, 3–4 canteiros, sebes animadas com colisão, relógio no chão, céu noturno e a paleta A3t. Mais o robô vertical. A jam fecha em 18/12, e o Porto e a Mansão ainda vêm. | Ordem de corte, do primeiro ao último: (1) jardim com 3 canteiros; (2) o escorregador do terraço vira uma calha simples, sem animação; (3) o laboratório sem bancadas decorativas; (4) as sebes trocam a animação por "sobe/desce" de uma peça só. **Nunca cortar:** o poço, a regra do não-resto e o robô vertical. |
| **Web com GL Compatibility** | Noite com lua e "poças quentes" de vela: o Compatibility tem limite de luzes omni por objeto, e muitas velas estouram esse limite e somem. 20–40 vaga-lumes e a poeira do poço como partículas. O brilho emissivo depende de glow, e as plantas que brilham ficam chapadas sem ele. | Velas e atanor como emissivo mais 1–2 luzes reais por andar. Use `CPUParticles3D` para garantir no Web. Teste o glow no **build Web**, não no editor. O contraste das provas na pedra escura se mede com a luz do jogo, como o próprio conceito pede. |
| **Cena com muitos andares** | O poço aberto deixa o térreo ver os andares de cima, e no G tudo fica carregado ao mesmo tempo: o custo de desenho cresce. O carregamento web cresce com a paleta nova. | Meça os draw calls e os ms por quadro do G no build Web antes da arte final. Use limite de distância de visão para as partículas e uma malha única por andar onde der. |

Nota de processo: a frase "o Moinho também passa para ~15/~20/~27" muda outro nível dentro do conceito da Torre. Isso deveria ser uma decisão própria do Moinho. As regras novas da Torre (o poço devolve o que não é resto, o relógio) entram no GDD por Change Request antes do greybox (regra 11 do laboratório).

---

## 6. Lista final de mudanças obrigatórias (8)

1. **O poço só leva restos.** Prova de fogo, objeto de guardar, erva e muda voltam ao parapeito do mesmo andar em ≤ 2 s. O artefato no poço quebra. *Verificável:* cenário de laboratório que joga a erva e a escama grande no poço e confere que elas voltam e não contam como fechadas.
2. **O P ensina a coluna.** A galeria (2,4 m) é alcançada pelo primeiro trecho da própria espiral, não por uma "escada curta" separada. No M e no G, o nicho do P fica vazio com marca de fuligem, e o brilho do atanor se vê do térreo através do poço. *Verificável:* uma captura do térreo do M mostra o brilho do atanor, e a planta não tem escada própria para a galeria.
3. **Rotas: atalho de subida e descida rápida do terraço.** O livro-selo, guardado na galeria, gira a estante **à vista** e abre uma escada galeria → laboratório. O terraço ganha uma calha de descida ao laboratório que barra quem carrega o artefato. *Verificável:* o robô mede o atalho economizando ≥ 2× o custo de guardar o livro, e o terraço tem 2 saídas na planta.
4. **Relógio em uma regra.** A cada 15 s, um canteiro dorme (folhas e a sebe dele), em ordem horária fixa, com sempre 3 acordados. O progresso nunca zera. A sebe espera o jogador sair, as passagens não têm provas e um objeto largado nelas vai com "puf" para o anel. *Verificável:* um cenário com o jogador parado na passagem na hora da troca, e outro com 2 pregos pregados quando o canteiro dorme (o progresso fica).
5. **O sono tem o que fazer.** A erva nasce num canteiro, e a ida e volta terraço → atanor → terraço é ≤ 15 s. As provas ficam divididas entre os canteiros, com diferença ≤ 1. As sebes medem 1,1–1,2 m. O sino toca na passagem (som 3D). *Verificável:* o tempo medido pelo robô e o número de provas por canteiro no gerador.
6. **A espiral com números, e o texto corrigido.** O documento escreve o arco, a inclinação nos dois raios (≤ 37° na borda interna) e os segundos de subida andando e carregando. "Subir é caro" vira "**cada objeto de fogo é uma viagem**", e a frase "leve tudo numa ida só" sai. A escada não tem provas soltas, e o resto parado nela volta ao pé. *Verificável:* tabela de números no `niveis/torre.md` e 10 subidas e descidas do robô sem travar.
7. **O artefato na espiral.** A quebra usa a componente normal do impacto, e a frase "correr na descida quebra" sai do texto, porque carregando não se corre. *Verificável:* um teste desce 8 m encostado na parede curva sem quebrar, e outro bate de frente a > 3,5 m/s e quebra.
8. **O robô vertical antes de mostrar o greybox.** Uma grade 2D por andar, ligada por portais. A tabela P/M/G de 3 acontecimentos fecha em 70–85% do relógio. Se o P fechar abaixo de 70%, a carga sobe em camada (guardar na galeria, queimar), e não em contagem. *Verificável:* tabela do robô no `niveis/torre.md`, como a do Moinho r18.

## Perguntas para o dono (quando voltar)
1. O atalho do M pode virar atalho de **subida** pela galeria, em vez de escorregador de descida? (Recomendado: sim.)
2. A "confusão" do jardim pode ser "qual canteiro está acordado e o que faço enquanto um dorme", em vez de "por onde passo"? (Recomendado: sim. Por onde passar custa só 1–2 s.)

## Plano de validação (depois de jogar, sem induzir)
- Perguntas: "Onde ficava o fogo na quarta?" · "O que mudou quando você guardou o livro roxo?" · "O que as flores faziam? Você usou isso?" · "Em algum momento você ficou parado esperando?" · "O que você faria diferente na próxima sexta?"
- Telemetria: segundos parados no terraço com um canteiro dormindo (meta < 5 s por contrato); quantas vezes o jogador foi ao nicho vazio no M; se o livro-selo é guardado antes da 2ª subida (uso < 20% = atalho invisível); artefatos quebrados na espiral (uma só causa > 50% = problema de colisão).
