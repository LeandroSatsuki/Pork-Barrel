# Porto r2: o mar inteiro, depois da crítica (contrato de construção do cenário 4)

Substitui o `porto-r1.md`. Aplica as 8 mudanças obrigatórias de `critica-porto-r1.md` (nota 6/10, ENTRA SE, 1 veto), na ordem, cada uma com o seu teste. Onde a crítica recomendou um vetor, segui o recomendado (D063).
Estado: **conceito, no papel.** Nada foi construído nem jogado. Toda distância de rota abaixo já vem multiplicada por 1,5 (o que a Torre mediu contra a reta), e mesmo assim só vale quando o robô medir.
O que fica do r1 e a crítica elogiou: a função do lugar (carreira, breu do calafate, coca encalhada), o galpão de duas naves, o barco que não balança, nenhuma barreira que se mexe.

## 0. O que mudou do r1 para o r2
| # | Mudança obrigatória | O que o r2 faz | Teste |
|---|---|---|---|
| 1 | O mar não transporta (veto) | **Devolvido ao remetente:** o que o mar recusa volta ao ponto de devolução mais perto de **onde saiu da mão**, e volta molhado | `porto_mar_nao_e_correio` |
| 2 | Maré booleana na regra, contínua na imagem | o baixio é um **patamar plano**; a regra vira no instante em que a água cruza o patamar; a régua anda os 20 s inteiros | `porto_virada_exata`, `porto_devolucao_8` |
| 3 | O fogo não fica de porta fechada | **a maré não tranca nada: ela muda o preço e o alcance.** O breu fica acima da cheia; debaixo d'água tudo custa o dobro | `porto_fogo_espera` |
| 4 | A rajada sai | o G torce com **"a altura dá alcance"**: a coca está encalhada no baixio e só do castelo de proa o arremesso reto alcança o canal na baixa | `porto_conves_le_mare`, `porto_alcance_altura` |
| 5 | Números da realidade | provas ~12 / ~15 / ~17; carroça do G no portão do cais; rotas ×1,5 | `porto_robo_PMG` |
| 6 | Contra o Relógio de Flores e contra a água do Moinho | linha "regra de tempo" na tabela; outra cor, outra técnica e outro comportamento de água | `porto_agua_x_moinho` |
| 7 | Legibilidade medida antes da arte | três capturas medidas e nenhuma parede invisível | `porto_lama_legivel`, `porto_cores_prova`, `porto_sem_parede_invisivel` |
| 8 | Corte de escopo no contrato | P e M em ~5 dias de programador; o G é segunda entrega; assets marcados "nesta rodada / G / depois" | seção 10 e Change Request no GDD |

## 1. A ideia em uma frase
**O Porto é uma superfície que muda de tamanho: a maré nunca tranca nada, ela muda o que você alcança e quanto custa. Na cheia o mar chega à borda e leva de qualquer lugar; na baixa ele fica a 7,5 m e só o braço bom, a vala ou a altura chegam lá.**

Linha da ficha do contrato (EN primeiro; PT sem acentos): `High tide takes. Low tide burns.` (32 caracteres) · `Mare cheia leva. Baixa queima.` (30)

### Contra os cenários que já existem
| | Forja | Moinho | Torre | **Porto** |
|---|---|---|---|---|
| Formato | sala quadrada fechada | salão comprido cortado pelo canal | andares redondos em volta de um poço | **galpão de duas naves com varanda sobre o mar, cais comprido e um convés** |
| Ralo | um ponto | uma linha fixa, corrente | um anel por andar | **uma área cuja borda anda: encosta no cais (cheia) ou fica a 7,5 m (baixa)** |
| Queima | a fornalha (o próprio ralo) | estufa no fundo | atanor no alto, uma viagem por objeto | **caldeira de breu no pé da carreira: sempre acesa; na cheia custa o dobro** |
| Guardar | painel e armário | estante e painel no celeiro | estantes em 2 alturas, cruza andares | **terminar a descarga: a carga anda para a terra; a marca pintada diz o lugar** |
| Volta | em torno da sala | escolher a margem, cruzar nas tábuas | subir é caro, descer é barato | **escolher o ponto de arremesso: a borda, a varanda, a vala ou (G) o alto do barco** |
| **Regra de tempo** | nenhuma | nenhuma | **Relógio de Flores: tranca um canteiro por 15 s** | **Maré: não tranca; troca preço e alcance a cada 20 s** |
| Atmosfera | fogo, ferro, anoitecer | madeira clara, farinha, manhã | noite, lua fria, índigo | **tarde nublada, verde-mar, tábua cinza de sal, lona creme, vermelho de boia** |

### Contra o Relógio de Flores (mudança 6)
| | Relógio de Flores (Torre G) | Maré (Porto) | Difere? |
|---|---|---|---|
| Ciclo | fixo, 15 s por passo | fixo, 20 s por passo | não |
| Aviso | 3 s, 3 sinais | **relógio no mundo o tempo todo** (régua que anda 20 s, faixa vermelha no limiar) + 3 s de sinal | **sim** |
| Efeito | **tranca** as provas de um canteiro | **não tranca nenhuma prova.** Muda a distância até a água e o preço do que está embaixo dela | **sim** |
| Progresso | guardado enquanto trancado | não se aplica: nada fica trancado | **sim** |
| Jogada | "o canteiro dormiu, vou fazer outra coisa" | "pago o dobro agora ou espero 9 s?" e "daqui eu alcanço?" | **sim** |
| Onde | um terraço | o mapa todo, desde o P | **sim** |
| Robô | lê quem dorme e desvia | compara preços: custo de agora × custo de esperar | **sim** |

Difere em 6 de 7 (a crítica pedia ≥ 2 de 5). **O que o Porto tem que não é relógio: o alcance.** A pergunta do jogador deixa de ser "que horas são?" e passa a ser "de onde eu jogo?".

