# GDD: Frame & Deny (protótipo)

Dono do arquivo: `game-designer`. Mudanças por Change Request, com o changelog no fim.
Base: o conceito assinado em 22/11 (D017), `conceito/conceito-r2.md`, `conceito/mecanicas/*.json` e `FEEL.md`.
Escopo deste GDD: o **protótipo pequeno e completo**, para o portão "divertido sem arte?". Uma semana com 3 contratos na forja, 3 sinistros, 3 verbos, laudo, cláusulas e 6 nós da árvore.

## 1. Fantasia em uma frase
Você é o corretor cara de pau que some com as provas de um sinistro bobo antes do Fiscal chegar. Cada prova apagada vira moeda no seu bolso.

## 2. Mapa da experiência (telas e cenas)
| # | Tela/cena | Para que existe | Sai para |
|---|---|---|---|
| 1 | **Título** | Nome, "Jogar", idioma (EN/PT), volume | 2 |
| 2 | **Escritório (2D)**: mesa com o contrato do dia | Ler o sinistro bobo, ver o tempo e o valor; quebrar o selo. Botão para o quadro da árvore | 3 ou 6 |
| 3 | **Local: a forja** (1ª pessoa) | O loop: esfregar, jogar fora, consertar, levar o artefato. Relógio na tela | 4 |
| 4 | **Laudo** (2D, sobre o local congelado) | As provas restantes linha por linha, com o lugar; o carimbo; a comissão | 5 |
| 5 | **Cláusula** (2D): escolher 1 de 3 cartas | Decisão da run | 2 (próximo dia) |
| 5b | **Fim da semana** | Cota conferida: promovido (continua) ou demitido (fim da run) | 6 |
| 6 | **Quadro da árvore** (2D) | Gastar as economias em nós que mudam o jogo | 2 (nova semana) |

## 3. O loop do contrato (2:30 no tamanho P)
1. **Contrato** sorteado: cenário (forja) × tamanho (P, M ou G conforme o dia) × sinistro (slime, gigante ou dragão) × segurado. Ele mostra o motivo bobo, o **valor pedido** e o tempo.
2. **Local:** o gerador espalha as provas do kit do sinistro sobre as superfícies da forja (§4). O jogador entra pela porta. A carroça fica do lado de fora da porta e a fornalha é o ralo.
3. **Ações** (§5). Cada prova fechada tira o valor dela do pedido do segurado e manda moedas para a bolsa.
4. **Fim:** o relógio zera, ou o jogador segura **E** no sino. O laudo lista as provas restantes (o que sobrou é pago ao segurado). **Comissão = valor pedido − soma das provas restantes** + artefato levado + bônus de pressa (1 coroa por segundo que sobrou, **só se o jogador tirou 80% ou mais do pedido**). A comissão nunca fica negativa.

## 4. Sinistros: o kit de provas (coerente com o sinistro)
| Sinistro | Motivo bobo (exemplos) | Manchas (esfregar) | Restos (jogar fora) | Danos (consertar) | Prova que cresce |
|---|---|---|---|---|---|
| **Slime** | "o slime veio só tomar água" | 4–6 poças e respingos verde-limão (chão e parede) | 4–6 bolhas de gosma (pegáveis) | prateleira derretida (1) | **gota do teto**: a cada 20 s cria uma poça nova embaixo, até tampar a goteira (martelar o teto) |
| **Gigante** | "tropeçou no telhado" | 4–6 pegadas enormes de lama | 3–5 telhas/tábuas + **a meia gigante** (artefato) | viga torta, mesa achatada (2) | nenhuma |
| **Dragão** | "espirrou, estava resfriado" | 4–6 manchas de fuligem | 4–6 escamas | porta chamuscada (1) | **brasa**: se não for apagada (esfregar) em 30 s, cria uma mancha de fuligem em volta |

Valor de cada prova: mancha 15–25, resto 10–20, dano 30–45. Valor pedido no tamanho P = soma das provas (~250–320). Artefato: 1 por contrato, até 25% do pedido. É a coisa mais boba do lugar, e o segurado reclama no laudo.

