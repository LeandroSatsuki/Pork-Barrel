# Crítica isolada: `ataques-r1.md` (D055)

Crítico: `game-design-critic` + `coerencia-de-mecanicas`, subagente isolado, 25/11/2026.
Lido: `ataques-r1.md`, D055–D061, `FEEL.md`, `GDD.md`, `gerador.gd`, `feel.gd`, `local.gd` (`_crescer`), `laudo.gd` (comissão), `sala.gd` (`n_lugares`), `niveis/torre.md`, `economia.json`, `tools/pacing-sim/sim.mjs`, `evidencias/pacing-r25-antes.md` e `-depois.md`.
Não lido: `reserva/`, `frame-and-deny-proto`. `aprendizado.md` das duas skills: vazios.
**Nada foi executado.** Tudo aqui é leitura de código e conta. Onde digo "provado", é por número do próprio projeto; o resto é risco a medir.

## Resumo
A proposta acerta o diagnóstico (a diferença existe e não aparece na ficha) e erra no remédio: **nenhuma das 3 regras cria decisão na Forja**, que é onde o jogador aprende. Duas são "faça X antes" (uma delas o robô já faz hoje) e a terceira é uma esteira de cliques em marcador. A decisão só aparece quando o cenário atrapalha (canal, andar), e nesses cenários a densidade corta a regra quase a zero. A promessa "a build desempata" não se sustenta: não existe build (tudo se compra, sem limite de levar), o Esfregão serve aos 3 ataques e o Roubo não tem ferramenta nenhuma. O plano de equilíbrio pede metas que o pacing-sim não consegue produzir.

## 1. Veredito por carta

| Carta | Veredito | Motivo |
|---|---|---|
| **Linha na ficha + ícones + mesa sem 3 ataques iguais** | **ENTRA, primeiro e sozinha** | É a única parte que responde "ser mais claro" sem risco. Passa em todos os testes. Falta a **foto do cenário** na ficha, que a D055 pede e a proposta não cita |
| **Carga nova** (contagens) | **ENTRA SE** virar fração | As contagens da regra são absolutas e a densidade do cenário corta a base. Não fecha (ver F4) |
| **Ainda Quente** (dragão) | **ENTRA SE** | Hoje é a regra da brasa com um shader. Só entra se a brasa tiver motivo para ficar acesa (F1) |
| **Grudado** (slime) | **ENTRA SE** | A mais legível e a mais barata, mas é trava pura: ordem obrigatória, sem alternativa (F2) |
| **Trocado** (roubo) | **REFAZ** | Sem decisão, "o lugar dele" não está definido no código, e é o único M (F3). Até lá, o Roubo recebe só carga e linha, como o próprio autor prevê |
| **Brasa pausada em canteiro que dorme** | **CORTA** | Caso especial para 1 brasa. Brasa não nasce em canteiro e pronto |
| **Fator do ataque** (preço) | **ADIA** | Os dois instrumentos que o calibram estão quebrados (F6) |
| Segundas regras, Gigante, Armação | **ADIA** (concordo com o autor) | — |

## 2. Achados

### F1. Ainda Quente não muda nada para quem joga bem. `PROVEN DEFECT`
- **A sala inteira está assada.** Forja 6 × 6 m = 36 m². Duas brasas de raio 2,5 m cobrem 2 × π × 2,5² = **39 m²**. Não existe mancha fria: não há "onde esfregar primeiro", só "apague as 2 brasas".
- **Apagar é de graça e já é o melhor negócio do jogo.** Brasa: 0,4 s, 10 coroas, ~25 coroas/s (§1.2 do autor), o dobro de qualquer outra prova. O próprio §5 diz: "o robô já procura a brasa primeiro". Regra ligada contra desligada vai medir **~0%**, e a meta do autor é +5% a +12%.
- **Resultado:** depois de 0,8 s a fuligem é normal. O dono pediu "sujeira mais dura de limpar" para poder dizer "quero dragão porque minha build limpa bem". A regra entrega o contrário: o Esfregão não vale mais no dragão por causa dela. Vale pelas contagens, que são as de hoje.
- **Nos outros cenários a regra quase some.** `_dens("mancha", …)` corta as brasas: Moinho P = 1 brasa, Torre P = 1, Torre G = 1 (4 × 0,2). Com o calor preso ao andar, na Torre ela toca 1 ou 2 manchas.
- **Leitura:** borda laranja pulsando é boa, mas a Forja é uma forja. Laranja sobre luz de fornalha. `OBSERVED RISK`: julgar com a luz do jogo, não na bancada.
- **Farm:** não existe. A comissão usa `pedido_inicial` (`laudo.gd:128`), então mancha que nasce é só prejuízo. Certo como está. Mas brasa que não some = até 8 manchas sem pagamento no G; o teto de 2 é obrigatório.

