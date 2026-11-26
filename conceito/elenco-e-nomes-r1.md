# Elenco e nomes r1: a venda da esquina, o líder de equipe, as moedas e o RH

Proposta do roteirista (subagente isolado), 25/11/2026. Estado: **proposta**. O dono decide; nada aqui mexe no jogo.
Lidos: D001–D061, `conceito/narrativa-r3.md`, `game/dados/narrativa.json`, `pesquisa/ficcao-da-economia.md`, `pesquisa/escritorio-ecossistema.md`.

Convenções deste arquivo:
- EN é o original; PT é a tradução, **sem acentos nem cedilha** (D050).
- Nas falas, ` / ` marca a quebra de linha. Toda linha tem no máximo 40 caracteres (conferido por script).
- A prosa do documento tem acento; o texto de jogo, não.

---

## 1. Princípios de nome (5 linhas)

1. **O nome é de gente; o cargo faz a piada.** "Rhonda from HR" funciona porque existe uma Rhonda em todo RH. Evitar nome-objeto com pronome de tratamento ("Seu Centavo", "Seu Grao"): ninguém se chama assim, e em EN vira mascote.
2. **Sobrenome-piada só se for palavra inglesa de verdade, dita sem explicar** (Hogsworth, Paunch). Evitar trocadilho que só fecha numa língua ("There's no I in team", "Earl Lee"): piada de lógica se traduz, piada de letra não.
3. **Nada de comida feita do chefe, nem diminutivo fofo.** Torresmo, bacon e crackling são sádicos (D057); Trufa e Bolota são de mascote (D059). O teste: o nome caberia num crachá de empresa?
4. **Nome novo, de preferência, é igual nas duas línguas e não pede acento** (Edna, Max, Otto, Abel, Nico), como "Pork Barrel Assurance". Evitar nome que muda de sentido sem o sinal ("Pança" vira "Panca"; "Grão" vira "Grao").
5. **Termo de sistema é termo real de empresa, seguro ou imposto, usado a sério** (commission, banked hours, salvage, team lead). Evitar termo inventado com cara de jogo ("Pontos de Recuperacao", "Vale-X") e termo regional que metade do público EN não conhece sem ajuda ("time in lieu", "comp time").

---

## 2. A venda da esquina (D061): 3 opções

O que as três têm em comum:
- fica **fora da empresa**: quem atende não é funcionário, não tem medo do Barão e não preenche formulário;
- é o lugar que **socorre**: nada é trancado por ela (D058), e ela vende pouco (balde, esfregão melhor, carrinho...);
- recebe em **coroas**, o "trocado" do Bart;
- a esquina **não é construída**: só aparece um pedaço dela dentro do escritório.

### Opção A (recomendada): Edna's Corner, pela janela

| | EN | PT |
|---|---|---|
| Lugar | **Edna's Corner** | **Venda da Edna** |
| Dona | **Edna** | **Dona Edna** |

**Quem é:** a dona da venda do outro lado do beco, há quarenta anos no mesmo balcão. Conhece todo funcionário da Pork Barrel pelo que ele compra, e trata o Bart por "dear" / "meu bem".

**A piada de lógica:** é o único negócio do reino em que você paga e recebe o que pagou, e isso espanta o Bart. Três usos:
- **o recibo:** ela sempre dá recibo; o Bart pede reembolso na empresa; a empresa nega (a Pork Barrel nega até o pedido do próprio funcionário);
- **o caderninho** (EN *the slate*, o fiado): ela anota e cobra depois, sem juros, porque "sabe onde voce trabalha";
- **ela não tem seguro,** e explica por quê em quatro palavras.

**Como aparece no escritório:** a **janela**. A venda fica do outro lado do beco, e as duas janelas se olham. Entre elas há uma corda de varal com um **cesto**: as coroas vão, o balde volta. No escritório se vê a janela aberta, o cesto e, ao abrir a loja, o retrato da Edna no parapeito dela. Clicar na janela abre o painel da loja. Custo de arte: a moldura da janela, o cesto (2 estados) e 1 retrato.