### Contra o Moinho (mudança 6)
| | Água do Moinho | Água do Porto |
|---|---|---|
| Cor | canal claro `#3a7e88` | **mar escuro `#16343c` no fundo e `#2a5a5c` no raso, com faixas de espuma creme `#d8d0ba`.** O `#3a7e88` não entra na água; fica só na tinta das paredes |
| Técnica | textura que rola em 3 quadros ao longo do canal | **plano de cor por vértice, sem textura rolando;** 3 faixas de espuma que andam **para a borda** e somem; o movimento principal é vertical |
| Comportamento | corre a 1,5 m/s e **carrega** o resto à vista até a roda | **não corre:** o resto afunda onde caiu, com um respingo. Quem se mexe é o nível |
| Relação com o jogador | atravessa-se em 2 tábuas | ninguém atravessa; fica toda de um lado |
| Teste | `porto_agua_x_moinho`: captura lado a lado com a luz do jogo; matiz ou L* da massa de água a ≥ 25 de diferença | |

**A grade não repete a tremonha.** A tremonha é um 2º ralo com filtro de tamanho, que entala por erro do jogador. A grade do Porto é um **portão para um lugar**: consertada, abre a **varanda de carga**, de onde o arremesso reto alcança o canal. Não é ralo, não filtra, não entala.

## 2. Para que serve o lugar
- **Para que existe:** porto pequeno de maré. O barco chega, o guindaste tira a carga, a carga é marcada no cais e dorme no armazém até a carroça levar.
- **O que entra e o que sai:** a carga vem do mar para a terra. **O lixo faz o caminho contrário.** Guardar empurra para a terra; jogar fora empurra para a água.
- **O que já aconteceu:** a coca chegou pesada demais para a maré do dia e **encalhou no baixio** ("Maré de Azar"). A descarga ficou pela metade. Por isso há carga no convés, no cais e no armazém, e por isso o barco não se mexe.
- **Frase de ficção da devolução** (pergunta da crítica): *a enchente varre para a borda o que encontra no seco; o que cai em água já funda, afunda.*

| Peça | Função real | O que dá à planta |
|---|---|---|
| Armazém | guardar carga entre o barco e a carroça | galpão com porta de terra (sul) e vão de carga (norte) |
| **Varanda de carga** | plataforma do pau de carga, por onde a carga entra do bote | 5 × 2 m para fora do vão, sobre o baixio: o ponto de arremesso do armazém |
| **Carreira** | rampa onde o bote é calafetado no seco | desce 0,8 m para dentro do mar; ali fica o breu, **o fogo do Porto** |
| Cais | onde o barco encosta | faixa de 16 × 4 m paralela à água |
| Trapiche e coca (G) | passarela e barco de carga | convés a 1,2 m, castelo de proa a 1,6 m: o ponto mais alto do mapa |
| Régua de maré e boia | dizer ao piloto onde há fundo | **o relógio do jogo** |

### Planta (proposta; x cresce para leste, −z é o mar, y = 0 é o piso do cais)
```
 N (-z)   ~~~~~~~~~~~~~~ CANAL FUNDO (sempre leva) ~~~~~~~~~~~   o canal dobra
 ^        ~~~~ (boia) ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~\    para o largo
 |        ............|vala|...............................  \   (6,8 m da proa)
          ... BAIXIO .|    |......... BAIXIO ..............   +-+ +----+
          (patamar    |    |  (patamar plano)                 |T| |proa|
           plano)     +----+                                  |R| |COCA| baixio
          +varanda-+  |CAR-| regua                            |A| |    |
     +====|==vao===|==|REI-|+------------ CAIS ---------------+-+ +----+
     | NAVE DE CARGA o|RA  ||  banca   caixotes   varal  guindaste |
     +===porta=======-+----++-------------portao-------------------+
          carroca (P, M)     RUA (passagem lisa)   carroca (G)
```
| Lugar | x | z | y | Área |
|---|---|---|---|---|
| Nave de carga | −10 .. −2 | −3 .. 3 | 0 | 48 m² |
| Nave da carreira (2 pilares em x −2) | −2 .. 2 | −3 .. 3 | 0 | 24 m² |
| Varanda de carga | −8,5 .. −3,5 | −3 .. −5 | 0 | 10 m² |
| Carreira (rampa de 11°) | −2 .. 2 | −3 .. −7 | 0 → −0,8 | 16 m² |
| Vala do bote (sempre com água) | −0,6 .. 0,6 | −7 .. −10,5 | fundo −2,8 | — |
| Cais | 2 .. 18 | −3 .. 1 | 0 | 64 m² |
| **Baixio: patamar plano** | −10 .. 30 | −3 .. −10,5 | **−1,0** | não se pisa |
| Canal fundo | começa em z −10,5 (7,5 m da borda); a leste de x 12 ele dobra para o largo | | fundo −2,8 | não se pisa |
| *G:* trapiche | 15,6 .. 18 | −3 .. −11 | 0 | 19 m² |
| *G:* coca, meia-nau | 18,4 .. 22,8 | −4,5 .. −10,5 | 1,2 | 26 m² |
| *G:* coca, castelo de proa | 18,4 .. 22,8 | −10,5 .. −13 | 1,6 | 11 m² |

Área seca: **P 82 m², M 146 m², G 202 m².**

## 3. Mudança 1 (veto): o mar não é correio
**Regra: devolvido ao remetente.**
- **O mar só leva restos.** Qualquer outra coisa que caia na água ou na lama (objeto de fogo, de guardar) volta em 3 s.
- **Volta para onde saiu.** Cada objeto arremessado guarda o **ponto de devolução mais perto de onde saiu da mão**, e é para lá que volta. Jogar nunca encurta caminho, por construção.
- **Volta molhado.** O objeto de fogo molhado pinga à vista e pede **o dobro de bombadas** (16). "Molhado não pega fogo" se lê sozinho. O objeto de guardar volta sem pena extra: os 3 s e o pegar de novo já são o custo.
- **O artefato na água quebra** (metade do valor) e os cacos voltam ao mesmo ponto de onde saiu. Não encurta a entrega.
- **O resto que cai na lama** (baixa) fica à vista e, na virada para a cheia, volta ao ponto de devolução do remetente, seco e com o mesmo valor.
- **Pontos de devolução:** um quadrado de corda pintado de vermelho no chão, encostado na borda e **fora de toda passagem**. P: 2 (varanda, lado da carreira). M: + 2 no cais. G: + 1 no trapiche e 1 no convés. Cada um tem 4 lugares marcados; o 5º objeto em diante espera sem corpo físico e aparece quando um lugar vaga.

