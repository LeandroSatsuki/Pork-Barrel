# Ataques r1: a personalidade de cada acontecimento (D055)

Proposta do `game-designer`, 25/11/2026, com o teste de `coerencia-de-mecanicas` aplicado no §6.
Estado: **proposta**. Nada aqui muda o GDD nem o jogo até o dono decidir (§7); o que entrar vira o Change Request CR-06 do GDD §4.
Não foram lidos `reserva/` nem `frame-and-deny-proto`.

## O pedido, nas palavras do dono (D055)
> "exclusivo aos ataques terem algumas dificuldades exclusivas... dragão, a sujeira é mais dura para limpar... cada um tem que ter sua personalidade. Esses aqui são exemplos... tem que fazer sentido a regra"
>
> "ser mais claro essas decisões e ser mais dinâmico"

A meta é o jogador dizer "quero dragão porque a minha build limpa bem". Para isso, cada ataque precisa de três coisas: **um verbo que ele carrega**, **uma regra só dele que muda o gesto** e **uma linha na ficha** que diga isso antes de assinar.

## Resumo
1. Os 3 ataques já são diferentes no código, mas a diferença é só de quantidade e **não aparece na ficha**. Cada um já tem uma regra "que cresce" (goteira, brasa, pegada em dobro), e as três têm a mesma forma: "faça X primeiro".
2. **Dragão carrega esfregar e queimar.** Regra: **Ainda Quente**. A fuligem perto de uma brasa acesa está assada e sai na metade da velocidade; apagar a brasa esfria tudo em volta.
3. **Slime carrega jogar fora e guardar.** Regra: **Grudado**. O que ele derrubou fica preso numa poça de gosma e só sai depois de esfregar a poça.
4. **Roubo carrega guardar e consertar.** Regra: **Trocado**. Parte dos objetos está sentada no lugar de outro; clicar num lugar ocupado troca o que está na mão pelo intruso, e a arrumação vira uma corrente de trocas.
5. Par com a build: Dragão ↔ Esfregão e Fole; Slime ↔ Balde (mais Rato e Juninho na árvore); Roubo ↔ Martelo e Carrinho (mais Primo e Lupa).
6. Equilíbrio em duas alavancas, nesta ordem: a **carga** (contagens) até o robô fechar em 70–85%, depois o **preço** (um fator por ataque e cenário) até a coroa por segundo dos 3 ataques ficar em ±10%. Com o kit padrão os três empatam; a build desempata.
7. Custo: Dragão **P**, Slime **P**, Roubo **M**, ficha e mesa **P**.
8. Dois ataques "depois": **Gigante** (estreia no Porto; consertar; código e arte já existem) e **Armação** (Mansão; queimar papelada).

---

## 1. O que cada ataque faz hoje, em números

Fonte: leitura de `game/scripts/gerador.gd`, `feel.gd` e `local.gd` (r25). **Contagens lidas do código, não medidas numa partida.** Multiplicador de quantidade: P ×1, M ×1,5, G ×2,1.

### 1.1 O kit do ataque (Forja, sem o que vem do cenário)
| Verbo | Slime (P / M / G) | Dragão (P / M / G) | Roubo (P / M / G) |
|---|---|---|---|
| **Esfregar** | 4–6 / 6–9 / 8–13 manchas de gosma (40% na parede) | 4–6 / 6–9 / 8–13 de fuligem (65% na parede) + **2 / 3 / 4 brasas** | 5–6 / 8–9 / 11–13 **pegadas** em trilha até o barril (cada uma vale 60% de uma mancha) |
| **Jogar fora** | 2–3 / 3–5 / 4–6 pedaços de gosma | 3 / 5 / 6 escamas pequenas | 0 |
| **Consertar** | prateleira derretida + **goteira** (2 pregos); +1 mesa no M e no G | porta chamuscada; +1 mesa no M e no G | gaveta e cofre arrombados |
| **Guardar** | 5 / 6 / 8 potes | 5 / 6 / 8 ferramentas | **8 / 8 / 8** (livro, ferramenta, panela) |
| **Queimar** | 0 | 1 / 1 / 2 escamas grandes | 1 / 1 / 2 (pé de cabra; no G, + a carta lacrada) |
| **Artefato** | ovo de slime | dente de ouro derretido | saco do tesouro, sempre em cima do barril |
| **Regra que cresce** (já existe) | a goteira pinga uma poça de 15 coroas a cada **20 s**, até ser martelada | a brasa sem apagar em **30 s** vira uma mancha de fuligem de 1,1 m (e a brasa some) | com o tesouro ainda no barril, as pegadas contam **em dobro** no laudo |

**Soma em todo contrato, qualquer ataque:** poça de óleo (50%), cacos de cerâmica (50%), cadeira quebrada (50%, só M e G). Pregos por dano: 4 no P, 5 no M e no G. Artefato: 22% do pedido.

**O cenário soma por cima** (bloco `ambiente`) e corta a densidade:
| Cenário | Soma ao kit | Corta do kit (P / M / G) |
|---|---|---|
| Forja | tocha, quadro e armário a consertar (3 danos); 1 mancha escondida sob um resto no P | nada |
| Moinho | pegada de farinha 1/1/2, grãos 1/1/1, saco 0/1/1, engrenagem 1/1/1, pá 0/0/1 | manchas ×0,6/0,55/0,6 · restos ×0,7/0,6/0,65 · guardar ×0,6/0,5/0,6 |
| Torre | poção, frasco, pergaminho a queimar, erva daninha (G), livro-selo (M e G), degrau, cartas e lentes | manchas ×0,55/0,5/0,2 · restos ×0,6/0,55/0,3 · guardar ×0,6/0,55/0,2 · queimar ×1/1/0,5 |

