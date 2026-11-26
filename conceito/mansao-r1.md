# Mansão do Barão r1: a casa de alas (contrato de construção)

Cenário 5 e final. Escrito em 25/11/2026 pelo level designer (subagente), com o dono fora (D063: produção direta; na dúvida, o recomendado).
Estado: **proposta de papel.** Nada foi construído, jogado nem medido. Todo segundo e toda contagem abaixo é conta sobre os números do projeto (andar 4,5 m/s, carregar o artefato 2,7 m/s, alcance 2,2 m, pulo 0,54 m, um objeto na mão por vez, o Balde só leva restos). O robô confere antes de o greybox ser mostrado.

Base: `pesquisa/estrategia-de-cenarios.md` (as 14 regras), `conceito/critica-torre-r1.md` (usada como checklist), `pesquisa/identidade-visual.md` (ficha "noite de gala"), `conceito/consertos-vivos.md`, `conceito/narrativa-r3.md`, D022–D030, D038, D045, D046, D049, D052, D054, D055, D059.
Não lido: `reserva/`, `frame-and-deny-proto`. `conceito/porto-r1.md` ainda não existia quando escrevi (ver risco 1).

---

## 1. A ideia em uma frase

**A Mansão é uma casa de alas. Cada ala se limpa pela regra de um lugar onde você já trabalhou, e a casa só entrega a ala seguinte quando você fecha a que tem na mão.**

O jogador não aprende verbo nem ralo novo. A única coisa nova do capítulo é a **onda**: a casa abre em partes.

### Contra os cenários que já existem

| | Forja | Moinho | Torre | Porto *(do estudo; o r1 ainda não existe)* | **Mansão** |
|---|---|---|---|---|---|
| **Formato** | sala quadrada | salão comprido cortado pela água | andares redondos em volta de um poço | cais e convés abertos | **alas de formatos diferentes em volta de um salão central, fechadas por portas duplas** |
| **Ralo** | um ponto (a fornalha) | uma linha (o canal) | um anel por andar (o poço) | uma superfície (o mar) | **um por ala, cada um de um tipo: ponto, linha, coluna, superfície. Depois que a ala abre, o ralo dela serve à casa toda** |
| **Queima** | no próprio ralo | estufa no fundo | atanor em outro andar | (a definir no porto-r1) | **dois fogos na casa inteira: a lareira do salão (o centro) e o fogão no fundo da cozinha. O andar de cima e o pátio não têm fogo** |
| **Volta** | em volta da sala | escolher a margem | subir é uma viagem por objeto | mirar | **a casa abre em ondas; a volta é um laço (salão → escadaria → escritório → escada de serviço → cozinha → salão) que só se completa com as alas abertas** |
| **Atmosfera** | noite de fogo | manhã de farinha | noite de lua | tarde de maresia | **noite de gala: verde-garrafa, madeira nobre, ouro, luz de candelabro** |

As 4 linhas de mecânica diferem de todos os outros. A Mansão repete peças soltas (D046 permite), nunca uma planta.

---

## 2. Para que serve o lugar

### Função
- **O que é:** a casa do Barão Hogsworth, feita para **receber**. Uma vez por ano ele dá o Baile dos Acionistas da Pork Barrel. A casa inteira existe para levar gente da porta ao salão e comida da cozinha à mesa sem que uma coisa cruze com a outra.
- **Por que há sinistro ali:** na noite do baile, todos os desastres do reino acontecem na casa do dono da seguradora. O segurado é o próprio patrão (Apólice nº 0001), e a ordem de serviço continua a mesma: negar. É a lógica de empresa no lugar errado (D059), sem piada boba.
- **Quem arma:** alguém, de novo (D029). A fase não diz quem. Ver §9.
- **Por que em ondas:** o baile não para. O mordomo leva os convidados de uma ala para outra e só libera para a vistoria a ala que ficou vazia. É "vistoria por alas": você nunca limpa onde há convidado.

### O caminho das coisas (de onde sai a planta)

| Fluxo | Caminho | O que ele pede da planta |
|---|---|---|
| **Convidado** | portão → pátio das carruagens → porta da frente → salão | pátio largo para a carruagem manobrar; porta dupla; o salão é a maior sala e fica no centro |
| **Comida** | despensa → bancada → fogão → porta do salão | cozinha **comprida**, em linha de produção, com o fogo no fundo e a água correndo ao longo da bancada |
| **Prato do patrão** | cozinha → monta-pratos → escritório | um duto vertical entre a cozinha e o andar de cima |
| **Patrão** | escritório no alto → escadaria → salão | escadaria larga, à vista, que desce direto para a festa |
| **Criado** | cozinha → escada de serviço → andar de cima | uma escada estreita e escondida, que não passa pelo salão |
| **Sujeira** | cada ala resolve a sua | um ralo por ala, do tipo que a função da ala já tem: fogo, água, duto, tanque |

Disso sai a planta: **o salão é o centro e todas as alas dão nele.** A cozinha fica de um lado (comprida), a escadaria atrás (alta), o pátio na frente (aberto). A escada de serviço fecha o laço por trás da lareira. Se a planta fosse trocada pela de uma oficina ou de um moinho, a casa deixaria de receber.

### Ficha de composição por ambiente (`composicao-de-cenario`)

| Ambiente | Quem usa e para quê | O que aconteceu | O que se vê ao entrar (foco) | Ação que a composição pede | Pergunta de teste |
|---|---|---|---|---|---|
| **Salão de Gala** | convidados: dançar, comer, ver o Barão nos retratos | o baile foi interrompido; mesa posta pela metade, lustre arriado | a **lareira acesa** à esquerda, a mesa de banquete no meio | dar a volta na mesa até o fogo | "Para onde você levou o lixo aqui?" |
| **Cozinha** | cozinheiros: linha de preparo | pararam no meio do serviço; panelas no fogo | a **água correndo** ao longo da bancada e a brasa do fogão no fundo | escolher a margem; cruzar em 2 pontos | "O que tinha no fundo da cozinha?" |
| **Hall da Escadaria** | o patrão desce; os criados somem | alguém subiu com pressa; bengalas caídas, relógio parado | a **escadaria** e, sob o mezanino, a **moldura de latão acesa** do monta-pratos | jogar na boca do andar em que estiver | "Onde você jogou o lixo lá em cima?" |
| **Escritório do Barão** | o Barão: assinar, arquivar, negar | reviraram os arquivos; papelada no chão | a **escrivaninha** contra a balaustrada, com a casa lá embaixo | descer com cada papel até a lareira | "Onde ficava o fogo mais perto?" |
| **Pátio das Carruagens** | cocheiros: manobrar e esperar | as carruagens saíram às pressas | o **espelho d'água** com a lua e o lampião do portão ao fundo | jogar de longe, fora do repuxo | "O que a água devolveu?" |

---

## 3. A composição: qual regra volta em qual ala

Regra de leitura: **o ralo de cada ala é a primeira coisa iluminada que se vê da porta dela**, e usa o mesmo sinal do cenário de origem (o mesmo brilho, o mesmo som de "engoliu", as mesmas moedas cuspidas).

| Ala | Regra de origem | Ralo | Queima | Guardar | Como o jogador reconhece em 2 s |
|---|---|---|---|---|---|
| **Salão de Gala** | **Forja: o ponto** | a boca da **lareira** (restos e fogo no mesmo lugar) | a própria lareira | o **aparador-cristaleira**, na mesma sala, a ~5 m do fogo | o único fogo grande da casa, âmbar, pulsando, de frente para quem entra; crepitar em 3D. É a fornalha de casaca |
| **Cozinha** | **Moinho: a linha** | a **pia corrida**: um cocho de água corrente ao longo de toda a bancada (5,5 m). Vale qualquer ponto, das duas margens. A bancada corta a sala; só se cruza na **passagem do meio** e no **fundo** | o **fogão a lenha**, no fundo, oposto à porta | as prateleiras do **lado da despensa** (a margem seca: sem água e sem fogo do lado de lá) | água com brilho correndo em linha reta a partir da porta, o som de água do canal, e a brasa no fundo. A saída da pia cospe as moedas, como a roda |
| **Hall da Escadaria + Escritório** | **Torre: a coluna** | a **boca do monta-pratos**: uma por andar, uma em cima da outra. **Só leva restos** | **não há fogo nos dois andares.** Cada papel do escritório é **uma viagem** de descida até a lareira do salão | **cruza andares:** pastas caídas no hall sobem para a estante do escritório; bengalas largadas lá em cima descem para o bengaleiro | duas molduras de latão acesas, alinhadas na vertical, vistas da porta do hall; a escadaria ao lado. O "puf" e as moedas saem pela boca do andar em que se jogou |
| **Pátio das Carruagens** (só G) | **Porto: a superfície** | o **espelho d'água** inteiro (6,0 × 2,4 m): joga-se de longe, até da porta | **não há fogo.** O que é de queimar volta à lareira | o **suporte de arreios** do muro (lanternas de carruagem, chicote) | a maior área de água da casa, com a lua nela; o **repuxo** no centro é o único ponto que devolve |

