# Crítica do conceito, rodada 1: Frame & Deny (jam)

Crítico isolado (não construiu nada). Skills aplicadas: `game-design-critic`, `coerencia-de-mecanicas`, `critica-de-jogabilidade`. Objeto: `pitch.json` e `mecanicas/m01..m07`. Os `aprendizado.md` das três skills estão vazios, então não há regras do dono para checar.

## Resumo

São 7 mecânicas. 2 entram como estão, 3 entram com condição, 1 se funde e 1 fica quase toda para depois. Nenhuma é órfã. O maior defeito: **o conceito trata como bônus a mecânica que dá nome ao jogo.** "Frame" é o reenquadrar (m03), e ele aparece como um extra opcional. Sem ele, o jogo é um PowerWash com cronômetro: bom no minuto 1 e igual no minuto 10. O segundo defeito é que **não há perigo no local.** O Fiscal é só um relógio, e o roguelite só pune no fim da semana.

### Contradições entre as fichas (são fatos, não opinião)
- **A cota é de quê?** A m05 diz "cota de negativas", a m04 fala em carimbo NEGADO ou PAGO PARCIAL e a comissão é medida em coroas. Recomendo uma moeda só: a cota é em coroas retidas.
- **Quando o dinheiro chega?** A m02 manda a moeda voar para a bolsa na hora, e a m04 calcula a comissão no laudo. Os dois podem conviver: as moedas da hora são provisórias e o laudo as confirma ou desconta. Isso precisa estar escrito, senão o laudo parece tirar dinheiro do jogador.
- **"Multiplicador grande" do álibi:** multiplica o quê? A prova-chave, o contrato inteiro? Sem número não dá para balancear.
- **Dois goblins:** o "Estagiário goblin" (cláusula, m05) e o "goblin faxineiro" (árvore, m07) são a mesma carta.
- **Relíquias numéricas:** "Ampulheta rachada +20 s" e "Luva do Ladrão carrega mais rápido" ferem o pilar 3 ("Upgrade que se vê").

---

## 1. Veredito por mecânica

| # | Mecânica | Veredito | Teste decisivo |
|---|---|---|---|
| m01 | Contrato | **ENTRA SE** | Redundância e decisão |
| m02 | Provas (esfregar, carregar, martelar) | **ENTRA** | É o momento a momento |
| m03 | Reenquadrar | **ENTRA, promovido a núcleo** | Pilar 4 e o nome do jogo |
| m04 | Ampulheta, sino e laudo | **ENTRA SE** | Ensino (o laudo ensina) |
| m05 | Semana roguelite | **ENTRA** | Sem ela não há roguelite |
| m06 | Artefatos | **FUNDE** (relíquias vão para as cláusulas), o artefato **ENTRA SE** | Redundância e economia |
| m07 | Árvore da Guilda | **ENTRA pequena / ADIA o grosso** | Custo |

**m01 Contrato: ENTRA SE o sorteio mudar o que o jogador faz, não só o texto.** O que ele faz hoje: liga o sinistro às provas (m02) e abre o cronômetro (m04). A condição especial ("o segurado está em casa") é texto sem regra. Condição para entrar: cada condição precisa mudar um verbo ou uma regra. Exemplos: "chão encerado" (o arremesso escorrega), "segurado em casa" (uma janela fica bloqueada), "auditoria" (o sino não dá bônus). Também liga com a m05: na sexta, o sinistro duplo é o sorteio de dois sinistros.

**m02 Provas: ENTRA.** Ela alimenta a bolsa (m04, m05), dá a mão física ao álibi (m03) e ao artefato (m06) e é o que a árvore melhora (m07). Duas ressalvas:
- **(a) O Shift que destaca tudo de graça mata a busca.** A busca é justamente o "mais a achar" que a jam premia. Faça o destaque valer só nos últimos 30 s, ou só com carga, ou vire um nó da árvore ("Lupa").
- **(b) Ainda falta um custo.** Proposta: **o estrago que o próprio jogador causa entra no pedido.** Uma janela quebrada por um arremesso torto vira prova nova (+valor no laudo). Isso transforma a física estilo R.E.P.O. em risco, sem acrescentar nenhum sistema.