### 1.2 Valor e trabalho por verbo
Valores do `feel.gd`. O tempo é o do gesto no `FEEL.md`, **sem o deslocamento** (estimativa minha, não medida).
| Prova | Valor (coroas) | Gesto | Coroas por segundo de gesto |
|---|---|---|---|
| Mancha | 15–25 | 1,2–1,8 s | ~13 |
| Pegada (roubo) | 9–15 | ~1 s | ~12 |
| Brasa | 10 | ~0,4 s | ~25 |
| Dano (4 pregos) | 30–45 | 3,2 s | ~12 |
| Resto | 10–20 | ~2 s (pegar e arremessar) | ~7,5 |
| Queimar | 28–38 | 2,5 s de fole + a viagem (~6 s) | ~5,5 |
| Guardar | 10–18 | ~4 s (achar o lugar e levar) | **~3,5** |

Pedido médio no P da Forja (soma pela média dos valores): slime **~430**, dragão **~455**, roubo **~420**.

### 1.3 O que isso mostra
- **A diferença já existe, mas é invisível.** A ficha mostra os ícones dos verbos (`Gerador.acoes`) e mais nada. As três regras que crescem não aparecem antes de assinar.
- **As três regras têm a mesma forma:** "martele a goteira primeiro", "apague a brasa primeiro", "leve o tesouro primeiro". Mudam a ordem, não o gesto.
- **Guardar é o verbo pior pago** (~3,5 coroas por segundo de gesto, contra ~12 de mancha e de dano), e o Roubo é 8 guardar em qualquer tamanho. Hoje o Roubo tende a ser o pior negócio, e mais ainda onde guardar é longe: na Torre o robô fechou o roubo P em 85–93% do relógio (`niveis/torre.md`, r20).
- **O sorteio do ataque é independente por chamado.** Com 3 chamados e 3 ataques, 1 mesa em 9 sai com os três iguais: não há escolha.

---

## 2. A personalidade dos 3 ataques

Convenção: cada regra vem com a **ordem** que o jogador vive, o **outro lado** em números, o **gesto** e **o que dá errado** (formato de encontro do `game-designer`), para o programador construir sem adivinhar. Todo número é inicial, a calibrar no robô e com o dono.

### 2.0 Quadro geral
| | Dragão | Slime | Roubo |
|---|---|---|---|
| Em uma frase | queimou tudo, e ainda está quente | derrubou tudo, e grudou | reviraram tudo, e nada está no lugar |
| **Carrega** | esfregar · queimar | jogar fora · guardar | guardar · consertar |
| **Alivia** | guardar · jogar fora | consertar · queimar (não tem) | esfregar (pegadas leves) · jogar fora (não tem) |
| **Regra exclusiva** | Ainda Quente | Grudado | Trocado |
| O que muda no gesto | onde esfregar primeiro, e atravessar a sala por uma brasa | esfregar antes de pegar | um clique troca; nunca andar de mão vazia |
| Ferramenta da loja | **Esfregão**, **Fole** | **Balde** | **Martelo**, **Carrinho** |
| Nó da árvore | Café, Relógio de Bolso | Rato Faxineiro, Juninho Ajudante | Primo Marceneiro, Lupa |

**Carga proposta** (kit na Forja; "=" é igual a hoje):
| Verbo | Dragão (P / M / G) | Slime (P / M / G) | Roubo (P / M / G) |
|---|---|---|---|
| Esfregar | = fuligem; = brasas 2/3/4, agora **acesas até apagar** | manchas grandes 3–4 / 5–6 / 6–8 (eram 4–6…) + **poças de grude** 3 / 4 / 5 | = pegadas |
| Jogar fora | 2 / 3 / 4 (eram 3 / 5 / 6) | **4–5 / 6–8 / 8–11** (eram 2–3…), com 2 cacos de pote garantidos | 0 |
| Consertar | = | = | = gaveta e cofre |
| Guardar | **3 / 4 / 5** (eram 5 / 6 / 8) | = 5 / 6 / 8, com **3 / 4 / 5 grudados** | **6 / 8 / 10** (eram 8 / 8 / 8), com **3 / 4 / 5 trocados** |
| Queimar | **2 / 2 / 3** (eram 1 / 1 / 2) | 0 | = 1 / 1 / 2 |

O alívio é feito **só por contagem**, sem modificador escondido (ver o corte da "gosma mole" no §6).

---

### 2.1 Dragão: Ainda Quente
Motivo do segurado (já no jogo): "espirrou, estava resfriado".

**A regra.** Enquanto uma brasa está acesa, toda fuligem a até **2,5 m** dela, no mesmo andar, está **assada**: esfregar rende a metade. Apagar a brasa esfria as manchas em volta em **1 s**. É a "sujeira mais dura" do dono, com motivo e com resposta.

