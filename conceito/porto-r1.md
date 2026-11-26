# Porto r1: o mar inteiro (contrato de construção do cenário 4)

Estado: **conceito, no papel.** Nada foi construído nem jogado. Todo segundo e todo metro abaixo é conta sobre os números do projeto (andar 4,5 m/s, correr 6,5, artefato 2,7, alcance 2,2 m, pulo 0,5 m, arremesso reto 9 m/s, teto 12 m/s) e precisa ser medido pelo robô antes de o greybox ser mostrado.
Base: `pesquisa/estrategia-de-cenarios.md` (14 regras), `pesquisa/identidade-visual.md` (ficha do Porto), D038, D045, D046, D049, D054, D055, D062 e D063 (produção direta com o dono fora). O roteiro aprovado (D033) fixa: **P armazém, M + cais, G + convés do barco**, capítulo "Maré de Azar".
As regras novas (o mar só leva restos, a maré, o vento, o fogo por fase) entram no GDD por Change Request antes do greybox.

## 1. A ideia em uma frase
**O Porto é uma superfície que cresce e encolhe: na maré cheia o mar inteiro engole o lixo de qualquer borda; na maré baixa ele recua, devolve o que caiu na lama e descobre a carreira, o único lugar onde se queima.**

Linha da ficha do contrato (D055, EN primeiro, PT sem acentos): `Low tide burns. High tide takes.` (31) · `Mare baixa queima. Cheia leva.` (30)

### Contra os cenários que já existem
| | Forja | Moinho | Torre | **Porto** |
|---|---|---|---|---|
| Formato | sala quadrada fechada | salão comprido cortado pelo canal | andares redondos em volta de um poço | **galpão de duas naves aberto para o mar, cais comprido e um convés; um lado do mapa inteiro é água** |
| Ralo | um ponto (a fornalha) | uma linha (o canal) | um anel por andar (o poço) | **uma área que muda de tamanho: na cheia, toda a frente d'água; na baixa, só o canal fundo e a vala da carreira** |
| Queima | a fornalha (o próprio ralo) | estufa no fundo, longe do ralo | atanor no alto, uma viagem por objeto | **caldeira de breu no pé da carreira, no centro do mapa; o custo é a hora, não a distância: só acende na maré baixa** |
| Guardar | painel e armário na parede | estante e painel no celeiro | estantes em 2 alturas, cruza andares | **terminar a descarga: a carga anda para a terra (convés → pilha do guindaste, cais → estrado); o carimbo do caixote diz o lugar** |
| Volta | em torno da sala, sempre ao mesmo ponto | escolher a margem, cruzar nas tábuas | subir pela espiral ou pelo atalho; descer pela calha | **ler a maré: na cheia você joga de onde está; na baixa tudo converge para a carreira. Laço cais ↔ rua ↔ armazém** |
| Atmosfera | fogo, ferro, anoitecer | madeira clara, farinha, manhã | noite, lua fria, índigo | **tarde nublada, verde-mar, tábua cinza de sal, lona creme, vermelho de boia** |

As 6 linhas diferem dos três anteriores (a regra pede 3 de 4).

**Onde o Porto poderia parecer reskin, e por que não é:**
- *Do Moinho (água + rampa):* no Moinho a água é fixa, corta a sala e pede travessia. No Porto a água fica toda de um lado, ninguém a atravessa, e ela muda de lugar com o tempo.
- *Da Forja (tudo volta a um ponto):* na maré baixa o Porto vira um ponto de propósito (a carreira). Dura 20 s e depois o ponto se abre no mar inteiro. O que se treina é a hora.
- *Da Torre (ciclo com aviso):* o Relógio de Flores fecha lugares. A maré não fecha caminho nenhum: ela troca qual verbo é barato.

## 2. Para que serve o lugar (função antes da forma)
- **Para que existe:** um porto pequeno de maré, numa vila de pesca e comércio. O barco chega carregado, o guindaste tira a carga do convés, a carga é carimbada no cais e dorme no armazém até a carroça levar. O peixe faz o mesmo caminho pela banca do cais.
- **O que entra e o que sai:** entra carga e peixe pelo mar; sai carga pela rua. **O lixo faz o caminho contrário: da terra para o mar.** Guardar empurra para a terra, jogar fora empurra para a água. As duas correntes se cruzam no cais.
- **O que já aconteceu:** a coca chegou pesada demais para a maré do dia e **encalhou na beira do canal** (é a "Maré de Azar"). A descarga estava pela metade quando veio o acontecimento do contrato. Por isso há carga no convés, no cais e no armazém, e por isso o barco não se mexe.
- **Que forma a função pede:**
  | Peça do lugar | Função real | O que isso dá à planta |
  |---|---|---|
  | **Armazém** | guardar carga entre o barco e a carroça | galpão largo com **porta de terra** (carroça, sul) e **vão de carga** (norte, aberto para a água, com o pau de carga em cima) |
  | **Carreira** | rampa de pedra por onde o bote sobe para ser calafetado no seco | uma rampa que **desce para dentro do mar**, coberta pela segunda nave do galpão. Trabalha-se nela na maré baixa. É onde o breu é aquecido: **o fogo do Porto** |
  | **Cais** | faixa comprida onde o barco encosta de lado | retângulo estreito e longo, paralelo à água, com a banca de peixe e o varal de redes do lado da terra e o guindaste na borda |
  | **Guindaste de roda** | tirar a carga do convés | fica na ponta leste do cais, junto do barco; a pilha de carga nasce ao pé dele |
  | **Trapiche** | passarela até o barco, sobre a água | dedo estreito para o norte; a ponta dele fica sobre o canal fundo |
  | **Coca encalhada** | o barco de carga | convés alto (1,2 m), água funda de um lado, trapiche do outro |
  | **Régua de maré, boia e farol** | dizer ao piloto onde há fundo | são os **avisos do jogo**: a régua e a boia mostram a maré; o farol fecha o horizonte |
- **De que conjunto faz parte:** a rua do porto (fachadas de outros armazéns), barcos fundeados ao largo, a ilha do farol.
- **O que o diferencia:** é o único mapa em que o chão útil muda de tamanho sozinho.

### Planta (proposta; 1 un = 1 m; x cresce para leste, −z é o mar; y = 0 é o piso do cais)
```
 N (−z)                 MAR ABERTO, canal fundo: sempre leva
 ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ponta +-+ proa ~~~
 |   ~~ CANAL FUNDO ~~~ (boia) ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ |T|+----+ ~~
     ...................|vala|.............................     |R||COCA| ~~ canal
     ..... BAIXIO ......|    |......... BAIXIO ............     |A||    | ~~ fundo
     (lama na baixa,    +----+  (lama na baixa, agua na cheia)  |P|+----+ ~~
      agua na cheia)    |CAR-| regua                            | | popa
     +=====vao======+   |REI-|+------------- CAIS --------------+-+
     | NAVE DE CARGA  o |RA  || banca   caixotes   varal  guindaste |
     | (armazem)      o |topo||                                     |
     +===porta========+-+----++------------portao-------------------+
          carroca           RUA DO PORTO (sem provas)
```
| Lugar | x | z | y | Área |
|---|---|---|---|---|
| Nave de carga (armazém) | −10 .. −2 | −3 .. 3 | 0 | 48 m² |
| Nave da carreira (mesmo galpão, 2 pilares em x −2) | −2 .. 2 | −3 .. 3 | 0 | 24 m² |
| Carreira (rampa, 11°) | −2 .. 2 | −3 .. −7 | 0 → −0,8 | 16 m² (só seca na baixa) |
| Vala do bote (sempre com água) | −0,6 .. 0,6 | −7 .. −11 | fundo −2,8 | — |
| Cais | 2 .. 18 | −3 .. 1 | 0 | 64 m² |
| Trapiche | 15,6 .. 18 | −3 .. −15 | 0 | 29 m² |
| Coca: meia-nau | 18,2 .. 22,6 | −7,5 .. −13 | 1,2 | 24 m² |
| Coca: castelos de popa e de proa | 18,2 .. 22,6 | −4,5 .. −7,5 e −13 .. −15 | 1,6 | 22 m² |
| Baixio (lama / água) | −10 .. 15,6 | −3 .. −11 | −0,8 → −1,6 | não se pisa |
| Canal fundo | faixa z −11 .. −14; contorna a ponta do trapiche e segue a leste da coca (x > 22,9) | | fundo −2,8 | não se pisa |
| Rua | −10 .. 18 | 3 .. 7 (1 .. 5 atrás do cais) | 0 | sem provas |