Saídas (escolher uma):
- **A (aprofunda):** a brasa acesa **serve para algo**. É fogo: queima a escama grande ali mesmo, sem a viagem à fornalha ou ao atanor. Manter acesa = fuligem assada em volta e mancha nova aos 30 e 60 s; apagar = esfrega normal e carrega a escama. Liga os dois verbos que o dragão "carrega" e resolve as "2 subidas no P" da Torre.
- **B (reduz):** raio de 1,2–1,5 m e fuligem assada só em parte da sala, para existir mancha fria e quente. Continua "faça X antes", mas pelo menos se vê.
- **C (hipótese):** entra como está. Falha se o robô medir < 5% de diferença com a regra ligada.

### F2. Grudado é trava, não escolha. `PROVEN DEFECT` (teste da decisão) + números que não batem
- O autor escreve: "dois verbos que já existem, em ordem obrigatória". Não há segundo caminho, logo não há custo a pesar. É "faça X antes" por objeto.
- **Custa menos do que o piso do autor.** No P: 0,7–1,0 s por poça. Com 3 poças = ~2,5 s; com 5 = ~4,3 s. Em 100 s de relógio é 2,5% a 4,3%, abaixo dos +5% ("menos que isso, ninguém sente").
- **3 ou 5 poças?** A tabela de carga diz "poças de grude 3 / 4 / 5"; o texto diz "3 / 4 / 5 dos objetos de guardar **e** os 2 cacos". Contradição.
- **Sinal:** objeto afundado, fios verdes, ícone de esfregão no lugar da mão. É o melhor sinal das três; lê em 2 s. O "estica e volta" ensina no erro. Isto é forte.
- **Canteiro dormindo:** sem deadlock (o progresso fica; 3 de 4 acordados). Frustração real: soltar o objeto, o canteiro dormir antes de pegar, e ainda ter de descer até a galeria para guardar. Na Torre G o robô **não fecha nenhum caso hoje**; qualquer regra por cima piora.

Saídas:
- **A (aprofunda):** segundo caminho com custo: **arrancar** (segurar ~1,5 s) solta o objeto e rasga a poça em 2 pedaços de gosma (jogar fora). Quem tem Balde arranca; quem tem Esfregão esfrega. É a única versão em que a build decide o gesto, e tira o Esfregão do slime. Pede Change Request: cruza com "erro nunca vira prova de outro tipo" (aqui é escolha, não erro, mas o dono decide).
- **B (reduz):** assumir que é carga com cara, não regra. Entra como personalidade visual e sai da conta de "decisão".
- **C (hipótese):** como está. Falha se o dono não souber dizer, depois de 1 contrato, o que o slime tem de diferente.

### F3. Trocado: a corrente não se forma e não há o que decidir. `PROVEN DEFECT`
- **"O lugar dele" não existe para 3 das 4 classes.** `Sala.n_lugares`: 10 vagas de livro, 3 de panela, 6 de pote, 6 de ferramenta. Só a ferramenta tem vaga própria por modelo (`forma_lugar`). Roubo G = 10 objetos em rodízio = 4 livros para 10 vagas. Com o livro na mão brilham 10 contornos e 1 tem uma panela: o jogador põe numa vaga livre e a troca nunca acontece. A corrente só é forçada no painel de ferramentas.
- **Com a mão vazia, clicar no intruso o pega.** Então o intruso é só "objeto que nasce na prateleira". A corrente é um atalho de viagem, não uma regra.
- **É alívio, não dificuldade.** Hoje: 8 objetos no chão, cada um pede ir buscar. Com a corrente, o próximo objeto vem para a mão no destino. O Roubo fica **mais rápido**; a meta "+5% a +12%" falha pelo outro lado. Pode ser bom (guardar paga ~3,5 coroas/s), mas não é o que o documento diz que mede.
- **Sem decisão:** entregar → o jogo põe o próximo na mão → o contorno brilha → andar → clicar. É seguir marcador. `OBSERVED RISK`: o playtest de 20/11 foi reprovado, entre outros motivos, por ser "marcador-clique". Esta é a regra que mais se parece com aquilo.
- **Leitura:** "panela na estante de livros" só se lê se a estante não tiver enfeite. Na prática quem avisa é o contorno vermelho, isto é, interface, não mundo.
- **Custo:** M no código, mais rota nova do robô, mais o marcador, mais as guardas do livro-selo e do armário quebrado.