| Parte | Especificação |
|---|---|
| **Ordem** | Entra na sala → vê as brasas (brilham de longe) e as manchas com a borda em brasa → vai à brasa e a esfrega (~0,4 s) → "tsss", vapor, as bordas apagam em 1 s → esfrega a fuligem na velocidade normal |
| **O outro lado** | Brasas: 2 / 3 / 4. Raio de calor **2,5 m** no plano, só no mesmo andar; vale para chão e parede. Mancha assada: `esfregar_forca` × **0,5**. **Muda em relação a hoje:** a brasa não some aos 30 s. Ela **fica acesa até ser apagada** e solta uma mancha de fuligem de 1,1 m aos **30 s** e aos **60 s** (no máximo 2 por brasa) |
| **Gesto** | O de sempre: esfregar. Nada novo para aprender com a mão; muda **onde** se esfrega primeiro |
| **Aviso legível** | Mancha assada: borda laranja pulsando a 1 Hz e fagulhas subindo. Brasa: brilho visível a 8 m e chiado grave que cresce perto. Ao mirar uma mancha assada, o ícone do esfregão ganha uma chama. A 5 s de soltar fuligem, a brasa pisca rápido (3 Hz) |
| **O que dá errado** | (a) Ignorou a brasa: a fuligem em volta custa o dobro de esfregada, e aos 30 s e 60 s o pedido sobe uma mancha. Custa tempo e valor, nunca prova de outro tipo. (b) Esfregou a assada sem notar: funciona, só que devagar; a borda laranja continua dizendo por quê. (c) Brasa atrás de um obstáculo: o brilho atravessa a 8 m; a Lupa a destaca |
| **Número de feel inicial** | `quente_raio` 2,5 m · `quente_mult` 0,5 · `quente_esfria_t` 1,0 s · `brasa_prazo` 30 s (igual) · `brasa_max_manchas` 2 |

**Build que ele premia**
| Onde | O quê | Por quê |
|---|---|---|
| Loja | **Esfregão** (pincel 1,5× e 2×) | É o ataque com mais área de esfregar (65% na parede) e o único em que ela pode estar em dobro |
| Loja | **Fole** (bombadas ×0,75 e ×0,5; no nível 2 queima na tocha) | 2 / 2 / 3 escamas grandes, o maior fogo dos três |
| Árvore | **Café** (20 s de corrida turbinada no começo) | Dá para apagar todas as brasas antes dos primeiros 30 s |
| Árvore | **Relógio de Bolso** (para o relógio 10 s) | Proposta: para também o prazo das brasas |

**Com cada cenário** (as regras do lugar não mudam)
| Cenário | Como combina |
|---|---|
| **Forja** | Sala de 6 × 6 m: 2 brasas cobrem quase tudo. É a versão que ensina: quem não apaga, esfrega a sala inteira em dobro. A fornalha continua sendo o único fogo |
| **Moinho** | O calor **atravessa o canal**: a brasa de uma margem assa a fuligem da outra. A decisão é cruzar (tábua do meio ou fundo) para apagar, ou esfregar em dobro deste lado. Brasa nunca nasce na água. A escama pequena (0,28 m) continua cabendo na tremonha; a grande vai à estufa, no fundo |
| **Torre** | O calor **não atravessa a laje**: cada andar tem o seu. O poço continua só de restos (brasa não se joga). A escama grande sobe ao atanor: aqui o queimar fica em 1 / 1 / 2 (a densidade de queimar da Torre passaria de ×1 / 1 / 0,5 para ×0,5 nos três tamanhos), senão são 2 subidas no P. **Relógio de Flores:** brasa em canteiro que dorme fica **pausada** (não assa, não conta prazo), porque ali "o progresso nunca zera" e nada piora dormindo; o aviso de 3 s do relógio não muda |

**Linha de ficha** · ícones: **chama + esfregão**
- EN: `Soot bakes hard near live embers.` (33)
- PT: `Fuligem dura perto de brasa acesa.` (34)

---

### 2.2 Slime: Grudado
Motivo do segurado (já no jogo): "veio só tomar água".

**A regra.** O que o slime derrubou ficou preso no chão por uma poça de gosma. O objeto só sai depois de esfregar a poça debaixo dele. É o "derruba mais coisa" do dono, com o motivo de dar trabalho: derrubou e grudou.

| Parte | Especificação |
|---|---|
| **Ordem** | Vê o pote meio afundado numa poça, com fios verdes → tenta pegar: ele estica e volta → esfrega a poça (0,7–1,0 s) → "pop", o pote dá um pulinho e solta → pega e guarda (ou joga fora, se for caco) |
| **O outro lado** | Nascem grudados **3 / 4 / 5** dos objetos de guardar e os **2 cacos** de pote. Poça de grude: **0,6 × 0,6 m**, vale **8 coroas** (prova pequena, entra no pedido desde o começo). Solta quando a poça fecha (os mesmos 96%). Pedaço de gosma (resto) **não** gruda: ele é a gosma |
| **Gesto** | Esfregar e depois pegar. Dois verbos que já existem, em ordem obrigatória |
| **Aviso legível** | Objeto inclinado e afundado ~1/4 na poça, com 3–4 fios de gosma até o chão. O contorno dele aparece **tracejado e verde** e o ícone é o do **esfregão**, não o da mão. Ao tentar pegar: estica 0,25 m e volta em 0,3 s, com som de chiclete, e a poça pisca |
| **O que dá errado** | (a) Tentou pegar sem esfregar: perde 0,3 s e vê o motivo no lugar. (b) Esfregou só metade: continua preso; o progresso da poça fica. (c) Poça nova da goteira cai em cima de um objeto solto: **não** gruda (só gruda o que nasceu grudado; senão é punição em cadeia). (d) Objeto grudado em lugar sem acesso: o gerador usa os mesmos pontos de chão de hoje |
| **Número de feel inicial** | `grude_n` 3 / 4 / 5 · `grude_poca` 0,6 m · `grude_valor` 8 · `grude_estica` 0,25 m em 0,3 s |