Água: **um plano** que sobe e desce. Cheia y −0,3; baixa y −1,9. A linha da praia aparece sozinha onde o plano corta a lama inclinada.

## 3. P, M e G
| | **P: o Armazém** | **M: + o Cais** | **G: + o Trapiche e o Convés** |
|---|---|---|---|
| Papel | **apresenta** a maré, com a carreira a poucos passos | **desenvolve**: a mesma maré, com a carreira longe | **torce**: o vento |
| Salas | galpão de duas naves + carreira | + cais (laço pela rua) | + trapiche + coca |
| Área seca | 72 m² | 136 m² | 211 m² |
| Desníveis | carreira (−0,8 m, rampa de 11°) | idem | + convés a 1,2 m (2 pranchas de 19°) e castelos a 1,6 m (degrau de 0,4 m) |
| Travessias | nave ↔ carreira | + nave ↔ cais e portão do cais ↔ rua | + prancha curta e prancha da ponta |
| **Regra nova (uma só)** | **a maré** | **nenhuma.** Peça nova: a grade do vão (conserto que reabre o vão) | **a rajada de vento** |
| Tempo | 100 s | 140 s | 180 s |
| Provas (meta) | ~14 | ~18 | ~21 |

### P: o Armazém (apresenta)
- **Forma:** um galpão de 12 × 6 m com duas naves e **o lado norte aberto para o mar**. Não é caixa fechada: do meio da sala se vê a água, a boia e o horizonte.
- **Nave de carga (oeste):**
  - porta de terra na parede sul (x −7 .. −5,4), com a carroça logo fora, em (−6; 5,5);
  - **vão de carga** na parede norte (x −8,5 .. −3,5): 5 m abertos do chão ao lintel, com o pau de carga e a roldana em cima. É o ralo curto: **só vale na maré cheia**;
  - estrado de carga na parede oeste (guardar), fileira de barris de vinho no canto sudoeste, balança da alfândega em (−4; 1,8), painel de ganchos na parede sul (boias e redes).
- **Nave da carreira (leste):**
  - dois pilares em x −2 separam as naves, sem parede;
  - a **carreira** desce para o norte a partir de z −3: 4 m de rampa até y −0,8;
  - no pé da rampa: o **bote** (lado oeste), a **caldeira de breu** em (1,2; −6,3) e, logo além, a **vala do bote**, uma fita de água escura que vai até o canal e a boia;
  - a **régua de maré** (poste listrado de vermelho e creme, 2,6 m) fica no canto (2; −7);
  - no topo da rampa (z −2,5, x −1,5 .. 1,5) fica a **linha de devolução**: é ali que o mar deixa o que devolve. Sem provas e sem mobília nessa faixa;
  - o lado leste (x 2) é fechado por uma cancela de tábuas no P. O cais se vê por cima dela.
- **O que o P ensina, nesta ordem:**
  1. *0–20 s (baixa):* o jogador entra e vê lama, o bote no seco e o breu aceso. Um resto jogado pelo vão cai na lama e fica lá, à vista.
  2. *17 s:* o sino da boia toca, a espuma anda, as gaivotas sobem.
  3. *20 s:* o mar entra. **O que estava na lama volta boiando para o topo da carreira.** O breu apaga com um chiado.
  4. *20–40 s (cheia):* tudo o que sai pelo vão some com moedas. É o momento "o mar inteiro engole".
  5. *40 s:* o mar recua. O jogador que entendeu já deixou os objetos de fogo perto da carreira.
- **Carga do P em camada, não em contagem:** 2 objetos de fogo (1 do acontecimento + 1 estopa com breu) e 1 mancha de maresia na carreira. São três provas que só se resolvem na baixa.

### M: + o Cais (desenvolve)
- **Forma:** uma faixa de 16 × 4 m a céu aberto, paralela à água. A cancela da nave abre.
- **Do lado da terra** (z 0 .. 1): a banca de peixe (x 4 .. 7), o varal de redes (x 11 .. 14) e o **portão do cais** (x 12) que dá na rua. **O laço:** armazém → nave → cais → portão → rua → porta de terra.
- **Do lado da água** (z −3): a borda livre, 2 cabeços de amarra, o **guindaste de roda** em (16; −1,5) com a **pilha do guindaste** ao pé (guardar).
- **No meio** (z −1): uma fileira de caixotes de 0,40 m, de x 6 a x 11, com duas falhas de 1,2 m. Quem tem as mãos livres **pula** por cima em qualquer ponto. Quem carrega o artefato (pulo de 0,25 m) usa as falhas.
- **Não há fogo nem ralo de sempre no cais.** Na cheia, joga-se de qualquer ponto da borda. Na baixa, as saídas são três:
  | Saída na baixa | Custo (papel) | Risco |
  |---|---|---|
  | levar à carreira e jogar na vala | até 15 m de ida: ~3,4 s, ~6,7 s ida e volta do extremo leste | nenhum |
  | **arremesso longo** até o canal (8 m da borda) | 0 s de caminho | cair na lama e voltar na enchente |
  | juntar na borda (ou no Balde) e despejar na cheia | 0 s agora | precisa lembrar e voltar |
- **Guardar cruza salas:** a carga do cais vai para o estrado do armazém; as boias de vidro do armazém vão para o varal do cais. Ao menos 2 travessias por contrato.
- **Peça nova do M: a grade do vão.** No M e no G, o vão de carga do armazém pode nascer com a **grade de ferro emperrada** (barras: o mar continua à vista). O resto bate e volta, a grade treme e aparece "conserte antes". Consertar faz a grade subir e reabre o ralo curto do armazém. No 1º contrato M do capítulo ela sempre nasce emperrada; depois, só quando o gerador sorteia o conserto que destrava (D049: no máximo 1 por contrato).
- **Arremesso longo, a conta:** da borda (olho a 1,6 m, mão a ~1,3 m, lama ~1,5 m abaixo do piso), um arremesso reto a 9 m/s cai a ~6,8 m: **~1,2 m antes do canal**. Um arremesso com impulso (≥ 10 m/s, mira ~20° acima do horizonte) passa de 11 m. Logo: o clique direito sozinho não resolve a baixa, o gesto bom resolve. Medir em `porto_arremesso_alcance`.

### G: + o Trapiche e o Convés (torce)
- **Trapiche:** 12 × 2,4 m, para o norte. A **ponta** fica sobre o canal fundo: dali o mar leva sempre.
- **Coca encalhada:** convés de 10,5 × 4,4 m, a 1,2 m do trapiche. **Não balança e não sobe com a maré** (está assentada na lama). Mastro em (20,4; −10,2), escotilha de grade rente ao piso, amurada de 0,9 m.
  - **Estibordo (leste):** o canal fundo. Sempre água.
  - **Bombordo (oeste):** o trapiche logo abaixo e, além dele (2,6 m), o baixio: água na cheia, lama na baixa.
  - **Proa (norte):** canal fundo. Sempre água.
