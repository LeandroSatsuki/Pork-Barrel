# Ficção da economia: de quem é o dinheiro e quem vende o balde (Pork Barrel)

Pesquisa 3 do subagente isolado (`game-researcher` + teste de `coerencia-de-mecanicas`), 25/11/2026.
Estado: **pesquisa e proposta**. O dono decide. Lidas antes: D056–D060.

## O furo, nas palavras do dono
> "o dinheiro que a gente poupa vem pra gente, a gente gasta ele, sendo que a empresa não é nossa... como eu vou comprar coisas na empresa, para me trabalhar na empresa, sendo que o meu chefe é mão fechada... Quem é a pessoa responsável que vai me fazer adquirir, comprar baldes, aprimoramentos"

## Resumo (8 linhas)
1. Hoje a **comissão é 100% do que a seguradora deixou de pagar** (`laudo.gd`: `pedido − pago + artefato + perfeito + pressa`). É o furo central: o corretor embolsa toda a economia da empresa.
2. Na vida real, o "bônus por negar sinistro" existe e é polêmico. Corretores ganham uma **porcentagem**, e há **comissões contingentes** ligadas à lucratividade. Essa é a piada de lógica de empresa que a D059 pede.
3. **Recomendação (Amarração A):** o dinheiro é a **comissão do Bart, 10%** do que a empresa economizou. O que muda é só o texto e a escala do número: a coroa que ele recebe continua a mesma.
4. **Por que o Barão não dá ferramenta:** a empresa fornece o **kit padrão** (esfregão, martelo e fole gastos). Melhoria é "opcional do colaborador", e quebrou o salvado, é **desconto em folha**.
5. **Quem vende:** o **Seu Centavo, do Setor de Compras e Almoxarifado**. É o contador que já estava no elenco e saiu na D030. Ele vende o material da empresa ao funcionário "a preço de custo, mais a taxa de requisição".
6. **Moeda extra: Banco de Horas.** Na fase, ganha-se com o **tempo que sobra no relógio com o laudo limpo**: o bônus de pressa que hoje vira coroa passa a ir para o banco. Ganha-se também com as **metas do Coach**. O banco se gasta só no **RH**, no **Plano de Carreira** (a árvore).
7. **Cada um no seu papel:**
   - Barão: cota e carta lacrada;
   - Coach: metas;
   - RH (Rosana): banco de horas, plano de carreira, bronca e recontratação;
   - Seu Centavo: loja;
   - Juninho: dicas e estante.

   Ninguém faz o trabalho de outro.
8. **O que muda em mecânica:**
   - o bônus de pressa troca de conta (de coroa para hora);
   - a árvore passa a custar horas (recalibrar no `pacing-sim`).

   O resto é texto e nome.

---

## 1. O que o jogo diz hoje (e os furos)

### 1.1 Os termos
| Termo no jogo | Onde | O que é hoje |
|---|---|---|
| **Pedido** / "Valor pedido" (`pedido`, `d_valor_t`) | contrato, HUD | o quanto o segurado pede; diminui a cada prova fechada |
| **Sua parte** (`sua_parte`, `parte_t`) | HUD, à direita | a bolsa do Bart durante a fase |
| **Comissão** (`comissao`) | laudo | `pedido − pago + artefato + conserto perfeito + pressa`, nunca negativa; o Carimbo de Ouro dobra (`laudo.gd` l.128–134) |
| **Cota** (`cota`) | fim de semana | 65% da soma dos pedidos da semana, +15% por semana (GDD §6) |
| **Economias** (`economias`) | escritório | promovido = todas as comissões viram economias; demitido = 50% (`jogo.gd` l.581–588) |
| **Coroas** (`armario_coroas`) | Armário | a moeda das economias, gasta no Armário e na árvore |
| **Bônus de pressa** | laudo | coroas por segundo que sobrou, só com 80% ou mais tirado (GDD CR-01) |
| **Artefato** | fase e laudo | o objeto mais bobo do lugar, até 25% do pedido (D012); quebrado vale metade |