**A goteira fica como está** (20 s por poça). Ela continua sendo o "primeiro martele" do slime, e a dica do Juninho já a ensina.

**Build que ele premia**
| Onde | O quê | Por quê |
|---|---|---|
| Loja | **Balde** (3 / 4 / 5 restos por viagem) | É o ataque com mais restos (4–5 no P, até 11 no G) e com os cacos; sem balde, cada um é uma ida ao ralo |
| Árvore | **Rato Faxineiro** | Come resto pequeno: o pedaço de gosma tem 0,25 m (limite 0,4 m) |
| Árvore | **Juninho Ajudante** | Leva ao ralo o que se larga perto da porta |
| Loja (menos) | Esfregão | Ajuda nas poças de grude, mas elas são pequenas: aqui ele rende pouco, de propósito, para não ser a ferramenta de dois ataques |

**Com cada cenário**
| Cenário | Como combina |
|---|---|
| **Forja** | Um ralo só (a fornalha): muitos restos e um ponto. É onde o Balde mais paga |
| **Moinho** | O canal engole resto em qualquer ponto da margem, então jogar fora fica barato e o trabalho é soltar e guardar. O pedaço de gosma (0,25 m) cabe na **tremonha**; o caco (0,48 m) **entala** (regra de hoje, 4 s): o slime é o ataque que ensina a tremonha. Não dá para "lavar" objeto grudado no canal. No salão sem teto baixo não nasce goteira (já é assim) |
| **Torre** | O poço aceita resto de qualquer andar: jogar fora não pede descer. O que custa é guardar o que soltou, na galeria. **Relógio de Flores:** objeto grudado num canteiro que dorme espera, e a poça meio esfregada guarda o progresso. O livro-selo **nunca** nasce grudado |

**Linha de ficha** · ícones: **gota de gosma + contorno de guardar**
- EN: `Knocked-over things are stuck in goo.` (37)
- PT: `Derrubou tudo e grudou no chao.` (31)

---

### 2.3 Roubo: Trocado
Motivo do segurado (já no jogo): "levaram tudo, juro".

**A regra.** Parte dos objetos não está no chão: está **guardada no lugar errado** (a panela na vaga do livro). Com um objeto na mão, clicar no lugar dele, se estiver ocupado, **troca**: o seu entra e o intruso vem para a mão. O intruso também tem um lugar, que pode ter outro intruso. A arrumação vira uma **corrente de trocas**.

A ficção é a piada de empresa (D059): o segurado "arrumou a cena" às pressas antes do corretor chegar, e arrumou errado.

| Parte | Especificação |
|---|---|
| **Ordem** | Pega um livro do chão → o contorno dele brilha na estante, mas tem uma panela sentada ali, com contorno vermelho → clica: o livro entra, a panela vem para a mão → o contorno da panela brilha; lá está um serrote → clica: troca → o serrote vai ao painel, vaga livre → fim da corrente |
| **O outro lado** | Guardar 6 / 8 / 10; destes, **3 / 4 / 5 nascem sentados em vaga de outra classe**, formando **uma corrente** (no G, duas). O último elo sempre tem a vaga livre. O resto nasce no chão, como hoje. Troca: **0,15 s** |
| **Gesto** | **Um clique no lugar ocupado, com o objeto certo na mão = troca.** Sem nada na mão, clicar no intruso o pega (a vaga fica livre). Nenhum verbo novo |
| **Aviso legível** | O intruso tem **contorno vermelho tracejado** e duas setas em círculo; a silhueta não bate com o contorno pintado da vaga. Segurando o dono da vaga, o ícone da mira vira as **setas de troca**. Trocas seguidas sem largar sobem o tom do tilintar (o combo de moedas que já existe) |
| **O que dá errado** | (a) Largou o intruso no chão: nada se perde, ele vira um objeto de chão comum; só se perdeu a viagem aproveitada. (b) Está com o artefato na mão: não troca (a mão está ocupada). (c) Ferramenta intrusa num **armário quebrado** (Forja): **tirar** pode sempre; **pôr** ferramenta só depois do conserto, com o aviso que já existe. (d) Fim do relógio com intruso sentado: conta como prova de guardar não feita, com o lugar no laudo ("panela, na estante de livros") |
| **Número de feel inicial** | `trocado_n` 3 / 4 / 5 · `troca_t` 0,15 s · corrente de no máximo 3 elos no P |

**As pegadas em dobro ficam como estão.** Elas continuam sendo o "leve o tesouro cedo" do roubo.

**Build que ele premia**
| Onde | O quê | Por quê |
|---|---|---|
| Loja | **Martelo** (2 pregos por acerto) | Gaveta e cofre são 2 danos de 4–5 pregos, mais os consertos do cenário |
| Loja | **Carrinho** (artefato sem lentidão) | O tesouro precisa sair cedo: enquanto está no barril, as pegadas contam em dobro |
| Árvore | **Primo Marceneiro** | O contrato já começa com 1 dano consertado |
| Árvore | **Lupa** | Destaca os intrusos, que são provas |

**Lacuna:** guardar **não tem ferramenta** na loja. O Roubo se apoia em Martelo e Carrinho, que servem ao verbo secundário e ao artefato. É pergunta ao dono (§7, P5).