- **Subir e descer (laço):**
  | Ligação | Onde | Medida | Quem usa |
  |---|---|---|---|
  | **Prancha curta** | trapiche z −4,8 → portaló de bombordo em z −8,3 | 3,5 m, 0,9 m de largura, 19° | todos. É a que o Gigante pode fechar |
  | **Prancha da ponta** | ponta do trapiche z −15 → portaló em z −11,5 | 3,5 m, 0,9 m, 19° | todos. **Nunca fecha.** Custa ~10 m a mais (~2,2 s; ~3,7 s com o artefato) |
  | Degrau dos castelos | 0,4 m, com uma rampa-escada lateral de 0,9 m | — | pulo de mãos livres; a rampa para quem carrega o artefato |
- **Regra nova do G, uma só: a rajada.** Detalhe na seção 4.
- **No convés não há fogo** (madeira, breu, vela). Objeto de fogo desce até a carreira: ~28 m, ~6,5 s de ida.
- **O artefato nasce na meia-nau.** Até a carroça são ~35 m: ~13 s a 2,7 m/s, por dentro (cais → nave → armazém) ou pela rua (portão do cais), que não tem caixotes.

## 4. O ralo, a queima, o guardar e a volta

### 4.1 O ralo: o mar só leva restos
- **Água leva.** Um resto que cai em água (≥ 0,25 m de fundo) some em 0,15 s, com o respingo, o arroto e as moedas de sempre.
- **Lama segura.** Um resto que cai na lama fica onde caiu, à vista, com o contorno de prova. Não conta e não some.
- **O que não é resto volta.** Objeto de queimar ou de guardar que cai na água (ou na lama) volta à linha de devolução em até 3 s, na onda seguinte. Mesmo princípio do poço da Torre e da roda do Moinho.
- **O artefato na água quebra** (valor pela metade, como em qualquer quebra) e os cacos voltam à linha de devolução.
- **Ralos de sempre** (a rota longa que nunca fecha): a **vala do bote** (P, M, G), a **ponta do trapiche** e a **proa** (G).

### 4.2 A regra de incerteza legível: a maré
| | |
|---|---|
| **Ciclo** | **40 s fixos: 20 s de baixa, 20 s de cheia.** Todo contrato **começa na baixa** e, como 100, 140 e 180 s são números ímpares de meias-marés, **termina na baixa** nos três tamanhos. Igual em toda tentativa |
| **Baixa** (0–20, 40–60, ...) | o baixio é lama; a carreira está seca; o breu está aceso; ralo = vala, canal (arremesso longo), ponta do trapiche, proa |
| **Cheia** (20–40, 60–80, ...) | o baixio é água: **qualquer borda é ralo**; o pé da carreira tem até 0,5 m de água; o breu está apagado |
| **Enchente** (a virada para a cheia) | tudo o que está solto abaixo da linha da maré (lama ou pé da carreira) volta boiando para a **linha de devolução**, em fila, em até 3 s. Depois disso o baixio já leva |
| **Vazante** (a virada para a baixa) | nada é devolvido. O baixio deixa de levar; o breu reacende |
| **Aviso: 3 s antes, 3 sinais, sempre nesta ordem** | **1. som:** o **sino da boia** (3D, vem do mar): 2 badaladas curtas = vai encher; 1 longa = vai vazar · **2. imagem:** a **marca da régua de maré** pisca e a linha de espuma começa a andar na lama; o plano d'água já se move durante os 3 s · **3. imagem e som:** as **gaivotas** levantam voo da lama (vai encher) ou pousam nela (vai vazar) |
| **Pista constante** | a régua (marca alta ou baixa) e a boia (deitada na lama = baixa; em pé = cheia). Dá para ler o estado olhando para o mar de qualquer lugar |
| **Um lugar só de devolução** | o topo da carreira, sempre. O jogador aprende "o mar devolve na rampa" |

**O que nunca acontece:**
- **Sem prisão.** A água no pé da carreira nunca passa de 0,5 m. O jogador anda nela na velocidade normal, não é empurrado e não é levado. A lama e a água funda têm barreira fixa só do jogador (estacas e cabo), como o canal do Moinho. Nenhuma barreira se mexe.
- **Sem perder progresso.** A mancha meio esfregada, os pregos meio batidos e a barra de queima ficam guardados quando a água cobre. Na cheia a barra de queima **congela** (não cai os 10% por segundo do fole parado).
- **Sem desfazer o que fechou.** O mar nunca devolve o que já levou.
- **Sem prova nova.** O que volta é o mesmo objeto, com o mesmo valor. A devolução não cria mancha, poça nem resto.
- **Sem sorte.** Nenhum ciclo é sorteado. A ordem dos sinais não muda.
- **Sem beco.** No fim do relógio a maré está baixa: o fogo está aceso e a vala leva. Só o ralo largo está fechado, e isso já foi ensinado.

**O que o jogador atento faz:**
| Momento | Jogada |
|---|---|
| Baixa | queima, calafeta o bote e esfrega a maresia da carreira. Os restos, ele junta perto da borda ou no Balde |
| Sino de 2 badaladas | larga o que é de fogo perto da carreira (acima da linha da maré) e vai para a borda |
| Cheia | despeja tudo de onde está e trabalha o que é seco: guardar, consertar, manchas do armazém e do cais |
| Sino de 1 badalada | já está com o próximo objeto de fogo na mão |
| Resto solto na baixa | arremesso longo se confia na mão; vala se passa perto; espera a cheia se tem outra coisa a fazer |

**Uso do pulo (D045), sem virar plataforma:** a fileira de caixotes do cais, o degrau dos castelos e o esconderijo do convés. Todos de 0,40 m (74% do pulo medido de 0,54 m). **Nenhum pulo é obrigatório:** sempre há falha na fileira, rampa lateral ou prancha.

### 4.3 A torção do G: a rajada
| | |
|---|---|
| **Regra única** | **Na rajada, o que é arremessado contra o vento volta.** O vento sopra sempre de leste (do mar aberto para a vila). "Contra" = direção do arremesso a até 60° do leste |
| **Ciclo** | uma rajada de **8 s a cada 20 s**, presa à maré: começa **6 s depois de cada virada** (6–14 s na baixa, 26–34 s na cheia). Aviso aos 3 s e aos 23 s do ciclo |
| **Efeito** | o objeto perde força no ar, faz a volta e cai no convés, 1 a 2 m a sotavento de quem jogou. A amurada de bombordo (colisão real) segura o que iria além. Arremesso de lado (para a proa, para o norte) não é afetado. **O vento só toca o que está no ar:** nada sai da mão e nada no chão se mexe |
| **Segundo efeito, primeiro a cortar se o prazo apertar** | **a rajada atiça o breu:** na baixa com rajada, cada bombada do fole vale 2 (4 bombadas em vez de 8) |
| **Aviso: 3 s antes, 3 sinais, nesta ordem** | **1. imagem:** a flâmula do mastro e as fitas vermelhas da amurada levantam e apontam para oeste · **2. som:** o assobio no cordame cresce (3D, no mastro) · **3. imagem:** faixas de espuma branca correm na água a leste e o borrifo atravessa o convés |
| **Pista constante** | flâmula caída = calmaria; flâmula esticada = rajada |
| **Onde vale** | no mapa todo do G. Na prática só fecha o estibordo da coca, porque do cais e do armazém se joga para o norte (de lado) |
| **No capítulo seguinte** | não volta. Só reaparece na Mansão, se o dono quiser, como composição |

**Os 4 estados do convés (é aqui que o vento conversa com a maré):**
| Estado | Estibordo (canal) | Bombordo (por cima do trapiche) | Proa | Fogo | Jogada de quem lê |
|---|---|---|---|---|---|
| Baixa, calmaria | leva | cai na lama: volta na enchente | leva | aceso | jogar a estibordo |
| **Baixa, rajada** | **volta ao convés** | lama | leva | **aceso e atiçado** | **descer para queimar** (ida ~6,5 s; a janela é de 8 s) ou ir à proa |
| Cheia, calmaria | leva | leva | leva | apagado | jogar de onde estiver |
| **Cheia, rajada** | **volta ao convés** | **leva** | leva | apagado | atravessar o convés e jogar a bombordo |