### O que foi traduzido e o que ficou de fora (para não inventar regra)

| Origem | Fica igual | Muda de roupa | Não volta |
|---|---|---|---|
| Forja | ralo e fogo no mesmo ponto; a volta em torno da sala | fornalha → lareira; painel de ferramentas → aparador | — |
| Moinho | ralo em linha, 2 travessias, fogo no fundo, margem seca | canal → pia corrida sobre a bancada (0,9 m de altura: não se pula); tábuas → passagens; estufa → fogão | o mezanino das mós e a tremonha |
| Torre | a mesma boca em todo andar; filtro "só restos"; fogo em outro andar, uma viagem por objeto; guardar cruza andares | poço → monta-pratos; a viagem do fogo é de **descida** (como a erva do pátio em `torre-r3.md`, ao contrário) | o anel em volta do poço, o livro-selo e **o Relógio de Flores** (a torção do G não volta: regra 3) |
| Porto | ralo enorme, joga de longe, a mira importa | mar → espelho d'água | **vento e maré.** A devolução da Mansão é fixa: só o círculo do repuxo (r 0,7 m) devolve à borda. Sem ciclo, sem vento |

### O que acontece com o que não é resto (o furo que a Torre r1 tinha)

| Jogado em | Resto | Objeto de fogo | Objeto de guardar | Artefato |
|---|---|---|---|---|
| Lareira | some, moedas | queima (com o fole) | volta ao chão em ≤ 2 s, com "puf" | quebra (valor pela metade) |
| Pia corrida | some, moedas na saída | volta molhado à margem de quem jogou, em ≤ 2 s | idem | quebra |
| Boca do monta-pratos | some, moedas | a tampa cospe de volta em ≤ 2 s | idem | quebra |
| Espelho d'água | some, moedas | volta à borda em ≤ 2 s | idem | quebra |
| Repuxo (r 0,7 m) | **volta à borda do lado de quem jogou** | idem | idem | quebra |

Testes: `mansao_pia_filtra`, `mansao_boca_filtra`, `mansao_tanque_filtra`, `mansao_tanque_repuxo`.

### A casa como um sistema (a composição de verdade)
- **A lareira é o centro.** O escritório e o pátio não têm fogo, então tudo o que é de queimar nessas alas passa pelo salão. O jogador já ouviu "tudo volta para a fornalha" no primeiro cenário; aqui a frase vale para a casa.
- **Ralo aberto serve a todos.** Um resto do salão pode ir à lareira ou, depois da onda 2, à pia da cozinha, se ela estiver mais perto. É a decisão de rota do capítulo.
- **O laço.** Há duas subidas ao escritório: a escadaria (pelo hall) e a escada de serviço (pela cozinha). Qual é a curta depende de onde você está.

---

## 4. As ondas

### A regra, uma só
**A ala seguinte abre quando a ala atual fecha.** Fechar = a última prova da onda foi resolvida.

| Peça da regra | Como é |
|---|---|
| **Gatilho na ficção** | O mordomo passa os convidados para a sala seguinte e libera a que ficou vazia. Durante a onda, ouve-se o **piano abafado e o murmúrio atrás da porta da próxima ala** (som 3D, sempre na porta certa) e vê-se uma faixa de luz por baixo dela. Não há personagem em cena: é som, luz e porta |
| **Aviso (3 s, sempre nesta ordem)** | 1) a **sineta em cima da porta** que vai abrir toca duas vezes (som 3D, na porta); 2) no **quadro de campainhas** do salão, a lâmpada daquela ala pisca dourado; 3) a chave gira (clique) e a faixa de luz sob a porta alarga. Aos 3 s as duas folhas abrem **para dentro da ala nova**, e a luz dela acende |
| **Quantas faltam** | O quadro de campainhas tem uma lâmpada por ala do contrato: apagada (em festa), piscando (abrindo), acesa (liberada), com selo dourado (entregue). A folha do contrato diz "Vistoria em 2 alas", "em 3 alas" ou "em 2 pares". O valor total do pedido do segurado aparece inteiro desde o primeiro segundo |
| **Teto do relógio** | Se a onda não fechar até um instante fixo, a porta abre do mesmo jeito, com o mesmo aviso. O que sobrou continua lá, com o contorno, e pode ser feito depois. Ninguém fica preso atrás de uma mancha |
| **Cordão da campainha** *(recomendado; primeiro item a cortar)* | Ao lado de cada porta fechada há um cordão de veludo. Segurar **E por 0,6 s** (o mesmo gesto do sino do FEEL) chama a ala antes da hora, com o mesmo aviso de 3 s. É a escolha de quem quer juntar viagens |
| **O que nunca acontece** | Prova nova numa ala já entregue. Porta que fecha. Porta que abre em cima do jogador (ela abre para o outro lado). Prova à vista antes de a porta abrir (as portas são cheias e as janelas do salão são altas: peitoril a 1,8 m) |

### Tetos por tamanho

| Tamanho | Ondas | Abre no máximo em | Sobra para a última onda |
|---|---|---|---|
| P (100 s) | 2 | 45 s | 55 s |
| M (140 s) | 3 | 40 s e 85 s | 55 s |
| G (180 s) | 2 pares | 80 s | 100 s |

### Por que não parece injusto
1. **A regra é fixa e contada antes:** a folha do contrato diz quantas alas, o quadro mostra quantas faltam, a ordem é a mesma em toda tentativa.
2. **Tem lugar e tem som:** o jogador sabe **onde** a próxima vai abrir desde o começo (o piano está atrás daquela porta).
3. **O relógio já contava com ela:** o robô fecha o contrato inteiro, com todas as ondas, em 70–85% do tempo.
4. **Abrir tarde não é castigo:** o teto garante a casa toda a quem empacou; o cordão dá o controle a quem quer.
5. **Nada é desfeito:** onda nova é ala nova. Trabalho fechado fica fechado (regra 11).
6. **Quase não há espera:** entre a última prova e a porta aberta são 3 s, e a porta fica a no máximo 10 m (2,2 s andando). Sobra ~1 s parado por onda. Telemetria: segundos parado diante de porta fechada, meta < 3 s por contrato.

### Casos de borda (escritos para o programador)
- Objeto largado no vão da porta: vai com "puf" para 1 m dentro da ala de onde veio.
- Jogador encostado na porta na hora de abrir: as folhas abrem para longe dele; a colisão da folha só liga depois de aberta.
- Prova pela metade quando a onda seguinte abre pelo teto: o progresso fica (pregos pregados, mancha meio esfregada).
- O quadro de campainhas **nunca** é dano de conserto: ele é o aviso.
- Sineta e lâmpada usam o mesmo par de chaves do Relógio de Flores (`relogio_aviso` 3 s); não há chave nova de aviso.

Testes: `mansao_onda_fecha`, `mansao_onda_teto`, `mansao_onda_cordao`, `mansao_porta_jogador_no_vao`.

---

## 5. P, M e G

Eixos como nos outros níveis: x para leste, z para o sul; a porta da frente fica em +z. As medidas valem como contrato; a coordenada fina vai para `niveis/mansao.md` no greybox.

### As peças da planta