### 4.1 Cenário 4: o Porto (CR-07, `conceito/porto-r2.md`)
- **A maré é preço e alcance; não tranca nada.** Ciclo fixo de 40 s (20 de cheia, 20 de baixa), começando na cheia. Na cheia, qualquer borda leva o resto; na baixa, a água fica a 7,5 m da borda (o arremesso longo, a varanda de carga e a vala do bote ainda chegam). A régua de maré no mundo mostra o tempo que falta, com aviso de 3 s.
- **Debaixo d'água custa o dobro:** a caldeira de breu fica sempre acesa, mas na cheia pede o dobro de bombadas; a maresia da carreira sai na metade da velocidade.
- **Devolvido ao remetente:** o mar só leva restos. Qualquer outra coisa (objeto de fogo, de guardar) volta em 3 s ao ponto de devolução mais perto de onde saiu da mão, molhada (fogo molhado pede o dobro de bombadas). O salvado que cai na água quebra e volta ao mesmo ponto. Resto que cai na lama, na baixa, volta ao ponto do remetente na virada para a cheia. Jogar nunca encurta caminho.
- Entrega 1: P (armazém de duas naves com a carreira e a varanda) e M (+ o cais). O G (trapiche e convés, "a altura dá alcance") espera o dono.

### 4.2 Cenário 5: a Mansão do Barão (CR-08, `conceito/mansao-r2.md`)
- **Uma casa, um fogo, uma água:** a lareira do salão é o único fogo (resto e fogo, como a fornalha); a pia corrida da cozinha é ralo em linha (só restos); no M, a boca do monta-pratos no escritório é ralo de coluna (só restos; cai na pia). O fogão da cozinha não queima nada. O que não é resto volta à beira de quem jogou.
- **As alas dependem uma da outra:** o que é de guardar nasce na ala oposta à do móvel dele, e o fogo nasce na cozinha (vai ao salão). Em toda onda, ≥ 25% das provas têm destino em outra ala (o gerador confere: `mansao_onda_fechavel`).
- **A onda (só no M):** o andar de cima (galeria e escritório) abre quando o térreo fica sem prova, ou no teto de 85 s. Aviso de 3 s (sineta, lâmpada da porta, linha na tela); a porta é de correr e não tem verbo. "Nesta ala: faltam N" ao lado do pedido e no quadro de campainhas.
- **Invariante do gerador:** toda prova da onda N tem ralo, fogo e lugar de guardar numa ala aberta até N; o artefato nasce no térreo; nenhuma prova no pátio (só a chegada) nem numa ala já entregue.
- Entrega 1: P (salão + cozinha) e M (+ o andar de cima). O G e a narrativa do Barão esperam o dono.

### 4.4 Portas consertadas (D076 implementada no r37; D077 = CR-10, aprovado pelo dono em 26/11, D090; implementado no r39)
- **D076 (r37):** depois de consertada, a porta da arte abre e fecha no clique (0,45 s), como a porta da casa. Nada muda na contagem.
- **CR-10 (aprovado, D090), para a D077 ("de vez em quando essas portas se fecham"):**
  - **Regra:** uma corrente de ar fecha sozinha uma porta consertada que está aberta. Cada porta tem o seu sorteio, a cada 25–40 s. Antes, 0,6 s de aviso: a folha balança e range. A batida faz som e levanta um puf de pó.
  - **O que custa:** a porta fechada não tranca. Ela abre no clique (0,45 s), mas só com a mão livre: quem carrega precisa largar, abrir e pegar de novo (~1,5 s). O arremesso bate na folha e cai ali. Nunca quebra nada nem desfaz o conserto.
  - **Onde vale:** só nas portas que ficam num vão de passagem (D080: as portas que destravam salas). A portinhola do Porto encostada na parede só abre e fecha, sem o vento.
  - **Teto:** no máximo 2 fechamentos por contrato no M e 3 no G; nenhum no P. Uma porta não fecha nos 10 s seguintes a uma passagem do jogador.
  - **Leitura:** o vento aparece antes (cortina e papéis mexem na sala da porta), para o fechamento não parecer bug.
  - **Robô:** abre a porta como uma ação de 0,45 s antes de atravessar. A recalibragem entra com a da D080.