- **Nunca há estado sem saída:** a proa e a ponta do trapiche levam sempre.
- **O erro se vê e faz rir:** o lixo jogado contra o vento volta na cara. Custa ~2 s por resto (pegar e jogar de novo); um Balde despejado a estibordo na rajada devolve os 3.
- **O Balde no convés:** despeja só a estibordo e na proa (a bombordo cairia no trapiche). Na rajada, o Balde vai para a proa.

### 4.4 A queima: a caldeira de breu
- **Por que há fogo ali:** o breu de calafetar é aquecido na carreira, ao lado do casco, quando a maré deixa o bote no seco. Não há fogo no armazém (vinho, lona, estopa) nem no convés.
- **Onde:** no pé da carreira, em (1,2; −6,3), y −0,7. É o centro do mapa no M e no G. O mesmo lugar nos três tamanhos.
- **Quando:** só na maré baixa. Na enchente a água cobre a brasa com chiado e vapor; na vazante ela reacende sozinha (brasa teimosa, com um "fuuu").
- **O gesto é o de sempre:** levar o objeto, 8 bombadas do fole (~2,5 s). Um objeto por viagem; o Balde não aceita prova de fogo.
- **Objeto de fogo largado na carreira na enchente:** vai para a linha de devolução com a barra guardada.
- **Sinal de longe:** a fumaça do breu sobe reta e escura na baixa e some na cheia. Vê-se do cais, do trapiche e do convés.

### 4.5 O guardar: terminar a descarga
- **Lugares:** o **estrado de carga** (armazém, parede oeste), o **painel de ganchos** (armazém, parede sul), o **varal de redes** (cais), os **cabeços** (cais) e a **pilha do guindaste** (cais leste).
- **O carimbo diz o lugar:** cada caixote tem um carimbo grande em vermelho de boia (peixe, âncora ou barril) e o lugar dele no estrado tem a mesma marca pintada no chão. Lê-se a 8 m, como o contorno.
- **A carga do convés vai para a pilha do guindaste** (~12 m), não para o armazém (~30 m). Guardar no G continua sendo viagem, mas não é punição.

### 4.6 A volta
- **P:** entre as duas naves. Na baixa a volta passa pela carreira; na cheia, pelo vão.
- **M:** o laço armazém → nave → cais → portão → rua → porta de terra. Duas rotas da carroça a qualquer ponto do cais.
- **G:** o laço do trapiche (prancha curta → convés → prancha da ponta) pendurado no laço do M.
- **Marcos (regra 8):** o mastro com a flâmula (9 m), a fumaça do breu, a régua de maré, a boia e a carroça na porta de terra. De dentro da nave de carga se vê o mar pelo vão e o fogo do breu por entre os pilares.

## 5. Como cada um dos 6 verbos muda
| Verbo | No Porto | Muda por causa da maré? | Força |
|---|---|---|---|
| **Esfregar** | o vinho derramado no armazém é comum. A **maresia** (limo ocre que a maré deixa) nasce na carreira: só se esfrega na baixa; o progresso espera debaixo d'água | sim | média |
| **Jogar fora** | na cheia, qualquer borda; na baixa, vala, ponta, proa ou arremesso longo; a lama devolve. No G, nunca contra a rajada | sim | **forte** |
| **Consertar** | o **bote** só se calafeta na baixa e passa a boiar na cheia seguinte; a **grade do vão** reabre o ralo curto. Os outros consertos (guindaste, lampião, sino, rede) são secos | sim (2 peças) | média |
| **Guardar** | a carga anda para a terra; o carimbo diz o lugar; no M cruza salas; no G vai à pilha do guindaste. É o verbo da **maré cheia** (seco e sem pressa) | só pela hora: é o que se faz enquanto o fogo está apagado | fraca |
| **Queimar** | caldeira de breu no pé da carreira, **só na baixa**; a barra congela na cheia; no G a rajada atiça | sim | **forte** |
| **Artefato** | nasce cada vez mais longe da carroça (nave → cais → convés); desce a prancha a 19°; não pula a fileira de caixotes; na água, quebra | não pela maré; pelo lugar | fraca |

**Conta honesta:** a maré muda de verdade **4 de 6** (esfregar, jogar fora, consertar, queimar). A rajada, sozinha, muda **2** (jogar fora e queimar). A regra 4 vale para a regra do capítulo, e a maré passa. A rajada é fraca sozinha e só se sustenta pela tabela de 4 estados da seção 4.3; isso está nos riscos.

## 6. Consertos vivos do Porto (D049, D046)
Material do Porto: **corda, lona, ferro salgado (ferrugem laranja-escura) e madeira molhada escura** (quase preta, com veio verde de limo; não é a madeira-palha do Moinho nem a madeira escura quente da Forja).

| Peça | Onde (preso a quê) | Estragada | Consertada (o que acontece à vista) | Tipo | Tamanhos |
|---|---|---|---|---|---|
| **Grade do vão de carga** (ferro salgado) | no vão do armazém, nos trilhos da parede | torta, emperrada a meia altura, rangendo; o resto bate e volta | sobe com um "clanc" de corrente e **destrava o jogar fora pelo vão** | **destrava um verbo** | M, G |
| **Guindaste de roda** (madeira molhada, corda) | no cais leste, base de pedra | braço caído, corda solta, o fardo no chão | **volta a girar:** a roda dá meia volta, o braço sobe e o fardo fica pendurado, balançando devagar. O fardo é decoração, não recebe nada | volta a funcionar | M, G |
| **Lampião do cais** (ferro, vidro) | no poste do cais e na parede do armazém | apagado, pendendo torto | endireita e **acende** (emissivo, sem luz omni nova) | volta a funcionar | P, M, G |
| **Sino do cais** (bronze esverdeado) | no pórtico do portão do cais | badalo solto, mudo | **volta a tocar:** a partir dali, toda virada de maré ganha um 4º sinal, alto, no mapa todo. É bônus; os 3 sinais de base não dependem dele | volta a funcionar | M, G |
| **Bote na carreira** (madeira molhada, breu, estopa) | no pé da carreira | rombo no costado; na cheia ele fica no fundo, cheio d'água | calafetado; **na cheia seguinte ele boia**, preso ao cabo. Só se conserta na baixa. O que cair dentro dele vai para a linha de devolução | volta a funcionar | P, M, G |
| **Rede no varal** (corda, boias de vidro) | no varal do cais | rasgada, caída de um lado | remendada e esticada; as boias de vidro voltam a pender em fila | volta ao lugar | M, G |

- **Destravamento sem deadlock:** só a grade destrava, e ela nunca depende de outro conserto. A carreira e a vala continuam abertas com a grade emperrada.
- **O conserto não precisa "se pagar":** a grade é uma prova de dano e vale as coroas de um dano. Reabrir o vão é o bônus. O robô mede quanto ela economiza (`porto_grade_vao`), sem meta de 2×.
- **Danos comuns do kit trocam de pele** (como o `trocar_danos` da Torre): mesa → banca de peixe; cadeira → barril com o aro solto; gaveta → arca de marinheiro; cofre → cofre da alfândega (ferro salgado); porta → portinhola do armazém; prateleira → estrado; degrau → tábua solta do cais. Nenhum dano de chão nasce na carreira, nas pranchas, nos portalós nem no trapiche.

## 7. Provas próprias do Porto (somam ao kit do acontecimento)
Cores de prova reservadas pela ficha: **vinho e ocre**. Nenhum enfeite usa essas duas. Nada de prova azul (a escama azul some no verde-mar: no Porto ela recebe a borda vinho).

