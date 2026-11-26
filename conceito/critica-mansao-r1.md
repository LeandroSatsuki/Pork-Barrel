# Crítica isolada: Mansão do Barão r1 (Pork Barrel, cenário 5 e final)

Crítico: subagente isolado, 25/11/2026. Não escrevi o conceito e não o corrijo.
Método: `game-design-critic` (auditoria em 4 camadas, defeito provado × risco observado, opções desacopladas). O `aprendizado.md` da skill está vazio: não havia regra do dono para conferir.
Objeto: `conceito/mansao-r1.md`.
Lido: `pesquisa/estrategia-de-cenarios.md`, `conceito/critica-torre-r1.md`, `torre-r2.md`, `torre-r3.md`, `moinho-r2.md`, `porto-r1.md` (já existe; o autor da Mansão não o leu), `niveis/torre.md`, `FEEL.md`, `narrativa-r3.md`, `ROTEIRO.md`, `DECISOES-DO-DONO.md` e, para um ponto só, `game/scripts/local/jogador.gd` (o sino).
Não lido: `reserva/`, `frame-and-deny-proto`.
Estado: **crítica de papel.** Nada foi construído nem jogado. Toda conta marcada "minha" é conta sobre as medidas do próprio conceito. Onde uso número medido, cito o arquivo.

## Nota: 5 / 10 — ENTRA SE

**Classificação: DEFEITO PROVADO (veto) em 4 pontos (a onda em série, o cordão, a geometria e o verbo órfão da lanterna); o resto, incluindo os números, é risco observado com medida da Torre por trás.**

- O documento é o mais cuidadoso dos cinco conceitos: função antes da planta, filtro dos 4 ralos, aviso da porta, casos de borda, testes com nome. A ficção ("vistoria por alas", o baile na sala ao lado) é boa e é D059 puro.
- Mas **a ideia do capítulo não acontece no P nem no M.** A ala seguinte só abre quando a atual fecha. Então, quando a porta abre, a ala velha já não tem prova. O jogador joga a Forja, depois o Moinho, depois a Torre, uma atrás da outra. Isso é uma coletânea, não uma composição.
- O que cria a composição de verdade (duas alas vivas ao mesmo tempo) só existe no par do G e no **cordão**, que o conceito marca como "primeiro item a cortar", que não tem custo (estratégia dominante) e que usa a mesma tecla e o mesmo tempo do sino que encerra o contrato.
- **Os números não fecham contra a Torre medida.** O G com 23 provas repete o erro que a D042 já corrigiu.
- **Duas peças da planta não cabem** nas medidas escritas (a escadaria e a rampa do pátio).
- **O pátio não é a regra do Porto.** O `porto-r1.md` fechou a superfície como maré com hora. O pátio ficou sendo uma lixeira grande.
- **Escopo:** inteira, a Mansão não cabe até 14/12 com o Porto na frente.

A autoconferência do conceito diz "14 de 14 no papel". A minha dá **8 OK (7 com ressalva) e 6 FALHA.**

---

## 1. As 14 regras do estudo