Para voltar da prancheta precisa de: (1) vaga com dono definido, ou vagas contadas para a troca ser forçada; (2) um ponto em que o jogador **escolhe** (duas correntes que se cruzam entre andares e o relógio só dá para uma; ou largar o intruso para pegar o tesouro que dobra as pegadas); (3) leitura pelo mundo, não só pelo contorno.

### F4. As contagens da regra não sobrevivem à densidade do cenário. `PROVEN DEFECT` (conta)
`_dens` multiplica e arredonda. Torre G corta guardar para ×0,2:
- Roubo: 10 × 0,2 = **2 objetos**, com `trocado_n` = **5**.
- Slime: 8 × 0,2 = **2 objetos**, com `grude_n` = **5**.
Torre M do roubo: 8 × 0,55 = 4 objetos, 4 trocados (nenhum no chão). A proposta também não diz se as cartas, lentes e demais provas que o cenário soma podem nascer grudadas ou trocadas. As regras têm de ser fração do que sobrou depois do corte, com mínimo 1.

### F5. Não há build para a escolha conversar. `PROVEN DEFECT` (dominância)
- **Tudo se compra e tudo se leva.** A D058 fez a melhoria ser direta, sem troca, e o fim do pacing-sim é "todos os upgrades no máximo". A "build" é só a ordem de compra das primeiras ~10 runs. Depois disso, com tudo no nível 2, ganha o ataque com mais ferramentas fortes: o **Dragão** (Esfregão e Fole). O empate "com kit padrão" vale só para a run 1.
- **O Esfregão serve aos 3 ataques.** Alvos de esfregar no P da Forja com a carga nova: dragão 4–6 manchas + 2 brasas; slime 3–4 manchas + 3 a 5 poças de grude (a própria regra pôs esfregar na frente de pegar); roubo 5–6 pegadas. São ~6 em todos. A poça de 0,6 m pede 2 passadas com o pincel de 0,36 m e 1 com o de 0,54 m: no slime o Esfregão corta o grude pela metade. A meta "≤ 5% fora do ataque forte" falha por construção. E ele custa 300, empatado como a melhoria mais barata.
- **Martelo não é do Roubo.** O kit dá 2 danos ao roubo e 1 aos outros, mas a Forja soma **3 danos a todo contrato**: 5 contra 4. Diferença de um dano.
- **Carrinho não é do Roubo.** O artefato existe em todo contrato (22% do pedido). A pegada em dobro premia levar cedo, não ter Carrinho.
- **Balde só é forte na Forja.** No Moinho o canal engole resto em qualquer ponto da margem; na Torre o poço aceita de qualquer andar. A única ferramenta forte do Slime vale em 1 de 3 cenários.
- **Roubo fica sem par.** O verbo dele (guardar) não tem ferramenta e é o pior pago. A resposta recomendada da P5 ("fica assim") deixa 1 dos 3 ataques fora da frase que o dono quer ouvir.