| Ambiente | Retângulo (x; z) | Medida | Área | Pé-direito | Nível |
|---|---|---|---|---|---|
| **Salão de Gala** | −4..4 ; −3..3,5 | 8,0 × 6,5 m | 52 m² | 4,5 m | 0 |
| **Cozinha** | −9..−4,5 ; −8..−0,5 | 4,5 × 7,5 m | 34 m² | 3,0 m | 0 |
| **Hall da Escadaria** | −1,5..4 ; −9,5..−3 | 5,5 × 6,5 m | 36 m² | 6,0 m (duplo) | 0 |
| **Escritório do Barão** (mezanino do hall) | −1,5..2,7 ; −9,5..−7 | 4,2 × 2,5 m (+ patamar 1,3 × 1,3) | 12 m² | 2,8 m (e 2,8 m livres embaixo) | **+3,0 m** |
| **Escada de serviço** (sem provas) | −4,5..−1,5 ; −9,5..−3,6 | vão de 3,0 × 5,9 m | — | — | 0 → 3,0 m |
| **Pátio das Carruagens** | −6..6 ; 4,5..10 | 12,0 × 5,5 m | 66 m² | céu | **−0,6 m** |
| **Beco de serviço** (sem provas) | −6,5..−4,7 ; −0,5..4,5 | 1,8 × 5,0 m | 9 m² | céu | 0 → −0,6 m |

### Passagens e desníveis

| Passagem | Onde | Medida | Observação |
|---|---|---|---|
| Porta da frente | parede sul do salão (0; 3,5) | 1,6 m | no G desce ao pátio por uma rampa de 2,4 m (14°, 0,6 m) |
| Salão ↔ Cozinha | parede oeste do salão, z −1,8 | 1,0 m | entra na margem leste da cozinha |
| Salão ↔ Hall | parede norte do salão, x 1,5..3,5 | 2,0 m | porta dupla; a lareira fica na mesma parede, em x −3,5..−1,1 |
| **Escadaria** | parede leste do hall, do pé (z −3,8) ao patamar nordeste (z −9,0) | rampa de 5,2 m no plano, **30°**, 1,3 m de largura, sobe 3,0 m | 6,0 m de percurso: **1,3 s andando, 2,2 s com o artefato.** O pé fica a 1 m da porta do salão |
| **Escada de serviço** | da margem leste da cozinha (z −3,6) ao lado oeste do escritório | rampa de 4,6 m no plano, **33°**, 1,0 m de largura | 5,5 m de percurso: 1,2 s. Fica trancada embaixo até a ala de cima abrir (nunca vira beco sem saída) |
| Passagem do meio (cozinha) | na bancada, z −3..−2 | 1,0 m | a bancada vai da parede sul até z −6; o fundo (z −8..−6) é livre |
| Porta de serviço | parede sul da cozinha → beco → canto noroeste do pátio | 1,0 m | só no G |
| Portão | muro sul do pátio (0; 10) | 3,0 m | onde fica a carroça no G |

Limites conferidos no papel: corredores ≥ 1,2 m (as margens da cozinha têm 1,8 m; o anel do pátio, 1,5 m ou mais); portas ≥ 0,9 m; rampas ≤ 37° (o corpo trava em 45°); **nenhum pulo obrigatório.** Nada baixo o bastante para subir sem querer: bancada 0,9 m, mesa de banquete 0,75 m, borda do tanque 0,7 m, balaustrada 1,0 m (o pulo medido é 0,54 m). Sem parede invisível.

### O que cada tamanho junta

| | **P: apresenta** | **M: desenvolve** | **G: torce** |
|---|---|---|---|
| Alas | Salão + Cozinha | + Hall e Escritório | + Pátio das Carruagens |
| Área | ~86 m² | ~134 m² | ~209 m² |
| Regras juntas | ponto + linha | ponto + linha + coluna | ponto + linha + coluna + superfície |
| Ondas | 2: Salão → Cozinha | 3: Salão → Cozinha → Hall/Escritório | **2 pares:** (Salão + Cozinha) → (Hall/Escritório + Pátio) |
| Regra nova do tamanho | **a onda** (a única regra nova do capítulo) | nenhuma: mais uma onda, e a ala nova tem 2 andares | **o par:** a onda abre duas alas de uma vez, e até 2 objetos de cada par estão na ala errada (a panela no salão, a pasta do escritório no pátio) |
| Travessias obrigatórias | 2 (porta da cozinha, bancada) | 3 (+ escadaria) | 4 (+ porta da frente e rampa do pátio) |
| Desníveis | 0 | 1 (escritório a +3,0 m) | 2 (+ pátio a −0,6 m) |
| Onde o jogador nasce | dentro do salão, junto à porta da frente | idem | idem; **a porta da frente abre com o par 2** (os convidados saem por ela antes) |
| Carroça | no degrau da frente (0; 5,5), sem provas em volta | idem | no **portão** (0; 9,6), depois do espelho d'água |
| Artefato nasce | no lado da despensa, com a onda 2 | na escrivaninha do Barão, com a onda 3 | na escrivaninha do Barão, com o par 2 |
| Caminho do artefato | ~13 m, ~5 s | ~20 m, ~7,4 s | ~29 m, ~11 s (a casa inteira, do alto ao portão) |
| Momento memorável | as portas da cozinha abrem: cobre, vapor e água correndo | as portas do hall abrem: pé-direito duplo, a escadaria, o lustre | a porta da frente abre para o pátio com a lua na água |

**Por que o P já tem duas alas:** a ideia do capítulo é a composição. Com uma ala só, o P seria a Forja de casaca e não apresentaria nada. As duas regras do P são as mais antigas e mais fáceis do jogo. (Muda o `ROTEIRO.md`, que previa "P salão, M + cozinha, G + jardim": ver decisões sem o dono.)

**Por que não há jardim jogável:** o jardim da Torre já é "o" jardim do jogo, com sebes, canteiros e ciclo. O exterior da Mansão é **pedra, água parada e carruagem**: retangular, sem planta como mecânica, sem ciclo, sem nada que dorme. O jardim formal existe só como vista, atrás do portão de ferro (§10).

### Salão de Gala (o centro)
- Lareira na parede norte, 2,4 m de largura, boca virada para a porta da frente. Da porta, ela aparece ~20° à esquerda; a porta do hall, ~20° à direita.
- **Mesa de banquete** de 4,0 × 1,2 m atravessada no meio (x −2..2; z 0..1,2). É ela que dá as **duas rotas** até o fogo: pelo oeste (~7 m, passa pela porta da cozinha) ou pelo leste (~10 m, passa pela porta do hall).
- Aparador-cristaleira na parede leste; retrato do Barão acima dele; quadro de campainhas ao lado da porta da cozinha.
- Lustre no centro, com o guincho na parede oeste.

### Cozinha (a linha)
- A bancada com a pia corrida vai pelo meio, de sul a norte (x −7,2..−6,3), e separa a **margem da porta** (leste) da **margem da despensa** (oeste).
- Fogão a lenha no centro da parede norte, no fundo. Da porta do salão até ele: 6,5 m pela margem leste.
- O que nasce na margem da despensa e é de fogo pede travessia: pela passagem do meio ou pelo fundo.
- A bomba d'água de latão fica na ponta sul da bancada, ao lado da porta: é a primeira coisa que se vê.

### Hall da Escadaria e Escritório (a coluna)
- O hall tem pé-direito duplo. O mezanino ocupa a faixa norte, a 3,0 m, com balaustrada de 1,0 m: de cima se vê o hall inteiro e a porta do salão.
- **Monta-pratos** na parede oeste (−1,5; −7,6), entre a cozinha e o escritório, como a função pede. Uma boca embaixo, sob o mezanino, e outra em cima, na ponta oeste do escritório. Moldura de latão com brilho próprio nas duas.
- **A viagem do fogo:** da escrivaninha (0; −8,5) até a frente da lareira são ~15 m (patamar, escadaria, porta do salão e a parede norte até o fogo). Ida e volta com as 8 bombadas: **~9–10 s por papel** (a Torre mede ~9 s). No máximo 2 provas de fogo no escritório por contrato.
- **Guardar cruza andares:** pelo menos 2 subidas ou descidas por contrato (pastas sobem, bengalas descem).
- Embaixo do mezanino: bengaleiro, relógio de pêndulo, armadura. A escada não guarda provas; resto parado nela volta ao pé com "puf", como na Torre.
- **Descer pelo corrimão** *(opcional, prioridade 2)*: reaproveita o código da calha da Torre, só desce e barra quem carrega o artefato. A regra 13 não depende dele: a escadaria já desce em 1,3 s até a porta do salão, e a escada de serviço é a segunda descida.