**Teste `porto_mar_nao_e_correio`:** o robô que joga na água todo objeto de fogo e de guardar não fecha **mais de 5 pontos abaixo** do robô que carrega, nos 3 tamanhos (a conta diz que fecha pior). O artefato quebrado no mar reaparece a ≤ 2 m de onde foi jogado.

## 4. Mudanças 2 e 3: a maré que não tranca
### 4.1 A regra
| | **Cheia** | **Baixa** |
|---|---|---|
| O baixio | água: **qualquer borda leva** | lama: a água está a 7,5 m da borda |
| Jogar fora | de onde você está | arremesso longo, varanda, vala (ou, no G, o castelo de proa) |
| O que está abaixo da linha da maré (breu, maresia, bote) | **custa o dobro**, com os pés na água | preço normal |
| Nada | fica trancado | fica trancado |

Em uma frase para o jogador: **"Cheia: o mar vem buscar. Baixa: o fogo fica barato."**

- **Ciclo:** 40 s fixos, 20 + 20. **O contrato começa na cheia:** o primeiro resto jogado some com moedas (meta do FEEL: primeira moeda em 10 s). A regra não depende de o contrato terminar numa fase certa, então o sino, um relógio de 2:30 ou um upgrade de tempo não quebram nada.
- **Booleana na regra:** `mare_leva` vira no **instante exato** em que o nível cruza o patamar (y −1,0). Como o baixio é plano, ele alaga ou seca inteiro de uma vez. O que decide é **a fase no instante em que o objeto toca o chão**, nunca a profundidade.
- **Contínua na imagem:** o nível nunca para. Baixa: sobe devagar de −1,9 a −1,1 pelas estacas e pela margem do canal. Cheia: vai de −1,0 a −0,3 e volta.
- **O relógio no mundo (quanto falta):**
  1. a **régua de maré**: uma marca que anda os 20 s inteiros, com uma **faixa vermelha no limiar**. A distância da marca até a faixa é o tempo que falta. Há duas réguas: no canto da carreira e na ponta leste do cais, para ninguém ficar de costas para as duas;
  2. a **boia**: deitada na lama (baixa) ou em pé (cheia), e a corrente dela estica à medida que a virada chega;
  3. o **som das ondas**: perto na cheia, longe na baixa.
- **Aviso de 3 s, 3 sinais, sempre nesta ordem:** o sino da boia (2 curtas = vai encher; 1 longa = vai vazar) → a marca da régua pisca sobre a faixa vermelha → as gaivotas levantam da lama ou pousam nela.
- **A fronteira da água se vê:** o canal é mais escuro e tem uma fileira de estacas com fita vermelha na beira. "Além das estacas, o mar leva sempre."

### 4.2 O fogo: preço, não porta (vetor B da crítica)
- A **boca da caldeira** fica num tripé, 0,4 m acima da linha da cheia. **O breu está sempre aceso.**
- Na cheia a brasa fica **abafada**: fumaça branca e baixa, pés na água (0,5 m), **16 bombadas em vez de 8** (~5 s em vez de ~2,5 s).
- **A mesma regra vale para tudo o que a cheia cobre:** a maresia da carreira sai na metade da velocidade e o bote pede o dobro de pregos. Uma frase só: *debaixo d'água custa o dobro*.
- **Pior caso de espera obrigatória: 0 s.** Nada depende de esperar.
- **Pior caso de custo:** +2,5 s por objeto de fogo queimado na cheia. Com o dragão no P (2 objetos de fogo), o jogador que ignora a maré paga **+5 s em 100 s**.
- **A decisão que existe o tempo todo:** a régua diz quanto falta. Se faltam 4 s para a baixa, esperar é melhor; se faltam 15 s, pagar o dobro é melhor. O ponto de troca fica perto de **3 s por objeto**.
- **Limite em segundos (troca o "20% das provas" do r1, que não fechava: 3 de 14 eram 21%):** o trabalho que a cheia encarece soma no máximo **12 s no P, 15 s no M e 18 s no G**, contado com o dragão, que é o pior caso. No P: 2 fogos (5 s) + maresia (1,5 s) + bote, quando sorteado (3,2 s) = 9,7 s.

### 4.3 Os restos: três preços na baixa
| Saída na baixa | Custo | Risco |
|---|---|---|
| **Arremesso longo** da borda (≥ 10 m/s, ~20° acima) | 0 s de caminho | cair na lama: volta na cheia ao ponto do remetente |
| **Varanda de carga** (2 m para fora: o canal fica a 5,5 m; o arremesso reto de 6,2 m alcança) | ir até o armazém | nenhum |
| **Vala do bote**, no pé da carreira | até ~10 s de ida e volta do extremo leste do cais (rota ×1,5) | nenhum |
| Segurar para a cheia | pegar duas vezes (~1,5 s por resto) e lembrar | o relógio acabar com a pilha na borda |

- **Conta do alcance (papel; medir em `porto_alcance_altura`):** mão a 1,3 m do piso, patamar 1,0 m abaixo: queda de 2,3 m, 0,69 s no ar, **6,2 m** a 9 m/s. Canal a 7,5 m: o clique reto cai **1,3 m antes**. Se a medida não bater, mexe-se na distância do canal, não na física.
- **O que nunca acontece:** nenhuma prova trancada; nenhuma barreira que se mexe; o jogador nunca é empurrado nem levado (a água no pé da carreira não passa de 0,5 m); o mar nunca devolve o que já levou; a devolução nunca cria prova nem tira valor de resto; nenhum ciclo é sorteado.

**Testes:**
- `porto_virada_exata`: restos lançados para cair 0,5 s antes e 0,5 s depois de cada virada têm o resultado certo em **10 de 10**.
- `porto_devolucao_8`: 8 restos na lama voltam aos pontos de devolução; **nenhum corpo fica em passagem** e `porto_rampas10` passa com eles lá.
- `porto_fogo_espera`: nas 18 rodadas do robô, **≤ 5 s parado com fogo na mão**; um cenário de laboratório entrega um objeto de fogo aos 100 s do M (cheia) e mede: o robô queima na hora, em ≤ 6 s de gesto, com **0 s de espera**.