| # | EN | PT |
|---|---|---|
| 1 | You pay. I hand you the bucket. / That's the whole trick, dear. | Voce paga. Eu entrego o balde. / O truque e so esse, meu bem. |
| 2 | Keep the receipt. File it with / your company. They'll say no. | Guarda o recibo. Pede reembolso / na empresa. Vao negar. |
| 3 | Two crowns short? It goes on the / slate. I know where you work. | Faltou duas coroas? Vai pro / caderninho. Sei onde voce trabalha. |
| 4 | Insurance? No, thank you. / I already own a broom. | Seguro? Nao, obrigada. / Eu ja tenho uma vassoura. |

**Nota de mecânica:** o caderninho é **só texto** agora. Se virar mecânica, que seja 1 item por vez e sem juros (a pesquisa da economia cortou a dívida por pesar no tom). Quem decide é o game-designer, por Change Request.

### Opção B: Abel's Corner, por entrega

| | EN | PT |
|---|---|---|
| Lugar | **Abel's Corner** | **Venda do Abel** |
| Dono | **Abel** (nunca aparece) | **Abel** |
| Entregador | **Nico** | **Nico** |

**Quem é:** o Nico é o entregador da venda, um rapaz educado que repete as regras do patrão sem entender nenhuma. O Abel nunca aparece: tudo é "o Abel disse".

**A piada de lógica:** a burocracia de entrega num reino de dragões: taxa de entrega, pedido mínimo, assinatura no recebimento e o bilhete de "passamos e voce nao estava" deixado na mesa em que você estava sentado.

**Como aparece no escritório:** uma **batida na porta**. O Nico fica no vão da porta com um caixote; o catálogo da venda fica sobre a mesa e abre o painel da loja. Custo de arte: 1 retrato, o caixote na porta e o catálogo. Risco: é o segundo rapaz prestativo do elenco, perto demais do Juninho, que precisa ser único (D030).

| # | EN | PT |
|---|---|---|
| 1 | Delivery from Abel's Corner. / Sign here. And here. Not there. | Entrega da Venda do Abel. / Assina aqui. E aqui. Ai nao. |
| 2 | Abel says delivery is free. / The crate costs two crowns. | O Abel disse: a entrega e gratis. / O caixote custa duas coroas. |
| 3 | We called. You were out. / You were in. Abel says out. | Passamos. Voce nao estava. / Estava. O Abel disse que nao. |
| 4 | Minimum order is one bucket. / You ordered one bucket. Lucky. | O pedido minimo e um balde. / Voce pediu um balde. Que sorte. |

### Opção C: The Hatch, pela portinhola (o inquilino do Barão)

| | EN | PT |
|---|---|---|
| Lugar | **The Hatch** | **A Portinhola** |
| Dono | **Otto** | **Otto** |

**Quem é:** o Otto aluga a loja da esquina do próprio prédio da Pork Barrel. Não é funcionário, é inquilino, e a portinhola na parede do escritório é do tempo em que ali era uma cozinha. É seco e pontual.

**A piada de lógica:** aluguel e repasse. O Barão sobe o aluguel, o Otto sobe o balde, e a comissão do Bart volta para o Barão por outro caminho. Mais o horário de funcionamento e o cartão fidelidade que nunca fecha.

**Como aparece no escritório:** uma **portinhola de madeira na parede**, com uma plaquinha de "aberto". Ela sobe, aparecem o balcão estreito e o Otto da cintura para cima. Custo de arte: a portinhola (2 estados) e 1 retrato. Risco: a loja volta a ficar "dentro" da empresa, que é o que a D061 tirou; e o Otto socorre menos do que a Edna.