| # | Regra | Estado | Evidência no texto |
|---|---|---|---|
| 1 | Uma ideia de espaço, numa frase | **OK, com ressalva** | A frase existe (§1). Só que "composição" pede duas regras vivas ao mesmo tempo, e a regra da onda ("abre quando fecha") garante o contrário no P e no M (§2 desta crítica). |
| 2 | Tabela contra os anteriores, ≥ 3 de 4 linhas | **OK no capítulo, com ressalva grave por ala** | No capítulo, as 4 linhas diferem. Por ala, não: a tabela "Fica igual" da §3 diz que a cozinha mantém "ralo em linha, 2 travessias, fogo no fundo, margem seca". É a planta do Moinho P em 4,5 × 7,5 m. O salão é "a fornalha de casaca", nas palavras do autor. A frase "repete peças soltas, nunca uma planta" é contradita pelo próprio texto. |
| 3 | P apresenta, M desenvolve, G torce; 1 regra nova por tamanho | **FALHA** | **P:** onda + teto + cordão + quadro de campainhas + 2 alas com 2 regras. É o P mais carregado do jogo. **M:** "nenhuma", mas entram a bomba que destrava um **ralo** (nunca houve ralo trancado) e duas subidas. **G:** o par **e** os objetos trocados de ala **e** o repuxo, que o Porto não ensina (§2). São 3. |
| 4 | A regra do lugar muda ≥ 4 de 6 verbos | **FALHA no P e no M; passa no G** | A regra do lugar é a onda. No P ela não muda verbo nenhum: o salão se limpa como a Forja e a cozinha como o Moinho. No M muda queimar (o papel desce à lareira). Guardar que cruza andares é da Torre, não da onda. No G o par muda jogar fora, guardar, queimar e artefato. A tabela "4 de 6 fortes" da §6 descreve o G e é apresentada como se valesse para o capítulo. |
| 5 | Tempo fixo; menos provas; robô em 70–85% | **FALHA nos números** | 14 / 18 / 23 e "~80%". A conta usa 5,5–6,2 s por prova. A Torre mediu outra coisa (§4). O próprio `porto-r1.md` avisa: "na Torre o papel dizia menos de 60% no P e o robô mediu 74–97%". |
| 6 | Duas rotas com **custos diferentes** | **FALHA no custo** | As rotas existem, os custos não diferem. Mesa de banquete: ~7 m × ~10 m, **0,7 s** de diferença. Escadaria × escada de serviço, pelos números do texto: **1,3 s × 1,2 s**. Do escritório à lareira, conta minha: ~15 m pela escadaria, ~14 m pela de serviço. A crítica da Torre reprovou diferença de 1–2 s como "ninguém percebe". Aqui é menos. |
| 7 | Toda sala do M e do G tem 2 saídas ou atalho | **OK, com ressalva** | Confere na §5. Falta dizer que a porta de serviço (cozinha → beco → pátio) é porta de onda no G. Como está, o jogador entra no pátio pelo beco antes do par 2. |
| 8 | Marco visível ou a 1 curva | **OK, com ressalva** | O salão passa. Duas leituras "da porta" são falsas pela planta: a cozinha e o hall (§2). |
| 9 | Aviso com imagem e som, ≥ 2 s, mesma ordem | **OK, com ressalva** | 3 s, 3 sinais, ordem fixa. Mas dois dos três sinais são imagem **no salão** (lâmpada do quadro, faixa de luz). Quem fecha a cozinha no M está de costas para tudo isso: sobra o som. No par do G tocam duas sinetas ao mesmo tempo, em portas opostas: não está escrito como se lê. |
| 10 | Nada que se move recebe objeto | **OK, com ressalva** | O vão da porta está resolvido. Falta a zona de varredura das folhas: elas abrem **para dentro da ala nova**, onde há provas no chão. E o lustre arriado a 1,6 m é uma prateleira de 1,6 m de diâmetro que depois sobe. |
| 11 | O erro custa tempo ou valor; nada desfaz | **OK** | Onda nova é ala nova; o teto não tira nada; o progresso fica. |
| 12 | Fogo e ralo têm razão de estar ali | **FALHA em 2 de 4 ralos** | Lareira, fogão e pia passam. **Tanque:** água parada que faz o lixo sumir e cospe moedas. O canal tem correnteza, o poço tem corrente de ar, o mar tem maré. O espelho d'água do patrão não tem nada. É a pergunta do dono ("por que tem uma fornalha no moinho?") com outro objeto. **Monta-pratos:** "a função manda (o prato sobe da cozinha)", mas a boca fica em (−1,5; −7,6), a 3 m da cozinha, do outro lado do vão da escada de serviço, e **a cozinha não tem boca**. Um monta-pratos que não abre na cozinha. |
| 13 | Andar novo com razão própria e descida rápida | **OK, com ressalva** | Razão: papelada, estante, artefato. Descidas: duas. Mas a escadaria não cabe no hall como medida (§2). |
| 14 | O robô prova o nível | **FALHA (não cumprida)** | O robô vertical existe. Faltam 4 capacidades e a tabela. Na Torre, cada geometria nova custou rodadas: r20, r21, r21b, r21c, r21d, r22, r22b, r23 (`niveis/torre.md`). |

---

## 2. A composição