### F6. O plano de equilíbrio não é verificável com os instrumentos de hoje. `PROVEN DEFECT`
- **O alerta dos 66% está lido errado.** O `sim.mjs` escolhe a área de **maior ganho** e explora com 33% (`explora: 0.33`). A líder sempre fica com ~67% e as outras duas com ~16,5% cada, **seja qual for a margem**. Os ganhos em `economia.json` são 1,000 / 1,044 / 1,045: a Torre lidera por 0,1%. Antes do r25 era a Forja com os mesmos 67%. Não é "o multiplicador paga demais pela Torre"; é o modelo de escolha. O "FALHOU 14%" do Moinho é ruído em volta de 16,5% contra um piso de 15%.
- **As metas do §4.6 são inalcançáveis nesse modelo.** Com 9 áreas: líder 67%, as outras 0,33 ÷ 8 = **4,1%** cada. "Nenhuma abaixo de 5%" falha sempre; "cada ataque entre 25% e 45%" dá ~75 / 12 / 12 sempre.
- **O sim não tem mesa.** O jogador não escolhe entre 9 áreas: escolhe entre 3 chamados sorteados. É isso que a D055 quer medir.
- **A base da Torre não fecha.** `niveis/torre.md`: roubo P 93%, roubo M 90%, slime P e dragão M acima de 85%; no G o robô não toca o sino em nenhum dos 6 casos, e ele "varia de uma rodada para outra". Medir "+5% a +12%" de uma regra em cima de uma base que oscila mais do que isso não mede nada.
- **O que fazer primeiro:** consertar a régua, não o preço. (1) No pacing-sim: sortear a mesa de 3 e escolher em proporção ao ganho (poucas linhas em `tools/pacing-sim`). (2) No robô: fechar a base da Forja e do Moinho em 70–85%, com 3 rodadas por célula, antes de ligar qualquer regra. A Torre G fica fora da calibração até a rota do terraço fechar. Só então fator de ataque.

### F7. Contradição menor
"Contrato duplo: as regras não se cruzam" é verdade só com a guarda "1 trava por objeto", que está no §6.3 e não no §4.4. Juntar.

## 3. O que é forte e fica
1. A leitura do §1: a diferença existe e é invisível. A linha na ficha vale mais do que as três regras juntas.
2. Regra sem verbo novo.
3. O sinal do Grudado (objeto afundado, ícone trocado, estica e volta).
4. O cenário mudando a regra (canal, laje). É daí que sai a decisão; falta a regra existir na Forja também.
5. O corte da "gosma mole" e da "fuligem dura sem causa" escondida. Mas atenção à pergunta 2 do dono, abaixo.

## 4. As 5 mudanças obrigatórias, em ordem
1. **Consertar a régua antes de qualquer número novo:** modelo de escolha do pacing-sim (mesa de 3, escolha proporcional) e base do robô em 70–85% na Forja e no Moinho, 3 rodadas por célula. Fator de ataque só depois.
2. **Entregar primeiro só a ficha:** linha + ícones + mesa sem 3 iguais + foto do cenário (D055) + carga nova. Carga e regras em **fração** do que sobra depois da densidade, nunca em número absoluto.
3. **Ainda Quente:** dar à brasa um motivo para ficar acesa (saída A) ou reduzir o raio para existir mancha fria (saída B). Brasa não nasce em canteiro. Como está, não entra.
4. **Refazer a matriz ferramenta × ataque com contagem, não com adjetivo,** e dar um par ao Roubo. Enquanto o Esfregão tiver ~6 alvos nos 3 ataques e guardar não tiver ferramenta, "a build escolhe o ataque" é falso. Decidir a pergunta 1 do dono antes.
5. **Trocado volta para a prancheta;** o Roubo entra com carga e linha. Grudado escolhe entre a saída A (arrancar) e a B (assumir que é carga) e corrige 3 contra 5 poças.

## 5. O que testar no primeiro build
Só Forja, P e M, kit padrão, ficha nova + **uma** regra (a que sair do item 3 ou o Grudado).
| Teste | Como | Passa se |
|---|---|---|
| A regra pesa | robô, mesma semente, regra ligada e desligada, 3 rodadas | diferença de tempo ≥ 5% **e** maior que a variação entre rodadas |
| A regra se lê | o dono joga 1 contrato sem ler a linha da ficha | ele diz com as palavras dele o que o ataque tem de diferente |
| A ficha decide | 5 mesas seguidas; perguntar "por que este chamado?" | a resposta cita o ataque ou uma ferramenta, não o valor nem o tamanho |
| O Esfregão domina | robô com Esfregão nível 2 nos 3 ataques | ganho de tempo no dragão ≥ 2× o do slime e o do roubo. Se não, a matriz do §4.3 é ficção |
| Cor | captura do dragão na Forja com a luz do jogo | borda assada distinguível da luz da fornalha a 4 m |
| Nada trava | 0 rotas falhadas pela regra; 0 objeto preso sem acesso | 0 |
Cartão da rodada conforme `processes/rodada-com-o-dono.md`. Estado até lá: **ainda não jogado por uma pessoa**.