**Com cada cenário**
| Cenário | Como combina |
|---|---|
| **Forja** | No P, estante e painel ficam na mesma sala: corrente curta, é onde se aprende. No M e no G a mobília vai para o depósito e a corrente cruza a porta |
| **Moinho** | Estante e painel ficam nas duas pontas do salão comprido: a corrente bem feita faz a ida e a volta carregado. O pé de cabra vai à estufa, no fundo: dá para encaixá-lo numa ida |
| **Torre** | A estante fica na galeria (2,4 m) e o painel no térreo: a troca faz **subir com um e descer com outro**, e cada subida passa a render duas arrumações. É o ataque que mais conversa com "subir é caro". Guardas do gerador: no P, a corrente pede no máximo **1 subida a mais**; a vaga do **livro-selo nunca** recebe intruso (ele abre o atalho) |

**Linha de ficha** · ícones: **contorno de guardar + setas de troca**
- EN: `Things sit in the wrong places.` (31)
- PT: `Coisas guardadas no lugar errado.` (33)

---

### 2.4 Segunda regra de cada ataque (não entra agora)
Uma regra por ataque primeiro. Estas ficam prontas para depois do veredito do dono sobre as três de cima.

| Ataque | Segunda regra | Gesto | Custo |
|---|---|---|---|
| Dragão | **Batata Quente:** a escama grande queima a mão. Depois de **4 s** segurando, ela cai (pega de novo após 1 s) | Levar em trechos ou arremessar para a frente | P |
| Slime | **Chão que Gruda:** pisar numa poça deixa o passo a **60%** enquanto estiver nela e por 1 s depois. O pulo (D045) passa por cima de uma poça; com o artefato na mão (pulo de 0,25 m) não passa | Contornar, pular ou limpar o corredor antes de levar o ovo | P/M |
| Roubo | **Esconderijo:** o tesouro deixa de estar sempre no barril. A trilha de pegadas leva a 1 de 3 esconderijos do cenário; apagar a pegada apaga a pista | Seguir a trilha antes de esfregá-la | M (+ dados de nível nos 3 cenários) |

---

## 3. Dois ataques novos (só propostos, **depois**)

Com os 3 de cima, dois verbos ficam sem ataque que os carregue em primeiro lugar: **consertar** e **queimar**. Os dois novos preenchem isso.

| | **Gigante** (estreia com o Porto) | **Armação** (estreia com a Mansão) · EN *Frame-Up* |
|---|---|---|
| Estado | **depois** | **depois** |
| Motivo do segurado | "tropeçou no telhado" (GDD §4) | "Isso aí plantaram. Eu só assino." |
| Carrega | **consertar** · jogar fora (peças grandes) | **queimar** (papelada) · guardar |
| Alivia | guardar · queimar | esfregar · consertar |
| Regra exclusiva | **No Caminho:** um dano grande (viga, prancha) cai num gargalo e **fecha um atalho**. Consertar reabre | **Papel Solto:** as folhas se empilham na mão (até 5). Acima de **5 m/s** (correndo), voa 1 folha a cada 0,5 s. Queimar a pilha: 4 bombadas + 1 por folha |
| Gesto | Consertar para passar, ou dar a volta | **Andar, não correr**, com papel na mão |
| Aviso legível | Viga atravessada, poeira caindo e rangido; do outro lado, o atalho à vista | As folhas tremem mais forte com a velocidade; "fwip" e a folha cai a 1–2 m |
| Número inicial | a volta custa ≥ 6 s; o conserto, 3,2–4 s. **Nunca** fecha o único caminho nem o ralo | 5 folhas = 9 bombadas (contra 8 por objeto hoje): o lote compensa |
| Loja e árvore | Martelo · Primo Marceneiro | Fole · Relógio de Bolso. O **Café atrapalha** (corrida turbinada com papel na mão) |
| Forja | fecha a porta oficina ↔ depósito (M e G) | fornalha perto: o ataque fácil do lugar |
| Moinho | cai sobre a **tábua do meio**: só sobra a travessia do fundo | salão comprido até a estufa: a tentação de correr. Folha que cai no canal volta molhada à margem em 4 s |
| Torre | cai na **escadinha do selo** ou no degrau (o `p_dano_degrau` já existe) | subir a espiral até o atanor andando com a pilha |
| Porto / Mansão | a prancha do convés | o vento do Porto; os corredores longos da Mansão |
| Linha EN | `A fallen beam blocks the shortcut.` (34) | `Loose papers fly off if you run.` (32) |
| Linha PT | `Viga caida fecha o atalho.` (26) | `Papel solto voa se voce correr.` (31) |
| Ícones | viga + martelo | folha + fole |
| Custo | **P/M**: o código do gigante está no `gerador.gd` (fora do sorteio) e a arte existe (viga, mesa achatada, telha, tábua, pegada de casco, cartola GGG) | **M**: pilha na mão, folha que voa, queima em lote, arte de papel |

Notas:
- O **Gigante** saiu do sorteio no CR-03 "até o próximo portão". Voltar com ele é o 4º ataque mais barato do projeto.
- A **Armação** ocupa o lugar do "assassinato cômico" do conceito r3. Ela usa o mesmo material (carta, bilhete, testamento) sem o morto, por causa da D057 ("engraçado sem ficar estranho, gore"), e conversa com a história (alguém está armando contra o Barão, D029).

---

## 4. Equilíbrio

### 4.1 O princípio
**Com o kit padrão, os três ataques pagam o mesmo por segundo. A build desempata.** Se um ataque paga mais para todo mundo, ele vira a escolha de sempre e a ficha deixa de ser decisão.