**m03 Reenquadrar: ENTRA como núcleo.** É a mecânica mais original do pacote. É onde mora a piada sistêmica (pilar 4) e é o título do jogo. Ela liga com a m02 (usa a mão), com a m04 (o laudo conta a nova causa), com a m01 (cada sinistro tem seus álibis) e com a m07 (álibis novos pela árvore). Para ter profundidade, ela precisa de uma regra de consistência: **um álibi só cola se não sobrar prova que o contradiga.** Exemplo: plantou a vela, mas ficou uma escama à vista? O Fiscal escreve "vela não solta escamas" e a cláusula cai. Isso cria ordem de ação (limpar os contraditores, depois plantar) e decisões entre vários álibis, e é o tipo de coisa que se descobre jogando de novo. Sem essa regra, o álibi vira "leve o objeto brilhante até o lugar brilhante".

**m04 Ampulheta e laudo: ENTRA SE o laudo listar cada prova esquecida com o lugar e o valor** ("1 escama atrás do barril: +30"). O laudo é o professor do jogo: é ele que mostra o que procurar no próximo contrato. O sino com bônus de rapidez é uma decisão boa (sair cedo ou arriscar mais). Mantenha. O Fiscal só como retrato está bem para o protótipo.

**m05 Semana: ENTRA.** É a única fonte de decisão entre contratos e de perda. Duas correções:
- As cláusulas de hoje têm um enfeite numérico ("manchas valem dobrado" é só um número; "Seguro do seguro" pelo menos muda uma regra).
- "A primeira semana é quase garantida" tira a tensão da run de quem só joga uma vez, e na jam é a maioria. Prefira uma cota alcançável com folga de ~20% para um jogador mediano, medida no greybox, e não uma garantia.

**m06 Artefatos: FUNDE e ENTRA SE.** As relíquias com efeito fazem o mesmo trabalho das cláusulas (um bônus da run), então **funda as relíquias nas cláusulas.** O artefato em si entra se for **ganância pura em coroas, com um teto de ~20–25% do valor do contrato.** Se valer mais, ele vira o jogo (a própria ficha reconhece). O "ocupa as duas mãos" é o melhor trade-off de risco do pacote. Mantenha.

**m07 Árvore: ENTRA pequena / ADIA o grosso.** O teste do custo reprova uma "árvore grande" em que cada nó muda algo visível. São 26 dias, com uma pessoa, e cada nó qualitativo custa código, arte e teste. O ramo "Locais" (moinho, igreja, torre) é o mais caro do jogo inteiro e fica para depois. Ligação que aprofunda sem custo de arte: **a árvore desbloqueia cláusulas, álibis e sinistros que entram no sorteio da run** (o modelo de desbloqueio do Balatro e do Slay the Spire). Assim a árvore alimenta a m01, a m03 e a m05, em vez de ser só uma loja de poderes.

**Mapa do ciclo:** contrato (m01) → provas e álibi (m02, m03) → laudo (m04) → coroas → cota da semana e cláusula (m05) → árvore (m07) → sorteio do próximo contrato (m01). O ciclo fecha. A ponta solta era o artefato (m06), resolvida com a fusão.

---

## 2. Os 3 maiores riscos para "divertido no primeiro minuto"

**R1: O verbo não é gostoso.** Esfregar e carregar com mouse e teclado no navegador é o jogo inteiro nos primeiros 60 s. Se falhar, nada salva.
*Prova no greybox:*
- Primeira moeda em até 10 s depois de quebrar o selo.
- Cada prova termina entre 0,6 e 2,5 s de ação.
- Resposta visual no 1º quadro (medida com a sonda, `lab_probe`).
- Arremessos que entalam: menos de 5%.
- Teste: de 5 pessoas, 4 continuam limpando depois do fim do cronômetro, ou pedem outro contrato sem ser perguntadas.

**R2: Sem decisão, só tarefa.** Com tempo de sobra, o jogador limpa tudo e não decide nada. Com tempo de menos, ele se frustra.
*Prova no greybox:* no contrato 1, o jogador mediano deixa **10–25% do valor** no laudo. Acima de 40% é frustração; 0% é tédio. Pelo menos 2 de 5 usam o sino cedo ou levam o artefato, ou seja, existe dilema. Registre o tempo e o valor por prova.