## 5. Mudança 4: o G torce com a altura
**A rajada saiu inteira** (cone, atiçar, flâmula como sistema, tabela de 4 estados).

- **A causa foi resolvida na planta:** a coca não está mais na beira do canal. Ela está **encalhada no meio do baixio**. Na baixa fica cercada de lama; na cheia, de água. O convés não tem nenhum lado de água permanente.
- **Regra nova do G, uma só: a altura dá alcance.**
  | De onde se joga (baixa, arremesso reto de 9 m/s) | Altura da mão sobre o patamar | Alcance | Canal a | Resultado |
  |---|---|---|---|---|
  | Borda do cais | 2,3 m | 6,2 m | 7,5 m | cai na lama |
  | Varanda de carga | 2,3 m | 6,2 m | 5,5 m | alcança |
  | Meia-nau da coca | 3,5 m | 7,6 m | ≥ 9 m | cai na lama |
  | **Castelo de proa** | 3,9 m | 8,0 m | **6,8 m** | **alcança, com 1,2 m de folga** |
- **O que se faz no convés e não no cais** (pergunta da crítica): **mirar de cima.** O castelo de proa é o único ponto do G de onde o clique reto vence a maré baixa, e a meia-nau dá ao arremesso com impulso mais folga que o cais. O convés deixa de ser só uma fonte de lixo e vira o lugar de onde se joga.
- **É a mira de volta** (o estudo: "a mira passa a importar"; o dono: "devolvem o que você jogou mal"): na baixa, quem joga torto ou fraco do convés recebe o lixo de volta no ponto de devolução do convés, na cheia seguinte.
- **Subir ao castelo:** degrau de 0,4 m (pulo de mãos livres) ou a rampa lateral de 0,9 m (quem carrega o artefato ou o Balde). Sem pulo obrigatório.
- **Castelo de popa, vento e pato:** cortados.
- **No convés não há fogo.** Objeto de fogo desce à carreira: ~36 m de rota, ~8 s de ida. Por isso o queimar do G é ×0,5.
- **Duas pranchas** (mesma malha, 3,5 × 0,9 m, 19°): a da base do trapiche e a da ponta. Ressalva que fica da crítica: as duas saem do mesmo trapiche, e todo o G passa pela base dele (2,4 m de largura).
- **Restos do G:** divididos por área, com **no máximo 40% no convés** (eram 50–60%).

**Testes:**
- `porto_alcance_altura`: os 4 pontos da tabela, 10 arremessos retos cada, na baixa: 0/10, 10/10, 0/10, 10/10.
- `porto_conves_le_mare`: no G, o robô que ignora a maré no convés (joga reto da meia-nau a qualquer hora) fecha **pior** que o que lê (vai ao castelo na baixa ou segura para a cheia).

## 6. P, M e G
| | **P: o Armazém** | **M: + o Cais** | **G: + Trapiche e Convés (segunda entrega)** |
|---|---|---|---|
| Papel | **apresenta** a maré com dois pontos fáceis por perto (varanda e vala) | **desenvolve**: a mesma maré, com os pontos fáceis longe | **torce**: a altura dá alcance |
| Regra nova (uma só) | a maré (preço e alcance) | nenhuma. Peça nova: a grade da varanda | a altura |
| Área seca | 82 m² | 146 m² | 202 m² |
| Desníveis | carreira (−0,8 m) | idem | + convés (1,2 m) e castelo (1,6 m) |
| Tempo | 100 s | 140 s | 180 s |
| Provas | ~12 | ~15 | ~17 |
| Carroça | porta de terra (−6; 5,5) | porta de terra | **portão do cais (12; 3)** |

- **P ensina, nesta ordem:** 0–20 s (cheia): o resto jogado da varanda ou do topo da carreira some com moedas. Aos 17 s o sino toca; aos 20 s o baixio seca inteiro. 20–40 s (baixa): da varanda o clique reto ainda alcança; do topo da carreira, a vala; o breu fica barato. Aos 40 s o mar volta. No P a grade está sempre aberta.
- **M desenvolve:** o cais não tem varanda nem vala. Na baixa, cada resto do cais é uma das quatro saídas da seção 4.3. Guardar cruza salas (carga do cais → estrado do armazém; boia de vidro do armazém → varal do cais). **A grade da varanda** nasce emperrada no 1º contrato M do capítulo e depois só quando sorteada (no máximo 1 conserto que destrava por contrato).
- **A rua** (pergunta da crítica: "o que ela decide?"): nada. É passagem lisa, sem provas e sem fachadas novas nesta rodada. Serve de 2ª saída do cais (regra 7) e, no G, é onde fica a carroça.
- **Fileira de caixotes do cais** (0,40 m, de x 6 a x 11): **uma falha só**, em x 8,5. Quem tem as mãos livres pula em qualquer ponto; quem carrega o artefato dá a volta pela falha ou pelas pontas. Assim o pulo e o artefato diferenciam as rotas de verdade.
- **Artefato:** P nasce na nave da carreira; M no cais leste; G na meia-nau. No G, até a carroça do portão são ~27 m de rota: ~10 s a 2,7 m/s.

## 7. Como cada verbo muda (conta com número)
| Verbo | No Porto | Provas que a maré toca (dragão, P / M / G) | Força |
|---|---|---|---|
| **Jogar fora** | o alcance muda com a maré; no G, com a altura | 3 de 3 / 4 de 4 / 5 de 5 restos | **forte** |
| **Queimar** | sempre aceso; o dobro na cheia; molhado, o dobro | 2 de 2 / 2 de 2 / 2 de 2 | **forte** |
| **Esfregar** | a maresia da carreira custa o dobro na cheia | 1 de 4 / 1 de 5 / 1 de 5 | fraca |
| **Consertar** | o bote custa o dobro na cheia; a grade abre a varanda | 0–1 de 2 / 1–2 de 3 / 1–2 de 3 | fraca a média |
| **Guardar** | a carga anda para a terra; a marca pintada diz o lugar; jogado no mar, volta ao remetente | 0 | não muda pela maré |
| **Artefato** | cada vez mais longe; na água quebra e volta ao remetente | 0 | não muda pela maré |