| Tipo | Prova | Onde | P / M / G | Nota |
|---|---|---|---|---|
| Esfregar | **vinho derramado** (`#8e1e3a`) | armazém, junto dos barris | 1 / 1 / 1 | a tábua cinza de sal dá ΔL* e 90°+ de matiz |
| Esfregar | **maresia** (limo ocre) | carreira | 1 / 1 / 1 | só na baixa |
| Jogar fora | **espinha de peixe** | banca do cais; convés no G | 1 / 1 / 2 | pequena: cabe no Balde |
| Jogar fora | **garrafa quebrada** (vidro vinho) | cais | 0 / 1 / 1 | — |
| Guardar | **boia de vidro** → varal ou painel de ganchos | armazém ↔ cais | 0 / 1 / 1 | cruza salas no M |
| Guardar | **caixote carimbado** → estrado ou pilha do guindaste | cais; convés no G | 0 / 0 / 1 | — |
| Consertar | **tábua solta do cais** ou **argola de amarra** | cais | 0 / 1 / 1 | além do conserto vivo sorteado |
| Queimar | **estopa com breu velho** | nave da carreira | 1 / 1 / 1 | é o 2º objeto de fogo do P: ensina a hora |
| | **Soma** | | **4 / 7 / 9** | |

**Regras de nascimento (em fração, não em número absoluto):**
- **Abaixo da linha da maré só nascem provas do Porto** (maresia e bote). Nenhuma prova do acontecimento nasce na carreira: brasa, goteira, pegada e grude ficam no seco. No máximo **20% das provas do contrato** dependem da baixa.
- **No G, 50–60% dos restos nascem no convés.** É lá que o vento manda.
- Nada nasce nas pranchas, nos portalós, na linha de devolução nem na rampa lateral dos castelos.

## 8. Colecionáveis escondidos (2 lugares fixos)
São os dois já listados em `pesquisa/escritorio-ecossistema.md` §4.2, agora com endereço. Não valem coroa nem contam para a cota.

| Escondido | Lugar fixo | Verbo | Sinal no lugar | Tamanhos |
|---|---|---|---|---|
| **A garrafa com mensagem** | no pé da carreira, lado leste (1,5; −6,8), debaixo de uma crosta de maresia que **não é prova** | **esfregar** | a crosta não tem contorno, é mais escura que a maresia de prova e deixa ver o gargalo da garrafa. Só aparece na baixa | P, M, G |
| **O pato de borracha do capitão** | em cima do teto do camarote, no castelo de popa (21,5; −5,5), a 1,2 m do piso do castelo | **pular** | três caixotes em escada (0,4 / 0,8 / 1,2 m) e uma gaivota que pousa sempre ali, olhando para baixo | só G |

## 9. Atmosfera e identidade

### Ficha (de `pesquisa/identidade-visual.md`, coluna Porto)
| | |
|---|---|
| Frase | **tarde de maresia** |
| Hora | tarde nublada, sol baixo |
| Luz-chave | sol baixo filtrado, branco-frio, vindo do mar (noroeste): entra pelo vão e pela carreira e desenha o chão do armazém |
| Preenchimento | lampiões âmbar (emissivos) e a brasa do breu |
| Valor | médio (L* p50 ~35): mais claro que a Forja e a Torre, mais escuro que o Moinho |
| Predominante | verde-mar `#245460` `#3a7e88`: a água, o céu baixo e **as tábuas do armazém pintadas de verde-mar descascado** (tinta de barco) |
| Subordinada | tábua cinza de sal `#494244` `#625a59`: piso, cais, trapiche, convés |
| Contratemperatura | lona e corda creme `#b4aa98` `#d8d0ba`: toldo da banca, vela ferrada, fardos, cabos |
| Acento | vermelho de boia `#d24030` e ferrugem `#a04a2a` |
| Reservado para prova | vinho e ocre |
| **Foco (I5): a função da sala** | **a régua de maré e a boia**, em vermelho de boia. É para onde o jogador olha para decidir. Nenhum enfeite mais saturado que elas; a brasa do breu é pequena |

- **Lição da D062 (os caibros do Moinho):** as vigas e os caibros do armazém são de madeira molhada quase preta, contra as paredes verde-mar e o céu claro do vão. Madeira abaixo de 50% da vista; a segunda massa (água e céu pelo vão, mais a lona) acima de 20%.
- **Os 5 elementos que contam o lugar:**
  1. **redes com boias de vidro** no varal e no painel do armazém;
  2. **caixotes carimbados** em vermelho, em pilhas de 2 e 3;
  3. **a âncora e o cabrestante**: âncora encostada na parede do cais, cabrestante no topo da carreira (em (0; −1), é o que puxa o bote);
  4. **mastros e cordame contra o céu**: o da coca, de perto; 2 ou 3 barcos fundeados, em silhueta;
  5. **o farol ao longe**, numa ilha, piscando.
- **Som:** ondas (mais perto na cheia, mais longe na baixa: o próprio som diz a maré), gaivotas, madeira rangendo, o sino da boia. No G, o assobio no cordame.
- **Partícula:** respingo na borda quando o mar leva um resto; névoa baixa sobre a lama na baixa; vapor do breu apagando; borrifo horizontal na rajada. Tudo `CPUParticles3D`, com no máximo 30–40 partículas vivas por emissor.

### Anel de mundo (I9: três faixas, nenhuma cor acima de 35%)
| Faixa | No Porto | Técnica |
|---|---|---|
| 1. Barreira | a borda do cais com estacas e cabo; a amurada; a lama | colisão só do jogador; peças do lote |
| 2. Meio | terra: 3 fachadas de armazém na rua e a muralha baixa da vila. Mar: 2–3 barcos fundeados, sem vela | modelos de `fundo/` recoloridos, MultiMesh, sem sombra |
| 3. Horizonte | a linha do mar com 2 ilhas e o farol; do lado da terra, o morro da vila | o anel que já existe + 1 PNG 1024×128 |
| 4. Céu | nublado claro, com uma faixa quente e baixa no poente | 1 PNG 1024×512, `PanoramaSkyMaterial` |
| Luz ao longe | o **farol**: um quad emissivo que pisca a cada 6 s; 2 janelas acesas na vila | sem luz real |

- **Risco de cor única:** mar e céu no mesmo verde-cinza passam de 35%. O céu fica **creme-acinzentado** (a contratemperatura) e só o mar é verde-mar.

### Limites do Web (GL Compatibility)
- **Luzes:** 1 direcional (sem sombra dinâmica nas peças pequenas) e **no máximo 2 omni** no mapa: a brasa do breu e um lampião no fundo do armazém. Todo o resto é emissivo.
- **Água barata:** um plano opaco com textura que rola em 2–3 quadros (como o riacho do Moinho), sem refração nem transparência de mistura. A maré é o `y` do plano. O canal e a vala são a mesma água sobre fundo mais escuro. A espuma é uma tira com alpha de recorte.
- **Lama legível:** marrom-acinzentado molhado, com poças claras, a ≥ 25 L* da água. Conferir em captura com a luz do jogo (`porto_lama_legivel`): se lama e água se confundirem, a regra inteira vira punição invisível.
- **Custo de desenho:** o mapa é aberto e tudo fica à vista no G. Medir draw calls e ms por quadro no build Web antes da arte final.

### Ficha de composição por ambiente (`composicao-de-cenario`)
| Ambiente | Quem usa e para quê | O que se percebe ao entrar | Ponto focal | Pergunta de teste |
|---|---|---|---|---|
| Nave de carga | estivadores e o despachante: pesar, carimbar, empilhar | galpão escuro com um retângulo de mar claro na frente | o vão e a boia além dele | "Para onde vai o lixo aqui?" |
| Carreira | o calafate: puxar o bote, aquecer breu | uma rampa que some na água (ou na lama) | a brasa do breu e a régua | "Quando dá para queimar?" |
| Cais | pescadores e o guindasteiro | uma faixa comprida entre a banca e o mar | o guindaste e o mastro ao fundo | "O que mudou no mar desde que você chegou?" |
| Convés | a tripulação: carga amarrada, vela ferrada | um chão alto, mar dos dois lados, a flâmula | o mastro com a flâmula | "Para que lado você jogou? Por quê?" |