### Defeito provado 1: a onda em série apaga a composição no P e no M
- **Evidência (lógica do próprio texto):** "A ala seguinte abre quando a ala atual fecha. Fechar = a última prova da onda foi resolvida" (§4). Logo, no instante em que a cozinha abre, o salão tem zero provas.
- A §3 diz: "Um resto do salão pode ir à lareira ou, depois da onda 2, à pia da cozinha. É a decisão de rota do capítulo." **Depois da onda 2 não há resto no salão.** A decisão só existe para quem estourou o teto, ou seja, para quem está perdendo.
- O contrário também é vazio: resto da cozinha na lareira? A pia corre ao longo de toda a bancada. Resto do hall na pia? A boca está ali.
- **O que sobra de ligação entre alas no P:** nada. **No M:** o papel do escritório que desce à lareira (obrigatório, sem escolha). **No G:** o par, que é a única composição verdadeira do documento.
- **Por que importa:** o jogador do P joga 45 s de Forja e 55 s de Moinho pequeno. No capítulo final. É o "só junta" sem o "junta".
- **Teste do minuto 10:** o que o jogador faz na Mansão que não fez nos capítulos 1 a 4? No P e no M: esperar uma porta. **Falha.** No G: escolher entre dois fogos e dois ralos vivos. Passa.

**Opções (excludentes):**
- **A, reduzir:** o par vira a regra de base. O P abre salão e cozinha juntos, sem onda. A onda entra no M (par → hall/escritório). O G torce com outra coisa (ver mudança 7). Menos estados de porta no P.
- **B, aprofundar:** a porta abre quando faltam 2–3 provas na ala, não zero. A ala velha sempre tem sobra quando a nova chega. Quem fecha a ala **antes** de pôr o pé na seguinte ganha o selo dourado do quadro com valor (% do pedido). Vira escolha: fechar limpo ou juntar viagens.
- **C, hipótese medida:** fica como está e o robô e o dono medem. **Métrica de falha:** menos de 15% das provas do P e do M resolvidas com ralo ou fogo de outra ala.

### Defeito provado 2: o cordão é estratégia dominante e disputa a tecla do sino
- **Evidência:** o cordão antecipa a ala "com o mesmo aviso de 3 s" e **não custa nada** (§4). Mais ralos, mais fogos, mais informação, zero de perda: puxar todo cordão no segundo 0 é sempre certo. A única regra nova do capítulo desaparece pela própria válvula.
- **Evidência de código:** o cordão é "segurar E por 0,6 s (o mesmo gesto do sino)". Hoje, segurar E por `sino_segurar` (0,6 s) chama `local.encerrar("sino")` em qualquer lugar do mapa (`jogador.gd`, linhas 679–683). Como escrito, puxar o cordão encerra o contrato.
- **Opções:** **A)** cortar o cordão (o autor já o pôs em 3º na lista de corte). **B)** manter com custo: abrir antes da hora perde o selo da ala (casa com a opção B acima) e usa outro gesto. **C)** manter grátis e medir: uso acima de 80% no segundo 0 = a onda não existe.

### Cada ala é reconhecida em 2 s?
| Ala | Veredito | Evidência |
|---|---|---|
| **Salão = Forja** | **sim, e é reskin por ala** | Fogo de frente, ralo e queima no mesmo ponto, armário a 5 m. Reconhece na hora porque é a mesma sala com mesa no meio. São os primeiros 40–80 s de **todo** contrato da Mansão. |
| **Cozinha = Moinho** | **não como descrito** | O texto promete "água correndo em linha reta a partir da porta" e fogo "oposto à porta". Pela planta, a porta fica na parede **leste**, em z −1,8, e a bancada corre de sul a norte em x −7,2..−6,3. O jogador entra olhando para oeste e vê a bancada **de lado**, a 1,8 m. O fogão fica 90° à direita, a 6 m. No Moinho a porta ficava na ponta e se olhava ao longo do canal. |
| **Hall/Escritório = Torre** | **fraco** | "Duas molduras acesas vistas da porta do hall." Conta minha: da porta (2,5; −3) à boca (−1,5; −7,6) são 6,1 m a ~41° à esquerda de quem entra. O FOV é 80° (±40°): a boca nasce fora do quadro ou na borda. O que se vê de frente é o pé da escadaria, a 0,8 m. E uma portinhola de 0,8 × 0,5 m na parede não é "a coluna": na Torre o ralo era o centro do mundo. |
| **Pátio = Porto** | **não** | O `porto-r1.md` fechou a regra: maré de 40 s (20 de baixa, 20 de cheia), o mar só leva na cheia, devolução num lugar só, fogo só na baixa; no G, rajada. O que o jogador aprende no Porto é **ler a hora**. O pátio não tem hora. O risco 1 do próprio conceito ("parecido, mas outro") se cumpriu. |