### 4.2 Duas alavancas, nesta ordem
1. **Carga (contagens).** Ajustar as contagens do §2.0 até o robô de kit padrão fechar cada par ataque × cenário × tamanho em **70–85% do relógio** (a meta que já vale).
2. **Preço (fator do ataque).** Só depois: `pedido = soma das provas × dificuldade do cenário × fator do ataque`, com um fator por ataque e cenário, entre **0,85 e 1,25**, guardado no JSON do cenário ao lado de `dificuldade`. Ajustar até a **coroa por segundo** (comissão do robô ÷ tempo do robô) dos 3 ataques, no mesmo cenário e tamanho, ficar em **±10%** da média.

O preço não conserta carga errada: um ataque que estoura o relógio e paga 1,25 continua ruim de jogar.

### 4.3 A afinidade com a build (o que faz a escolha)
| | Esfregão | Balde | Martelo | Fole | Carrinho |
|---|---|---|---|---|---|
| Dragão | **forte** | — | média | **forte** | — |
| Slime | fraca | **forte** | — | — | média |
| Roubo | — | — | **forte** | média | **forte** |

Cada ferramenta tem **um** ataque forte. O Slime tem só uma ferramenta forte e, por isso, dois nós da árvore (Rato, Juninho).

### 4.4 Travas contra a escolha única
- **Mesa:** os 3 chamados nunca saem com o mesmo ataque (no mínimo 2 ataques diferentes; de preferência 3).
- **Ordens do Barão e metas do Coach** (D051, D060) apontam ataques, não só cenários ("um dragão no Moinho, 0 provas").
- **Contrato duplo:** as regras dos dois ataques valem juntas. Elas não se cruzam, porque cada uma só toca as próprias provas.

### 4.5 O que medir no robô
| Medida | Meta |
|---|---|
| Tempo de cada uma das 27 células (3 ataques × 3 cenários × P/M/G), kit padrão, regra ligada | 70–85% do relógio |
| Coroa por segundo dos 3 ataques, mesmo cenário e tamanho | ±10% da média |
| Regra ligada contra desligada (mesma semente) | a regra custa **+5% a +12%** de tempo. Menos que isso, ninguém sente; mais, vira castigo |
| Ferramenta no nível 2, no ataque "forte" dela | o tempo cai **≥ 12%** |
| A mesma ferramenta nos outros dois ataques | o tempo cai **≤ 5%** |
| Dragão | brasas apagadas antes dos 30 s; segundos esfregando mancha assada (bom robô: perto de 0) |
| Slime | segundos de esfregar para soltar; tentativas de pegar objeto preso (robô: 0) |
| Roubo | viagens de mão vazia; tamanho médio da corrente feita sem largar |
| Erros do robô | 0 rotas falhadas por causa da regra (objeto grudado ou intruso sem acesso) |

### 4.6 O que medir no pacing-sim
- Modelar **9 áreas** (cenário × ataque) no lugar das 3 de hoje, com o ganho de cada uma vindo do robô.
- **Perfis mediano e rápido, sem especialização:** cada ataque com **25% a 45%** dos contratos escolhidos.
- **Perfis especializados** (só Esfregão, só Balde, só Martelo no nível 2): escolhem o ataque "deles" em **50% a 75%** das vezes. Abaixo de 50%, a build não manda na escolha; acima de 75%, os outros dois viraram enfeite.
- Nenhuma das 9 áreas abaixo de **5%**.
- A cota da semana continua fechando para o mediano.

**Alerta que já está nos dados:** no `evidencias/pacing-r25-depois.md`, a Torre fica com **66–67%** das runs e o Moinho com **14%** (meta falhada). O multiplicador por dificuldade (1,0 / 1,45 / 1,9) está pagando demais pela Torre. Se o fator do ataque entrar em cima disso sem o cenário ser recalibrado antes, o erro se multiplica. **O cenário vem primeiro.**

---

## 5. Custo para o programador e ordem de entrega

| # | Entrega | O que mexe | Custo |
|---|---|---|---|
| 1 | **Ficha:** linha da regra + 2 ícones por ataque; a mesa nunca com 3 ataques iguais | `escritorio.gd` (1 linha na folha), `txt.gd` (6 textos), `jogo.gd` (`contratos_da_mesa`), 6 ícones 16 px | **P** |
| 2 | **Dragão: Ainda Quente** | `mancha.gd` (multiplicador de esfregar com brasa acesa a 2,5 m no mesmo andar; borda quente no shader), `local.gd` (`_espalhar`: a brasa fica e solta até 2 manchas), som. O robô já procura a brasa primeiro | **P** |
| 3 | **Slime: Grudado** | `gerador.gd` (marca `preso` + a poça pequena sob o objeto: é a camada `sob` do r25 no sentido inverso), `resto.gd` (pegar bloqueado, estica e volta), 1 malha de fios de gosma. Robô: esfregar antes de pegar | **P** |
| 4 | **Roubo: Trocado** | `gerador.gd` (corrente de intrusos sentados em vaga de outra classe), `sala.gd`/`local.gd` (vaga ocupada, troca com um clique), marcador vermelho. Robô: seguir a corrente | **M** |
| 5 | **Carga nova** (contagens do §2.0) | `feel.gd` e `gerador.gd`: só números | **P** |
| 6 | **Robô nas 27 células** + fator do ataque no JSON do cenário | medição; `gerador.gd` lê o fator como lê `dificuldade` | **P** (código) + tempo de medição |
| 7 | pacing-sim com 9 áreas | `economia.json`; talvez efeito de upgrade por área em `tools/pacing-sim` | **P/M** |
| — | Segundas regras (§2.4) | depois do veredito do dono | P · P/M · M |
| — | Gigante e Armação (§3) | depois | P/M · M |