### Pátio das Carruagens (a superfície; só G)
- Chão de pedra, muro com hera, portão de ferro ao sul. Uma carruagem de convidado esquecida no canto leste (obstáculo fixo; estreita a passagem leste para 1,5 m).
- **Espelho d'água** no centro (x −3..3; z 6..8,4), borda de mármore de 0,7 m. Da porta da frente à borda: 3 m. Um arremesso reto (9 m/s) alcança a água de qualquer ponto do pátio.
- **Repuxo** fixo no centro, r 0,7 m, sempre ligado, com coluna d'água de 1,5 m e som próprio. Ele ocupa 1,5 m² de 14,4 m²: quem mira o meio erra, quem mira a água acerta.
- Carroça no portão: da porta, dá-se a volta no tanque pelo oeste (livre) ou pelo leste (estreito por causa da carruagem): ~11 m por qualquer lado, e o que decide é de onde você vem (o beco chega pelo oeste).
- O beco de serviço liga o pátio à cozinha: segunda saída da ala e atalho para quem leva algo ao fogão.

---

## 6. Os 6 verbos na Mansão

| Verbo | Como aparece | O que a regra do lugar (alas em ondas) muda | Força |
|---|---|---|---|
| **Esfregar** | vinho no parquet e no tapete, fuligem na pedra da lareira, o que o acontecimento trouxer | quase nada: a mancha é a mesma em toda ala. Só pesa por ser, muitas vezes, a última prova que segura a onda (o cordão e o teto resolvem) | **fraca** |
| **Jogar fora** | lareira, pia corrida, boca do monta-pratos, espelho d'água | um ralo diferente por ala; depois da 2ª onda, escolher o ralo aberto mais perto. No G, mirar fora do repuxo | **forte** |
| **Consertar** | consertos vivos (§7) e danos presos ao lugar | o conserto que destrava muda a ordem dentro da ala; o lustre e o relógio mudam a sala à vista. Não depende das ondas | média |
| **Guardar** | aparador (salão), despensa (cozinha), estante e bengaleiro (coluna), suporte de arreios (pátio) | cada ala guarda do jeito do cenário de origem; no M cruza andares; no G cruza alas (até 2 por par) | **forte** |
| **Queimar** | lareira e fogão; o escritório e o pátio dependem da lareira | escolher o fogo; uma viagem por objeto vindo de cima; no par 2 do G, a lareira é o meio do caminho entre as duas alas | **forte** |
| **Artefato** | nasce na última ala aberta e sai pela frente | atravessa a casa ao contrário da ordem em que ela abriu; no G, do alto ao portão | **forte** |

**4 de 6 fortes** (jogar fora, guardar, queimar, artefato), 1 médio, 1 fraco. Não inflei: esfregar não muda.

**Artefato, regras que valem:** segurado é seguro (D044); jogado em qualquer ralo, quebra; não desce pelo corrimão; passa pela escada de serviço (1,0 m de largura), mas o caminho curto é a escadaria.

---

## 7. Consertos vivos da Mansão (D049)

Material do cenário (D046): **madeira nobre envernizada com filete dourado, latão e ouro, mármore, veludo.** Nenhuma tábua crua. Cada peça tem 2 estados no mesmo GLB.

| # | Peça | Ala | Tipo | Estragada (lê-se de longe) | Consertada | Onde se martela |
|---|---|---|---|---|---|---|
| 1 | **Lustre do salão** | Salão | volta a funcionar | arriado a 1,6 m do chão, torto, velas apagadas | sobe ao teto e acende (emissivo; a luz do salão vai de fraca a cheia) | no **guincho** da parede oeste (o lustre de verdade desce por corda para acender as velas) |
| 2 | **Retrato do Barão** | Salão | volta ao lugar | torto 20°, moldura dourada solta num canto | volta ao prumo e mostra o nicho atrás (§9) | na moldura, a 1,5 m. **Dano fixo:** aparece em todo contrato da Mansão |
| 3 | **Aparador-cristaleira** | Salão | **destrava o guardar** | porta de vidro fora da dobradiça, pendurada; range | a porta fecha, as prateleiras acendem um filete dourado | na dobradiça de latão. Antes do conserto: aviso "conserte antes" e a peça treme |
| 4 | **Relógio de pêndulo** | Hall | volta a funcionar | parado, porta do pêndulo aberta, ponteiro caído | o pêndulo bate (tique-taque 3D: vira o marco sonoro do hall) | na caixa, a 1,2 m |
| 5 | **Bomba d'água da pia** *(segunda leva; corta primeiro)* | Cozinha | **destrava o jogar fora na linha** | alavanca de latão pendurada, pingando; o cocho está seco | a água volta a correr ao longo da bancada, com som | na base da bomba, ao lado da porta. **Só no M e no G** |
| 6 | **Lampião do portão** | Pátio (G) | volta a funcionar | vidro torto, apagado | acende (emissivo) e marca a carroça | no poste de ferro, a 1,4 m |

**Regras do destravamento:**
- No máximo **1 por contrato**; nunca atrás de outro. O gerador sorteia entre os disponíveis.
- **Só destrava numa ala que o jogador já viu funcionando:** no P, só o aparador (o armário da Forja, que ele conhece desde o cenário 1). A bomba só entra no M e no G, depois de o P mostrar a pia correndo.
- **Nunca há beco:** com o aparador quebrado, o conserto está na mesma sala; com a bomba quebrada, a lareira fica a ~2 m da porta da cozinha.
- O robô conserta antes do verbo que depende do conserto.

**Danos comuns, presos ao lugar** (`trocar_danos` da Mansão): pé torneado de poltrona, balaústre do mezanino, puxador de latão da gaveta, degrau de mármore, cofre do Barão (no escritório), dobradiça dourada. Sem ponto de ancoragem livre, o dano não nasce.

Teste: `mansao_destrava`.

---

## 8. Provas próprias da Mansão (somam ao kit do acontecimento)

| Verbo | Prova | Onde nasce | Cor e contraste (I8) |
|---|---|---|---|
| Esfregar | **vinho derramado** (o `vinho.glb` já existe) | parquet e tapete do salão, pedra do pátio | vinho `#8e1e3a`: complementar do verde, reservado |
| Jogar fora | **cacos de louça e taça quebrada** (o `cacos_ceramica.glb` em branco de louça) | salão, cozinha, pátio | branco de louça, reservado; pede piso escuro (§10) |
| Jogar fora | garrafa vazia, rolha | salão, pátio | vidro escuro com rótulo creme |
| Guardar | **taça e castiçal de mesa** → aparador | salão | ouro e cristal |
| Guardar | **panela de cobre e bandeja** → despensa | cozinha (e no salão, no G) | cobre |
| Guardar | **pasta de apólices** → estante do escritório; **bengala** → bengaleiro do hall | coluna (cruza andares) | creme com lacre vinho; madeira e latão |
| Guardar | lanterna de carruagem → suporte de arreios | pátio | latão |
| Queimar | **convite chamuscado** e **guardanapo queimado** | salão, cozinha | papel creme com borda preta |
| Queimar | **papelada do arquivo** (folhas soltas) | **só no escritório** | papel creme sobre madeira escura: ΔL* ≥ 30 |
| Consertar | os da §7 | — | — |
| Artefato | o troféu "Funcionário do Mês" (com o nome do Barão), o busto dourado do Barão, a Apólice nº 0001 emoldurada. **No G:** a pasta com a etiqueta "pertence a: ?" (§9) | despensa (P), escrivaninha (M e G) | ouro |

**Com o ataque Armação** (proposto para estrear aqui; adiado pela crítica, não é pré-requisito): a papelada é a prova dele. A casa já o recebe sem regra nova: o papel nasce no escritório e desce a escadaria **andando** até a lareira; folha que cai na pia ou no tanque volta molhada à borda; não há vento. A Mansão funciona com os 3 ataques de hoje.

---

## 9. Colecionáveis escondidos e o fim do mistério

### Dois lugares fixos (D052; lista de `pesquisa/escritorio-ecossistema.md`)

| Escondido | Onde, sempre | Verbo que já existe | Sinal no lugar | Tamanhos |
|---|---|---|---|---|
| **O retrato do Barão bebê** | no nicho atrás do retrato torto do salão | consertar (conserto vivo nº 2) | o retrato é o único quadro torto da casa | P, M e G (fica no caminho do primeiro conserto: ensina) |
| **A meia do Gato** | no vão escuro embaixo da escadaria, no hall | lanterna | o único canto sem luz do hall, com dois pontos de brilho (os olhos de um rato de pelúcia) | M e G |

- Plano B se a lanterna não existir até lá: a meia vai para **cima do armário da despensa**, alcançada pelo caixote de 0,45 m (pulo, D045). Mesmo verbo já ensinado.
- Não são prova, não valem coroa, não contam na onda. Custam tempo. Teste: `mansao_escondidos`.