### O pátio, sozinho
- O repuxo ocupa 1,5 m² de 14,4 m². O texto diz: "quem mira a água acerta". Com o cone de ajuda de 12° do FEEL, a devolução quase nunca acontece. **A regra do pátio é nenhuma.**
- É o ralo mais fácil do jogo, na última ala do último contrato.
- O peso real do pátio é só distância: 66 m², fogo sem fogo, artefato a ~29 m.
- **Veredito do pátio com provas: ADIA.** Vira chegada sem provas (o autor já lista isso como 5º corte). Opção que aprofunda, se sobrar prazo depois de o Porto ser jogado: o chafariz liga e desliga numa hora fixa, puxada pelo relógio de pêndulo do hall (a peça já existe na lista). Aí o pátio herda "ler a hora" de verdade.

### Domina ou repete?
- **P e M: repete.** Alas em fila, cada uma menor e mais fácil que o cenário de origem.
- **G: domina,** nos primeiros 80 s (salão e cozinha vivos juntos). É o melhor trecho do documento.
- A casa como sistema (a lareira é o fogo de todos; o laço por trás da lareira) é boa ideia e está subaproveitada: o laço não dá vantagem (1 m de diferença).

### Geometria que não fecha (defeito provado 3, aritmética)
1. **A escadaria não cabe no hall.** Hall: z −9,5..−3 = 6,5 m. Pé a 0,8 m da porta + rampa de 5,2 m + patamar de 1,3 m = **7,3 m.** Sobram 0,5 m para o patamar, e a cápsula tem 0,6 m de diâmetro. (Com rampa de 4,4 m dá 34°, dentro do limite.)
2. **A rampa do pátio termina no tanque.** A porta da frente está em z 3,5 e a borda do tanque em z 6,0: **2,5 m**, contando 1 m de parede. A rampa tem 2,4 m. Sobra 0,1 m de chão diante de uma borda de mármore de 0,7 m. O anel norte do pátio tem 1,5 m no total.
3. **A escrivaninha "contra a balaustrada".** Poltrona (0,45 m), escrivaninha (0,78 m), balaustrada (1,0 m), pulo de 0,54 m: é uma escada de três degraus para cair 3 m no hall. Não é grave (com o artefato o pulo é 0,25 m), mas é descida não desenhada. Vale também para qualquer caixote de 0,36–0,54 m encostado na bancada da cozinha: ele anula as 2 travessias.

---

## 3. As ondas

### Justas e legíveis?
- **Legíveis: sim.** Regra fixa, lugar e som fixos, quadro com estado. É a parte mais bem escrita.
- **Justas: sim.** Nada fecha, nada some, o teto solta quem empacou.

### Decisão ou espera?
- **Espera: pouca.** 3 s de aviso e porta a ≤ 10 m. O conceito aprendeu com o Relógio de Flores.
- **Decisão: quase nenhuma.** O teto não é escolha. O cordão é dominante (acima).
- **O teto vira a regra de fato.** Conta minha com os números da §12:

| | Onda 1, robô (papel) | Teto | Folga | Jogador mediano (robô ÷ 0,8) |
|---|---|---|---|---|
| P | 8 × 5,5 = 44 s | 45 s | 1 s | 55 s: **abre pelo teto** |
| M | 6 × 5,8 = 35 s | 40 s | 5 s | 44 s: **abre pelo teto** |
| G | 11 × 6,2 = 68 s | 80 s | 12 s | 85 s: **abre pelo teto** |

  Se o robô ótimo fecha a 1–12 s do teto, a pessoa nunca fecha antes. "A ala abre quando você fecha" vira "a ala abre no horário". A alternativa que o autor descartou na decisão 3 é o que o jogador vai viver. A telemetria do próprio conceito ("> 50% das ondas pelo teto = carga alta") dispara no papel.
- **Falta um número na tela.** O quadro mostra o estado da ala, não quantas provas faltam nela. O pedido total aparece inteiro, com as alas fechadas dentro. Quem deixou uma prova para trás não sabe e roda até o teto.

### Há deadlock?
**Travamento duro: não,** enquanto o teto existir. O conceito está certo em pôr o teto no "nunca cortar".