### 4.5 Níveis: um mapa por cenário, portas travadas por tamanho (D080/D081 = CR-11, aprovado pelo dono em 26/11, D090; implementado no r38)
- **Regra:** cada cenário tem uma planta só, a do maior tamanho. O tamanho do contrato decide quais portas abrem. As provas só nascem nas salas abertas; ralo, fogo e lugar de guardar ficam sempre numa sala aberta. Os tempos 100/140/180 s continuam pinados. Depois da troca, o robô recalibra a densidade para 70–85% do relógio.
- **Como a porta trava (D081):**
  - **O carrinho:** fica estacionado na frente da porta da rua e vira a barreira dela. Ele é o destino do artefato, então precisa estar ali.
  - **As outras portas** recebem uma trava do cenário:
    - Forja: tábuas pregadas e cavalete;
    - Moinho: sacos empilhados;
    - Torre: grade de ferro com selo;
    - Porto: cordão com boia e placa;
    - Mansão: fita e cavalete "em reforma".
  - A trava é sólida (colisão), lê-se de longe e não tem verbo.
- **Portas que fecham, por cenário:**

| Cenário (planta) | P | M | G |
|---|---|---|---|
| Forja (oficina, depósito, quintal) | depósito: tábuas e cavalete; quintal: carrinho na porta da oficina | quintal: carrinho na porta | tudo aberto; carrinho no quintal |
| Moinho (moenda, celeiro, terreiro, ponte, margem, rua) | celeiro: sacos; fundos (moenda → terreiro): sacos; rua: carrinho na porta sul | fundos: sacos; carrinho na porta sul | tudo aberto |
| Torre (biblioteca, laboratório, terraço, pátio) | laboratório aberto e sem prova (o atanor, único fogo da Torre, mora nele; D095); alçapão do terraço: grade com selo; pátio: carrinho na porta | terraço: grade com selo; pátio: carrinho na porta | tudo aberto; o teto pontudo e o alto existem nos 3 tamanhos |
| Porto (armazém, varanda, carreira, cais, rua) | cais: cordão com boia e placa no vão armazém → cais e na rua depois do armazém | tudo aberto | (sem G) |
| Mansão (salão, cozinha, serviço, galeria, escritório + a sala nova da D083) | andar de cima: fita e cavalete no pé da escada | andar de cima abre na onda (como hoje); a sala nova: fita | tudo aberto (a definir com a D083) |

- **Coerência:** a porta consertada da D076 pode ser uma das que destravam (Mansão, item 4 da D082).
- **Custo:**
  - Uma planta por cenário substitui as 2–3 de hoje no JSON.
  - O gerador ganha "salas abertas" por tamanho.
  - A arte entrega 5 travas (uma por cenário), e o carrinho melhorado vai junto com a D081.

### 4.3 Ataque do slime: Grudado (CR-06, `conceito/ataques-r2.md` §2 e a seção r2 da crítica)
- **Ficção:** "derrubou e grudou". No contrato de slime, todo objeto de guardar do kit nasce preso numa poça de grude de 0,35 m: inclinado, afundado 1/4, com 3–4 fios verdes até o chão.
- **Duas respostas com custo à vista:**
  - **esfregar a poça** (mira na borda da poça; 2,0–2,4 s): quando a poça fecha, o objeto solta e se guarda como sempre;
  - **arrancar** (mira no objeto e segura parado 0,6 s): o objeto solta na hora, e a poça rasga em 2 pedaços de gosma (restos de jogar fora) a 0,4–0,8 m, em chão livre.