### Como a Mansão fecha o mistério sem obrigar ninguém a achar pista
1. **A revelação é na pausa** depois do contrato G da Mansão (D026: a história fica nas pausas). Ela toca seja qual for o resultado do contrato.
2. **O artefato do G tem dono** (a mecânica de `narrativa-r3.md` §2): a pasta da escrivaninha leva a etiqueta "pertence a: ?". Entregue inteira, vira a foto final no quadro e abre a cena com a fala completa. Quebrada ou deixada para trás, a cena toca igual, com outra entrada (quem traz a prova é o Gato). O texto é da narrativa; a fase só entrega o objeto.
3. **Pista justa, sem contorno e sem destaque:** um **copinho de café da Pork Barrel** (`copinho_cafe_pb.glb`, já existe) em cada ala, sempre na ala que acabou de abrir: no console da lareira, ao lado do fogão, na escrivaninha, na borda do tanque. Não é prova, não se pega, ninguém comenta. Quem repara, repara; quem não repara, entende na pausa.
4. **O crachá não aparece na fase.** O jogo nunca aponta o estagiário antes do fim (D030). O crachá entra só na cena final.
5. **O Gato** fica sentado na poltrona do Barão, no escritório, olhando de cima (figura parada, `gato.glb`). É o "onde está o poder" da pista nº 3 e não faz nada.
6. **Nenhum escondido é prova do culpado.** Quem não achar nada vê a mesma história.

---

## 10. Atmosfera e identidade

| | Mansão |
|---|---|
| **Hora** | noite de gala, lua alta |
| **Frase** | uma casa rica demais, com a festa sempre na sala ao lado |
| **Luz-chave** | candelabro dourado (o lustre do salão e o do hall), quente |
| **Preenchimento** | luar azul `#34508a` pelas janelas altas |
| **Predominante** | verde-garrafa `#1c4030` `#2c5a40` (lambri e papel de parede) |
| **Subordinada** | madeira nobre `#3a2024` `#52302c` (parquet, móveis, escadaria) |
| **Contratemperatura** | luar nas janelas e a água (pia, tanque): 8–20% da imagem |
| **Acento** | ouro `#d89a2a` `#f4cc4a`: molduras, lustre, latão |
| **Reservado (não é enfeite)** | vinho e branco de louça |
| **Valor** | escuro-médio (L* p50 ~18) |
| **Material que quebra a monotonia** | papel de parede, mármore (lareira, borda do tanque, degraus), moldura dourada, veludo |

### Foco por ala (I5: o foco é a função)

| Ala | Foco | Segunda massa (I7) | Cuidado |
|---|---|---|---|
| Salão | o fogo da lareira | parquet escuro + tapete verde | o piso **não** é mármore claro: louça branca sumiria nele |
| Cozinha | a água correndo, depois a brasa | ardósia escura no chão, cobre nas paredes | azulejo claro só acima de 1,2 m |
| Hall | a moldura de latão acesa do monta-pratos; o lustre | mármore creme **só nos degraus** (a escada não guarda provas) | o vão sob o mezanino é escuro: provas ali precisam de ΔL* ≥ 30 |
| Escritório | a escrivaninha sob um abajur verde | estante de pastas creme | papel creme sobre madeira escura passa |
| Pátio | a lua no espelho d'água | pedra cinza-quente + hera | a água do tanque é azul-luar, **não** o verde-mar do Porto (I10) |

### Os 5 elementos que contam o lugar
1. **Retratos do Barão com moldura dourada**, em toda ala, e as placas de "Funcionário do Mês" no escritório: todas com o nome dele.
2. **O lustre** de candelabros.
3. **Cortinas pesadas de veludo** nas janelas altas.
4. **O relógio de pêndulo** do hall.
5. **A armadura** embaixo do mezanino.

Apoio barato: o quadro de campainhas (uma etiqueta por cômodo), o cofre do escritório e a mesa posta pela metade.

### Som e partícula
- **Som:** o pêndulo (depois de consertado), o crepitar da lareira, a água da pia, e **o piano abafado com murmúrio, que muda de porta a cada onda** (é o aviso de onde vem a próxima). No pátio: cascos e rodas indo embora, o repuxo, grilos.
- **Partícula** (`CPUParticles3D`): poeira à luz de vela (20–30 por sala), fagulha na lareira, vapor numa panela, respingo do repuxo. No pátio, 6–10 mariposas em volta do lampião. Nada de vaga-lume (é da Torre).

### Limites do Web (GL Compatibility)
- **Luzes reais:** 1 direcional (a lua, fraca) e no máximo **2 omni por ala** (salão: lareira que pulsa + lustre; cozinha: fogão + 1 lampião; hall: lustre + abajur do escritório; pátio: nenhuma). Teto de 6 omni no G.
- **A luz de uma ala fechada fica desligada** até a porta abrir: economiza e faz a revelação.
- **Velas, molduras, lâmpadas do quadro, lampião e bocas do monta-pratos são emissivos**, sem luz própria.
- **O lustre que acende** não cria luz nova: é a omni que já estava no orçamento, de energia baixa para cheia, mais o emissivo.
- **O contraste das provas é medido nos dois estados do lustre** (arriado e aceso), com a luz do jogo, no build Web.
- Glow testado no build Web, não no editor.

### O anel de mundo (D054, I9: três faixas em toda vista para fora)

| Faixa | Na Mansão | Técnica | Arte nova |
|---|---|---|---|
| 1. Barreira (0–12 m) | muro com hera e **portão de ferro** | 3D com colisão; `muro_2m`, `portao_2m` retexturizados | 0–1 |
| 2. Meio (15–50 m) | o **jardim formal como vista**: alameda de ciprestes e buxos redondos em 2 fileiras, vistos pelo portão e por cima do muro | `pinheiro` e `arvore_redonda` recoloridos, em MultiMesh, sem sombra | 0 |
| 3. Horizonte (80–160 m) | colina com a vila; **a Torre do Mago e o Moinho em silhueta** | o anel de 1 malha, PNG 1024×128 | 1 PNG |
| 4. Céu | noite com lua e nuvens finas | `PanoramaSkyMaterial`, 1024×512 | 1 PNG |
| + Luz ao longe | 3 janelas da vila e a janela do alto da Torre | quad emissivo | 0 |

As janelas do salão e do hall são altas (peitoril a 1,8 m): mostram céu, copas e luar, nunca o chão do pátio.

---

## 11. Lista de assets

Rota: **Forge** = procedural, modular, com medida exata e nós com nome. **Meshy** = forma orgânica ou cheia de curva, retexturizada com a nossa textura (D040). **Reuso** = peça que já existe, com textura nova (D046).
Prioridade: **0** = entra no greybox jogável (pode ser caixa); **1** = lote de arte 1; **2** = se sobrar.

### Arquitetura e regras do lugar

| Peça | Medida (m) | Nós | Estados | Rota | Prio | Greybox mínimo |
|---|---|---|---|---|---|---|
| Paredes, piso, teto das alas | módulos 2×3 e 2×2 | os do kit | — | Reuso (`kit/` com lambri verde-garrafa, papel de parede, parquet, ardósia) | 0 | ✔ |
| `porta_dupla_ala` | 1,6–2,0 × 2,4 | `folha_e`, `folha_d`, `fresta_luz`, `sineta`, `cordao` | fechada / abrindo / aberta | Forge | 0 | ✔ |
| `quadro_campainhas` | 0,9 × 0,6 | `sino_1..4`, `lampada_1..4` | 4 lâmpadas × 4 estados | Forge | 0 | ✔ |
| `lareira_gala` | 2,4 × 0,6 × 2,6 | `boca`, `fogo`, `console`, `copinho` | — | Forge | 0 | ✔ |
| `mesa_banquete` | 4,0 × 1,2 × 0,75 | — | — | Forge | 0 | ✔ |
| `bancada_pia` (módulo) | 2,0 × 0,9 × 0,9 | `agua`, `boca_linha`, `saida` | seca / correndo | Forge | 0 | ✔ |
| `fogao_lenha` | 1,6 × 0,8 × 1,0 | `boca`, `brasa` | — | Forge | 0 | ✔ |
| `escadaria_reta` (com balaústres) | 5,2 × 1,3 × 3,0 | `pe`, `topo`, `corrimao` | — | Forge (rampa por script, inclinação medida) | 0 | ✔ |
| `escada_servico` | 4,6 × 1,0 × 3,0 | `pe`, `topo` | — | Forge | 0 | ✔ |
| `laje_mezanino` + `balaustrada_1m` | 4,2 × 2,5; módulo 1,0 × 1,0 | — | — | Forge | 0 | ✔ |
| `monta_pratos_boca` (× 2) | 0,8 × 0,5 × 0,9 | `boca`, `tampa`, `moldura` | — | Forge | 0 | ✔ |
| `tanque_espelho` | 6,0 × 2,4 × 0,7 | `agua`, `repuxo`, `borda` | — | Forge | 0 (só G) | ✔ |
| `rampa_entrada` | 2,4 × 1,6 × 0,6 | — | — | Forge | 0 (só G) | ✔ |
| Carroça | — | — | — | Reuso (`guardar/carroca.glb`) | 0 | ✔ |
| Água animada (pia e tanque) | — | — | — | Reuso (o material do canal do Moinho, em azul-luar no tanque) | 0 | ✔ |
| `janela_alta` | 2,0 × 2,6 (peitoril 1,8) | `vista` | — | Forge | 1 | |
| Muro, portão, poste | módulos de 2 m | — | — | Reuso (`quintal/muro_2m`, `portao_2m`, `poste_tocha` em ferro e hera) | 1 (só G) | |