| # | EN | PT |
|---|---|---|
| 1 | The Baron raised my rent. So the / bucket went up. Fair is fair. | O Barao subiu meu aluguel. O balde / subiu junto. Justo e justo. |
| 2 | Open nine to five. It is five / past five. Come back at nine. | Aberto das nove as cinco. Sao / cinco e cinco. Volte as nove. |
| 3 | Ten stamps, one free sponge. You / have nine. You always have nine. | Dez carimbos, uma esponja gratis. / Voce tem nove. Sempre tem nove. |
| 4 | I'm not staff. I only rent the / corner. Don't tell HR. | Nao sou da empresa. So alugo a / esquina. Nao conta pro RH. |

---

## 3. O líder de equipe (D060): 3 opções

O que as três têm em comum:
- o cargo é **Team Lead / Lider de Equipe**. "Coach" é como ele se apresenta;
- ele dá as **metas** (os desafios, que o jogador pega); a **cota** é do Barão. Ninguém faz o trabalho do outro;
- ele é positivo o tempo todo e nunca ajuda em nada. A malícia está no que ele pede, não em xingar;
- o **"yes, yes, yes"** fica em inglês também no PT: é assim que o coach brasileiro fala, e a piada já vem pronta;
- **o microfone e o radinho, na fantasia:** uma corneta de latão presa na cabeça por uma tira de couro, e canos de voz (tubos de latão) que saem em cada mesa. A voz dele chega antes dele. No menu provisório (D056), basta a boca do cano na parede e a fala.

### Opção A (recomendada): Max, o ex-pregoeiro

| | EN | PT |
|---|---|---|
| Nome | **Max Rally**, Team Lead | **Max**, Lider de Equipe |
| No dia a dia | "Coach Max" | "Coach Max" |

**Tipo:** humano. Era pregoeiro da praça (*town crier*), a profissão medieval de gritar notícia; descobriu que gritar meta paga melhor. No PT fica só "Max": "Rally" não diz nada a um brasileiro, e "Max" já carrega o "maximo".

**Bordões:** "Yes, yes, yes!" · "Let's go, team!" / "Bora, equipe!" · "It's a stretch goal." / "E meta ousada."

**Como entrega a meta:** pelo cano de voz, de manhã, com o número multiplicado e a palavra "each" / "cada". Nunca explica como.

**12% da meta:** elogia a energia e lembra o que falta. Ele não consegue dizer uma frase negativa; a conta fica por sua conta.

**100% da meta:** conclui que mirou baixo e triplica.

| # | EN | PT |
|---|---|---|
| 1 | Let's go, team! Yes, yes, yes! / That was me. Now you. Louder. | Bora, equipe! Yes, yes, yes! / Esse fui eu. Agora voces. Alto. |
| 2 | This week: 500 stains. Each. / It's a stretch goal. So stretch. | Meta da semana: 500 manchas. Cada. / E meta ousada. Entao ousa. |
| 3 | Twelve percent! Love the energy! / Only 88 to go. Per person. | Doze por cento! Amei a energia! / So faltam 88. Por pessoa. |
| 4 | A hundred percent? Then I aimed / low. New goal: 300. Yes! | Cem por cento? Entao eu mirei / baixo. Meta nova: 300. Yes! |
| 5 | It's not a dragon attack. It's / a growth moment. With fire. | Nao e ataque de dragao. E um / momento de crescimento. Com fogo. |
| 6 | Goal hit! One hour banked! / Don't spend it resting. Yes! | Meta batida! Uma hora no banco! / Nao va gastar descansando. Yes! |

### Opção B: Crowe, o galo

| | EN | PT |
|---|---|---|
| Nome | **Dawson Crowe**, Team Lead | **Celso Canto**, Lider de Equipe |

**Tipo:** um galo. A lógica é a do coach que acorda antes de todo mundo: ele é o despertador do reino, e toda meta dele vence "antes do sol".

**Bordões:** "Up before the sun!" / "De pe antes do sol!" · "Winners crow first." / "Vencedor canta primeiro."

**Como entrega a meta:** de madrugada, com prazo que já passou.

**12% da meta:** informa a hora. Só a hora.

**100% da meta:** marca o começo de amanhã para ontem.