- **O pedido não muda:** a poça vale 8 coroas; cada pedaço vale a metade.
- **Arrancar é uma escolha, não um erro.** É uma exceção escrita à regra "erro nunca vira prova de outro tipo".
- **Clique curto no grudado:** o objeto estica 0,25 m e volta em 0,3 s (ensina). Soltar antes de 0,6 s: o objeto volta em 0,2 s, sem custo.
- **Carga em fração** (só no slime nesta entrega):
  - manchas grandes ×0,6;
  - jogar fora ×2,0;
  - guardar ×0,6, todos grudados.
  - Arredonda; o mínimo é 1.
  - As provas do cenário não entram na regra.
  - A camada "sob" fica desligada no slime.
  - Goteira que pinga em objeto solto não gruda.
  - O livro-selo e as provas do cenário nunca grudam.
- **Ficha:**
  - linha `Stuck in goo. Scrub or rip.` / `Grudou. Esfrega ou arranca.`;
  - dois ícones (esfregão e mão puxando) no contorno do objeto e na ficha;
  - a mesa nunca mostra 3 ataques iguais.
- **Fora desta entrega:** Ainda Quente (dragão), Gaveta Fechada (roubo) e o Malote.

## 5. Verbos (números no `FEEL.md`)
- **Esfregar:** clicar na mancha, segurar e mexer o mouse. A sujeira sai sob o cursor e a mancha fecha a 96%.
- **Jogar fora:** clicar no resto para pegar; arremessar soltando com o mouse em movimento ou com o clique direito. A fornalha engole o que chega perto da boca (ajuda de mira) e arrota moedas.
- **Consertar:** clicar no dano para martelar. São 3 marteladas; dentro do ritmo, o conserto é perfeito (+50%).
- **Artefato:** pegar como um resto, só que pesado (andar 60% mais devagar). Levar até a carroça.
- **Mira:** contorno que pulsa e ícone do verbo no alvo. Nos últimos 30 s, as provas restantes brilham.

## 6. A semana (roguelite)
- 3 contratos: segunda **P**, quarta **M**, sexta **G**. Cota da semana 1: **65% da soma dos 3 pedidos**, em comissão somada. Ela é 65% da soma dos pedidos da semana e sobe +15% a cada semana sobrevivida.
- Depois de cada contrato, escolha **1 de 3 cláusulas**, sorteadas de um conjunto de 6. Valem até o fim da semana:
  1. **Letra Miúda:** manchas valem o dobro.
  2. **Seguro do Seguro:** a prova esquecida mais cara não entra no laudo.
  3. **Fornalha Faminta:** o ralo puxa restos num raio de 1,5 m.
  4. **Botas de Espuma:** correr deixa um rastro que limpa as manchas do chão por onde passa.
  5. **Martelo Leve:** a janela da martelada perfeita dobra.
  6. **Contrato Relâmpago:** −30 s nos próximos contratos, +50% no valor pedido.
- **Fim da semana:** bateu a cota = promovido, e todas as comissões viram economias. Falhou = demitido: 50% das comissões da semana viram economias e a run acaba.

## 7. A árvore do escritório (protótipo: 6 nós, 2 por ramo)
| Ramo | Nó | Custo | Efeito visível |
|---|---|---|---|
| Maleta | **Espuma Teimosa** | 120 | onde você esfregou, continua limpando sozinho por 3 s |
| Maleta | **Tapete Enrolável** | 200 | libera *Esconder*: soltar o tapete sobre uma mancha do chão conta 70% do valor |
| Lábia | **Hora do Chá** | 150 | uma vez por contrato, segurar **T**: o relógio para por 10 s |
| Lábia | **Culpar o Gato** | 250 | no laudo, a prova restante mais cara vira "foi o gato" e não é paga |
| Contatos | **Corvo Fofoqueiro** | 150 | nos últimos 30 s, um corvo pousa sobre as 3 últimas provas |
| Contatos | **Estagiário Goblin** | 300 | o que você larga perto da porta ele leva até a fornalha |

A árvore completa de 18 nós (`conceito-r2.md` §7) entra depois do portão.