### 1.2 Os personagens (narrativa-r3, `narrativa.json`, D060)
| Quem | Papel hoje |
|---|---|
| **Barão Hogsworth / Torresmo** | chefe; grita; suspeito óbvio |
| **Bart Paunch / Bartolomeu Pança** | o corretor jogável |
| **Rosana do RH** | rabugenta; dica "cada segundo perdido é um formulário" (`pressa_50`); bronca com 3+ provas esquecidas (D031) |
| **Juninho, o estagiário** | dicas precisas demais; o culpado secreto (D030); curador da estante (pesquisa 2) |
| **O Gato** | pet esnobe; deita onde está o poder |
| **Seu Centavo** (contador) | saiu na D030 "para manter o elenco pequeno; pode voltar depois" |
| **Líder de Equipe (coach)** | novo (D060): dá metas exorbitantes pelo radinho |

### 1.3 Furos de lógica (do mais grave ao mais leve)
1. **A comissão é 100% do que não foi pago.** O corretor fica com toda a economia da empresa, e o Barão "mão fechada" daria tudo a ele.
2. **Compra-se com o próprio dinheiro o que é "da empresa".** A árvore r2 diz que os nós são "compras da empresa, com o dinheiro que você não pagou", e o dono pergunta, com razão, quem vende e por quê.
3. **Loja e árvore usam a mesma moeda** (coroas). Isso contraria a D058: finalidades diferentes não podem ser "a mesma coisa com outro layout".
4. **Demitido e de volta.** A run acaba na demissão, mas a semana seguinte começa com o Bart trabalhando e as economias guardadas. Quem o recontratou?
5. **O bônus de pressa paga coroa por segundo.** A empresa pagaria por tempo não trabalhado, o que nenhum Barão faria.
6. **O artefato vira coroa no bolso do Bart.** É o objeto do segurado: de quem é?
7. **Duas "metas":** a cota (Barão) e as metas do coach (D060) precisam ser coisas diferentes, senão a D060 vira redundância.
8. **Três nomes para um dinheiro** (sua parte, comissão, economias, mais "coroas"). Não é erro, mas precisa de uma regra: comissão é por contrato, saldo é o acumulado, coroa é a unidade.

---

## 2. Como empresas e seguradoras reais fazem (a fonte da piada)