**Risco:** na abertura, o Bart grita "AAAH, A PIG!". O Barão é a única criatura que fala, e é isso que faz dele o chefe. Um galo de microfone divide esse espanto e puxa o jogo de volta para o lado bobo (D059).

| # | EN | PT |
|---|---|---|
| 1 | Up before the sun, team! / I checked. I am the alarm. | De pe antes do sol, equipe! / Eu conferi. O despertador sou eu. |
| 2 | Today: 40 repairs by sunrise. / Sunrise was an hour ago. Go. | Hoje: 40 consertos antes do sol. / O sol nasceu faz uma hora. Vai. |
| 3 | Twelve percent. And it is / almost noon. Noon, Paunch. | Doze por cento. E ja e quase / meio-dia. Meio-dia, Bart. |
| 4 | All done? Good. Tomorrow / we start yesterday. | Tudo feito? Otimo. Amanha / a gente comeca ontem. |
| 5 | Sleep is a habit. I quit it. / Look at me. I'm fine. I'm fine. | Dormir e habito. Eu larguei. / Olha pra mim. To bem. To bem. |
| 6 | Winners crow first. The rest / hear it through the wall. | Vencedor canta primeiro. O resto / escuta pela parede. |

### Opção C: Sir Victor, o campeão de torneio

| | EN | PT |
|---|---|---|
| Nome | **Sir Victor Fulltilt**, Team Lead | **Sir Victor Avante**, Lider de Equipe |

**Tipo:** humano, cavaleiro aposentado dos torneios. É a sátira do coach que só fala em metáfora de esporte, com a justa no lugar do futebol. "Full tilt" vem da justa, e em EN o sobrenome se explica sozinho. A corneta de latão fica dentro do elmo, de viseira aberta.

**Bordões:** "Shields up, team!" / "Escudos pra cima, equipe!" · "Full tilt!" / "A galope!"

**Como entrega a meta:** como desafio de torneio, sempre um a menos do que ele diz que já fez.

**12% da meta:** traduz para o torneio, sem maldade: é cair do cavalo.

**100% da meta:** pede de novo, com uma desvantagem a mais.

**Risco:** ele compara e humilha, o que é mais sargento do que coach. Fica mais longe do "yes, yes, yes" que o dono descreveu.

| # | EN | PT |
|---|---|---|
| 1 | Shields up, team! We charge / the target. Full tilt! | Escudos pra cima, equipe! Carga / em cima da meta. A galope! |
| 2 | The target: 90 burned proofs. / I once did 91. In armour. | A meta: 90 provas queimadas. / Eu ja fiz 91. De armadura. |
| 3 | Twelve percent. In a joust, / we call that falling off. | Doze por cento. No torneio, / isso se chama cair do cavalo. |
| 4 | A clean hit! Now again. / Blindfolded. The crowd loves it. | Acertou em cheio! Agora de novo. / De olhos vendados. O povo adora. |
| 5 | I don't manage. I champion. / It's on my shield. Read it. | Eu nao gerencio. Eu lidero. / Esta no meu escudo. Pode ler. |
| 6 | Pain is temporary, Paunch. The / ranking is carved in oak. | A dor passa, Bart. O ranking / e entalhado em carvalho. |

---

## 4. As moedas

### 4.1 A principal (hoje "coroas" / "sua parte")

Nas três opções a **unidade continua sendo a coroa** (crowns / coroas): é medieval, não pede acento e já está no jogo. O que muda é o nome da conta no HUD e no laudo.