**Conta honesta:** a maré muda **2 verbos com força e 2 por uma prova cada**. Passa na regra 4 raspando, como a crítica disse. A altura (G) muda **1 verbo**, o jogar fora, e não finjo outra coisa: ela se sustenta porque é o eixo do capítulo levado ao ponto mais alto do mapa, não um sistema novo.

## 8. Consertos vivos: 3 nesta rodada (eram 6)
Material do Porto (D046): corda, lona, ferro salgado, madeira molhada escura.

| Peça | Estragada | Consertada | Tipo |
|---|---|---|---|
| **Grade da varanda** (ferro salgado) | emperrada a meia altura; o mar à vista entre as barras; quem tenta passar vê "conserte antes" e a grade treme | sobe com um "clanc" de corrente e **abre a varanda**: destrava o jogar fora de lá, na baixa | **destrava** (M, G) |
| **Lampião** do cais e da parede (ferro, vidro) | apagado, torto | endireita e acende (emissivo, sem luz omni nova) | volta a funcionar |
| **Bote na carreira** (madeira molhada, breu) | rombo no costado | calafetado: o rombo fecha (troca de estado; ele não boia nesta rodada) | volta ao lugar |

- **Depois da jam ou na segunda entrega:** sino do cais, guindaste que gira (nesta rodada é peça parada), rede do varal, bote que boia.
- **Danos comuns trocam de pele:** mesa → banca de peixe; cadeira → barril com o aro solto; gaveta → arca de marinheiro; cofre → cofre da alfândega; porta → portinhola; prateleira → estrado; degrau → tábua solta do cais. Nenhum dano de chão na carreira, na varanda, nas pranchas nem no trapiche.

### Provas próprias do Porto
| Tipo | Prova | Onde | P / M / G |
|---|---|---|---|
| Esfregar | vinho derramado | armazém, junto dos barris | 1 / 1 / 1 |
| Esfregar | maresia (limo ocre) | carreira | 1 / 1 / 1 |
| Queimar | estopa com breu velho | nave da carreira | 1 / 1 / 1 |
| Jogar fora | espinha de peixe | banca do cais; convés no G | 0 / 1 / 1 |
| Guardar | caixote marcado → pilha do guindaste | convés | 0 / 0 / 1 |
| | **Soma** | | **3 / 4 / 5** |

- Nenhuma prova do acontecimento nasce abaixo da linha da maré (brasa, goteira, pegada e grude ficam no seco).
- **Cores (mudança 7):** as provas são vinho `#8e1e3a` e ocre. O vermelho de boia fica **só** na régua, na boia, nas fitas das estacas e nos pontos de devolução. **As marcas dos caixotes passam a preto-breu**, para o vermelho não virar enfeite.

### Escondidos (2 lugares fixos, tom da D059: lógica de empresa no lugar errado)
| Escondido | Lugar fixo | Verbo | Sinal | Entrega |
|---|---|---|---|---|
| **O memorando engarrafado** (uma garrafa com um memorando interno: "Favor desconsiderar o memorando anterior.") | nicho atrás da **placa de bronze** da parede da carreira | **esfregar** a placa | a placa está verde de azinhavre e ilegível; não é mancha, não é ocre e não tem contorno de prova, então não se confunde com a maresia | nesta rodada |
| **O segundo livro-caixa do despachante** (idêntico ao primeiro, com outros números) | em cima da pilha de 3 caixotes ao pé do guindaste (1,2 m) | **pular** (3 degraus de 0,4 m) | caixotes em escada e uma gaivota pousada sempre ali | nesta rodada (está no M) |

O pato de borracha saiu: era o lado bobo que a D059 corta.

## 9. Atmosfera e identidade
- **Ficha** (`identidade-visual.md`, coluna Porto): tarde nublada; luz-chave de sol baixo, branco-frio, vinda do mar; lampiões âmbar emissivos; L* p50 ~35.
- **Predominante verde-mar** nas **tábuas pintadas** do armazém (`#245460`, `#3a7e88`) e no mar (mais escuro, seção 1). Subordinada: tábua cinza de sal. Contratemperatura: lona e corda creme, e o céu creme-acinzentado. Acento e **foco (I5)**: a régua de maré e a boia em vermelho de boia.
- **Lição da D062:** vigas e caibros quase pretos contra parede verde-mar e céu claro; madeira abaixo de 50% da vista.
- **5 elementos que contam o lugar:** redes com boias de vidro · caixotes marcados · âncora e cabrestante (depois da jam, em caixa agora) · o mastro da coca contra o céu · o farol ao longe.
- **Som:** ondas (perto ou longe, conforme a maré), gaivotas, madeira rangendo, o sino da boia. **Partícula** (`CPUParticles3D`, ≤ 40 por emissor): respingo, névoa baixa na lama, fumaça do breu (escura e reta na baixa; branca e baixa na cheia).
- **Anel de mundo:** barreira = estacas com cabo; meio = a coca e 2 barcos parados (recolor de `fundo/`); horizonte = mar com 2 ilhas e o farol (1 PNG); céu nublado creme (1 PNG); luz ao longe = o farol piscando (quad emissivo). Mar verde, céu creme: nenhuma cor acima de 35%.
- **Web:** 1 direcional e no máximo 2 omni (brasa do breu e um lampião do armazém). A água é um plano opaco sobre um **patamar plano com degrau** (sem as duas superfícies quase paralelas que dariam z-fighting na linha de praia). Nenhum cenário tem tempo de quadro medido no navegador: o Porto mede antes da arte.

### Mudança 7: legibilidade medida antes da arte
| Teste | Medida de aceite |
|---|---|
| `porto_lama_legivel` | da borda do cais, com a luz do jogo, na baixa e na cheia: lama e água a ≥ 25 L* |
| `porto_cores_prova` | vinho e ocre contra vermelho de boia, ferrugem, lama e âmbar do lampião: ΔL* ≥ 25 **ou** matiz ≥ 60°. Se o vinho falhar contra o vermelho de boia (a crítica mediu ~20° de matiz), a mancha de vinho ganha borda de espuma creme e escurece um passo |
| `porto_sem_parede_invisivel` | o jogador pula de cima de cada caixote contra cada borda: **toda borda tem barreira visível ≥ 1,0 m** (guarda-corpo da varanda, estacas com cabo no cais e no trapiche, amurada da coca). Nenhum caixote a menos de 2 m de borda |
| `porto_marcos` | 8 pontos, 2 por ambiente: régua, boia, fumaça do breu, mastro ou carroça à vista. Inclui o ponto que a crítica apontou: de frente para a banca, de costas para o mar (por isso a 2ª régua) |