**Travamentos moles (a onda não consegue fechar e só o teto abre):**
1. **Falta a invariante do gerador.** Em nenhum lugar está escrito: "toda prova da onda N tem ralo, fogo e lugar de guardar numa ala já aberta". O kit do acontecimento traz os próprios objetos de guardar, e a Mansão tem 5 móveis com classes fechadas (taça, panela, pasta, bengala, lanterna). A Torre já tropeçou nisso: "as classes dos lugares não batem com a guarda da Torre" (`niveis/torre.md`, r23). `mansao_onda_fecha` não testa isso.
2. **Objetos trocados no par do G:** ficam dentro do mesmo par nos dois exemplos, então não travam. Mas isso é exemplo, não regra escrita. E o ataque do roubo ("Trocado", em refação) também troca coisas de lugar: duas trocas no mesmo contrato, sem regra de convivência.
3. **O artefato do roubo.** Na Torre, o tesouro do roubo existe desde o segundo 0. No G da Mansão a carroça fica depois da porta da frente, que só abre com o par 2 (até 80 s). Não está dito onde o tesouro nasce nem o que acontece com ele até lá.
4. **A porta de serviço do G** (regra 7, acima): aberta, fura a onda; fechada, é uma 4ª passagem do par sem aviso descrito.
5. **A bomba quebrada** não trava (a lareira fica a ~2 m da porta da cozinha). Confere.

---

## 4. Os números contra a realidade

### O que a Torre mediu (`niveis/torre.md`)
| Fato medido | Onde |
|---|---|
| G com 23–25 provas: **estourou o relógio nos 3 acontecimentos**, 4 a 10 provas restantes | r21 |
| O G só passou a fechar com **17 provas** (D042) | r21b, r22 |
| Com 17, o G fecha em 73–87%; **o dragão G do r23 ainda estoura**, 8–9 restantes | r22, r23 |
| P com ~14 provas em ~60 m²: 72%, 89% e **97%** | r23 |
| M com ~19: 82%, 83%, 67% | r23 |
| Papel × medido no P: o papel dizia < 60%, o robô mediu 74–97% (fator 1,25–1,6) | citado em `porto-r1.md` §11 |

### A conta da Mansão
- **De onde saem os 5,1–6,9 s por prova:** do **P** da Torre (72 s e 97 s ÷ 14). É o tamanho mais barato. No G com 17 provas, o melhor caso medido dá **7,7–9,0 s por prova** (131–154 s ÷ 17), e isso contando como feitas as 3–6 que sobraram.
- **G da Mansão, 23 provas:**
  - a 6,2 s (papel do autor): 146 s, 81%;
  - a 7,7–9,0 s (Torre G medida): **183–213 s, 102–118%.** Estoura.
  - teto de provas para caber em 85% (153 s): **16 a 19.**
- **O par 2 sozinho, com os custos do próprio texto (conta minha):** 2 papéis do escritório (~19 s) + 1 fogo do pátio à lareira (~8 s) + 2 guardar que cruzam andares (~14 s) + 1 objeto trocado de ala (~10 s) + artefato (~12 s) = **~63 s para 6 provas e o artefato.** Sobram 6 provas baratas (~30 s) e 3 s de porta: **~96 s dos 100 s** que o teto deixa. Com o par 1 em 68 s, o total é ~164 s (**91%**), ainda no papel e ainda sem o fator da Torre.
- **"Mais plana, então aguenta mais":** o argumento compara desnível e esquece que o G da Mansão tem 4 travessias obrigatórias, 2 alas sem fogo e o artefato mais longo do jogo.
- **P com 14:** a Torre P já passa de 85% em 2 de 3 acontecimentos com 14 provas em 60 m². A Mansão P tem 86 m², 2 travessias e uma porta. Espero 90–100%.
- **O artefato:** "~29 m, ~11 s". O caminho confere (minha conta: ~31 m). Mas no r21c o robô levou **33–35 s** do laboratório à carroça, um trecho que estimo em ~28 m. Depois da D044 isso deve ter caído; o `niveis/torre.md` não traz a medida nova. Não use 11 s.

**Resposta à pergunta 4: não é crível.** 23 no G é o r21 da Torre de novo. Partida defensável: **12 / 17 / 17**, e o robô sobe em camada se ficar abaixo de 70%.

---

## 5. Escopo

### Quantas peças (contagem minha sobre a §11)
| | Completa | Com o corte recomendado |
|---|---|---|
| Modelos novos da Forge | ~39 | ~24 |
| Modelos do Meshy | **8** (o texto diz 7: conta "busto e troféu" como um) | 3 (lustre, relógio, busto) |
| Retexturas de reuso | ~20 | ~14 |
| Superfícies novas do kit (lambri, papel de parede, parquet, ardósia, mármore) | 5 | 4 |
| PNG de mundo | 2 | 2 |
| Luz por ala | 5 alas | 4 |