### Consertos vivos e guardar

| Peça | Medida (m) | Nós | Estados | Rota | Prio | Greybox mínimo |
|---|---|---|---|---|---|---|
| `aparador_cristaleira` | 1,8 × 0,5 × 1,9 | `porta`, `dobradica`, `lugar_taca_1..4` | quebrado / consertado | Forge | 0 | ✔ (é o que destrava) |
| `retrato_barao` | 1,0 × 1,3 | `moldura`, `nicho` | torto / no prumo | Reuso (`consertos/quadro.glb`) + pintura nova | 0 | ✔ |
| `lustre_gala` + `guincho_lustre` | Ø 1,6 × 1,4; guincho 0,4 × 0,3 × 0,5 | `velas`, `corrente`; `manivela` | arriado e apagado / no alto e aceso | **Meshy** (lustre) + Forge (guincho) | 1 | |
| `relogio_pendulo` | 0,6 × 0,4 × 2,2 | `pendulo`, `porta`, `ponteiro` | parado / batendo | **Meshy** | 1 | |
| `bomba_agua_latao` | 0,4 × 0,3 × 0,9 | `alavanca`, `bica` | solta / firme | **Meshy** | 2 | |
| `lampiao_portao` | 0,4 × 0,4 × 2,4 | `vidro`, `chama` | apagado / aceso | Reuso (`quintal/poste_tocha`) | 1 (só G) | |
| `prateleira_despensa` | 2,0 × 0,4 × 1,8 | `lugar_panela_1..3`, `lugar_bandeja_1..2` | — | Reuso (`deposito/prateleira_alta`) | 0 | ✔ |
| `estante_pastas` | 1,6 × 0,4 × 1,8 | `lugar_pasta_1..4` | — | Reuso (`guardar/estante.glb` em verniz escuro) | 0 | ✔ |
| `bengaleiro` | 0,5 × 0,5 × 1,8 | `lugar_bengala_1..3` | — | Forge | 0 | ✔ |
| `suporte_arreios` | 1,6 × 0,3 × 1,2 | `lugar_lanterna_1..2` | — | Forge | 1 (só G) | |
| Danos comuns da Mansão | — | os de `trocar_danos` | quebrado / ok | Reuso (`cadeira`, `gaveta`, `cofre`, `torre/degrau` com textura de verniz, latão e mármore) | 1 | |

### Provas, artefatos e escondidos

| Peça | Medida (m) | Nós | Estados | Rota | Prio | Greybox mínimo |
|---|---|---|---|---|---|---|
| Vinho derramado | — | — | — | Reuso (`provas/vinho.glb`) | 0 | ✔ |
| Cacos de louça, taça quebrada | 0,2–0,3 | — | — | Reuso (`cacos_ceramica` em branco) + Forge (taça) | 0 | ✔ |
| Taça, castiçal, bandeja, panela de cobre | 0,15–0,45 | — | — | Forge; panela: Reuso (`guardar/panela.glb` em cobre) | 1 | caixas |
| Pasta de apólices, bengala, lanterna de carruagem | 0,3–0,9 | — | — | Forge | 1 | caixas |
| Convite chamuscado, papelada | 0,2–0,3 | — | — | Reuso (`carta_lacrada`, `pergaminho_chamuscado`) | 1 | caixas |
| Artefatos: troféu, busto dourado, apólice emoldurada, pasta com etiqueta | 0,3–0,5 | `etiqueta` (na pasta) | inteiro / quebrado | **Meshy** (busto, troféu) + Forge | 1 | 1 caixa |
| Copinho de café | — | — | — | Reuso (`copinho_cafe_pb.glb`) | 1 | |
| Escondidos: retrato do Barão bebê, meia do Gato | 0,2–0,3 | — | — | Forge | 2 | |

### Cenografia e mundo

| Peça | Medida (m) | Nós | Estados | Rota | Prio | Greybox mínimo |
|---|---|---|---|---|---|---|
| Cortina de veludo | 2,2 × 3,0 | — | — | Forge | 1 | |
| Armadura | 0,7 × 0,5 × 1,9 | — | — | **Meshy** | 2 | |
| Poltrona do Barão + Gato | 0,9 × 0,9 × 1,1 | `assento` | — | **Meshy** (poltrona) + Reuso (`figuras/gato.glb`) | 2 | |
| `escrivaninha_barao` | 1,6 × 0,8 × 0,78 | `artefato`, `copinho`, `abajur` | — | Forge | 0 | ✔ (caixa) |
| Carruagem de convidado | 3,2 × 1,6 × 2,0 | — | — | **Meshy** | 1 (só G) | caixa |
| Candelabro de parede, abajur verde | 0,3–0,5 | `chama` | — | Forge (emissivo) | 1 | |
| Tapete, panelas penduradas, placas "Funcionário do Mês" | — | — | — | Forge | 2 | |
| Meio do mundo: ciprestes e buxos | — | — | — | Reuso (`fundo/pinheiro`, `arvore_redonda`) | 1 | |
| Horizonte e céu | 1024×128; 1024×512 | — | — | 2 PNG | 1 | |

**Mínimo para o greybox jogável:** as linhas marcadas com ✔, todas podendo entrar como caixa.
- **P: 14 peças,** 7 delas novas da Forge (porta dupla, quadro de campainhas, lareira, mesa de banquete, bancada-pia, fogão, aparador); o resto é reuso.
- **M: + 7** (escadaria, escada de serviço, mezanino com balaustrada, boca do monta-pratos, estante de pastas, bengaleiro, escrivaninha).
- **G: + 2** (tanque e rampa de entrada).
**Meshy:** 7 peças (lustre, relógio, bomba, busto e troféu, armadura, poltrona, carruagem). Custo no `custo.md` antes de rodar; uma peça de prova (o lustre) antes do lote.
**Sem `corrimao` nesta lista:** ele é o código da calha da Torre sobre a malha da escadaria.

---

## 12. Escalada e robô

### Carga

| | P | M | G |
|---|---|---|---|
| Tempo (pin do dono) | 100 s | 140 s | 180 s |
| Provas por contrato, valor inicial | **14** | **18** | **23** |
| Teto do estudo | ~15 | ~20 | ~26 |
| Por onda | 8 + 6 | 6 + 5 + 7 | 11 + 12 |
| Estimativa do robô, **conta de papel** | ~80 s (80%) | ~110 s (79%) | ~146 s (81%) |
| Meta | 70–85% | 70–85% | 70–85% |

- **De onde vem a estimativa:** o robô r23 da Torre gasta de 5,1 a 6,9 s por prova, com o caminho. Usei 5,5 / 5,8 / 6,2 s por prova (a Mansão anda mais a cada tamanho) e 3 s por porta que abre. É conta, não medida.
- **Por que começo abaixo do teto do estudo:** a Torre G só fechou em 70–85% com 17 provas (D042). A Mansão é mais plana (um andar de 3 m), então aguenta mais, mas não 26 de saída.
- **Se o robô fechar abaixo de 70%:** a carga sobe em **camada**, nesta ordem: 1) mais um objeto cruzado no par (G); 2) mais um guardar que cruza andares (M); 3) o conserto que destrava. Só depois, +1 prova por onda.
- **Se fechar acima de 85%:** tira-se primeiro uma prova de fogo do escritório (a mais cara: ~9–10 s) e depois uma mancha por onda.
- Dentro da onda, as provas se dividem entre as zonas da ala com diferença de no máximo 1 (as duas margens da cozinha; os dois andares da coluna; as duas alas do par).