## 10. Mudança 8: escopo, assets e datas
### Entregas
| Entrega | O quê | Custo de programador | Quando |
|---|---|---|---|
| **1. Greybox P e M** | maré corrigida, devolução ao remetente, fogo por preço, 3 consertos vivos, provas em cor chapada, robô com a tabela | **~5 dias** | até o dono jogar; alvo 02/12 |
| **2. G (segunda entrega)** | trapiche, coca, castelo de proa, 2 pranchas, alcance por altura, convés como andar no robô | **+2 a 2,5 dias** | só depois do veredito do dono no P e no M; alvo 08/12 |
| Arte do lote 1 | peças "nesta rodada" | frente de arte | só depois do veredito |
| **Congelado** | nada novo entra | — | 15–18/12 |

**Os ~5 dias da entrega 1:**
| Bloco | Dias |
|---|---|
| Maré: plano em patamar, fase booleana, régua, sinais, ralo de área, lama, devolução ao remetente | 1,5 |
| Preço debaixo d'água (fogo, maresia, bote) e objeto molhado | 0,5 |
| Greybox do P e do M, rampa, varanda, barreiras visíveis | 1 |
| Robô: ler a fase e o tempo que falta, comparar preços, ralo de área | 1 |
| 3 consertos vivos, 4 provas próprias, troca de pele dos danos, 2 escondidos | 0,5 |
| Testes nomeados e a tabela do robô (P e M: 12 rodadas) | 0,5 |

**Se a Mansão apertar:** o Porto entra na jam com P e M, e o convés fica para depois. A maré, que é o capítulo, está inteira nos dois.

### Malhas, contadas de verdade
**G0** = mínimo do greybox (pode ser caixa na medida certa). Rota: **F** = Forge; **M** = Meshy (só orgânico difícil).

| Peça | Malhas | Medida (m) | Nós / estados | Rota | Quando |
|---|---|---|---|---|---|
| Parede de tábua verde-mar: lisa, janela alta, porta | 3 | 2 × 3 | — | F | rodada |
| Piso de tábua cinza: 2 variações | 2 | 2 × 2 | — | F | rodada |
| Pilar, viga, tesoura do telhado | 3 | 0,4 × 3; vão de 6 | — | F | rodada |
| Vão de carga com pau de carga | 1 | 5 × 3 | `roldana` | F | rodada · **G0** |
| Varanda de carga com guarda-corpo de 1,0 m | 1 | 5 × 2 | `devolucao` | F | rodada · **G0** |
| **Grade da varanda** | 1 | 5 × 2,2 | `grade`: emperrada / aberta | F | rodada · **G0** |
| **Carreira** | 1 | 4 × 4, desce 0,8 | `pe`, `devolucao` | F | rodada · **G0** |
| **Baixio em patamar, com canal e vala** | 1 | 40 × 7,5 a y −1,0; fundo −2,8 | `vala`, `canal` | F | rodada · **G0** |
| Plano d'água e faixas de espuma | 0 (código) | cobre o mapa | y −1,9 ↔ −0,3 | código | rodada · **G0** |
| **Régua de maré** (2 no mapa) | 1 | 2,6 | `marca`, `limiar` | F | rodada · **G0** |
| **Boia com sino** | 1 | 0,9 | deitada / em pé | F | rodada · **G0** |
| Estacas com fita vermelha (beira do canal) | 1 | módulo de 2 | — | F | rodada · **G0** |
| **Caldeira de breu com tripé** | 1 | 0,9 × 0,9 × 1,3 | `boca`, `brasa`: viva / abafada | F | rodada · **G0** |
| Bote | 1 | 3,2 × 1,3 × 0,6 | `rombo`: aberto / fechado | M | rodada |
| Cais, módulo | 1 | 4 × 4 | — | F | rodada · **G0** |
| Estacas com cabo (barreira de 1,0 m) | 1 | módulo de 2 | — | F | rodada · **G0** |
| Ponto de devolução (quadrado de corda) | 1 | 1,2 × 1,2 | `lugar_1..4` | F | rodada · **G0** |
| Lampião: de poste e de parede | 2 | 2,4; 0,5 | `chama`: apagado / aceso | F | rodada |
| Estrado de carga com marcas | 1 | 4 × 1,2 | `lugar_caixote_1..4` | F | rodada · **G0** |
| Painel de ganchos, varal de redes (parado) | 2 | 1,5 × 1,5; 3 × 2 | `lugar_boia_1..3` | F | rodada |
| Banca de peixe com toldo | 1 | 3 × 1 × 2,2 | — | F | rodada |
| Guindaste de roda (parado) | 1 | 1,6 × 1,6 × 4,5 | — | F | rodada |
| Caixote de 0,40 e caixote marcado | 2 | 0,6 × 0,6 × 0,4 | — | F | rodada · **G0** |
| Barril de vinho, barril de peixe | 2 | 0,7 × 1,0 | — | F | rodada |
| Provas: vinho, maresia, estopa, espinha, boia de vidro, tábua solta | 6 | pequenas | — | F | rodada (cor chapada no G0) |
| Escondidos: placa de bronze com a garrafa, livro-caixa | 2 | pequenos | `placa`: suja / limpa | F | rodada |
| Gaivota | 1 | 0,5 | pousada / voando | F | rodada |
| Horizonte com ilhas e farol; céu nublado | 2 PNG | 1024×128; 1024×512 | — | pintura | rodada |
| **Subtotal desta rodada (P e M)** | **41 malhas + 2 PNG** | | | 1 job no Meshy | |
| Trapiche, módulo | 1 | 2,4 × 4 | `devolucao` | F | G · G0 |
| Coca: casco | 1 | 8,5 × 4,4 | — | M | G |
| Coca: convés, castelo de proa com rampa lateral, amurada | 3 | convés a 1,2; castelo a 1,6; amurada de 1,0 | `portalo_1`, `portalo_2`, `devolucao` | F | G · G0 |
| Mastro com verga | 1 | 9 | — | F | G |
| Prancha (usada 2 vezes) | 1 | 3,5 × 0,9, sobe 1,2 | — | F | G · G0 |
| Pilha do guindaste | 1 | 2 × 2 | `lugar_caixote_1..3` | F | G |
| **Subtotal do G** | **8 malhas** | | | 1 job no Meshy | |
| Depois da jam: cabrestante, vela ferrada, cordame, balança, âncora, 2 barcos fundeados, 3 fachadas da rua, sino do cais com pórtico, rede animada, guindaste animado | ~12 | | | 3 jobs no Meshy | depois |
| **Total** | **~61 malhas + 2 PNG** (a crítica contou 65–70 no r1; os cortes tiraram ~8) | | | | |