O "P: 14 peças" do texto conta só as caixas do greybox. Três reusos citados não existem com esse nome: há `cadeira_ok/quebrada` e `cofre_arrombado` em `provas/`; não achei `gaveta`.

### Dias (estimativa minha, pelo ritmo observado na Torre; não é medida)
| Frente | Completa | Com o corte |
|---|---|---|
| **Programador** | **~7 dias:** portas, quadro e ondas (1); planta de 2 andares, 4 ralos e filtros (1,5); gerador por onda, classes de guardar, par, destrava (1); 4 capacidades do robô (1); rodadas do robô até 9 casos na faixa (1,5; a Torre precisou de 8); 14 testes e casos de borda (0,5); artefato com etiqueta e cena final com 2 entradas (0,5) | **~4,5 dias** |
| **Arte** | **~5 dias,** com crítico e 2 lotes | **~3 dias** |
| **Portões do dono** | 2 (greybox e arte), a 2–3 dias cada | 2 |

### O calendário
- Hoje é 25/11. O `ROTEIRO.md` marca Porto em 08/12, Mansão em 11/12, acabamento em 14/12. De 15 a 18/12 está congelado. **São 19 dias de calendário (26/11 a 14/12).**
- O Porto vem antes e é pesado: 63 linhas na tabela de assets, maré, rajada, plano d'água que sobe, robô que lê a maré. Estimo ≥ 6 dias de programador e 4–5 de arte.
- **Porto + Mansão completos: ~13 dias de programador e ~9–10 de arte,** numa trilha de programador que é uma só (`sala.gd`, `local.gd`, `gerador.gd`).
- Na mesma janela ainda estão: a arte que falta na Forja, no Moinho e na Torre; as funções do escritório (D051–D061); o Grudado (r28); episódios para 5 capítulos (a narrativa só tem arco para 3); retratos; som; a revisão de UI (D050); a fase secreta (D064).
- A regra do roteiro ("cada cenário novo passa por você jogando antes do próximo") e o dono jogando a cada 2–3 dias empurram o greybox da Mansão para 09–10/12. Sobra **um** portão antes do congelamento.

**Resposta à pergunta 5: a Mansão completa não cabe. A cortada cabe se o greybox do P e do M começar até ~04/12, em paralelo com a arte do Porto.**

### Corte recomendado, do primeiro ao último
1. **O pátio com provas.** Vira chegada (carroça no degrau, como no P e no M), com o portão e o jardim de vista. Saem: tanque como ralo, repuxo, suporte de arreios, lanterna de carruagem, lampião como conserto, beco, rampa, carruagem do Meshy, 2 testes e 1 capacidade do robô. O G fica com 3 alas: (salão + cozinha) → hall/escritório.
2. **Cordão como está, corrimão e bomba d'água.**
3. **Objetos trocados de ala** no par.
4. **Meshy de prioridade 2** (armadura, poltrona) e a cenografia de prioridade 2. O Gato senta numa cadeira de reuso.
5. **Segunda entrada da cena final** (o Gato traz a prova): fica uma cena só, com uma linha trocada.
6. Último recurso: o lustre vira peça fixa (sem conserto vivo) e os dois escondidos saem.

**Nunca cortar:** aviso e teto, os filtros dos ralos, a lareira como fogo da casa, a escada de serviço (é ela que dá a 2ª saída do escritório), a tabela do robô.

---

## 6. A narrativa