### O que o robô precisa saber fazer antes de o greybox ser mostrado
1. **Portas de ala:** ligação com `requer` (a onda), como o atalho do selo. Ele espera o aviso andando até a porta.
2. **Dois andares e duas escadas:** `andares` e `ligacoes` como na Torre (já existe), agora com 2 ligações para o mesmo andar; ele escolhe a mais curta.
3. **Quatro ralos com filtro:** escolhe o ralo aberto mais perto; não mira o repuxo.
4. **Destravamento:** conserta o aparador ou a bomba antes do verbo que depende deles.

### Testes nomeados

| Teste | O que prova |
|---|---|
| `mansao_onda_fecha` | fechar a última prova da onda dispara o aviso de 3 s e abre a porta certa; nenhuma prova da ala seguinte responde antes |
| `mansao_onda_teto` | com provas sobrando, a porta abre no teto; o que sobrou continua trabalhável e o progresso fica |
| `mansao_onda_cordao` | o cordão antecipa a ala com o mesmo aviso (se o cordão entrar) |
| `mansao_porta_jogador_no_vao` | jogador e objeto no vão na hora de abrir: ninguém é empurrado; o objeto vai com "puf" |
| `mansao_pia_filtra`, `mansao_boca_filtra`, `mansao_tanque_filtra` | o que não é resto volta em ≤ 2 s; o artefato quebra |
| `mansao_tanque_repuxo` | resto no repuxo volta à borda do lado de quem jogou; fora dele, some |
| `mansao_escadas10` | escadaria e escada de serviço, 10 subidas e descidas cada, sem travar; inclinação medida ≤ 37° |
| `mansao_fogo_viagem` | escrivaninha → lareira → escrivaninha em ≤ 11 s, com as bombadas |
| `mansao_laco` | salão → hall → escritório → escada de serviço → cozinha → salão, andável nos dois sentidos, com o tempo de cada rota |
| `mansao_destrava` | guardar antes do conserto mostra o aviso; depois aceita; o gerador nunca emite 2 destravamentos nem a bomba no P |
| `mansao_artefato_casa` | o artefato vai da escrivaninha ao portão sem quebrar; o corrimão barra quem o carrega |
| `mansao_marcos` | captura da porta de cada ala: o ralo dela está iluminado e no quadro |
| `mansao_escondidos` | os 2 são alcançáveis e não contam como prova |
| Tabela do robô | 3 acontecimentos × P/M/G, 2 rodadas, 0 erros, 70–85% |

Evidência em `evidencias/greybox/` e tabela em `niveis/mansao.md`, como na Torre. Sem a tabela, o nível não passa do greybox (regra 14) e o estado é `BLOCKED` para o QA.

---

## 13. Riscos

| # | Risco | O que pode dar errado | Saída |
|---|---|---|---|
| 1 | **O Porto ainda não está escrito** | a ala de superfície traduz uma regra que o jogador talvez não tenha aprendido assim. Se o porto-r1 fechar a devolução como ciclo de maré, o repuxo fixo é "parecido, mas outro" | a Mansão usa só o que o estudo garante (ralo enorme, joga de longe, a mira importa). Quando o porto-r1 existir, conferir esta ala contra ele antes do greybox do G. O pátio é a última peça a construir |
| 2 | **Onda vira espera** (o erro do Relógio de Flores r1) | o jogador para diante da porta | 3 s de aviso, porta a ≤ 10 m, teto e cordão. Telemetria: parado diante de porta < 3 s por contrato |
| 3 | **A última mancha segura a casa** | caça ao pixel antes de a ala abrir | o "ding" a 96% do FEEL, o teto e o cordão |
| 4 | **Pátio lido como "o jardim de novo"** | reskin do pátio da Torre (o dono já mudou aquele jardim de lugar uma vez) | pedra, água parada, carruagem, sem sebe, sem canteiro, sem ciclo. Planta só como vista atrás do portão. Conferir numa miniatura lado a lado com o pátio da Torre (I10) |
| 5 | **Verde contra verde** | gosma verde-limão no lambri verde-garrafa: só 58° de matiz. Passa pelo valor (ΔL* ~38), mas é a margem mais curta da I8 | medir com a luz do jogo, nos dois estados do lustre; se falhar, a gosma de parede só nasce sobre madeira ou mármore |
| 6 | **Mansão × Porto na miniatura** | verde-garrafa e verde-mar ficam a ~42° de matiz: no limite da I10 | manter o valor escuro (L* ~18) e o ouro; a água do tanque em azul-luar |
| 7 | **Sala escura com o lustre arriado** | prova some antes do conserto | a lareira segura o salão sozinha; contraste medido nos dois estados |
| 8 | **Bomba quebrada esconde a regra da cozinha** | sem água correndo, a linha não se reconhece em 2 s | a bomba só quebra no M e no G, depois de o P mostrar a pia; é a 2ª leva e o primeiro conserto a cortar |
| 9 | **Lareira longe demais do escritório** | a viagem de ~9–10 s com 2 papéis come 20 s de 140 | no máximo 2 provas de fogo lá em cima; é a primeira carga a sair se passar de 85% |
| 10 | **Prazo** | a Mansão está marcada para 11/12 e é o cenário com mais alas: 4 ralos, 2 escadas, portas com estado, 7 peças do Meshy | ordem de corte: (1) bomba d'água; (2) corrimão; (3) cordão; (4) cenografia de prioridade 2; (5) o pátio vira só a chegada, sem provas, e o G fica com 3 alas em 2 ondas (salão + cozinha → hall/escritório). **Nunca cortar:** as ondas com aviso e teto, os filtros dos ralos, o robô |
| 11 | **Custo no Web** | o G tem 4 alas carregadas e água em 2 lugares | luz de ala fechada desligada; medir draw calls e ms por quadro do G no build Web antes da arte final |
| 12 | **Narrativa com 5 capítulos** | `narrativa-r3.md` tem arco para 3 capítulos e o final; o capítulo 3 termina com o Barão preso. Quem assina o sinistro da Mansão? | a fase não depende disso (o segurado é "a casa do Barão"). A narrativa decide se assina o Barão solto, o mordomo por procuração ou ele da cadeia. Fica aberto para a skill dona |
| 13 | **Regras novas fora do GDD** | onda, par e filtros dos ralos são regras | Change Request ao GDD antes do greybox (regra 11 do laboratório) |

---

## 14. Decisões tomadas sem o dono (para ele confirmar na volta)

| # | Decisão | Recomendado porque | Alternativa |
|---|---|---|---|
| 1 | **O P já tem duas alas** (Salão + Cozinha), e não só o salão do `ROTEIRO.md` | a ideia do capítulo é juntar; uma ala só seria a Forja de casaca | P só com o salão, em 2 ondas de acontecimento |
| 2 | **O G não tem jardim.** O exterior é o Pátio das Carruagens, com o espelho d'água; o jardim formal é só vista | o estudo e a `torre-r1` já apontavam o reskin; o dono já rejeitou um jardim uma vez (D048) | G com outra sala interna (adega) e nenhum exterior |
| 3 | **A onda abre quando a ala fecha**, com teto de relógio e cordão para antecipar | sem teto, uma mancha prende a casa; sem cordão, quem joga bem não escolhe nada | abrir só por tempo, como horário do baile |
| 4 | **A torção do G é o par** (duas alas por onda, com objetos trocados de ala) | junta de verdade e não ensina verbo | 3 ondas simples no G, sem torção |
| 5 | **Um acontecimento por contrato, como sempre** (D008, D055). Misturar ataques por onda ("todos os desastres juntos") fica para depois do greybox | seria a segunda regra nova do G e multiplica a tabela do robô | cada onda com um ataque diferente no contrato final |
| 6 | **Não há fogo no escritório nem no pátio;** a lareira do salão é o fogo da casa | é a viagem da Torre e o ponto da Forja na mesma peça, e economiza um asset | uma salamandra no escritório |
| 7 | **O ralo da coluna é o monta-pratos**, encostado na parede entre a cozinha e o escritório, e não no meio do hall | a função manda (o prato sobe da cozinha); nada se move (a cabine fica parada no porão) | um duto de roupa suja |
| 8 | **A devolução do pátio é o repuxo fixo**, sem vento nem maré | não copia o Porto e não tem ciclo para esperar | sem devolução nenhuma: o tanque só engole |
| 9 | **O crachá do estagiário não aparece na fase;** só os copinhos de café, sem destaque. A revelação é na pausa, com ou sem o artefato entregue | D026 e D030 | o crachá como artefato do G |
| 10 | **A Mansão não depende do ataque Armação** | a crítica o adiou; a casa já tem o lugar dele (o escritório) | estrear a Armação junto |
| 11 | **Contagem inicial 14 / 18 / 23**, abaixo do teto do estudo | a Torre G só fechou com 17 | começar em 15 / 20 / 26 e cortar |
| 12 | **O jogador nasce dentro do salão,** e no G a porta da frente abre com o par 2 | o pátio é ala com provas; não pode ser atravessado antes | entrar pela porta de serviço, pela cozinha |