| # | EN | PT | Como se ganha na fase | Como soa em EN |
|---|---|---|---|---|
| **1 (recomendada)** | **Commission** | **Comissao** | Uma porcentagem (10%) de tudo o que a Pork Barrel deixou de pagar: cada prova que some baixa o pedido, e a comissão sobe | É o termo exato do ramo, e qualquer pessoa entende. O melhor em EN |
| 2 | **No-Claims Bonus** | **Bonus Sem Sinistro** | A mesma conta. O termo real é o desconto do segurado que nunca aciona o seguro; aqui quem ganha o bônus é o funcionário que faz o sinistro não ter existido | Muito forte para britânico e australiano; americano conhece menos. É comprido para o HUD em Press Start 2P |
| 3 | **Tithe** | **Dizimo** | A mesma conta, lida ao pé da letra: o dízimo é a décima parte, e o Bart fica com 10% | Soa medieval e é um imposto, como o dono pediu. No PT a palavra puxa para igreja, e é melhor não mexer nisso |

**A regra dos três nomes** (da pesquisa da economia): coroa é a unidade; Commission / Comissao é o que entra por contrato; **Balance / Saldo** é o acumulado. "Sua parte" e "Economias" saem.

### 4.2 A extra

Cada opção premia um eixo diferente do jogo. Isso ajuda a escolher: a comissão já paga quem **limpa tudo**.

| # | EN | PT | Como se ganha na fase | Eixo | Como soa em EN |
|---|---|---|---|---|---|
| **1 (recomendada)** | **Banked Hours** | **Banco de Horas** | O turno do contrato tem tempo fixo. Terminou antes, com o laudo limpo (80% ou mais): os segundos que sobraram no relógio vão para o banco. "Nao e pago. E compensado." | **pressa** | Claro para todo mundo. "Time in lieu" (britânico) e "comp time" (americano) são mais afiados, mas cada um só fecha para metade do público. "Overtime" entra na fala da Rhonda, não no rótulo |
| 2 | **Rebate** | **Restituicao** | Todo sinistro registrado paga uma taxa à Coroa (a *Incident Levy* / *Taxa de Sinistro*), que aparece descontada no laudo. Laudo sem nenhuma prova = oficialmente não houve sinistro = a taxa volta. A Coroa devolve em selos, que o Barão não consegue trocar por dinheiro e por isso repassa | **capricho** (zero provas) | "Rebate" é curto e todo mundo conhece. É a opção mais próxima do "nome de imposto" do dono. O defeito: premia o mesmo gesto que a comissão já premia |
| 3 | **Salvage** | **Salvados** | O artefato levado inteiro até a carroça. A seguradora fica com o salvado sem ter pago o sinistro; o corretor recebe 1 salvado | **cuidado** | Soa ótimo em EN: é termo de seguro e tem cara de jogo. O defeito: 1 por contrato, tudo ou nada, e briga com o Achados e Perdidos (D051) |

### 4.3 Crítica da hipótese (comissão + banco de horas no RH)

**O que está certo:**
- as duas moedas têm fonte e destino diferentes (D058): coroas vão para a venda; horas vão para o RH;
- **não pede HUD novo:** o relógio da fase já é o contador. O que sobra no fim é o que entra no banco;
- o eixo é complementar: a comissão paga o capricho, as horas pagam a pressa. O jogador escolhe entre limpar a última mancha e fechar o turno.

**O furo de lógica, e o conserto.** Banco de horas de verdade nasce de trabalhar **a mais**. Aqui a hora nasce de terminar **antes**, e do jeito que a hipótese está, a conta não fecha: o dono pediu que o jeito de ganhar "faça sentido e seja inteligente" (D059). O conserto é de texto:
- o contrato é um **turno de tempo fixo** (os 180 s);
- quem termina antes tem tempo de turno **sem uso**, que a empresa nunca pagaria e também não deixa virar folga;
- então o RH o registra no banco, e ele só pode ser gasto em **treinamento**. O Plano de Carreira vira o **catálogo de cursos** do RH, e cada nó da árvore é um curso com carga horária ("Course 4: Blaming the Cat. Six hours.").

Assim a hora ganha na fase e a hora gasta na árvore são a mesma coisa: tempo.