## 6. Custo real para o prazo (23 dias até 18/12)
A tabela do autor conta só código. Faltam: 3 sons novos e 6 ícones (julgamento do dono; arte não entra em produção contínua), shader da borda, malha dos fios, marcador, EN/PT, robô por regra e a medição. As 27 células × ligada/desligada × 3 rodadas = 162 partidas de 100 a 180 s; em tempo real são ~6 h só de relógio, por passada de calibração.
| Pacote | Estimativa minha |
|---|---|
| Régua (sim + base do robô, sem Torre G) | 1–1,5 dia |
| Ficha, mesa, foto, carga | 1 dia |
| Uma regra com robô, som, sinal e medição | 1–1,5 dia cada (Trocado: 2–3) |
| Calibração das 3 com fator | 2 dias ou mais |
Tudo junto: 7 a 9 dias, um terço do que resta, disputando com Quadro de Chamados, Ordens, Achados, loja, Coach e menus (D051–D061) e com a Torre G que não fecha. **Recomendação de corte:** régua + ficha + uma regra até a próxima rodada do dono. A segunda regra só depois do veredito dele. Trocado só se sobrar prazo.

## 7. Três perguntas que só o dono responde
1. **Você leva todas as ferramentas para o local, ou escolhe o que levar?** (Você citou o Phasmophobia na D052.) Sem limite, depois que tudo está comprado não existe build, e escolher o ataque "pela build" vale só nas primeiras runs.
2. **O ataque tem de ser mais difícil ou só diferente?** Seu exemplo foi "a sujeira é mais dura para limpar". Na proposta, quem apaga a brasa em 1 s apaga também a dificuldade. Você quer uma dureza que fica o contrato inteiro (e a build compensa), ou uma que o jogador esperto desliga?
3. **O Roubo ganha uma ferramenta de guardar na loja?** Hoje ele é o único ataque sem par e com o verbo pior pago. Ou ele é de propósito o ataque "sem ferramenta", que paga pela habilidade?

---

## r2 — conferência de `ataques-r2.md` (25/11/2026)
Lido também: `jogo.gd` (maleta de 2 vagas), `pacing-r26.md`, D062–D064. **Nada executado; os números do r2 são conta, não medida.** Este veredito libera o que o programador constrói; **não é aceite**. Só o dono marca `aceito`, e nada escala antes da rodada dele (D063 manda seguir o recomendado; a prioridade dele é cenário).

**As 5 mudanças obrigatórias**
| # | Mudança | Estado |
|---|---|---|
| 1 | Régua antes de número | **Parcial.** Escolha proporcional no sim: feita (r26). Mesa de 3 no sim: pendente. Base do robô com 3 rodadas: planejada (item 0), não feita |
| 2 | Ficha primeiro; carga em fração | **Parcial.** Fração: cumprida (§1). **A ficha sumiu da ordem de entrega do §6** (linha, 2 ícones, mesa sem 3 iguais, foto) |
| 3 | Ainda Quente com motivo para ficar acesa | Cumprida na forma; a conta ainda não fecha (abaixo) |
| 4 | Matriz por contagem; par do Roubo | **Parcial.** Tabela do §5.2 é estimativa. Malote proposto. A maleta (2 vagas) responde em parte à minha pergunta 1 |
| 5 | Trocado refeito; Grudado decide; 3 contra 5 | Cumprida |