## 10. Lista de assets
**Forge** = procedural (tudo o que é modular, medido e com nós). **Meshy** = só o orgânico difícil, retexturizado com a nossa textura (D040). Prioridade: **0 = mínimo para o greybox jogável** (pode ser caixa com a medida certa), 1 = lote de arte 1, 2 = lote 2.

| # | Peça | Medida (m) | Nós | Estados | Rota | Pri. |
|---|---|---|---|---|---|---|
| 1 | Parede de tábua verde-mar 2×3 (lisa, com janela alta, com porta) | 2 × 3 | — | — | Forge | 1 |
| 2 | Vão de carga com lintel e pau de carga | 5 × 3 | `roldana` | — | Forge | 0 |
| 3 | Piso de tábua cinza de sal 2×2 (2 variações) | 2 × 2 | — | — | Forge | 1 |
| 4 | Pilar e viga de madeira molhada; tesoura do telhado | 0,4 × 3; vão de 6 | — | — | Forge | 1 |
| 5 | **Carreira** (rampa de pedra com bordas) | 4 × 4, desce 0,8 | `linha_devolucao`, `pe` | seca / molhada (material) | Forge | **0** |
| 6 | **Baixio** (malha de lama inclinada com a vala e o canal) | 26 × 8, de −0,8 a −1,6; fundo −2,8 | `vala`, `canal` | — | Forge | **0** |
| 7 | **Plano d'água** + tira de espuma | cobre o mapa | — | y −1,9 ↔ −0,3 | código | **0** |
| 8 | **Régua de maré** | poste de 2,6 | `marca` | marca baixa / alta, emissiva | Forge | **0** |
| 9 | **Boia de sinal** com sino | 0,9 de diâmetro | `sino` | deitada / em pé | Forge | **0** |
| 10 | **Caldeira de breu** com tripé e brasa | 0,9 × 0,9 × 1,1 | `boca`, `brasa` | acesa / apagada (vapor) | Forge | **0** |
| 11 | Bote | 3,2 × 1,3 × 0,6 | `rombo` | com rombo / calafetado; no fundo / boiando | Meshy (casco curvo) | 1 |
| 12 | Cabrestante | 1,2 de diâmetro × 1,0 | — | — | Forge | 2 |
| 13 | Cais, módulo de tábuas sobre estacas | 4 × 4 | — | — | Forge | **0** |
| 14 | Trapiche, módulo | 2,4 × 4 | — | — | Forge | **0** |
| 15 | Estacas com cabo (barreira) | módulo de 2 | — | — | Forge | 1 |
| 16 | Cabeço de amarra | 0,4 × 0,5 | `lugar_cabo` | — | Forge | 1 |
| 17 | **Coca: casco, convés, castelos, amurada, mastro** | 10,5 × 4,4; convés a 1,2; castelos a 1,6; mastro de 9 | `portalo_curto`, `portalo_ponta`, `flamula`, `escotilha` | — | Forge para convés, castelos e amurada (medida exata e colisão); **Meshy para o casco** (curvo) | **0** (convés em caixa) / 1 |
| 18 | **Prancha** | 3,5 × 0,9, sobe 1,2 | — | — | Forge | **0** |
| 19 | Flâmula e fitas de vento | 1,2; 0,4 | — | caída / esticada | Forge + código | **0** |
| 20 | Vela ferrada na verga, cordame | verga de 5 | — | — | Meshy (pano) | 2 |
| 21 | **Grade do vão** | 5 × 2,2 | `grade` | emperrada / aberta | Forge | 1 (0 no M) |
| 22 | **Guindaste de roda** | base 1,6 × 1,6; 4,5 de altura; braço de 3,5 | `braco`, `roda`, `fardo` | caído / girando | Forge | 1 |
| 23 | Lampião do cais (poste e de parede) | 2,4; 0,5 | `chama` | apagado / aceso | Forge | 1 |
| 24 | Sino do cais com pórtico | 2,2 × 2,6 | `badalo` | mudo / tocando | Forge | 2 |
| 25 | Varal de redes com rede e boias | 3 × 2 | `lugar_boia_1..3`, `rede` | rasgada / esticada | Meshy (rede) + Forge (varal) | 1 |
| 26 | Banca de peixe com toldo de lona | 3 × 1 × 2,2 | — | — | Forge | 1 |
| 27 | Estrado de carga com marcas | 4 × 1,2 | `lugar_caixote_1..4` | — | Forge | **0** |
| 28 | Painel de ganchos | 1,5 × 1,5 | `lugar_boia_1..2` | — | Forge | 1 |
| 29 | Pilha do guindaste (estrado baixo) | 2 × 2 | `lugar_caixote_1..3` | — | Forge | 1 |
| 30 | Caixote de 0,40 e caixote carimbado (3 carimbos) | 0,6 × 0,6 × 0,4 | — | — | Forge | **0** |
| 31 | Barril de vinho, barril de peixe, fardo | 0,7 × 1,0 | — | — | Forge | 1 |
| 32 | Balança da alfândega, âncora | 1,2 × 1,6; 1,8 | — | — | Forge / Meshy (âncora) | 2 |
| 33 | Provas: vinho, maresia, espinha, garrafa, boia de vidro, estopa, tábua solta, argola | pequenas | — | — | Forge | 1 (0 em cor chapada) |
| 34 | Escondidos: garrafa com mensagem, pato do capitão | pequenos | — | — | Meshy (pato) / Forge | 2 |
| 35 | Gaivotas (3 quads ou 1 modelo de 40 triângulos) | 0,5 | — | pousada / voando | Forge | 1 |
| 36 | Anel de mundo: horizonte com ilhas e farol, céu nublado | 1024×128; 1024×512 | — | — | 2 PNG | 1 |
| 37 | Barcos fundeados, fachadas da rua | fundo | — | — | recolorir `fundo/` | 2 |

**Mínimo para o greybox jogável (prioridade 0):** as 3 plantas em caixa (galpão, cais, trapiche, convés com castelos, 2 pranchas), a carreira, o baixio com vala e canal, o plano d'água com a maré, a régua, a boia com o sino, a caldeira de breu, a linha de devolução, o estrado, os caixotes de 0,40 e a flâmula. Sem isso a regra não se lê.

## 11. Escalada e robô
- **Tempo:** 100 / 140 / 180 s (pin do dono; não muda).
- **Provas por contrato, em fração do kit do acontecimento** (valores de partida; o gerador conta e o robô ajusta):
  | Densidade | P | M | G | Por quê |
  |---|---|---|---|---|
  | mancha | ×0,5 | ×0,45 | ×0,3 | o mapa é comprido |
  | resto | ×0,8 | ×0,7 | ×0,5 | jogar fora é o verbo do Porto: é o que menos se corta |
  | guardar | ×0,45 | ×0,4 | ×0,25 | cada guardar é uma viagem para a terra |
  | queimar | ×1 | ×1 | ×0,5 | no G cada fogo custa ~13 s de ida e volta |
  | + provas do Porto | 4 | 7 | 9 | seção 7 |
  | **Meta de contagem** | **~14** | **~18** | **~21** | abaixo dos ~14 / ~19 / ~25 do estudo: a Torre mostrou que 25 no G estoura (D042 fechou em 17) |
- **Carga em segundos (conta de papel; na Torre o papel dizia menos de 60% no P e o robô mediu 74–97%, então estes números devem subir):**
  | | Gesto | Caminho | Artefato | Maré e vento | Total | % do relógio |
  |---|---|---|---|---|---|---|
  | P | ~31 s | ~20 s | ~5 s | ~6 s | ~62 s | 62% |
  | M | ~40 s | ~36 s | ~9 s | ~10 s | ~95 s | 68% |
  | G | ~46 s | ~47 s | ~13 s | ~26 s (inclui 1 viagem de fogo) | ~132 s | 73% |