**Riscos que o `pacing-sim` precisa medir** (a decisão é do game-designer):
1. **Quem já é bom fica melhor:** sobra de relógio vira árvore, que vira mais sobra. Saída com lógica de empresa: **teto por turno** ("o RH aceita no maximo 30 por turno"). Banco que expira existe na lei, mas só pune; fica fora.
2. **A comissão do jogador rápido cai** quando o bônus de pressa sai das coroas (já apontado na pesquisa).
3. **Conversão:** 1 segundo de sobra = 1 minuto no banco, e os cursos custam horas. O número precisa caber no HUD ("0:40").
4. **As metas do líder também pagam em horas.** São duas fontes; sem teto, a árvore fecha cedo.

---

## 5. O RH e os outros nomes: o que funciona em EN

| Nome atual (EN / PT) | Funciona em EN? | Ajuste proposto |
|---|---|---|
| **Baron Hogsworth** / Barao Torresmo | Sim. "Hog" + "worth" é sobrenome inglês de verdade na forma e diz porco e dinheiro | Nenhum em EN. **No PT há um conflito para o dono resolver:** a D057 tirou o Vale-Torresmo porque "o chefe e um porco" e fica sádico, e o chefe se chama Torresmo (D025). Proposta: usar **Barao Hogsworth** nas duas línguas, como já é com "Pork Barrel Assurance" (pergunta 6) |
| **Bart Paunch** / Bartolomeu Panca | Sim. Bart é nome comum, "paunch" é barriga | Nenhum em EN. No PT sem cedilha, "Pança" vira "Panca" e perde o sentido. Proposta: no PT o Barão o chama de **Bart** (pergunta 7). Em EN o cargo certo é **claims adjuster**, e o `txt.gd` já usa |
| **Rhonda from HR** / Rosana do RH | Sim, é o melhor nome do elenco: a construção "X from HR" é da língua, e o R dobra nas duas | Nenhum. Papel novo: banco de horas, catálogo de cursos, bronca (D031) e recontratação. **Não dá metas** (D060) |
| **Junior the Intern** / Juninho, o estagiario | Sim. Em EN "Junior" é nome e também o nível do cargo, e isso ajuda a piada do "vou crescer aqui" | Nenhum |
| **The Cat** / O Gato | Sim | Nenhum |
| **Mr. Penny** / Seu Centavo | Em EN passa. No PT o dono já recusou | Sai, com o almoxarifado (D061). Se um contador voltar um dia, ele precisa de nome de gente |
| **Old Grist** / Seu Grao (segurado do Moinho) | Sim: "grist" é o grão que vai para a mó | Só no PT: é o mesmo padrão do "Seu Centavo" e perde o til. Proposta: **Seu Moacir** (pergunta 8) |
| Master Ulrich, Dame Gertrude, Bodo, Mother Mafalda, Pip, Master Ambrose, Selene, Gaspar | Sim, todos | Nenhum. No PT: "Gertrudes", "Ambrosio" e "Pipo" passam sem acento |
| **Inspector** / Fiscal (o laudo) | Sim | Nenhum |
| O Primo (nó da árvore, catálogo de reformas) | "The Baron's Cousin" funciona: é nepotismo, piada de empresa | Sem nome próprio, só o parentesco |

**Uma linha das falas atuais para o coordenador olhar:** no `fim_semana_2_promovido`, o Bart diz que a sala do Barão "smells like bacon", e o Barão responde "It's LUNCH". É um porco almoçando bacon, o mesmo terreno que a D057 chamou de sádico. O bacon e o torresmo também são pista nos relatos dos segurados. Não proponho troca aqui, porque mexe nas pistas da narrativa-r3; fica como a pergunta 9.

**Falas de exemplo da Rhonda no papel novo** (banco de horas e cursos):

| # | EN | PT |
|---|---|---|
| 1 | The shift is 180. You used 140. / Forty banked. Banked. Not paid. | O turno e 180. Voce usou 140. / Quarenta no banco. Nao no bolso. |
| 2 | Overtime is not paid here. / It is compensated. With a form. | Hora extra aqui nao se paga. / Se compensa. Com formulario. |
| 3 | The career plan costs hours, / not crowns. Rank is not for sale. | O plano de carreira custa horas, / nao coroas. Cargo nao se vende. |
| 4 | Course 4: Blaming the Cat. / Six hours. Attendance is taken. | Curso 4: Culpar o Gato. / Seis horas. Tem lista de presenca. |