## 8. Recursos e fluxo
Comissão (por contrato) → soma na semana contra a cota → economias (entre runs) → nós da árvore. Não há outra moeda.
- **CR-09 (D067, r31): a comissão sobe no Plano de Carreira.**
  - Um ramo novo, "Folha", com a Rhonda, pago em horas: **10 → 11% (25 h) → 12% (45 h)**.
  - **Por que não 15%** (`tools/gerar_pacing_r31.py`, `evidencias/pacing-r31/`): as coroas sem destino já sobravam, e cada degrau aumenta essa sobra.
    - Com 15%, as coroas paradas no contrato 30 sobem de 34,8 mil para 48,3 mil (+39%) no rápido.
    - Com 11 e 12%, sobem 16% (rápido) e 8% (mediano).
    - A árvore acaba 1,8 contrato depois no rápido e 3,7 no mediano.
  - A cota de 0,64 continua: o mediano fecha 3,0 semanas seguidas (antes 2,85). Com 0,70, cairia para 1,0.
  - Quando os Achados e Perdidos derem destino às coroas, rever o 15%.

## 9. Tuning inicial (a calibrar com o `tools/pacing-sim` e o dono)
- Pedido do P ~280, do M ~420, do G ~600. Tempo P 2:30, M 3:30, G 4:30.
- Meta para o jogador mediano na 1ª semana: deixar 10–25% do valor no laudo e bater a cota com folga pequena.
- Meta de progressão: fechar os 6 nós em 4–6 semanas.