- **Meta:** o robô ótimo fecha em **70–85%** do relógio, nos 3 acontecimentos × 3 tamanhos, 2 rodadas por célula.
  - Abaixo de 70%: sobe a carga **em camada** (mais 1 maresia na carreira ou mais 1 estopa), nunca em contagem.
  - Acima de 85%: corta primeiro o guardar do G, depois as manchas.
- **O que o robô precisa saber antes de o greybox ser mostrado:**
  1. **ler a maré** (reaproveita a leitura do Relógio de Flores): não leva fogo à carreira se a cheia chega antes de terminar; na baixa, escolhe entre vala e esperar;
  2. **ler a rajada:** no convés, não joga a estibordo na rajada;
  3. **ralo de área** que liga e desliga (o baixio), além do ralo fixo (vala, canal);
  4. **desníveis** pelo que já existe: a carreira como rampa (Moinho); o convés como andar a 1,2 m com duas ligações do tipo prancha (formato `andares` e `ligacoes` da Torre).
- **Chaves novas propostas para o `feel.gd` (fora dos pins):** `mare_ciclo` 40 s · `mare_aviso` 3 s · `mare_y_cheia` −0,3 · `mare_y_baixa` −1,9 · `devolucao_t` 3 s · `vento_ciclo` 20 s · `vento_rajada` 8 s · `vento_atraso` 6 s · `vento_aviso` 3 s · `vento_cone` 60° · `breu_rajada_mult` 2.

### Testes nomeados (`--lab-teste=porto_...`)
| Teste | O que prova | Regra |
|---|---|---|
| `porto_mare_ciclo` | 20 s + 20 s, começa na baixa e termina na baixa em 100, 140 e 180 s; os 3 sinais saem 3 s antes, na mesma ordem | 9 |
| `porto_mar_filtra` | resto na água some; objeto de fogo e de guardar voltam à linha de devolução em ≤ 3 s e não contam; o artefato na água quebra | 11, 12 |
| `porto_lama_devolve` | resto na lama na baixa fica à vista e não conta; na enchente chega à linha de devolução em ≤ 3 s, com o mesmo valor; nada novo nasce | 11 |
| `porto_vala_sempre` | do pé e do topo da carreira, o resto na vala some na baixa e na cheia | 6 |
| `porto_arremesso_alcance` | da borda, na baixa: o arremesso reto a 9 m/s cai na lama (≥ 0,8 m antes do canal); o arremesso com impulso (≥ 10 m/s, ~20° acima) chega ao canal | 6 |
| `porto_carreira_jogador_parado` | jogador parado no pé da carreira durante a enchente: a água não passa de 0,5 m, ele anda livre, nada do que segura se perde | 9, 10 |
| `porto_carreira_progresso` | mancha a 50%, 2 de 4 pregos no bote e barra de queima a 50%: a cheia cobre, a baixa volta e os três continuam onde estavam | 11 |
| `porto_fogo_mare` | o breu aceita objeto só na baixa; o objeto de fogo largado na carreira vai para a linha de devolução na enchente; a barra congela | 12 |
| `porto_grade_vao` | com a grade emperrada o resto bate e volta com o aviso; consertada, o vão leva (na cheia). Registra os segundos economizados | 7 |
| `porto_pranchas10` | sobe e desce 10 vezes cada prancha sem travar; emendas rentes (o corpo não sobe degrau) | 14 |
| `porto_artefato_prancha` | desce a prancha e a rampa lateral do castelo com o artefato sem quebrar; não sobe no caixote de 0,40 m | 13 |
| `porto_pulo_caixotes` | de mãos livres, pula a fileira de 0,40 m e o degrau dos castelos; nenhum caminho obrigatório pede pulo | — |
| `porto_vento_contra` | na rajada, arremesso a ≤ 60° contra o vento volta e cai no convés a ≤ 2 m; fora da rajada, some | 9, 10 |
| `porto_vento_estados` | os 4 estados da tabela 4.3: estibordo, bombordo e proa levam ou devolvem como escrito | 3 |
| `porto_proa_sempre` | da proa e da ponta do trapiche o mar leva nos 4 estados | 6 |
| `porto_fogo_g_ida` | convés → carreira com um objeto de fogo: ida ≤ 8 s (cabe na janela da rajada) | 5 |
| `porto_marcos` | capturas de 8 pontos (2 por ambiente): régua, boia, fumaça do breu, mastro ou carroça à vista ou a 1 curva | 8 |
| `porto_lama_legivel` | captura com a luz do jogo, da borda do cais, na baixa e na cheia: lama e água a ≥ 25 L* | 9 |
| `porto_gigante_prancha` | (quando o Gigante entrar) a viga fecha só a prancha curta; a da ponta nunca | 6 |
| `porto_robo_PMG` | tabela de 3 acontecimentos × 3 tamanhos × 2 rodadas, em 70–85%, 0 erros de script | 5, 14 |

### O acontecimento no Porto
- **O Porto nasce jogável com os 3 acontecimentos que já existem** (dragão, slime, roubo; D008: qualquer acontecimento cai em qualquer cenário).
- **O Gigante** é o ataque proposto para estrear aqui (`ataques-r1.md` §3), mas a crítica o deixou em ADIA. O encaixe já fica desenhado, sem depender dele:
  - a regra "No Caminho" cai no **gargalo de cada tamanho** e nunca no único caminho: P = a viga atravessa o **vão de carga** (ocupa o lugar da grade; nunca os dois juntos); M = a passagem nave ↔ cais (sobra a volta pela rua); G = a **prancha curta** (sobra a da ponta);
  - as peças grandes do Gigante não cabem no Balde: com ele, a hora da maré pesa mais;
  - o Gigante carrega consertar, e o Porto tem 6 consertos vivos para ele.
- **Carga e regras dos ataques em fração** do que sobra depois da densidade, com mínimo 1 (achado F4 da crítica dos ataques).

## 12. Riscos
| # | Risco | O que pode dar errado | Saída |
|---|---|---|---|
| 1 | **Espera pelo fogo** | sobra só um objeto de fogo e a maré está cheia: até 20 s parado (a crítica da Torre reprovou esperar) | o contrato termina na baixa; a pista constante existe; telemetria: segundos parado com fogo na mão (meta < 5 s por contrato). Se passar, a cheia cai para 16 s e a baixa sobe para 24 s |
| 2 | **A rajada é fraca sozinha** | muda 2 verbos; atravessar o convés custa ~1 s | o peso vem do erro visível (volta na cara, Balde devolvido) e da tabela de 4 estados. Se o dono ou o crítico reprovarem: **o G fica sem vento** e a torção vira "o convés é seco: sem fogo, e o lado do trapiche só leva na cheia" |
| 3 | **Lama e água se confundem** | com céu nublado, as duas ficam cinza: a regra vira pegadinha | `porto_lama_legivel`; a boia deitada e a régua como pista que não depende da cor do chão |
| 4 | **O arremesso longo anula a maré** | quem tem boa mão ignora a baixa | o Balde não arremessa; o fogo continua preso à maré; o canal fica a 8 m. Se o robô com arremesso perfeito fechar abaixo de 70%, o canal vai a 9 m |
| 5 | **Começar na baixa esconde "o mar inteiro"** | os primeiros 20 s mostram lama | é de propósito: a chegada do mar aos 20 s é o momento memorável. Se o dono preferir ver o mar primeiro, a ordem inverte, mas aí o contrato termina na cheia, com o fogo apagado nos 20 s finais |
| 6 | **Devolução longe no G** | errar do convés manda o resto para a carreira, a ~28 m | é o custo do erro crescendo com o tamanho. Se pesar demais, um 2º ponto de devolução na base do trapiche |
| 7 | **Dois relógios no G** | maré e vento juntos confundem | o vento é preso à maré (sempre 6 s depois do sino) e os sinais usam canais diferentes: sino e água para a maré, flâmula e assobio para o vento |
| 8 | **Artefato longe** | ~35 m com a mão ocupada; na Torre isso quebrou o G (D043) | não há rampa íngreme nem parede curva; se o robô estourar, a carroça do G vai para o portão do cais (~22 m) |
| 9 | **Robô** | precisa ler maré, vento e ralo que liga e desliga | reaproveita o leitor do relógio e os `andares`/`ligacoes`. **Sem a tabela `porto_robo_PMG`, o greybox não é mostrado** |
| 10 | **Web** | o plano d'água cobre meia tela; mapa aberto com tudo à vista | água opaca sem refração; 2 omni; medir no build Web antes da arte |
| 11 | **Prazo** | o Porto está marcado para 08/12 e a Mansão para 11/12 | ordem de corte: (1) a rajada atiça o breu; (2) o bote que boia vira só troca de estado; (3) o sino do cais; (4) o guindaste sem animação; (5) castelos no nível do convés. **Nunca cortar:** a maré com devolução, a carreira com a vala, o mar que só leva restos, o robô lendo a maré |
| 12 | **Pato de borracha num porto medieval** | o nome vem do estudo do escritório | fica como piada anacrônica, no tom do jogo; a escrita confirma |