1. **O Barão é preso antes? Sim, pelo que está escrito.** `narrativa-r3.md` §5: "Cap. 3: [...] O Barão é preso por engano." O capítulo 3 é a Torre. O Porto (cap. 4) não tem batida nenhuma: o arco tem 3 capítulos e o jogo tem 5.
2. **Consequência que o conceito não encara:** a casa "existe para receber" e o Barão "dá o Baile dos Acionistas". Com ele preso, quem dá o baile? A premissa das ondas (o mordomo passando convidados) depende disso. E a D026 põe a história "nas pausas do Barão": quem conduz as pausas de dois capítulos?
3. **Quem assina o sinistro: ninguém, hoje.** O risco 12 empurra para a narrativa "o Barão solto, o mordomo por procuração ou ele da cadeia". Todo contrato tem segurado, relato e folha assinada (D026, D027). Não é detalhe: é pré-requisito do texto do greybox. *Observação, não correção:* "apólice nº 0001, sinistro aberto por procuração, negar mesmo assim" é exatamente o humor da D059. Mas é decisão da narrativa e do dono.
4. **O final funciona sem pista obrigatória? Sim, no desenho.** A revelação toca na pausa "seja qual for o resultado", com duas entradas. Está de acordo com a D026 e a D030.
5. **Mas muda uma batida aprovada.** `narrativa-r3.md` §5, Final: "na mansão do Barão, Bart acha o crachá do Juninho e o copinho de café." A decisão 9 tira o crachá da fase. É coerente com a D026, e ainda assim é mudança num texto que o dono aprovou: passa por Change Request à narrativa.
6. **Os copinhos:** a pista da narrativa é "de vez em quando". A Mansão põe **um por ala, sempre na ala que acabou de abrir**: 4 por contrato, em todo contrato. Deixa de ser pista e vira placa.
7. **O "escondido" não está escondido.** O retrato do Barão bebê fica atrás do retrato torto, que é "dano fixo: aparece em todo contrato". Consertar é prova. Logo, 100% dos jogadores acham no primeiro contrato, sem procurar. A D052 pede "bem escondidas" e fora do que a jogabilidade exige.
8. **Verbo órfão:** a meia do Gato usa "lanterna", listada como "verbo que já existe". Não existe lanterna no `FEEL.md`, no `GDD.md` nem em `game/scripts/`. O plano B (caixote e pulo) é o plano real.
9. **O artefato do G no roubo:** a pasta com etiqueta e o tesouro do roubo disputam o lugar de artefato. Não está resolvido.
10. **Fase secreta (D064):** o quarto do Barão cabe na mesma casa e no mesmo kit. O conceito não o cita. Vale reservar a porta no mezanino agora, sem construir.

---

## 7. As 12 decisões tomadas sem o dono

| # | Decisão | Veredito | Por quê |
|---|---|---|---|
| 1 | P com duas alas | **o dono precisa ver** | Muda o `ROTEIRO.md` aprovado (D033: "P salão, M + cozinha"). E o defeito 1 mostra que duas alas em fila não entregam o que a decisão promete. |
| 2 | G sem jardim; pátio de pedra | **o dono precisa ver** | Muda o roteiro (D033: "+ jardim") e esbarra na D032 (o G tem uma sala ao ar livre). A direção "sem jardim" está certa pelo estudo. Com o corte 1, a pergunta vira: "o exterior pode ser só a chegada?" |
| 3 | Onda fecha + teto + cordão | **não é segura como está** | Defeitos 1 e 2. O teto é seguro. O gatilho e o cordão mudam antes do greybox; o dono julga jogando. |
| 4 | A torção do G é o par | **segura** | É a melhor peça do conceito. Sem os objetos trocados. |
| 5 | Um acontecimento por contrato | **segura** | Segue D008 e D055. |
| 6 | Sem fogo no escritório e no pátio | **segura** | É a "viagem por objeto" de que o dono gostou na Torre (D047). O robô mede. |
| 7 | O ralo da coluna é o monta-pratos | **segura depois de corrigir a posição** | A ideia é boa. A posição contradiz a função declarada (regra 12). |
| 8 | Repuxo fixo, sem vento nem maré | **não é segura** | O `porto-r1.md` fez da hora a lição do Porto. O pátio perdeu a regra. Some com o corte 1. |
| 9 | Crachá fora da fase; copinhos | **o dono precisa ver** | Muda a batida final de `narrativa-r3.md` (D030). |
| 10 | Não depende da Armação | **segura** | A crítica dos ataques já adiou. |
| 11 | Contagem 14 / 18 / 23 | **segura no tipo, errada no valor** | É valor de partida; o robô decide. Não precisa do dono (ele já disse "Aliviar o G", D042). |
| 12 | Nasce dentro do salão; a porta da frente abre com o par 2 | **mostrar no greybox** | O jogador nunca chega à mansão: não vê a fachada do patrão. É gosto, e gosto é do dono. Com o corte 1 a questão some. |

**Decisões tomadas e não declaradas** (também vão para o dono): o Baile dos Acionistas e o mordomo como ficção; o retrato como dano fixo de todo contrato; o Gato como figura dentro da fase; os dois colecionáveis escolhidos.

---

## 8. Mudanças obrigatórias, em ordem (8)