## 10. Interface e idioma
- Idiomas: inglês (padrão) e português. Todo texto sai de uma tabela de tradução.
- Durante a vistoria, cada barra da ficha “Trabalho feito” enche conforme o perito conclui provas da categoria. O percentual é a quantidade concluída dividida pela soma de abertas e concluídas. A categoria completa recebe um visto. Uma nova prova reabre a categoria. A ficha mostra o total em aberto. Tab abre o extrato. O cronômetro fica ampliado no centro do topo da tela.
- Mouse e teclado; o jogo responde ao redimensionar a janela.

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-28 | CR-16 (D112), §10. Barras de conclusão e relógio ampliado no centro do topo. | O dono pediu que a porcentagem encha conforme o trabalho avança e que o timer fique maior no centro. |
| 2026-11-28 | CR-15 (D111), §10. Tab abre o extrato financeiro e a linha de categoria apresenta barra e percentual manuscrito. | O dono pediu porcentagens mais nítidas como indicação suficiente por categoria. |
| 2026-11-28 | CR-14 (D107), §10. Percentuais restantes sempre visíveis por categoria em uma via da vistoria. | Correção do dono à interpretação do contador de tarefas. |
| 2026-11-28 | CR-13 (D106), §10. O HUD conta as provas abertas e lista as quantidades por ação ao apertar Tab. Prazo e valores têm posições próprias. | O dono pediu para saber quantas tarefas ainda há durante a partida. |
| 2026-11-22 | Primeira versão (protótipo) | Portão do conceito assinado (D017) |
| 2026-11-22 | CR-01: pressa só com 80% limpo; comissão mínima 0; demitido = 50% das comissões da semana | O greybox mostrou que tocar o sino no segundo 0 batia a cota sem limpar nada |
| 2026-11-22 | CR-02 (crítica de jogabilidade r1): tempos P/M/G 100/140/180 s; pressa 0,5/s; cota = 65% da soma dos pedidos da semana, +15% por semana; custos dos nós ×2,5; pegar/arremessar por clique alternado; dicas do 1º contrato; "clique para começar" no Web | O robô limpava o P em 24–56 s, sem pressão; a árvore fechava na 1ª semana; o arremesso por flick errava 4 de 6 |
| 2026-11-22 | CR-03 (D019): as ações e os acontecimentos passam a seguir `conceito/conceito-r3-acoes.md` §1–§6. Esfregar igual; consertar com anel (3–5 pregos, 0,8 s, ±0,06/±0,15); guardar por contorno (encaixe só no certo); queimar com fole (8 bombadas, −10%/s parado); artefato segurando (2,7 m/s, quebra acima de 3,5 m/s, metade do valor); erro custa tempo ou valor, nunca prova de outro tipo; acontecimentos do protótipo: slime, dragão e roubo (gigante sai do sorteio até o próximo portão) | Rodada 1: "está muito fácil", "cada ação atrelada a um tipo" |
| 2026-11-22 | r3b: pregos_P 4 e guardar_P 5 (orquestrador) | O robô limpava slime e dragão em ~33 s de 100 s; a tensão vem da carga de ações, sem cortar tempo (o dono pediu para não aumentar tempo) |
| 2026-11-23 | CR-05 (D034): §7 passa a ser a árvore r2 de `conceito/arvore-r2.md` (18 nós, 3 ramos). Os 6 nós do protótipo saem. D035: o dano consertado troca para o modelo inteiro | O dono: "a árvore incremental não está me dando coisas legais de começo" |
| 2026-11-25 | CR-07 (D063, `conceito/porto-r2.md`): cenário 4, o Porto. A maré vira preço e alcance (não tranca nada; começa na cheia; debaixo d'água custa o dobro); o mar só leva restos e devolve o resto ao remetente, molhado | Crítica `critica-porto-r1.md` (veto: o mar não pode ser correio); CR-06 fica reservado ao Grudado |
| 2026-11-26 | CR-08 (D063, `conceito/mansao-r2.md`): cenário 5, a Mansão. Um fogo (a lareira) e uma água (a pia) para a casa inteira; o que se guarda e o que se queima cruzam as alas; a onda do M (progresso ou 85 s, sem cordão); invariante do gerador | Crítica `critica-mansao-r1.md` (as 8 mudanças obrigatórias) |
| 2026-11-26 | CR-06 (D055, `conceito/ataques-r2.md` §1–§2): o slime ganha o Grudado (esfregar a poça ou arrancar e espalhar 2 pedaços), a carga do slime em fração e a ficha com 2 ícones. Exceção escrita: arrancar é escolha, não erro | `critica-ataques-r1.md` r2: "Grudado com arrancar: ENTRA"; o coordenador liberou só o Grudado |
| 2026-11-26 | §4.5: Torre P, o laboratório fica aberto e sem prova; travam só o terraço e o pátio | D095 ("Sim, deixa aberto") |
| 2026-11-26 | Aprovados pelo dono (D090, "Aprovo os quatro"): CR-10 (§4.4, a porta ao vento), CR-11 (§4.5), `conceito/mansao-r3.md` (Sala de Bilhar e sinuca) e `conceito/torre-r4.md` (o disco) | D090 |
| 2026-11-26 | §4.5: CR-11 (D080/D081) proposto, não implementado: uma planta por cenário (a do maior tamanho) e portas travadas por tamanho (carrinho na porta da rua; trava do cenário nas outras) | Passeio do dono na Forja (r36) |
| 2026-11-26 | §4.4: D076 implementada (porta consertada abre e fecha); CR-10 (D077) proposto, não implementado: o vento fecha a porta aberta a cada 25–40 s, só nas portas de passagem, teto de 2 (M) e 3 (G) por contrato | Passeio do dono no Porto (r36), D076–D077 |
| 2026-11-26 | CR-09 (D067): ramo "Folha" no Plano de Carreira, comissão 10 → 11 → 12% (25 h e 45 h); 15% recusado pelo simulador (coroas paradas +39%) | Pedido do dono (D067) e `evidencias/pacing-r31/` |
| 2026-11-27 | §4.4: CR-10 implementado no r39. A porta da frente da Mansão (duas folhas, começa aberta; D082 item 3) e a porta quebrada no vão cozinha → serviço (dragão; tranca até o conserto; D082 item 4) entram no sorteio do vento (25–40 s por porta, aviso de 0,6 s, teto 2 no M e 3 no G, nada no P, 10 s depois de uma passagem). O robô abre em 0,45 s, ou larga, abre e pega (~1,5 s) | Pedido do coordenador (r39), D077/D082/D090 |
| 2026-11-27 | CR-12 (D104): a noite e o look (D096) passam a ser o padrão nos 5 cenários; o Porto à noite substitui o dia de verão da D066 (D103). Só a luz e o fundo mudam: tempos 100/140/180, provas e rotas iguais (robô 3 sementes, faixa 70–85%). Teste de volta: `?noite=0` / `?look=0` | Dono ("Sim, noite padrão") |