**Ordem:** 1 → 2 → 3 → 5 → 6 (com dragão e slime) → 4 → 6 de novo (roubo) → 7.
O item 1 sozinho já entrega metade do pedido do dono ("ser mais claro"), porque põe na ficha uma diferença que hoje existe e não se vê. O Roubo fica por último por ser o único M; até lá ele joga como hoje, já com a linha na ficha escrita para a regra que virá. Se o prazo apertar, o Roubo recebe primeiro só a carga nova (6 / 8 / 10) e a linha.

---

## 6. Teste de coerência (`coerencia-de-mecanicas`)

O `aprendizado.md` da skill está vazio (sem regras do dono ainda). Este teste foi feito por quem escreveu a proposta; a skill pede um revisor isolado para documento grande, e isso fica recomendado antes do CR-06.

**Resumo:** 14 cartas · 7 entram (3 com condição) · 1 funde · 4 adiam · 2 cortam. O maior risco: **o Esfregão servir a dois ataques** e virar a compra de sempre.

### 6.1 Vereditos
| Carta | Tipo | Conversa com (2+) | Teste decisivo | Veredito |
|---|---|---|---|---|
| **Ainda Quente** (dragão) | regra | brasa, esfregar, Esfregão, Café, ficha, canal e laje dos cenários | **Decisão:** cruzar para apagar ou esfregar em dobro; tem custo dos dois lados. **Ficção:** quente porque é fogo. **Ensino:** a borda laranja liga causa e efeito no primeiro encontro | **ENTRA** |
| Brasa acesa até apagar, 2 manchas no máximo | regra | Ainda Quente, pedido, relógio | **Remoção:** sem ela, o calor acaba sozinho aos 30 s e a regra some no meio do contrato. O teto de 2 evita a bola de neve | **ENTRA** (parte da de cima) |
| **Grudado** (slime) | regra | esfregar, guardar, jogar fora, goteira, tremonha | **Redundância:** a camada `sob` do r25 (mancha debaixo de resto) faz o mesmo no sentido contrário; as duas juntas confundem ("tiro o de cima ou limpo o de baixo?") | **ENTRA SE** a camada `sob` ficar desligada nos contratos de slime, e o livro-selo nunca nascer grudado |
| Camada `sob` do r25 em contrato de slime | regra | — | **Redundância** com Grudado | **FUNDE** com Grudado (no slime, a camada é sempre "a gosma prende o objeto") |
| **Trocado** (roubo) | regra | guardar, estante e painel, andares da Torre, Lupa, combo de moedas | **Custo:** é o único M. **Porta:** a vaga do livro-selo não pode receber intruso, senão fecha o atalho. **Ensino:** "panela na estante de livros" se lê de longe | **ENTRA SE** o robô fechar em 70–85% e a corrente não passar de 1 subida a mais no P da Torre |
| **Linha de ficha + ícones** | UI | ataque, regra, escolha do contrato, build | **Remoção:** sem ela, nenhuma regra acima vira decisão antes de assinar | **ENTRA** |
| **Mesa sem 3 ataques iguais** | regra de sorteio | quadro de chamados, ficha | **Decisão:** 1 mesa em 9 hoje não tem escolha de ataque | **ENTRA** |
| **Fator do ataque** (preço) | número | pedido, cota, quadro de chamados | **Economia:** sem medição, é chute. **Dominante:** é o que impede o ataque de sempre | **ENTRA SE** vier depois da carga e da recalibração do cenário (§4.6) |
| "Gosma mole" (esfregar 30% mais rápido no slime) | número escondido | — | **Ensino:** o jogador não vê nem entende; o alívio por contagem faz o mesmo trabalho | **CORTA** |
| Fuligem "dura" sem causa (só mais lenta, como no exemplo cru) | regra | — | **Decisão:** sem a brasa, é só "mais do mesmo" e não há o que o jogador faça | **CORTA** (vira Ainda Quente) |
| Batata Quente (dragão, 2ª) | regra | queimar, arremesso | **Custo × momento:** segunda regra antes de o dono julgar a primeira. Risco na Torre (largar na espiral) | **ADIA** |
| Chão que Gruda (slime, 2ª) | regra | movimento, pulo, artefato, gargalos dos cenários | É a melhor regra de espaço do documento, mas é a segunda do slime e pede o robô lendo custo de chão | **ADIA** (primeira da fila) |
| Esconderijo (roubo, 2ª) | regra | pegadas, artefato | **Custo:** M mais dados de nível em 3 cenários × 3 tamanhos | **ADIA** |
| Gigante e Armação | ataques | consertar e queimar sem ataque próprio | **Custo:** depois do Porto e da Mansão existirem | **ADIA** |

### 6.2 Mapa do ciclo
```
 build (loja + arvore) ──► escolha do chamado ◄── ficha: ataque + linha da regra
        ▲                        │
        │                        ▼
   coroas ◄── laudo ◄── contrato: a regra do ataque muda o gesto
                                 │
                                 └─► o cenario muda a regra (canal, laje, relogio de flores)
```
O ciclo fecha: a build escolhe o ataque, o ataque paga a build. O elo que pode se matar é o preço: se o fator igualar tudo **inclusive para quem tem build**, a escolha some. Por isso o empate é medido só com o kit padrão.