**Mínimo do greybox (G0), P e M:** 14 peças em caixa (as marcadas) mais o plano d'água. Sem elas a regra não se lê.

- **GDD:** as regras novas (o mar só leva restos e devolve ao remetente; a maré como preço e alcance; debaixo d'água o dobro) entram por **Change Request antes de qualquer código**. Chaves propostas para o `feel.gd`, fora dos pins: `mare_ciclo` 40 · `mare_aviso` 3 · `mare_y_patamar` −1,0 · `mare_y_cheia` −0,3 · `mare_y_baixa` −1,9 · `devolucao_t` 3 · `submerso_mult` 2 · `molhado_mult` 2.

## 11. Mudança 5: escalada e robô, com números da realidade
- **Tempo:** 100 / 140 / 180 s (pin).
- **Provas por contrato, em fração do kit** (categorias contadas como em `niveis/torre.md`: mancha, brasa, resto, dano, guardar, queimar; o conserto vivo já está dentro do dano):
  | Densidade | P | M | G |
  |---|---|---|---|
  | mancha | ×0,4 | ×0,35 | ×0,25 |
  | resto | ×0,7 | ×0,6 | ×0,45 |
  | guardar | ×0,4 | ×0,35 | ×0,25 |
  | queimar | ×1 | ×1 | ×0,5 |
  | Kit do dragão depois do corte | 9 | 11–12 | 12 |
  | + provas do Porto | 3 | 4 | 5 |
  | **Total** | **~12** | **~15** | **~17** |
- **Por que esses números:** a Torre P fechou em 72–97% com 14 provas; a Torre G só fechou com 17 e o artefato trazido para perto (D042, D043). O Porto parte de menos e sobe em camada se sobrar.
- **Carga (papel em linha reta, e a faixa com o fator 1,23–1,6 que a Torre mediu):**
  | | Gesto | Caminho | Artefato | Preço da maré | Papel | **Faixa esperada** |
  |---|---|---|---|---|---|---|
  | P | 27 s | 16 s | 4 s | 5 s | 52 s (52%) | **64–83%** |
  | M | 34 s | 30 s | 9 s | 8 s | 81 s (58%) | **71–93%** |
  | G | 38 s | 38 s | 8 s | 21 s (com 1 viagem de fogo) | 105 s (58%) | **72–93%** |
- **Meta:** 70–85% nas 18 rodadas (3 acontecimentos × 3 tamanhos × 2), com 0 erros de script. Acima de 85%: corta primeiro o guardar. Abaixo de 70%: +1 estopa ou +1 maresia, nunca contagem.
- **O que o robô precisa (e o que não precisa mais):**
  1. ler a fase e **quanto falta** para a virada;
  2. **comparar preços:** fazer agora pelo dobro, ou trocar de tarefa e voltar. Uma regra só: se faltam menos de `3 s × objetos` para o preço cair, ele troca de tarefa. Isso substitui o "adiar e agrupar" que a crítica apontou como a parte cara;
  3. ralo de área que liga e desliga por fase (booleano);
  4. (entrega 2) o convés como andar com 2 ligações do tipo prancha, e o castelo como ponto de arremesso.
- **`porto_robo_PMG`:** a tabela das 18 rodadas (12 na entrega 1) **antes** de o greybox ser mostrado.

### Lista completa de testes
`porto_mar_nao_e_correio` · `porto_virada_exata` · `porto_devolucao_8` · `porto_fogo_espera` · `porto_alcance_altura` · `porto_conves_le_mare` (G) · `porto_agua_x_moinho` · `porto_lama_legivel` · `porto_cores_prova` · `porto_sem_parede_invisivel` · `porto_marcos` · `porto_grade_varanda` (emperrada barra a passagem com aviso; aberta, o arremesso reto da varanda alcança na baixa) · `porto_rampas10` (carreira e, no G, as pranchas: 10 subidas e descidas sem travar) · `porto_artefato_prancha` (G) · `porto_robo_PMG`.

### O acontecimento
O Porto nasce jogável com dragão, slime e roubo. O Gigante continua encaixado só no papel (a viga fecha a varanda no P, a passagem nave ↔ cais no M, uma das pranchas no G; nunca o único caminho).

## 12. Riscos
| # | Risco | Saída |
|---|---|---|
| 1 | **A maré fica fraca demais sem trancar nada** (+5 s para quem a ignora no P) | é o preço de não ter espera. Se o robô que ignora a maré fechar a menos de 5 pontos do que lê, o multiplicador sobe de 2 para 3 antes de qualquer tranca voltar |
| 2 | **O arremesso longo anula a baixa** para quem tem boa mão | o Balde não arremessa; a medida é do dono, não do robô. Se anular, o canal vai a 8,5 m |
| 3 | **Segurar para a cheia domina** as outras saídas | pegar duas vezes custa ~1,5 s por resto, e a varanda e o castelo dão saída sem risco. Telemetria: uso de cada saída; uma acima de 70% = as outras estão mortas |
| 4 | **A altura muda 1 verbo só** | declarado. Se o dono achar pouco, o G fica sem torção nova (vetor A da crítica), com a coca no baixio do mesmo jeito |
| 5 | **Lama e água se confundem** | `porto_lama_legivel`; as estacas com fita marcam o canal sem depender da cor do chão |
| 6 | **Vinho ao lado do vermelho de boia** | `porto_cores_prova`; as marcas dos caixotes já saíram do vermelho |
| 7 | **Parece o Relógio de Flores** para quem acabou de sair da Torre | a tabela diz que não, mas só o dono jogando os dois em seguida responde |
| 8 | **Garganta do trapiche e carreira em beco** | aceitos; o Gigante nunca fecha a base do trapiche |
| 9 | **Web** | o G é o mapa mais aberto do jogo; medir o tempo de quadro no navegador na entrega 1 |
| 10 | **Prazo** | entrega 1 em ~5 dias; G condicionado ao veredito; P e M sozinhos já são o capítulo |

## 13. Decisões tomadas sem o dono
### Seguras (seguem o recomendado ou só reduzem risco)
1. O barco não balança. (Contradiz uma linha do `moinho-r2.md`: aviso, sem pedir.)
2. O M não tem regra nova.
3. P = galpão de duas naves com a carreira e a varanda.
4. Provas ~12 / ~15 / ~17; quem decide o número final é o robô.
5. Estreia com os 3 acontecimentos; Gigante depois.
6. Carroça do G no portão do cais.
7. A rajada saiu.
8. Consertos vivos de 6 para 3; rua lisa; castelo de popa e pato cortados; G como segunda entrega.
9. O mar devolve ao remetente, e molhado (fecha o veto).
10. A água do Porto tem outra cor e outra técnica que a do Moinho; as marcas dos caixotes não são vermelhas.

### Ele precisa ver (mudam o que o Porto é, ou são gosto)
1. **A maré não tranca nada: é preço e alcance.** O r1 apagava o fogo na cheia; o r2 só o encarece. A crítica recomendou; é a decisão que mais muda o cenário.
2. **Mira ou hora?** O r2 responde: a hora no P e no M, a mira no G (do alto do barco). É a leitura da frase dele, "devolvem o que você jogou mal".
3. **O contrato começa na cheia** (o r1 começava na baixa). O primeiro arremesso dá certo; o mar some aos 20 s.
4. **A altura como torção do G,** e o G como segunda entrega, que pode ficar fora da jam se a Mansão apertar.
5. **Paleta:** verde-mar com vermelho de boia, provas em vinho e ocre (pergunta 9 de `identidade-visual.md`, ainda aberta).
6. **Os dois escondidos novos:** o memorando engarrafado e o segundo livro-caixa (D059).
7. **A grade agora abre a varanda** em vez de reabrir um ralo.

## 14. Conferência contra as 14 regras, com número onde a crítica pediu
| # | Regra | Estado | Evidência e número |
|---|---|---|---|
| 1 | Uma ideia de espaço, numa frase | **passa** | §1. O ralo largo fica aberto 60 de 100 s (P), 80 de 140 (M) e 100 de 180 (G), e os primeiros 20 s têm mar |
| 2 | Tabela contra os anteriores, 3 de 4 | **passa** | §1: 7 linhas, incluindo "regra de tempo"; água com outra cor, técnica e comportamento; a grade não é a tremonha |
| 3 | Uma regra nova por tamanho; a torção não volta | **passa, com uma pergunta para o dono** | P = maré em 2 cláusulas (alcance; o dobro debaixo d'água); M = nenhuma; G = altura. Contra o Relógio: difere em 6 de 7 itens. O ciclo fixo continua igual |
| 4 | A regra muda ≥ 4 de 6 verbos | **passa raspando** | §7: 2 fortes (jogar fora, queimar: todas as provas do verbo) e 2 por uma prova cada (esfregar 1 de 4–5; consertar 0–2 de 2–3). A altura muda 1: declarado |
| 5 | Tempo fixo; menos provas; robô em 70–85% | **sem número até o robô rodar** | §11: ~12/15/17; faixa esperada 64–83%, 71–93%, 72–93%. O teto do M e do G passa de 85%: o corte previsto é o guardar |
| 6 | Duas rotas ao ralo, custos diferentes | **passa** | 4 saídas na baixa com custo de 0 a ~10 s. Fogo: 1 lugar, 2 preços (2,5 s e 5 s), nunca fechado. Rua: não decide nada, e está dito |
| 7 | Toda sala do M e do G com 2 saídas | **passa com ressalva** | cais: nave e portão; convés: 2 pranchas. Ressalva mantida: garganta de 2,4 m na base do trapiche; carreira em beco de 4 m |
| 8 | Marco visível de qualquer ponto | **sem número até a captura** | `porto_marcos`, 8 pontos; 2ª régua na ponta do cais para quem está de costas para o mar |
| 9 | Aviso com imagem e som, ≥ 2 s antes | **passa** | relógio no mundo de 20 s (régua com limiar) + 3 s de sinal. O aviso não precisa mais cobrir viagem nenhuma: nada fecha |
| 10 | Nada que se move recebe objeto | **passa** | a regra é booleana por fase, no instante do toque; o patamar plano alaga inteiro; o bote não boia; a devolução usa lugares marcados fora de passagem, sem fila física |
| 11 | O erro custa tempo ou valor | **passa** | jogar o que não é resto: +3 s, volta ao remetente e, se for de fogo, +2,5 s. `porto_mar_nao_e_correio`: diferença ≤ 5 pontos, nunca a favor |
| 12 | Fogo e ralo têm razão de estar ali | **passa** | breu do calafate na carreira; frase de ficção da devolução no §2 |
| 13 | Andar novo com razão própria e descida rápida | **passa** | o castelo de proa é o único ponto de onde o arremesso reto alcança na baixa (8,0 m contra 6,8 m); desce por 2 pranchas |
| 14 | O robô prova o nível | **por fazer** | 3 capacidades na entrega 1, 1 na entrega 2; ~1 dia de programador; sem `porto_robo_PMG` o greybox não é mostrado |

**Resultado declarado:** 9 passam, 2 passam com ressalva (4, 7), 3 dependem de medida (5, 8, 14). Nenhuma falha conhecida no papel; a regra 3 fica com uma pergunta que só o dono responde jogando.

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-25 | r1 | D063 |
| 2026-11-25 | r2: devolução ao remetente; maré como preço e alcance, começando na cheia; breu sempre aceso; rajada fora, altura como torção; varanda de carga; provas ~12/15/17; carroça do G no portão; 3 consertos vivos; escondidos novos; G como segunda entrega | `critica-porto-r1.md`, 8 mudanças obrigatórias |