**Vereditos**
| Carta | Veredito | Motivo |
|---|---|---|
| **Grudado com arrancar** | **ENTRA** (com as condições abaixo) | Duas respostas com custo visível, pedido não muda (8 = 4 + 4), par já existe na loja e na árvore |
| **Ainda Quente com custo** | **ENTRA SE**, depois da rodada do dono | A brasa é prova de 10 coroas: quem "convive" paga a fuligem em dobro **e** os 1,5 s de afogar no fim. Afogar primeiro continua dominante. Com 1 escama para 3 brasas (Forja P), só 1 brasa tem escolha; as outras 2 são taxa de 1,5 s. "Com Esfregão nível 2, conviver vence" é falso nessa conta. Condição: a brasa que queimou uma escama **se consome e paga** (usar vira alternativa completa a afogar), e escamas grandes ≥ metade das brasas. Pesa a quem joga bem (~4,5 s no P): isso está certo |
| **Gaveta Fechada** | **ENTRA SE**, última da fila | Ficção e gesto fortes ("o que está pregado não entra no laudo", D059). Mas enfiar (1,5 s + 0,8 s de prego = 2,3 s) ganha de guardar (~4 s) em toda célula, e a gaveta tem de ser pregada de qualquer jeito: é alívio dominante até a lotação, não escolha. Condição: o robô mostrar `tudo no lugar` vencendo em ≥ 25% das células; senão sobe para 2 pregos por objeto. Tudo-ou-nada no fim do relógio (até ~70 coroas): medir quantas vezes acontece |
| **Malote** | **ENTRA SE** o dono confirmar H2 | É a 6ª ferramenta (D058: loja sem ficar repleta) e nome é dele (D061). Faz a maleta virar escolha (3 para 2 vagas): isso é bom. Não construir antes da resposta; com o Malote, enfiar e guardar ficam empatados (~1,75 s contra 2,3 s), medir |

**O Grudado vai sozinho ao próximo build? Sim, com estas condições exatas**
1. **Vai junto a ficha do slime:** linha `Stuck in goo. Scrub or rip.`, os 2 ícones, e a mesa sem 3 ataques iguais. Sem isso a regra não vira escolha antes de assinar.
2. **Números:** `grude_poca` 0,35 m · `grude_forca_mult` 0,35 (poça em 2,0–2,4 s) · `arrancar_t` 0,6 s · 2 pedaços de 4 coroas a 0,4–0,8 m, **só em ponto de chão livre** (`_livre_chao`) e nunca dentro de canteiro dormindo · soltar antes de 0,6 s volta em 0,2 s · guardar ×0,6 todos grudados (Forja P = 3), jogar fora ×2,0, manchas ×0,6 · camada `sob` desligada no slime · livro-selo e provas do cenário nunca grudam.
3. **Dois alvos que não se confundem.** Mirar no objeto = arrancar (segurar parado); mirar na poça = esfregar (segurar e mexer). A poça precisa de uma borda visível de ≥ 0,08 m em volta do objeto. Se o alvo for um só: mexeu o mouse nos primeiros 0,2 s = esfregar e cancela o arrancar.
4. **Sinal:** objeto inclinado, afundado 1/4, 3–4 fios; dois ícones lado a lado; clique curto estica 0,25 m e volta em 0,3 s; segurando, os fios afinam desde o 1º quadro.
5. **Conta que o robô tem de confirmar (Forja P, 3 grudados).** Sem balde: esfregar tudo ≈ 6,6 s; arrancar tudo ≈ 1,8 s + 6 pedaços × ~2 s = ~13,8 s. Com Balde: arrancar ≈ 2,0–2,3 s por objeto contra 2,2 s de esfregar, **quase empate**. O risco é esfregar ganhar sempre.
6. **Teste de passagem** (Forja P e M, 3 políticas, mesma semente, 3 rodadas): pior contra melhor ≥ 5% do relógio e maior que a variação · com Balde nível 2 **ou** Rato, arrancar vence por ≥ 2 s por contrato; se não vencer, `grude_forca_mult` cai até a poça dar 2,6–3,0 s (pede CR no FEEL: passa do teto de 2,5 s) · ação errada (arrancou querendo esfregar, ou o contrário) < 5% na sonda com entrada real · pedaços entalados < 5% · 0 rota falhada · tempo do slime dentro de ±10% do slime de hoje (H1).
7. **Com o dono:** os 3 testes do §7 do r2, cartão da rodada, "ainda não jogado por uma pessoa". Esfregar 2,2 s num ponto de 0,35 m pode ser chato: é julgamento dele.
8. **Papel:** CR-06 no GDD e no FEEL antes do código, com a exceção a "erro nunca vira prova de outro tipo" escrita (arrancar é escolha, não erro).

**Ordem liberada:** régua (item 0) → carga em fração → ficha do slime → Grudado → rodada do dono. Ainda Quente, Malote e Gaveta ficam na prancheta até lá; não disputam dias com Porto e Mansão (D063).

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-25 | Primeira versão | Revisão isolada pedida no §6 de `ataques-r1.md`, antes do CR-06 |
| 2026-11-25 | Seção r2: conferência do `ataques-r2.md` | Pedido da coordenação |