| Prática real | Como funciona | Piada possível no Pork Barrel |
|---|---|---|
| **Comissão de corretor** | porcentagem do prêmio, com teto fixado pela seguradora ([ProPublica](https://www.propublica.org/article/health-insurance-brokers-cost-commissions-bonuses); [Zurich](https://www.zurichna.com/producercompensation)) | o Bart ganha **10% do que a empresa deixou de pagar** |
| **Comissão contingente / bônus por lucratividade** | bônus por volume e lucratividade, criticado por conflito de interesse; em 2005 o procurador-geral de Nova York expôs o esquema ([Insurance Journal](https://www.insurancejournal.com/magazines/features/2005/02/07/51704.htm); [PropertyCasualty360](https://propertycasualty360.com/2005/03/31/a-study-raises-questions-about-contingencies/?amp=1)) | é a base da comissão "por negativa": legal no reino, desde que ninguém pergunte |
| **Bônus do regulador de sinistro** | salário fixo + incentivo por meta da empresa (ex.: +15% se a sinistralidade cai de 79% para 74%); acusado de má-fé ([PropertyCasualty360](https://propertycasualty360.com/2006/01/16/slouching-to-gomorrah-adjuster-pay-plans-and-bad-faith); [PICL, planos de bônus](https://www.propertyinsurancecoveragelaw.com/wp-content/uploads/2023/10/Claims-Bonus-Plans-1.pdf)) | as **metas do Coach** são isso, em voz de palco |
| **Salvados** | depois de pagar a perda total, a seguradora pode ficar com o que sobrou e vender ([PICL, salvados](https://www.propertyinsurancecoveragelaw.com/blog/insurer-salvage-rights/); [Adjusters International](https://www.adjustersinternational.com/pubs/adjusting-today/salvage-dealing-with-undamaged-and-partially-damaged-property-after-a-loss/)) | o **artefato vira salvado**, e a Pork Barrel fica com ele **sem ter pago nada**. É a piada mais pura de lógica de empresa |
| **EPI gratuito × desconto em folha** | a lei manda o empregador fornecer o EPI de graça (CLT art. 166, NR-6); descontar dano do salário só com cláusula prévia ou dolo (CLT art. 462 §1º) ([Jus](https://jus.com.br/artigos/99472/o-empregador-pode-descontar-do-salario-do-empregado-o-equipamento-de-protecao-individual-epi-fornecido); [Migalhas](https://www.migalhas.com.br/depeso/435915/e-possivel-descontar-danos-causados-pelo-empregado); [Âmbito Jurídico](https://ambitojuridico.com.br/e-possivel-desconto-no-salario-por-danos-causados-pelo-empregado/)) | o Barão fornece o **kit padrão** (obrigação cumprida); o resto é "opcional"; e o contrato do Bart tem a cláusula de desconto, em letra miúda |
| **Banco de horas** | a hora extra vira crédito de folga em vez de dinheiro; por acordo individual, compensa em até 6 meses; o que não foi compensado se paga na rescisão (CLT art. 59 §5º, Lei 13.467/2017) ([Planalto](https://planalto.gov.br/ccivil_03/_ato2015-2018/2017/lei/l13467.htm); [Jus](https://jus.com.br/artigos/94282/compensacao-de-horas-e-a-lei-n-13-467-2017)) | **o tempo que sobra no relógio não vira dinheiro: vira hora no banco**. A empresa nunca paga hora extra |
| **Requisição de material e almoxarifado** | prática comum de compras: o funcionário pede material por requisição, e o almoxarifado entrega e dá baixa (conhecimento geral de administração, sem fonte específica nesta busca) | o **Seu Centavo** cobra a "taxa de requisição" do próprio funcionário |
| **Plano de carreira** | trilha de cargos do RH (júnior, pleno, sênior), com requisitos de tempo e mérito, não de dinheiro (conhecimento geral) | a **árvore vira o Plano de Carreira**: promoção não se compra, se cumpre em horas |
| **Ofícios medievais** | o mestre é dono das ferramentas e da oficina; o aprendiz só recebe ferramenta se o contrato prometer, e poucos prometiam; o oficial trabalha por salário para o mestre ([Britannica](https://www.britannica.com/topic/history-of-work-organization-648000/The-craft-guilds); [Oxoniensia](https://www.oxoniensia.org/volumes/2012/fleming.pdf); [World History](https://www.worldhistory.org/Medieval_Guild/)) | **dá o lastro medieval:** a ferramenta melhor é do oficial, que paga por ela. O Bart é o oficial e o Barão o mestre que não dá nada |

Não incluí PLR: a busca não trouxe fonte confiável sobre ela.

## 3. Como jogos com patrão resolvem "eu compro, mas a empresa não é minha"

| Jogo | Solução | Lição |
|---|---|---|
| **Hardspace: Shipbreaker** | Começa com uma dívida de ~1,25 bilhão com a LYNX; o jogador aluga ferramenta, traje e até o ar; é sátira de servidão por dívida ([Digital Trends](https://digitaltrends.com/gaming/hardspace-shipbreaker-review); [Gamewatcher](https://www.gamewatcher.com/hardspace-shipbreaker/review); [Escapist](https://escapistmagazine.com/?p=121965)) | A lógica de empresa é a piada, mas a dívida pesa e foi aliviada depois. **O tom é mais escuro do que a D059 pede** |
| **Lethal Company** | "A Companhia" compra a sucata a uma taxa; o crédito compra ferramenta na loja da nave; a cota é da Companhia ([wiki](https://lethal-company.fandom.com/wiki/Profit_Quota); [Destructoid](https://www.destructoid.com/how-to-buy-tools-in-lethal-company/)) | **Loja da empresa vendendo ao funcionário com o dinheiro que a empresa paga**: é aceito sem explicação porque a empresa é a vilã |
| **Deep Rock Galactic** | "A Gerência" fornece arsenal e bar, e o anão é funcionário; a piada é o abuso corporativo ([wiki](https://deeprockgalactic.wiki.gg/wiki/Deep_Rock_Galactic_Company); [PCGamesN](https://www.pcgamesn.com/deep-rock-galactic/deep-rock-galactic-procedural-mining)) | A Gerência fala por avisos, sem rosto: **o patrão ausente** também funciona |
| **Papers, Please** | Salário por documento; multa por erro descontada no fim do dia; o aluguel, a comida e o aquecimento saem do bolso ([Hardcore Gaming 101](https://www.hardcoregaming101.net/papers-please/); [RPGFan](https://www.rpgfan.com/review/papers-please/)) | **O desconto por erro vira texto no fim do dia**: é o nosso laudo com o "desconto em folha" |
| **Dave the Diver** | Dave trabalha para o restaurante do Cobra, e o equipamento se compra num app com o dinheiro dele ([Escapist](https://www.escapistmagazine.com/best-early-upgrades-in-dave-the-diver/)) | Ninguém pergunta: o equipamento é **do Dave** |
| **Going Under** | Estagiária não paga de uma startup, explorando startups falidas; a sátira é a cultura de empresa ([Wikipedia](https://www.wikipedia.org/wiki/Going_Under_(video_game)); [Nintendo Life](https://www.nintendolife.com/reviews/switch-eshop/going_under)) | **A mais próxima da D059:** lógica corporativa num lugar absurdo, sem gore |
| **Viscera Cleanup Detail** e **PowerWash Simulator** | No Viscera o faxineiro bate o ponto e a empresa dá o kit ([wiki](https://viscera-cleanup-detail.fandom.com/wiki/Punchomatic)); no PowerWash você é dono do próprio negócio | Mostram os dois extremos: tudo da empresa ou tudo seu. O Pork Barrel fica no meio: **o kit é da empresa, a melhoria é sua** |

*The Outer Worlds* ficou sem fonte nesta busca, por isso não entra.

---

## 4. Três amarrações

### Amarração A: "Comissão, Almoxarifado e Banco de Horas" (recomendada)
| Pergunta | Resposta |
|---|---|
| **De quem é o dinheiro que se gasta** | do Bart: a **comissão** dele, **10% do que a Pork Barrel deixou de pagar** (a comissão por negativa, contingente). Ele gasta porque é dele, depositado no **saldo** ao fim da semana |
| **Por que o Barão não dá a ferramenta** | ele dá: o **kit padrão** da empresa (esfregão, martelo e fole gastos). Ele cumpre a lei e nem um centavo a mais. "Melhoria de equipamento é investimento do colaborador na própria carreira." |
| **Quem vende** | o **Seu Centavo, do Setor de Compras e Almoxarifado**. Ele volta do elenco (D030) com função: fala só em números, vende o material da empresa ao funcionário "a preço de custo" e cobra a "taxa de requisição". A piada: **a empresa lucra de novo com o dinheiro que pagou de comissão** |
| **Moeda principal** | **coroas** (a unidade). Comissão = o que entra por contrato; Saldo = o acumulado. Troca-se "Economias" por **"Saldo"** |
| **Moeda extra e como se ganha** | **Banco de Horas** (EN *Banked Hours*). Na fase: **o tempo que sobra no relógio, com o laudo limpo (80% ou mais), vai para o banco** ("hora extra não se paga, se compensa"). É a regra de pressa que já existe, com a mesma tensão de correr ou limpar, só que creditada em outra conta. Fora da fase: as **metas do Coach** pagam em horas ("Cada meta batida, uma hora no banco, YES!") |
| **Onde se gasta a extra** | só no **RH**, no **Plano de Carreira** (a árvore). Promoção não se compra com dinheiro: cumpre-se com horas. Bate com a D058 (a árvore faz o que comprar item não faz) e com a D060 (o RH cuida de gente e de carreira, não de metas) |
| **Cada um no seu papel** | **Barão:** cota da semana (o mínimo para não ser desligado) e a carta lacrada (a ordem com endereço). **Coach:** metas exorbitantes (os desafios), pagas em horas. **Rosana (RH):** banco de horas, plano de carreira, bronca por provas esquecidas (D031) e a **recontratação** depois da demissão. **Seu Centavo:** almoxarifado (a loja), em coroas. **Juninho:** dicas e estante. **Gato:** nada |
| **Demitido e de volta** | a Rosana recontrata o Bart **"como terceirizado, sem vínculo"**: perde metade da comissão da semana (já é a regra) e volta na segunda. É lógica de empresa e explica a run nova |
| **Artefato** | vira **salvado**: a Pork Barrel fica com o objeto sem ter pago o sinistro. O Bart ganha a comissão do salvado vendido (hoje: coroa) ou o manda ao **Depósito de Salvados** (a estante, D051). **Quebrou, desconto em folha**: a regra da metade, com texto novo |
| **Tom D059** | RH, banco de horas, taxa de requisição, terceirização e salvado, todos termos de empresa num reino de dragões. Sem bobeira e sem gore |

**Teste de coerência (A):**
| Carta | 2+ | Redundância | Decisão | Ficção | Veredito |
|---|---|---|---|---|---|
| Comissão 10% (só a escala) | laudo, cota, loja | — | — | **conserta o furo 1** | **ENTRA** |
| Seu Centavo, almoxarife | loja, ficção do kit padrão, tom | não: ninguém mais vende | — | volta ao elenco com função | **ENTRA** |
| Banco de Horas | fase (sobra do relógio), Coach, RH/árvore | **separa a loja da árvore** (D058) | correr ou limpar (já existe); horas na árvore × nada mais | hora extra que vira folga | **ENTRA SE** o `pacing-sim` recalibrar a árvore em horas e o bônus de pressa sair das coroas |
| Plano de Carreira (a árvore) | horas, RH, contratos e eventos (D057) | não: a loja vende item, a árvore abre regra e evento | sim | promoção = cargo | **ENTRA** |
| Recontratação como terceirizado | fim da run, RH | — | — | **conserta o furo 4** | **ENTRA** (só texto) |
| Salvado e desconto em folha | artefato, estante, laudo | — | já existe (vender ou guardar) | **conserta o furo 6** | **ENTRA** (só texto) |
| Coach = metas; Barão = cota | desafios × cota | **separa o furo 7**: cota = o mínimo para não ser desligado; meta = o exagero que paga horas | — | — | **ENTRA** |

**Risco (A):**
- tirar o bônus de pressa das coroas baixa um pouco a comissão do jogador rápido;
- hoje o bônus é ~0,5 coroa por segundo e só vale com 80% ou mais;
- o `pacing-sim` confere se a cota ainda fecha para o mediano. Se não fechar, a cota cai alguns pontos.

### Amarração B: "Comissão, Almoxarifado e Salvados" (a moeda extra vem do conserto)
- **Dinheiro, loja e chefe:** como na A.
- **Moeda extra:** **Pontos de Recuperação**. O que se conserta com perfeição "deixa de ser sinistro" e vira valor recuperado para a empresa, e o Bart ganha pontos.
- **Gasto:** na árvore.
- **Teste:**
  - **2+ fraco:** só o verbo consertar alimenta a moeda, e esfregar, guardar e queimar ficam de fora;
  - **redundância:** o conserto perfeito já paga +50% (GDD §5), então seria pagar duas vezes pelo mesmo gesto;
  - **ficção:** "salvado" é o que a seguradora leva, não o que conserta (§2). O nome fica errado.
- **Veredito: CORTA** como moeda. Fica o **nome "salvado" para o artefato**, que entra na A.

### Amarração C: "Dívida com a empresa" (Hardspace: Shipbreaker)
- **Dinheiro:** o Bart começa devendo o curso de corretor, o uniforme e o selo do contrato. A comissão abate a dívida. A ferramenta é um **adiantamento** descontado da comissão seguinte.
- **Moeda extra:** nenhuma; a dívida é a segunda conta.
- **Teste:**
  - **pilar D059 / tom:** a servidão por dívida é a sátira mais escura do gênero, e as próprias resenhas chamam de "servidão disfarçada";
  - **economia:** muda a mecânica (dívida, juros, adiantamento) e cria um medidor que só pune (armadilha da skill de coerência);
  - **custo:** alto.
- **Veredito: CORTA.** Fica uma piada só, de texto: o Seu Centavo **oferece** o "parcelamento em 3 semanas, com juros de mercado", e o jogador nunca é obrigado a aceitar.

### A hipótese do coordenador, criticada
> "o dinheiro do jogador é a comissão; o Barão não fornece nada e ainda desconta em folha; quem vende é o almoxarife, que cobra pelo material 'da empresa'."

| Parte | Avaliação |
|---|---|
| Comissão como o dinheiro do jogador | **certa**, mas falta a escala: com 100% do não pago, o furo continua. Precisa ser **uma porcentagem** |
| "O Barão não fornece nada" | **ajuste:** ele fornece o **kit padrão** (o mínimo legal, o EPI). É mais engraçado (cumpre a lei e nem um centavo a mais) e explica por que o jogador começa com ferramenta |
| "Desconta em folha" | **ajuste:** só como **texto de regras que já existem** (o salvado quebrado, a demissão). Um desconto recorrente vira o Hardspace e um medidor que só pune |
| Almoxarife cobrando pelo material da empresa | **certa**, e fica melhor com um personagem que já existe: o **Seu Centavo**, sem inventar elenco |
| O que faltava | **a moeda extra com fonte inteligente na fase**, e onde o RH, o Coach e a árvore entram. A A completa isso com o Banco de Horas |

---

## 5. Recomendação: Amarração A

### 5.1 O que muda em texto e dados
| Onde | Hoje | Proposta (EN / PT) |
|---|---|---|
| `txt.gd` `economias`, `d_econ_t`, `para_economias` | Savings / Economias | **Balance / Saldo** (`+%d no saldo`) |
| `txt.gd` `sua_parte`, `parte_t` | Your cut / Sua parte | **Your commission (10%) / Sua comissão (10%)** |
| `txt.gd` `pedido`, `d_valor_t`, `pedido_inicial` | Claim / Pedido | igual; no laudo, uma linha nova: **"Economia da empresa: X · Sua comissão (10%): Y"** |
| escala | comissão = economia | **valores de pedido e provas exibidos ×10; comissão = economia ÷ 10.** O número de coroas que cai no saldo **é o mesmo de hoje** (só a escala exibida muda) |
| `promovido_d` | "Todas as comissões viram economias." | "Comissões depositadas no saldo." |
| demitido (fim da semana) | — | Rosana: "Desligado. Recontratado na segunda como terceirizado, sem vínculo. Metade da comissão fica com a empresa, pelo transtorno." |
| bônus de pressa no laudo | "+N coroas" | **"+0:NN no banco de horas"** (1 segundo de sobra = 1 minuto no banco) |
| artefato | "Artefato" | **"Salvado"** ("A Pork Barrel agradece a doação.") · quebrado: **"Desconto em folha: salvado avariado"** |
| Armário (`armario_coroas`) | Armário | **"Almoxarifado: Seu Centavo"**; a fala de abertura: "Material da empresa, preço de custo. Mais a taxa de requisição." |
| árvore (`d_quadro`: "Gastar as economias.") | Quadro de metas | **"Plano de Carreira (RH)"**: "Gastar horas do banco." |
| Coach (D060) | — | as metas pagam em horas: "Meta batida! Uma hora no banco, equipe! YES!" |
| `narrativa.json` | Seu Centavo fora | volta como almoxarife; 3–4 falas curtas |
| `economia.json` / `pacing-sim` | uma moeda | duas contas: coroas (loja e cota) e horas (árvore) |

### 5.2 O que **não** muda em mecânica
- o laudo continua contando as provas restantes da mesma forma, e a coroa que entra por contrato é a mesma de hoje (só a escala exibida muda);
- a cota (65%, +15% por semana), promovido e demitido (50%), o artefato (até 25%, metade se quebrar) e a regra de 80% do bônus de pressa ficam iguais;
- a loja continua vendendo o mesmo que o Armário de hoje, em coroas (D058: melhoria direta, nada trancado).

### 5.3 O que muda em mecânica (pouco, e precisa de simulação)
1. **O bônus de pressa troca de conta**, de coroa para hora. A comissão do jogador rápido cai um pouco, e o `pacing-sim` confere se a cota ainda fecha para o mediano.
2. **A árvore passa a custar horas** em vez de coroas. Os custos de hoje (150 a 1.100 coroas) viram horas, calibradas para fechar a árvore em 8 a 10 semanas, como antes.
3. Com a árvore fora das coroas, **a loja é o único destino das coroas**, além da cota. Talvez a loja precise de 1 ou 2 itens a mais, ou de preços mais altos, para a coroa não sobrar (D058: a loja não fica repleta de itens).

---

## 6. Perguntas ao dono (a opção recomendada primeiro)
1. Qual amarração? **A: Comissão, Almoxarifado e Banco de Horas** / B: a moeda extra vem do conserto (Pontos de Recuperação) / C: dívida com a empresa.
2. A comissão vira **10% do que a empresa economizou**, com os valores exibidos ×10 e a mesma coroa no bolso? **Sim, 10% com escala ×10** / Sim, mas sem mudar a escala (só o texto "comissão por negativa") / Não.
3. O Barão fornece o **kit padrão gasto**, e a melhoria é por conta do colaborador? **Sim** / Não fornece nada.
4. Quem vende? **Seu Centavo, do Setor de Compras e Almoxarifado** (volta ao elenco) / Um almoxarife novo / O Primo Marceneiro.
5. A moeda extra é o **Banco de Horas**, ganho com o **tempo que sobra com o laudo limpo** e com as metas do Coach? **Sim** / Só com as metas do Coach (o bônus de pressa continua em coroa).
6. O Banco de Horas se gasta só no **Plano de Carreira** (a árvore, no RH)? **Sim** / Também na loja.
7. O artefato passa a se chamar **salvado** ("A Pork Barrel agradece a doação"), e quebrado vira **desconto em folha** (mesma regra)? **Sim** / Mantém "artefato".
8. Na demissão, a Rosana **recontrata o Bart como terceirizado** na segunda? **Sim** / Outra saída.
9. O Seu Centavo oferece o "parcelamento em 3 semanas" como piada **só de texto, sem mecânica de dívida**? **Sim, só texto** / Não.

## Fontes
- Seguros: [ProPublica](https://www.propublica.org/article/health-insurance-brokers-cost-commissions-bonuses) · [Zurich, remuneração de corretores](https://www.zurichna.com/producercompensation) · [Insurance Journal](https://www.insurancejournal.com/magazines/features/2005/02/07/51704.htm) · [PropertyCasualty360, contingentes](https://propertycasualty360.com/2005/03/31/a-study-raises-questions-about-contingencies/?amp=1) · [PropertyCasualty360, bônus de regulador](https://propertycasualty360.com/2006/01/16/slouching-to-gomorrah-adjuster-pay-plans-and-bad-faith) · [PICL, planos de bônus](https://www.propertyinsurancecoveragelaw.com/wp-content/uploads/2023/10/Claims-Bonus-Plans-1.pdf) · [PICL, salvados](https://www.propertyinsurancecoveragelaw.com/blog/insurer-salvage-rights/) · [Adjusters International](https://www.adjustersinternational.com/pubs/adjusting-today/salvage-dealing-with-undamaged-and-partially-damaged-property-after-a-loss/)
- Trabalho (Brasil): [Jus, EPI e desconto](https://jus.com.br/artigos/99472/o-empregador-pode-descontar-do-salario-do-empregado-o-equipamento-de-protecao-individual-epi-fornecido) · [Migalhas](https://www.migalhas.com.br/depeso/435915/e-possivel-descontar-danos-causados-pelo-empregado) · [Âmbito Jurídico](https://ambitojuridico.com.br/e-possivel-desconto-no-salario-por-danos-causados-pelo-empregado/) · [Lei 13.467/2017, Planalto](https://planalto.gov.br/ccivil_03/_ato2015-2018/2017/lei/l13467.htm) · [Jus, banco de horas](https://jus.com.br/artigos/94282/compensacao-de-horas-e-a-lei-n-13-467-2017)
- Ofícios medievais: [Britannica](https://www.britannica.com/topic/history-of-work-organization-648000/The-craft-guilds) · [Oxoniensia (Fleming, 2012)](https://www.oxoniensia.org/volumes/2012/fleming.pdf) · [World History](https://www.worldhistory.org/Medieval_Guild/)
- Jogos: [Digital Trends, Hardspace](https://digitaltrends.com/gaming/hardspace-shipbreaker-review) · [Gamewatcher, Hardspace](https://www.gamewatcher.com/hardspace-shipbreaker/review) · [Escapist, Hardspace](https://escapistmagazine.com/?p=121965) · [Lethal Company wiki](https://lethal-company.fandom.com/wiki/Profit_Quota) · [Destructoid, Lethal Company](https://www.destructoid.com/how-to-buy-tools-in-lethal-company/) · [Deep Rock Galactic wiki](https://deeprockgalactic.wiki.gg/wiki/Deep_Rock_Galactic_Company) · [PCGamesN, DRG](https://www.pcgamesn.com/deep-rock-galactic/deep-rock-galactic-procedural-mining) · [Hardcore Gaming 101, Papers, Please](https://www.hardcoregaming101.net/papers-please/) · [RPGFan, Papers, Please](https://www.rpgfan.com/review/papers-please/) · [Escapist, Dave the Diver](https://www.escapistmagazine.com/best-early-upgrades-in-dave-the-diver/) · [Wikipedia, Going Under](https://www.wikipedia.org/wiki/Going_Under_(video_game)) · [Nintendo Life, Going Under](https://www.nintendolife.com/reviews/switch-eshop/going_under) · [wiki Viscera](https://viscera-cleanup-detail.fandom.com/wiki/Punchomatic)
- Do projeto: `game/scripts/local/laudo.gd` (l.128–139), `game/scripts/jogo.gd` (l.581–618), `game/scripts/txt.gd`, `game/dados/narrativa.json`, `GDD.md` §3/§6, `conceito/narrativa-r3.md`, `conceito/arvore-r2.md`, D056–D060.

**Lacunas:**
- requisição e almoxarifado e plano de carreira vêm de conhecimento geral de administração, sem fonte nesta busca;
- PLR e *The Outer Worlds* ficaram sem fonte e foram deixados de fora;
- as fontes de Papers, Please citadas são resenhas; o detalhe das multas descontadas no fim do dia é conhecimento geral do jogo.