---

## 15. Conferência contra as 14 regras do estudo

Feita depois de escrever. Onde falhou na primeira passada, o texto acima já está corrigido e a correção está anotada.

| # | Regra | Estado | Onde está no texto e o que foi corrigido |
|---|---|---|---|
| 1 | Uma ideia de espaço, numa frase | **passa** | §1: casa de alas que abre em ondas |
| 2 | Tabela contra os anteriores, ≥ 3 de 4 linhas diferentes | **passa** | §1: formato, ralo, queima e volta diferem dos 4. No tamanho P ela usa regras da Forja e do Moinho de propósito, mas a planta é outra (alas com porta, bancada em vez de canal) |
| 3 | P apresenta, M desenvolve, G torce; no máximo 1 regra nova por tamanho; a torção do G anterior não volta | **passa** | §5: P = a onda; M = nenhuma; G = o par. O Relógio de Flores não volta. *Corrigido:* a 1ª versão punha no G o par **e** um ataque por onda; o ataque misto saiu (decisão 5). O cordão é parte da onda desde o P, não regra do M |
| 4 | A regra do lugar muda ≥ 4 de 6 verbos | **passa** | §6: jogar fora, guardar, queimar e artefato. Esfregar declarado fraco, consertar médio |
| 5 | Tempo fixo; espaço novo com menos provas; robô em 70–85% | **passa no papel, não medido** | §12: 100/140/180 s; 14/18/23; a densidade cai de 0,16 para 0,11 prova/m². Só o robô confirma |
| 6 | Duas rotas da porta ao ralo, com custos diferentes; a longa nunca fecha | **passa** | §5: mesa de banquete (~7 ou ~10 m); duas margens da cozinha; escadaria ou escada de serviço na subida, que é o eixo caro; dois lados do tanque. *Corrigido:* o salão não tinha obstáculo e a subida tinha rota única; entraram a mesa e a escada de serviço |
| 7 | Toda sala do M e do G tem 2 saídas ou atalho | **passa** | Salão: 3 portas. Cozinha: salão, escada de serviço, beco (G). Hall: salão e escadaria. Escritório: escadaria e escada de serviço. Pátio: porta da frente e beco |
| 8 | De qualquer ponto, um marco visível ou a 1 curva | **passa no papel** | §3 e §10: o ralo de cada ala é o foco iluminado dela; nada passa de 1,0 m de altura no meio das salas; do mezanino vê-se o hall e a porta do salão. Escada de serviço e beco ficam a 1 curva. `mansao_marcos` confere em captura |
| 9 | Todo efeito avisa com imagem e som, ≥ 2 s antes, na mesma ordem | **passa** | §4: sineta 3D na porta, lâmpada no quadro, chave e faixa de luz, 3 s, sempre nessa ordem. O repuxo é fixo, visível e sonoro o tempo todo. *Corrigido:* o quadro de campainhas era candidato a conserto vivo; saiu, porque quebrado apagaria o aviso |
| 10 | Nada que se move recebe objeto | **passa** | A porta abre para longe e o objeto no vão vai com "puf". A cabine do monta-pratos não se move. O lustre sobe sem tocar em nada. *Corrigido:* a 1ª ideia para a coluna era o elevador de pratos em movimento; virou duto com a cabine parada |
| 11 | O erro custa tempo ou valor; nada desfaz trabalho fechado | **passa** | Onda nova é sempre ala nova; o teto não tira nada; o repuxo devolve (tempo); o artefato quebrado vale metade |
| 12 | Fogo e ralo têm razão de estar ali | **passa** | Lareira no salão, fogão e pia na cozinha, monta-pratos entre cozinha e escritório, tanque no pátio das carruagens. Sem fogo no arquivo nem no pátio |
| 13 | Andar novo com razão própria e descida rápida | **passa** | O escritório tem a escrivaninha (artefato), a estante, a papelada (só nasce lá) e a boca de cima. Desce-se em 1,3 s pela escadaria, direto à porta do salão, ou pela escada de serviço. O corrimão é extra |
| 14 | O robô prova o nível, inclusive o vertical | **passa como condição, não cumprida ainda** | §12: 4 capacidades novas do robô, 14 testes nomeados e a tabela 3 × 3 antes de o greybox ser mostrado. Até lá, o estado é proposta |

**Resultado:** 14 de 14 no papel. Duas dependem de medida que ainda não existe (5 e 14) e uma de captura (8). Quatro foram corrigidas durante a escrita (3, 6, 9, 10).

### Conferência contra os erros da Torre r1 (`critica-torre-r1.md`)

| Erro da Torre r1 | Na Mansão |
|---|---|
| A frase da ideia não fechava nas contas | os custos estão em segundos: escadaria 1,3 s, viagem do fogo ~9–10 s, artefato de ~5 a ~11 s |
| "Leve tudo numa ida só" (impossível) | o texto diz "uma viagem por objeto"; no máximo 2 papéis lá em cima |
| Ralo sem regra para o que não é resto | tabela de filtro para os 4 ralos e o repuxo (§3) |
| O "aha" acontecia fora da vista | toda mudança acontece na frente do jogador: a porta que ele espera, a peça que ele martelou |
| O atalho ajudava na direção barata | a segunda rota é de **subida** (escada de serviço) |
| Peça de fogo que some entre um tamanho e outro | os fogos ficam no mesmo lugar em P, M e G |
| Efeito que faz esperar | aviso de 3 s com a porta a ≤ 10 m; teto; cordão; meta de telemetria |
| Duas regras num evento só | a onda tem um gatilho (fechou) e uma rede de segurança (teto); o cordão é o mesmo evento chamado à mão |
| Altura que esconde o marco | nada acima de 1,0 m no meio das salas; janelas altas não mostram o pátio |
| Objeto largado no que se move | caso de borda escrito e testado (`mansao_porta_jogador_no_vao`) |
| Tabela de verbos inflada ("6 de 6") | 4 fortes, 1 médio, 1 fraco, declarados |
| Robô que não sobe | o robô vertical já existe; a lista do que falta está na §12 |
| Conceito de um cenário mudando outro | este documento não mexe em nenhum outro nível; a mudança no `ROTEIRO.md` está como decisão 1, para o dono |

---

## Perguntas ao dono (quando voltar; a recomendada primeiro)
1. O P pode ter duas alas (salão e cozinha)? **Recomendado: sim.**
2. O exterior pode ser o pátio de pedra com o espelho d'água, com o jardim só de vista? **Recomendado: sim.**
3. O cordão da campainha (chamar a ala antes da hora) entra? **Recomendado: sim, se o prazo deixar.**
4. No contrato final, cada onda pode trazer um ataque diferente ("todos os desastres juntos")? **Recomendado: depois do greybox, se a casa já fechar em 70–85%.**

## Plano de validação (depois de jogar, sem induzir)
- Perguntas: "O que fez a porta abrir?" · "Como você sabia qual porta ia abrir?" · "Para onde foi o lixo em cada sala?" · "Em algum momento você ficou parado esperando?" · "Por onde você subiu para o escritório? Por quê?" · "O que a água do pátio fez com o que você jogou?"
- Telemetria: segundos parado diante de porta fechada (< 3 s por contrato); quantas ondas abriram pelo teto (se > 50%, a carga da onda está alta); uso do cordão (< 10% = invisível); restos jogados no repuxo (> 30% = a devolução não se lê); qual escada foi usada na subida (uma só com > 90% = a outra é enfeite).

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-25 | Primeira versão | D063: fazer os 2 cenários que faltam |