1. **Duas alas vivas ao mesmo tempo em todo tamanho.** Escolher A (o par é a base e o P abre as duas juntas) ou B (a porta abre faltando 2–3 provas, e fechar limpo vale o selo). *Verificável:* no robô, ≥ 15% das provas do P e do M resolvidas com ralo ou fogo de outra ala; o texto da "decisão de rota do capítulo" aponta um caso que acontece.
2. **Cordão: sai, ou ganha custo e outro gesto.** Nunca "segurar E por 0,6 s". *Verificável:* teste que segura E ao lado de uma porta fechada e confere que o contrato não encerra; se o cordão ficar, uma linha dizendo o que se perde ao puxar.
3. **Contagem de partida 12 / 17 / 17, e tetos com folga.** O teto de cada onda fica em ≥ 1,3× o tempo medido do robô naquela onda. O quadro mostra quantas provas faltam na ala. *Verificável:* tabela 3 × 3 em 70–85%; menos de 50% das ondas abertas pelo teto num jogador-modelo a 80% do robô.
4. **Invariante do gerador, escrita e testada.** Toda prova da onda N tem ralo, fogo e lugar de guardar em ala aberta até N, incluindo os objetos do kit do acontecimento. O tesouro do roubo tem lugar e saída definidos. *Verificável:* teste `mansao_onda_fechavel`, 3 acontecimentos × P/M/G × 12 sementes, 0 provas sem destino aberto.
5. **A planta fecha na régua.** A escadaria cabe no hall com patamar ≥ 1,2 m. Nenhuma peça de 0,36–0,54 m encostada na bancada, na mesa ou na balaustrada. A zona de varredura das portas não recebe prova. *Verificável:* tabela de medidas em `niveis/mansao.md` com a soma por parede; `mansao_escadas10`.
6. **O ralo de cada ala é visto da porta dela, e tem função.** A cozinha se lê ao longo da pia (porta na ponta, ou a pia virada). A boca do monta-pratos fica no eixo de quem entra no hall e **a cozinha ganha a sua**. *Verificável:* `mansao_marcos` com o ralo a ≤ 20° do centro do quadro, em FOV 80°, da porta de cada ala.
7. **O pátio vira chegada sem provas** até o Porto ser jogado pelo dono. O G fica com 3 alas em par → ala. Com isso saem o repuxo, o tanque como ralo, os objetos trocados e a 3ª regra do G (regra 3). *Verificável:* o G tem uma regra nova só (o par) e a lista de assets do G perde as linhas "só G".
8. **Change Request à narrativa antes do texto do greybox.** Quem assina a apólice nº 0001 e quem dá o baile com o Barão preso; a batida do capítulo 4; o crachá fora da fase; copinhos "de vez em quando" (no máximo 1 por contrato); o retrato bebê deixa de ser dano fixo ou deixa de ser "escondido"; a meia do Gato sem lanterna. E Change Request ao GDD para onda, par e filtros (o conceito já prevê). *Verificável:* `narrativa-r3.md` com changelog e 5 capítulos.

## 9. O que fica para o dono

Perguntas, a recomendada primeiro:
1. **A Mansão pode abrir duas alas juntas desde o P?** (Recomendado: sim. Em fila, o P é a Forja e depois o Moinho.)
2. **O lado de fora pode ser só a chegada, sem provas, nesta entrega?** (Recomendado: sim. O pátio volta depois, com hora, quando o Porto estiver jogado.)
3. **Com o Barão preso desde o capítulo 3, quem abre o sinistro da casa dele?** (Recomendado: por procuração, na lógica de empresa.)
4. **O crachá do Juninho sai da fase e fica só na cena final?** (Recomendado: sim, pela D026. Muda a batida escrita na D030.)
5. **O retrato do Barão bebê: é achado de todo mundo ou é escondido de verdade?** (Recomendado: escondido de verdade, fora do conserto obrigatório.)

Para ele julgar jogando, não no papel: se o salão parece "a Forja de novo"; se a porta que abre dá vontade ou dá pressa; se nascer dentro da casa faz falta da fachada.

## Plano de validação (depois de jogar, sem induzir)
- Perguntas: "Isso te lembrou algum lugar onde você já trabalhou? Qual?" · "Você usou alguma coisa de uma sala para resolver outra?" · "O que fez a porta abrir?" · "Teve hora em que você não sabia o que faltava?" · "Por onde você subiu? Tanto fazia?"
- Telemetria: provas resolvidas com ralo ou fogo de outra ala (meta ≥ 15%); ondas abertas pelo teto (meta < 50%); segundos entre a penúltima e a última prova de uma ala (acima de 8 s = caça à última); escada usada na subida (uma com > 90% = a outra é enfeite); se o cordão ficar, puxadas nos primeiros 5 s (acima de 80% = dominante).