**R3: O álibi não é descoberto ou não é entendido.** Se ninguém acha o reenquadrar, o jogo perde o diferencial justamente na nota de criatividade.
*Prova no greybox:* 3 de 5 plantam um álibi no contrato 1 ou 2 sem instrução por texto. Depois do laudo, 4 de 5 sabem dizer por que a cláusula colou ou caiu. Ao fim do 1º contrato, 4 de 5 conseguem dizer quanto ganharam e por quê.

---

## 3. O que falta para ser roguelite de verdade

- **Decisões por run:** hoje há só "1 de 3 cláusulas". Falta escolher **o contrato do dia**: 2 pergaminhos na mesa, um seguro e barato, outro caro com condição ruim. Esse mapa de risco custa quase nada, porque reaproveita o mesmo local.
- **Variedade:** um local só, com provas em posição fixa, se decora em 2 runs. É preciso **sortear a posição das provas e dos álibis** (8–12 pontos de spawn por tipo) e combinar sinistros.
- **Risco e perda dentro da partida:** hoje a única perda é no fim da semana. O **estrago próprio que vira prova** (m02) e o **artefato que racha** (m06) dão perda imediata e engraçada.

**O menor conjunto que garante isso no protótipo:**
1. Semana de 3 contratos (segunda, quarta, sexta), com cota em coroas que sobe. Demitido = leva 50%.
2. A cada dia, escolher 1 de 2 contratos.
3. Depois de cada contrato, escolher 1 de 3 cláusulas, num pool de 6. Todas mudam regra ou verbo.
4. Posições sorteadas para provas, álibis e artefato.
5. Estrago próprio entra no laudo.

---

## 4. Perguntas para o dono

1. **Qual é o centro do jogo?**
   (a) Reenquadrar é o centro, e limpar é o meio de abrir caminho para o álibi **[recomendo: é o nome do jogo e a nota de criatividade]**; (b) limpar é o centro, e o álibi é um bônus; (c) os dois com o mesmo peso.
2. **Como se escolhe a ferramenta?**
   (a) Automática pela mira: um botão faz o verbo certo **[recomendo: "ações claras" no 1º minuto]**; (b) troca manual 1/2/3; (c) automática, e a escolha manual vira nó da árvore.
3. **Existe ameaça no local?**
   (a) No protótipo, só a ampulheta, e o segurado como testemunha que anda pela casa entra como condição de contrato depois do portão do greybox **[recomendo]**; (b) o segurado testemunha desde já; (c) nunca, o jogo é só de tempo.
4. **Artefatos:**
   (a) Ganância pura em coroas, com teto de ~25%, e efeitos só pelas cláusulas **[recomendo]**; (b) relíquias com efeito, como na ficha; (c) ficam para depois da jam.
5. **Tamanho da árvore na entrega da jam:**
   (a) ~12 nós em 3 ramos (Ferramentas, Lábia, Contatos), todos visíveis, e Locais depois **[recomendo]**; (b) 25+ nós, com nós de % como passagem; (c) 6 nós.

---

## 5. Escopo mínimo do protótipo jogável (greybox)

1. Um local (forja), em formas simples, com 8–12 pontos de spawn por tipo de prova.
2. Três sinistros (gigante, dragão, slime), cada um com 3–5 provas e 1 álibi com regra de consistência.
3. Os três verbos (esfregar, carregar/arremessar, martelar), com estrago próprio virando prova.
4. Contrato num pergaminho 2D, com escolha de 1 de 2.
5. Ampulheta de 3:00, sino e laudo itemizado com carimbo (som e peso).
6. Um artefato por contrato, que ocupa as duas mãos e racha.
7. Semana de 3 contratos, com cota em coroas, demissão e promoção.
8. Pool de 6 cláusulas que mudam regra.
9. Árvore com 6 nós, numa tela 2D simples. O escritório 3D fica para depois.
10. Registro, por contrato, de tempo, valor deixado no laudo, uso do sino, uso do álibi e arremessos entalados.

**Fica para depois:** escritório 3D, locais novos, relíquias com efeito, voz do Fiscal, ajudantes animados e retratos finais.