### 6.3 Problemas, do mais grave ao mais leve
1. **O Esfregão serve a dois ataques** (teste da decisão, opção dominante). Dragão e slime têm mancha de verdade. Saída: no slime, as manchas grandes caem (3–4 no P) e as poças de grude são pequenas; a meta "≤ 5% fora do ataque forte" do §4.5 mede se deu certo. Se não der, o slime perde mais mancha.
2. **Guardar não tem ferramenta** (teste do 2+ para o Roubo). O ataque de guardar não tem par direto na loja. Saída: pergunta P5.
3. **Guardar paga ~3,5 coroas por segundo** (as contas do §1.2). É 1/3 dos outros verbos. O Roubo só fica justo com o fator do ataque, ou com o valor de guardar subindo. Saída: medir primeiro; se o fator do roubo passar de 1,25, subir `guardar_min/max`.
4. **Travas empilhadas** (teste da porta). `consertos-vivos.md` manda no máximo 1 conserto que destrava por contrato. Grudado e Trocado são travas novas. Saída: **no máximo 1 trava por objeto** (um objeto nunca nasce grudado e intruso; uma ferramenta intrusa no armário quebrado pode ser tirada sempre).
5. **A regra muda o pedido no meio da fase** (economia). A brasa acesa pode somar até 2 manchas por brasa: no G são 8 manchas, ~160 coroas. Saída: o teto de 2 e o aviso de 5 s; o robô mede quanto disso um jogador médio deixa acontecer.
6. **Teste feito pelo autor.** Falta o revisor isolado.

### 6.4 Contradições entre documentos
| Onde | O que diz | O que vale |
|---|---|---|
| `GDD.md` §4 | sinistros slime, **gigante** e dragão; guardar e queimar não aparecem na tabela | o `gerador.gd` (slime, dragão, roubo; 5 verbos). O §4 pede o CR-06 |
| `conceito-r3-acoes.md` §6 | guardar: 3 no P, 6 no G | `feel.gd`: 5 / 6 / 8 |
| `escritorio-ecossistema.md` §4.1 | cada nível de ferramenta é uma troca (ganha e perde) | `feel.gd` r25 e D058: melhoria direta, sem troca |
| `ficcao-da-economia.md` | quem vende é o Seu Centavo, do Almoxarifado | D061: a venda da esquina; o nome saiu |
| `consertos-vivos.md` | no máximo 1 conserto que destrava | continua valendo; esta proposta soma "1 trava por objeto" |

### 6.5 O que é forte e não deve ser cortado
- **As três regras que já existem** (goteira, brasa, pegada em dobro). São a base; faltava aparecer.
- **O cenário mudando a regra do ataque** (o calor atravessa o canal e não atravessa a laje; a troca que rende na subida da Torre). É o que faz dragão no Moinho ser outro jogo que dragão na Torre.
- **Regra sem verbo novo.** As três usam esfregar, pegar e clicar.
- **Erro custa tempo ou valor**, nunca prova de outro tipo (conceito r3 §6). Nenhuma regra aqui quebra isso.

---

## 7. Perguntas ao dono (a recomendada primeiro)

| # | Pergunta | Opções |
|---|---|---|
| P1 | Regra do **dragão** | **Ainda Quente** (fuligem assada perto de brasa acesa) / Batata Quente (a escama queima a mão) / as duas |
| P2 | Regra do **slime** | **Grudado** (o que caiu fica preso na gosma) / Chão que Gruda (a poça prende o passo; pular por cima) / as duas |
| P3 | Regra do **roubo** | **Trocado** (corrente de trocas, custo M) / só a carga nova e a linha na ficha por enquanto (custo P) / Esconderijo (seguir a trilha) |
| P4 | A brasa passa a ficar acesa até ser apagada (hoje vira fuligem aos 30 s e some)? | **Sim, com no máximo 2 manchas por brasa** / Não, como hoje |
| P5 | Guardar não tem ferramenta na loja | **Fica assim agora; o Roubo se apoia em Martelo e Carrinho** / o Carrinho passa a levar 2 objetos de guardar / um item novo de guardar na loja |
| P6 | A mesa pode sair com 3 chamados do mesmo ataque? | **Não, no mínimo 2 ataques diferentes** / Sim, sorteio livre como hoje |
| P7 | Ataque que estreia no Porto | **O Gigante volta** (código e arte já existem) / um ataque novo, de mar |
| P8 | Ataque da Mansão | **Armação** (papelada plantada, queimar) / o assassinato cômico do conceito r3 |
| P9 | A ficha mostra, além da linha da regra | **só os ícones dos verbos, como hoje** / os ícones com a contagem de cada verbo |

---

## Anexo: chaves novas propostas para o `feel.gd`
| Chave | Valor inicial | Regra |
|---|---|---|
| `quente_raio` | 2,5 m | Ainda Quente |
| `quente_mult` | 0,5 | Ainda Quente |
| `quente_esfria_t` | 1,0 s | Ainda Quente |
| `brasa_max_manchas` | 2 | Ainda Quente |
| `grude_n` | 3 / 4 / 5 | Grudado |
| `grude_poca` | 0,6 m | Grudado |
| `grude_valor` | 8 | Grudado |
| `trocado_n` | 3 / 4 / 5 | Trocado |
| `troca_t` | 0,15 s | Trocado |
| `guardar_roubo` | 6 / 8 / 10 (era 8) | carga |
| `guardar_dragao` | 3 / 4 / 5 | carga |
| `fator_ataque` (no JSON do cenário) | 1,0, entre 0,85 e 1,25 | preço |

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-25 | Primeira versão (r1) | D055 |