---

## 6. Recomendação fechada

Um conjunto só, em que cada peça explica a outra:

| Peça | EN | PT | Papel |
|---|---|---|---|
| Chefe | Baron Hogsworth | Barao Hogsworth (se o dono aceitar a pergunta 6) | cota da semana e carta lacrada |
| Jogável | Bart Paunch, claims adjuster | Bart | apaga as provas |
| Metas | **Max Rally, Team Lead** ("Coach Max") | **Max, Lider de Equipe** | metas exorbitantes pelo cano de voz; pagam em horas |
| RH | Rhonda from HR | Rosana do RH | banco de horas, catálogo de cursos, bronca, recontratação |
| Estagiário | Junior the Intern | Juninho, o estagiario | dicas e estante |
| Venda | **Edna's Corner** (Edna) | **Venda da Edna** (Dona Edna) | a loja, pela janela, com o cesto na corda; recebe em coroas |
| Moeda principal | **Commission**, em crowns; acumulado **Balance** | **Comissao**, em coroas; acumulado **Saldo** | 10% do que a empresa não pagou |
| Moeda extra | **Banked Hours** | **Banco de Horas** | sobra do turno com o laudo limpo, mais as metas do Max; gasta em cursos no RH |
| Artefato | Salvage (só o nome) | Salvado | continua pagando em coroas |

**Por que este conjunto:**
- **Três balcões, três lógicas:** a Edna vende coisa (você paga e recebe), a Rhonda vende carreira (você paga em tempo), o Max não vende nada (ele só pede).
- **A Edna é o contraste que faz a empresa ter graça:** o único lugar honesto do jogo fica do lado de fora da janela.
- **O Max é gente,** e o Barão continua sendo o único bicho que fala.
- **Todo nome novo é igual nas duas línguas** e passa sem acento.

**Custo de arte do conjunto:** 2 retratos (Edna, Max), a janela com o cesto e a boca do cano de voz. Tudo cabe nos menus provisórios (D056).

---

## 7. Perguntas ao dono (a recomendada primeiro)

1. **A venda da esquina:** **A) Edna's Corner / Venda da Edna, pela janela com o cesto** · B) Abel's Corner, com o entregador Nico na porta · C) The Hatch / A Portinhola, do Otto, inquilino do Barão.
2. **O líder de equipe:** **A) Max, o ex-pregoeiro, humano** · B) Dawson Crowe / Celso Canto, o galo · C) Sir Victor, o cavaleiro de torneio.
3. **O radinho na fantasia:** **canos de voz de latão, com uma boca em cada mesa** · um corvo em cada mesa, que repete o que ele diz · só a corneta na cabeça, sem radinho.
4. **A moeda principal:** **Commission / Comissao, em coroas** · No-Claims Bonus / Bonus Sem Sinistro · Tithe / Dizimo.
5. **A moeda extra:** **Banked Hours / Banco de Horas (sobra do turno, gasta em cursos do RH)** · Rebate / Restituicao (laudo sem nenhuma prova devolve a taxa) · Salvage / Salvados (artefato inteiro).
6. **O nome do Barão no PT:** **Barao Hogsworth nas duas línguas** · manter Barao Torresmo (D025).
7. **Como o Barão chama o corretor no PT:** **Bart** · Panca (como está hoje, sem a cedilha) · Paunch.
8. **O dono do moinho no PT:** **Seu Moacir** · manter Seu Grao.
9. **O bacon e o torresmo como pista falsa contra o Barão** (cheiro na sala, cheiro do ladrão): **trocar por outra pista dele (charuto, cera de lacre)** · manter.
10. **O caderninho da Edna (fiado):** **só texto** · vira mecânica pequena (1 item por vez, sem juros).