## 13. Decisões tomadas sem o dono (D063: para ele confirmar na volta)
1. **O barco não balança.** A tabela do `moinho-r2.md` dizia "o convés balança". Um convés que se mexe e recebe objetos fere a regra 10 do estudo e dá enjoo em 1ª pessoa. A coca está encalhada; quem se mexe é a água, o vento e a flâmula.
2. **O fogo do Porto é a caldeira de breu, e ela só acende na maré baixa.** Alternativa descartada: fumeiro de peixe sempre aceso (parecido com a estufa do Moinho).
3. **A maré é o capítulo; o vento é só a torção do G.** P e M não têm vento.
4. **Ciclo de 20 s + 20 s, sempre começando e terminando na baixa.**
5. **O que cai na lama volta para um lugar só** (o topo da carreira), em vez de ser levado quando a água sobe. É a frase do dono: "o vento e a maré devolvem o que você jogou mal".
6. **O conserto que destrava é a grade do vão** (destrava o jogar fora por ali), e não um estrado quebrado que destrava o guardar, que repetiria o armário da Forja e a estante da Torre.
7. **O M não tem regra nova,** só a grade. O estudo permite ("no máximo uma").
8. **P é um galpão de duas naves com a carreira dentro** (1 sala, 72 m²), para o fogo e o ralo de sempre existirem já no P.
9. **Contagem de provas ~14 / ~18 / ~21,** abaixo do estudo, pela lição do G da Torre.
10. **Cores de prova: vinho e ocre.** A mancha nova do roteiro, a maresia, é o limo ocre. As paredes do armazém são pintadas de verde-mar.
11. **O Porto estreia com os 3 acontecimentos atuais;** o Gigante fica encaixado no papel, para depois.
12. **A carroça fica na porta de terra do armazém nos 3 tamanhos;** o artefato do G nasce no convés.
13. **Os dois escondidos** são os do estudo do escritório, com endereço fixo: a garrafa na carreira (esfregar) e o pato no camarote (pular, só no G).

## 14. Conferência contra as 14 regras do estudo
| # | Regra | Estado | Onde está no texto |
|---|---|---|---|
| 1 | Uma ideia de espaço, numa frase | **passa** | §1: superfície que cresce e encolhe |
| 2 | Tabela contra os anteriores, 3 de 4 linhas diferentes | **passa** | §1: formato, ralo, queima, guardar, volta e atmosfera diferem; as 3 semelhanças possíveis estão respondidas |
| 3 | P apresenta, M desenvolve, G torce; no máximo uma regra nova por tamanho; a torção não volta | **passa** | §3: P = maré; M = nenhuma (uma peça: a grade); G = rajada, com um efeito principal e um segundo marcado para corte. A rajada não volta no capítulo seguinte |
| 4 | A regra do lugar muda ≥ 4 dos 6 verbos | **passa** (maré: 4 de 6, conta honesta) | §5. A rajada sozinha muda 2: declarado, com saída no risco 2 |
| 5 | O tempo não muda; espaço novo com menos provas; robô em 70–85% | **passa no papel; falta medir** | §11: 100/140/180 s; ~14/~18/~21; a densidade cai de 0,19 para 0,10 prova/m². Nenhum número foi medido |
| 6 | Duas rotas da porta ao ralo, custos diferentes; a longa nunca fecha | **passa** | §4.1 e §4.2: borda (só na cheia) × vala (sempre); no G, estibordo × proa e ponta do trapiche |
| 7 | Toda sala do M e do G tem 2 saídas ou atalho que se abre | **passa** | §3: laço pela rua no M; cais com nave e portão; convés com 2 pranchas; o trapiche fecha o laço pelas duas pranchas; a grade reabre o vão |
| 8 | De qualquer ponto, um marco visível ou a 1 curva | **passa no papel; falta captura** | §4.6: mastro, fumaça do breu, régua, boia, carroça. Teste `porto_marcos` |
| 9 | Todo efeito avisa com imagem e som, ≥ 2 s antes, na mesma ordem; nada aleatório | **passa** | §4.2 e §4.3: 3 s, 3 sinais, ciclo fixo, pista constante. Depende de `porto_lama_legivel` |
| 10 | Nada que se move recebe objeto | **passa** | o barco é fixo; a água só leva ou devolve; o vento só toca o que está no ar; o fardo do guindaste é decoração; o bote que boia manda o que cair nele para a devolução; nenhuma barreira se mexe |
| 11 | O erro custa tempo ou valor; nada desfaz trabalho fechado | **passa** | §4.2: a devolução não cria prova nem tira valor; o progresso fica; a barra congela; o mar não devolve o que levou |
| 12 | Fogo e ralo têm razão de estar ali | **passa** | §2 e §4.4: breu de calafate na carreira; nada de fogo no armazém nem no convés; o ralo é o mar |
| 13 | Andar novo tem razão própria e jeito rápido de descer | **passa** | convés: carga, vento e três lados de mar; desce por 2 pranchas. Carreira: fogo, bote, maresia e vala; 4 m de rampa |
| 14 | O robô prova o nível, inclusive o vertical | **passa como condição; falta fazer** | §11: 4 capacidades pedidas e 20 testes nomeados. Sem `porto_robo_PMG`, o greybox não é mostrado |

**Correções feitas nesta conferência, antes de entregar:**
- *Regra 10:* o rascunho tinha o convés balançando e a água empurrando o jogador para fora da carreira. Saíram os dois: barco fixo, e a carreira ficou rasa (0,5 m na cheia) para ninguém precisar ser movido.
- *Regra 3:* o rascunho dava ao M um "atalho que se paga" e à rajada três efeitos (volta, voa mais longe, atiça). Ficou: M sem regra nova; rajada com um efeito principal e um segundo, marcado como primeiro corte.
- *Regra 6:* o P não tinha ralo de sempre. Entrou a vala do bote, no pé da carreira.
- *Regra 11:* a barra de queima cairia 10% por segundo com o fogo apagado pela maré. Agora congela.
- *Regra 4:* a tabela dizia que a maré mudava os 6 verbos. Ficou a conta honesta: 4 de 6.
- *Regra 5:* as contagens estavam em número absoluto por zona. Viraram fração (≤ 20% abaixo da linha da maré; 50–60% dos restos do G no convés).

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-25 | Primeira versão | D063: produção direta dos cenários 4 e 5 com o dono fora |
