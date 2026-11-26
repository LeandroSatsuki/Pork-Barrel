# Crítica isolada: Porto r1 (Pork Barrel, cenário 4)

Crítico: subagente isolado, 25/11/2026. Não escrevi o conceito e não o corrijo.
Método: `game-design-critic` (o `aprendizado.md` da skill está vazio: não havia regra do dono para conferir). Formato e rigor de `critica-torre-r1.md`.
Objeto: `conceito/porto-r1.md`. Régua: as 14 regras de `pesquisa/estrategia-de-cenarios.md`. Realidade: o que o robô mediu em `niveis/torre.md` (r20 a r23) e `niveis/moinho.md` (r18, r19).
Estado: **crítica de papel.** Nada foi construído nem jogado. Os segundos abaixo são contas minhas sobre os números do projeto (andar 4,5 m/s, artefato 2,7 m/s, arremesso reto 9 m/s, fole ~2,5 s, um objeto na mão por vez). Onde uso um número medido, digo de onde veio.

## Nota: 6 / 10. Veredito: **ENTRA SE** (1 veto, 3 falhas de regra, 3 regras sem número)

- **O que é bom de verdade:** é o melhor "função antes da forma" dos quatro cenários. A carreira, o breu do calafate e a coca encalhada explicam o fogo, o ralo e a planta sem forçar. A auditoria do próprio autor é honesta (4 de 6, rajada fraca, papel que deve subir).
- **Veto (defeito provado no texto):** o mar devolve o que não é resto a **um lugar só, ao lado do fogo, em até 3 s**. Jogar o objeto de fogo na água vira correio grátis até a caldeira. Isso apaga "um objeto por viagem", que é o custo de queimar no jogo todo, e inverte a regra 11: o erro passa a render tempo.
- **A maré decide pouco e tranca muito.** Para os restos, "guardar e despejar na cheia" domina as outras saídas. Para o fogo, a maré é uma porta fechada 40% do tempo, sem rota alternativa. O jogador não tem como ler **quanto falta** para a virada; o robô tem. O 70–85% do robô não vai valer para uma pessoa.
- **A maré é o Relógio de Flores com água.** Ciclo fixo, aviso de 3 s, 3 sinais, prova trancada com progresso guardado, e o robô "reaproveita a leitura do Relógio". A regra 3 diz que a torção do G não volta no capítulo seguinte. Voltou, e como regra do capítulo.
- **O conceito trocou o eixo sem avisar.** O estudo e a frase do dono dizem "a mira passa a importar" e "devolvem o que você **jogou mal**". No r1 quase nada volta por mira ruim; volta por hora errada.
- **A rajada é remendo.** Ela existe para fechar o estibordo, porque a coca foi posta com água funda em dois lados. Sem vento, o convés é o lugar mais fácil do Porto para jogar fora, com 50–60% dos restos do G nascendo ali.
- **Os números de papel estouram pela correção do próprio autor.** Aplicando o fator que ele cita da Torre (papel < 60%, medido 74–97%), o M dá 84–109% e o G 90–118%.
- **O escopo não cabe no calendário.** São ~10–12 dias de programador e ~65–70 malhas, com 08/12 no roteiro, a Mansão por fazer e 15–18/12 congelado.

---

## 1. As 14 regras do estudo

Estados: **PASSA**, **PASSA com ressalva**, **FALHA**, **SEM NÚMERO** (o autor escreveu "passa no papel"; sem medida não conta como passar).

| # | Regra | Autor | Crítico | Evidência |
|---|---|---|---|---|
| 1 | Uma ideia de espaço, numa frase | passa | **PASSA** (ressalva) | A frase existe (§1). Ressalva: ela promete "o mar inteiro engole o lixo de qualquer borda", e o ralo largo fica aberto 40 s de 100 (P), 60 de 140 (M) e 80 de 180 (G): 40–44% do tempo. Os primeiros 20 s de todo contrato não têm mar. |
| 2 | Tabela contra os anteriores, 3 de 4 linhas | passa | **PASSA com ressalva** | Formato, queima e volta diferem do Moinho. Ressalvas: (a) na cheia o Porto M é o Moinho sem a travessia, que era a dificuldade dele; (b) a água é a mesma: `#3a7e88` é a contratemperatura do Moinho (canal recolorido no r26) e a predominante do Porto, e o §9 pede o plano "como o riacho do Moinho"; (c) a tabela não tem a coluna que importa, contra o Relógio de Flores (ver regra 3). |
| 3 | P apresenta, M desenvolve, G torce; uma regra nova por tamanho; a torção não volta | passa | **FALHA** | (a) **A torção do G da Torre volta no capítulo seguinte**: ciclo fixo, aviso de 3 s com 3 sinais, prova trancada com progresso guardado; o §11 diz que o robô "reaproveita a leitura do Relógio de Flores". A defesa do §1 ("o Relógio fecha lugares") não vale desde a Torre r2: o canteiro que dorme tranca **provas**, e a sebe espera o jogador. (b) O P entrega a maré em 5 cláusulas em 40 s: ralo de área liga e desliga, fogo liga e desliga, lama segura, enchente devolve, mar filtra o que não é resto. (c) A rajada tem 2 efeitos (volta e atiça) e uma tabela de 4 estados: é o mesmo defeito do Relógio r1 (duas regras num evento). |
| 4 | A regra do lugar muda ≥ 4 de 6 verbos | passa (4 de 6) | **PASSA raspando** (maré) / **FALHA** (rajada) | Fortes: jogar fora e queimar. Esfregar muda em **1 mancha** (a maresia) de ~5. Consertar muda em **0 ou 1 peça** (o bote, se for o conserto sorteado; a grade não depende da maré). São 2 verbos fortes e 2 que mudam por uma prova só. A rajada muda 2 no texto e 1 depois do corte que o próprio autor marca (atiçar). Pelo estudo (§4.5), "se muda só 1, é enfeite". |
| 5 | Tempo fixo; espaço novo com menos provas; robô em 70–85% | passa no papel | **SEM NÚMERO**, com previsão de estouro | Ver §5 desta crítica. Papel 62 / 68 / 73%. Com o fator que o autor cita (1,23 a 1,6): P 76–100%, M 84–109%, G 90–118%. A Torre G só fechou com **17** provas, e ainda com o artefato trazido para perto (D042, D043); o Porto G pede ~21 (22 com o conserto vivo) num mapa mais comprido. |
| 6 | Duas rotas da porta ao ralo, custos diferentes; a longa nunca fecha | passa | **PASSA** (ralo) / **FALHA no espírito** (fogo, rua) | Ralo: borda na cheia × vala sempre. Certo. Fogo, que é o eixo caro: **um lugar, uma rampa, fechado 40% do tempo, sem alternativa**. A rua do M: as duas rotas da carroça ao cais têm o mesmo comprimento (~18 m) e nenhuma tem conteúdo; a fileira de caixotes tem 2 falhas de 1,2 m, então nem o artefato diferencia. Não há "custos diferentes". |
| 7 | Toda sala do M e do G com 2 saídas ou atalho | passa | **PASSA com ressalva** | Cais: nave e portão. Convés: 2 pranchas. Ressalvas: as duas pranchas saem do mesmo trapiche, e todo o G passa por uma garganta de 2,4 m na base dele (x 15,6..18; z −3). A carreira é beco de 4 m com o único fogo do mapa. |
| 8 | Marco visível de qualquer ponto | passa no papel | **SEM NÚMERO** | Provável que passe (mapa aberto, mastro de 9 m). Falta `porto_marcos`. Dúvida concreta: do cais, de frente para a banca e o varal (lado da terra), o jogador está de costas para a régua e a boia. |
| 9 | Aviso com imagem e som, ≥ 2 s antes, mesma ordem | passa | **PASSA com ressalva** | Os 3 sinais existem. Faltam três coisas: (a) **a pista constante diz o estado, não quanto falta**; o plano só se mexe nos 3 s finais. O Relógio tinha ponteiro. (b) 3 s de aviso é menos que a viagem que o aviso deveria permitir: 15 m do cais leste à carreira são 3,4 s; do convés, ≥ 6,5 s. O aviso só informa que já é tarde. (c) O cone de 60° da rajada não tem sinal nenhum: o jogador não vê onde começa "contra o vento". |
| 10 | Nada que se move recebe objeto | passa | **FALHA** | (a) **A água é o que se move e é o que recebe.** O texto decide "leva" por profundidade (≥ 0,25 m), e o plano sobe 1,6 m em 3 s sobre uma lama de 5,7°: a linha de praia varre 8 m. Um resto que cai nesse intervalo é "lama segura" ou "água leva"? É o "objeto que não registra" do Overcooked. (b) O bote consertado boia e recebe o que cair nele. (c) A linha de devolução recebe uma fila de corpos físicos em 3 m de largura, no topo da única rampa do fogo. |
| 11 | O erro custa tempo ou valor; nada desfaz trabalho fechado | passa | **FALHA** (invertida) | Nada é desfeito, certo. Mas jogar um objeto de fogo ou de guardar na água **rende** tempo: ele chega sozinho, em ≤ 3 s, a 4 m da caldeira e a ~10 m do estrado. Ver §2.1. |
| 12 | Fogo e ralo têm razão de estar ali | passa | **PASSA** | O melhor do projeto. Único furo de ficção: o mar "só leva restos" mas devolve o resto que estava na lama e leva o que cai 1 s depois. |
| 13 | Andar novo com razão própria e descida rápida | passa | **PASSA com ressalva** | O convés (1,2 m) tem 2 pranchas. Ressalva: nada **se resolve** no convés além de jogar fora. O que nasce lá sai: guardar a 12 m, fogo a 28 m, artefato a 35 m. É uma fonte, não um lugar de trabalho. |
| 14 | O robô prova o nível | passa como condição | **FALHA por fazer** | Nenhuma das 4 capacidades existe. A mais cara não está na lista: **adiar e agrupar** (segurar restos para a cheia, fogo para a baixa). Na Torre, o robô levou do r19 ao r23 para fechar o G, e 2 de 3 G fecharam só depois de D042 e D043. |

**Resultado:** 2 PASSA, 5 PASSA com ressalva, 4 FALHA (3, 10, 11 e a 6 no espírito), 3 SEM NÚMERO (5, 8, 14). O autor declarou 14 de 14.

---

## 2. A maré de 20 s + 20 s

### 2.1 Defeito provado (veto): o mar é correio
- **Texto:** §4.1, "Objeto de queimar ou de guardar que cai na água (ou na lama) volta à linha de devolução em até 3 s". §4.2, "Um lugar só de devolução: o topo da carreira, sempre".
- **A conta:** a linha de devolução fica em (0; −2,5). A caldeira fica em (1,2; −6,3): **4 m**. O estrado fica na parede oeste do armazém: **~10 m**.
  - No G, levar um objeto de fogo do convés à carreira custa ~28 m com a mão ocupada (6,5 s no papel). Jogá-lo por cima da amurada custa 1 s, e ele espera o jogador ao lado do fogo.
  - Com 3 objetos de fogo: 3 viagens (~13 s cada no papel, ~39 s) viram **uma caminhada de mãos livres e 3 × 2,5 s de fole**. A estratégia dominante é jogar todo objeto de fogo no mar.
  - Vale também para o guardar: caixote do cais jogado na água aparece a 10 m do estrado.
  - Vale para o artefato: "na água quebra e os cacos voltam à linha de devolução", que fica a ~10 m da carroça. No G, 35 m de artefato viram 10 m por metade do valor. É uma troca que ninguém desenhou.
- **Por que importa:** todo o §11 (queimar ×0,5 no G "porque cada fogo custa ~13 s", guardar ×0,25 "porque cada guardar é uma viagem") foi calculado com o jogador carregando. Na Torre, o poço devolve **ao parapeito do mesmo andar**: não transporta. Aqui transporta.
- **Vetores (um só; a escolha é do designer):**
  - **A. Devolve perto de quem jogou.** 4–6 pontos fixos de devolução na borda (um por ambiente); o objeto volta ao mais próximo de onde caiu. Perde "um lugar só", ganha a regra da Torre.
  - **B. Devolve molhado (aprofunda).** O lugar único fica. O que volta do mar volta **encharcado**, pingando à vista: objeto de fogo molhado pede o dobro de bombadas; caixote molhado não entra no estrado por 10 s. O erro volta a custar tempo, e "molhado não pega fogo" é ficção que se lê sozinha.
  - **C. Assume como recurso, com métrica.** "O mar entrega na rampa" vira o "aha" do Porto. *Métrica de falha:* se o robô que joga todo fogo no mar fechar mais de 10 pontos abaixo do que carrega, ou abaixo de 70%, a regra sai.

### 2.2 Decisão ou espera?
**Para os restos, a decisão existe só no fim do contrato. Para o fogo, é espera com hora marcada.**

- **Restos na baixa.** O §3 lista 3 saídas: vala (até 6,7 s de ida e volta), arremesso longo (risco) e "juntar e despejar na cheia" (0 s). A cheia chega em no máximo 20 s e há trabalho seco para fazer (~70–80% da carga não depende da maré). Logo **a terceira domina** sempre que resta outra coisa a fazer. O Balde (3 restos) torna isso automático. A vala e o arremesso longo só entram quando não há mais nada: os últimos 20 s.
- **O que a maré ordena de fato:** fogo, maresia e bote na baixa; restos na cheia; o resto da carga, a qualquer hora. É uma triagem em duas caixas, com horário fixo. Funciona como decisão enquanto houver trabalho seco de sobra. Quando o colchão acaba, vira espera.
- **Queimar só na baixa: custo interessante ou tempo morto?** Tem um lado interessante (deixar o fogo pronto perto da carreira antes do sino) e um lado morto (o último objeto de fogo com a maré cheia). O lado morto cai exatamente onde o jogador bom termina:

| Tamanho | Janela 70–85% do relógio | Maré nessa janela |
|---|---|---|
| P (100 s) | 70–85 s | cheia até 80 s; baixa só nos últimos 5 s da janela |
| M (140 s) | 98–119 s | baixa 2 s, **cheia de 100 a 120 s** |
| G (180 s) | 126–153 s | baixa até 140 s; cheia 140–160 s |

  O §4.2 diz "sem beco: no fim do relógio a maré está baixa". É verdade no segundo 100, 140 e 180, e falso na janela em que o contrato deveria fechar. No M, quem chega aos 100 s com um objeto de fogo espera **20 s parado** para tocar o sino.
- **Quanto do contrato de 100 s se passa esperando, no pior caso:**
  - **Teto teórico:** 40 s (40%). São as duas cheias, para quem só tem prova de baixa na mão.
  - **Pior caso plausível:** **20–26 s (20–26%)**. Um jogador que deixa o fogo por último e pega a cheia de 60–80 s inteira, mais a caminhada de volta.
  - **Jogador atento:** perto de 0 s, **se** souber quanto falta para a virada. Hoje ele não sabe (regra 9a).
  - A meta do próprio conceito é < 5 s por contrato. Sem a pista de tempo, não vejo como ela se cumpre fora do robô.
- **O limite de 20% não fecha nos números do próprio texto.** O §7 diz "no máximo 20% das provas dependem da baixa". No P: 2 objetos de fogo + 1 maresia = 3 de 14 (21%); com o bote sorteado, 4 de 15 (27%). Com o dragão, o kit do acontecimento traz mais fogo (na Torre G eram 4 antes do corte, a densidade ×1 do Porto P não corta nenhum).
- **Os primeiros 20 s.** A meta do FEEL é a primeira moeda em 10 s. O jogador entra, vê um vão de 5 m aberto para o mar e joga o primeiro resto: cai na lama e não conta. A primeira lição do cenário é um erro. Pode ser o momento memorável que o autor quer (risco 5), mas é a única coisa do documento que só o dono pode julgar jogando.
- **Paridade frágil.** "Começa e termina na baixa" depende de 100, 140 e 180 serem múltiplos ímpares de 20. O `FEEL.md` §4 ainda diz 2:30 / 3:30 / 4:30. E o sino encerra a qualquer hora. A regra não pode se apoiar nessa coincidência.

### 2.3 Vetores para o fogo (um só)
- **A. Maré 24 + 16 desde o início** (a saída que o autor guarda no risco 1). A janela de fecho melhora: M com baixa de 80 a 104 s, G de 120 a 144 s. Custa 4 s de "mar inteiro" por ciclo.
- **B. O breu fica acima da maré (aprofunda).** A boca da caldeira sobe para o tripé (0,4 m acima da linha da cheia). Na cheia a brasa fica **abafada**: aceita o objeto, com o dobro de bombadas e os pés na água. A baixa continua sendo a hora boa; a cheia vira a hora cara. Troca porta fechada por preço, e a frase do cartão muda de "Low tide burns" para algo como "Low tide burns fast".
- **C. Fica como está, com métrica.** *Métrica de falha:* mais de 5 s parado com fogo na mão por contrato em qualquer uma das 18 rodadas do robô, ou mais de 10 s em qualquer rodada do dono.

---

## 3. A rajada do G

### É legível e justa?
- **Justa no custo, ilegível na fronteira.** O erro custa ~2 s e faz rir; isso é bom. Mas "contra o vento = até 60° do leste" não se vê. Do estibordo, girar a mira ~30° para o norte passa do cone, e o resto cai no mesmo canal (ele "segue a leste da coca"). Para quem sabe, a rajada se contorna com um giro de pulso. Para quem não sabe, dois arremessos parecidos dão resultados opostos sem motivo aparente. Isso é frustração barata, não incerteza legível.
- **A flâmula fica a 9 m**, acima da linha do olhar de quem está catando lixo no convés. As fitas da amurada servem; a flâmula, não.
- **A jogada que a tabela ensina está errada.** Estado "baixa, rajada": "descer para queimar (ida ~6,5 s; a janela é de 8 s)". A rajada vai de 6 a 14 s da baixa. Saindo aos 6 s, chega aos 12,5 e termina aos 15: cabe. Saindo depois dos 11 s, a cheia apaga o fogo no meio. Com o fator medido na Torre (rota real ~1,5× a reta: ida de 8–10 s), só cabe saindo entre 6 e ~8 s. E a janela que manda é a da **maré**, não a do vento.
- **Atiçar o breu** economiza 4 bombadas (~1,25 s), a 28 m de onde o vento é sentido. É ruído.

### Por que ela existe
A coca foi posta com canal fundo a estibordo e na proa: **dois lados de água permanente a ≤ 2 m de 50–60% dos restos do G**. Sem vento, o convés ignora a maré para o verbo mais forte do capítulo. A rajada é o remendo para a geometria.

### Vale manter?
**Não como está.** Pelo critério da skill: muda 1 verbo de fato, num lado de uma sala, 40% do tempo, com 1 s de desvio; é o candidato a enfeite. Vetores (um só):
- **A. G sem vento e sem torção nova.** É a saída do autor no risco 2. Honesta e barata, mas o G fica como o da Forja (sem torção) e o convés continua fácil demais.
- **B. Encalhar a coca no baixio, e a altura dá alcance (aprofunda; sem sistema novo).** A coca sai da beira do canal: na baixa ela fica cercada de lama, na cheia de água. A torção do G vira **mira**: do convés (mão a 2,5 m do piso do cais) o arremesso reto cai a ~8,1 m; do castelo de proa (2,9 m), a ~8,5 m; do cais, a 6,8 m. Com o canal a ~8,3 m da proa, só o castelo alcança na baixa com o clique direito. Devolve ao Porto o eixo do estudo ("a mira passa a importar") e a frase do dono ("jogou mal"), usa os castelos e o pulo, e usa só física que já existe (arremesso, lama, devolução). Risco: a devolução a 28 m pesa mais (risco 6 do autor).
- **C. Rajada discreta, com métrica.** Sai o cone e sai o atiçar. Regra: "na rajada, a amurada de estibordo está fechada", sinalizada pelas fitas vermelhas dessa amurada em pé. Vira um portão que abre e fecha, como a grade. *Métrica de falha:* se menos de 1 em 3 jogadores disser, sem ser induzido, por que o lixo voltou, a rajada sai.

---

## 4. Contra o Moinho (D038) e contra a Torre

- **Contra o Moinho: não é o canal maior, mas é a mesma água.**
  - Diferente de verdade: a água fica de um lado só, ninguém a atravessa, ela muda de tamanho, o fogo depende dela.
  - Igual: "qualquer ponto da margem é ralo" (Moinho) e "qualquer borda é ralo" (Porto na cheia); "o riacho inteiro é ralo" (Moinho G) e "o mar inteiro" (Porto); a rampa, a barreira só do jogador, "o que não é lixo, a roda devolve"; a cor `#3a7e88`; a técnica do plano com textura que rola. E a grade do vão repete a **tremonha emperrada** do Moinho (conserto que destrava um ralo secundário, `consertos-vivos.md`), ao contrário do que diz a decisão 6.
  - Na cheia, o Porto é um Moinho **mais fácil** (sem tábuas para cruzar). Na baixa, é uma Forja (um ponto) com relógio.
  - O que é só do Porto é **a hora**. E a hora já foi usada.
- **Contra a Torre: aqui está o risco de reskin que a tabela do §1 não mostra.** A coluna "Torre" compara o poço, não o Relógio. Posta lado a lado:

| | Relógio de Flores (Torre G) | Maré (Porto P, M, G) |
|---|---|---|
| Ciclo | fixo, 15 s por passo | fixo, 20 s por passo |
| Aviso | 3 s, 3 sinais, mesma ordem | 3 s, 3 sinais, mesma ordem |
| Efeito | tranca as provas de um canteiro | tranca as provas de fogo, a maresia, o bote e o ralo largo |
| Progresso | guardado | guardado |
| Jogada | "o canteiro dormiu, vou queimar a erva" | "a maré encheu, vou despejar e guardar" |
| Robô | leitor do relógio | o mesmo leitor |

  A diferença real: a maré também **abre** algo (o ralo largo), e é global em vez de local. É uma diferença, mas o jogador que acabou de sair da Torre vai reconhecer o truque.
- **Juízo:** passa na D038 contra o Moinho pela forma. Não passa limpo contra a Torre pela regra. A saída não é tirar a maré; é o Porto ter algo que **não** é relógio. O estudo já dizia o quê: mira.

---

## 5. Os números contra a realidade

| Item | Porto r1 (papel) | O que a Torre e o Moinho mediram | Leitura |
|---|---|---|---|
| Carga do P | 62% | Torre P com 14 provas em ~60 m²: 72%, 89–94%, 97% (r22, r23) | Porto P: mesmas ~14 provas (15 com o conserto vivo), 72 m², mais a maré. Vai ficar acima de 85% em 2 de 3 acontecimentos. |
| Carga do M | 68% | Torre M com ~19: 82%, 83%, 67–75% (r23); 87–96% no r21 | Porto M com ~18–19 e um cais de 16 m: perto do teto. |
| Carga do G | 73% | Torre G com 25: os 3 estouram. Com **17** e o artefato a meio caminho: 76%, 80–87%, 73–85%, sobrando 3–6 provas | Porto G com ~21–22, 211 m², artefato a 35 m e dois relógios: **estoura**. Partir de 17. |
| Fator papel → medido | "devem subir" | o autor cita < 60% → 74–97%: ×1,23 a ×1,6 | P 76–100%, M 84–109%, G 90–118%. |
| Tempo de rota | reta ÷ velocidade | subida de 4 m: 1,6 s no papel, **6,5–6,7 s** medidos de ponta a ponta; atalho: "paga 2×" no papel, 2,5 s da galeria e **0,9 s** do térreo medidos | Multiplicar toda distância do §3 por ~1,5 antes de prometer. |
| Fogo do G | ida 6,5 s; ida e volta ~13 s | viagem ao atanor: ~9 s no papel da crítica, ~15,5 s reais (2 × 6,5 + fole) | Ida e volta real de ~18–22 s: **não cabe numa baixa de 20 s**. Cabe uma ida por baixa, saindo nos primeiros ~8 s. |
| Artefato do G | 35 m, ~13 s | Torre: laboratório → carroça em **33–35 s** com o robô; o G só fechou quando o artefato desceu para o laboratório (D043) | 35 m com prancha de 0,9 m, fileira de caixotes e porta: 16–20 s no melhor caso. Aplicar já a saída do risco 8 (carroça no portão do cais, ~22 m). |
| Arremesso longo | reto 6,8 m; com impulso > 11 m | não medido em lugar nenhum | Minha conta confere (queda de 2,8 m, 0,76 s; a 20° e 10 m/s, 1,18 s e 11,1 m). O alcance depende do gesto do mouse de cada pessoa: só o dono mede. |
| Áreas e somas | 72 / 136 / 211 m²; 4 / 7 / 9 provas; 0,19 → 0,10 prova/m² | — | Conferem com as coordenadas. Detalhe: a linha do cartão em inglês tem 32 caracteres, não 31. |
| Web | "medir antes da arte" | Torre: 6,1 ms nativo; **o número do Web não foi medido** (DEVLOG r26) | Nenhum cenário tem tempo de quadro no navegador. O Porto G é o mapa mais aberto do jogo. |

---

## 6. Custo: Web, programador, arte e prazo

### O que é barato e o que não é
- **Barato:** o plano opaco (1 draw call), a tira de espuma (a praia é uma reta, porque a lama é um plano inclinado), 2 omni, partículas em CPU. A escolha de nenhuma barreira se mexer foi certa.
- **Não é barato:**
  - **A linha de praia.** Plano d'água sobre lama a 5,7°: duas superfícies quase paralelas. Um erro de 1 cm de profundidade vira ~10 cm de borda tremendo. A Torre teve 776 pares de z-fighting (r23). Precisa de degrau ou de a lama afundar em patamares.
  - **O ralo que depende da profundidade** (regra 10). Tem de virar um booleano com hora exata.
  - **A fila de devolução.** Corpos físicos teleportados para 3 m de largura no topo da única rampa do fogo. Oito restos jogados na lama entopem a passagem ou rolam rampa abaixo.
  - **Paredes invisíveis.** O vão de 5 m "aberto do chão ao lintel" e 16 m de borda do cais precisam segurar o jogador. Com caixote de 0,40 m a 2 m da borda e pulo de 0,54 m, o jogador passa de 0,9 m de altura: ou a barreira visível tem ≥ 1 m, ou é parede invisível, que o crítico de arte já reprovou na Torre (r23).
  - **O robô.** Ler a maré é reaproveitar. **Adiar e agrupar** é comportamento novo, e o ralo de área que liga e desliga também.
  - **A rajada.** Trajetória de volta que sempre cai no convés, a ≤ 2 m, sem cair no trapiche nem passar a amurada, com cone e física perdoadora: é a peça mais cara por segundo de jogo que entrega.

### Dias de programador (estimativa minha, um agente por frente)
| Bloco | Dias |
|---|---|
| Maré: plano, estados, sinais, ralo de área, lama, devolução, filtro do mar | 2,5 |
| Fogo preso à maré, barra congelada, objetos na rampa | 0,5 |
| Greybox das 3 plantas, rampas, pranchas, barreiras, andares e ligações | 1,5–2 |
| Robô: maré, ralo de área, adiar e agrupar | 1,5–2 |
| Rajada: física, sinais, 2 testes, robô | 1–1,5 |
| 6 consertos vivos com estado, 8 provas próprias, troca de pele dos danos | 1,5–2 |
| 20 testes nomeados e a tabela de 18 rodadas | 1 |
| Escondidos | 0,5 |
| **Total** | **~10–12** |

### Arte
- A lista tem 37 linhas e **~65–70 malhas e texturas** (a linha 1 são 3 paredes; a 17 são casco, convés, castelos, amurada e mastro; a 33 são 8 provas).
- O lote novo do Moinho r2 foram ~6 peças. A Torre, com 3 lotes, chegou ao r23 com escadinha e estantes que não encaixaram e pediu rebrand (D047).
- 6 jobs no Meshy (bote, casco, vela, rede, âncora, pato): entram no `custo.md`.
- As cores de prova batem no acento: vinho `#8e1e3a` (L* 32, matiz 345°) contra vermelho de boia `#d24030` (L* 49, matiz 6°) dá ~20° de matiz e ΔE ~36. O vermelho de boia é o **foco** da sala, o carimbo dos caixotes e as fitas. O ocre da maresia fica entre a ferrugem, a lama e o âmbar dos lampiões. Medir com a luz do jogo antes de pintar.

### Calendário
- Hoje é 25/11. O roteiro marca o Porto para 08/12 e a Mansão para 11/12; 15–18/12 está congelado. Sobram **19 dias úteis de build para tudo**: Porto, Mansão, rebrand da Torre, lotes do Moinho, escritório, ataques r2.
- O gargalo não é o agente, é o portão. O Porto não escala antes de o dono jogar o greybox (lição de 20/11). Com o dono fora (D063), cada dia de arte do Porto antes disso é aposta.

### O que cortar primeiro (minha ordem; difere da do autor no topo)
1. **A rajada inteira**, não só o atiçar: física, flâmula como sistema, 2 testes, leitura do robô. (~1,5–2 dias)
2. **Castelos a 1,6 m e o pato.** Convés plano. (Fica, se o vetor 3B for escolhido.)
3. **Consertos vivos de 6 para 3:** grade, lampião e bote como troca de estado. Saem o sino do cais, a animação do guindaste, o bote boiando e a rede.
4. **A rua vira passagem lisa:** sem fachadas novas nesta rodada.
5. **Lote 2 de arte inteiro** (cabrestante, vela, balança, âncora, barcos, sino, escondidos).
6. **Se ainda não couber: o Porto entra na jam com P e M** (armazém e cais), e o convés fica para depois. A maré, que é o capítulo, está inteira no P e no M.

**Nunca cortar:** a maré como booleano com pista de tempo, a vala, o filtro do mar com a correção do §2.1, `porto_lama_legivel`, a tabela do robô.

---

## 7. As 13 decisões sem o dono

| # | Decisão | Juízo | Por quê |
|---|---|---|---|
| 1 | O barco não balança | **segura** | Regra 10 e enjoo. Contradiz uma linha do `moinho-r2.md` que o dono aprovou: avisar, sem pedir. |
| 2 | Fogo = caldeira de breu, só na baixa | **dono precisa ver** | É o custo central e a fonte da espera. Vai impressa no cartão do contrato (D055). |
| 3 | A maré é o capítulo; o vento é só o G | **dono precisa ver** | A frase dele: "o vento e a maré devolvem o que você **jogou mal**". O r1 trocou mira por hora. |
| 4 | 20 s + 20 s, começa e termina na baixa | **dono precisa ver** | Os primeiros 20 s não mostram "o mar inteiro", que é o nome do cenário no roteiro. Só ele julga jogando. |
| 5 | A lama devolve a um lugar só | **dono precisa ver, depois do veto** | É a leitura do autor da frase do dono, e é onde está o defeito do §2.1. |
| 6 | O conserto que destrava é a grade | **segura** | Conforme a D049. Corrigir só a justificativa: ela repete a tremonha do Moinho. |
| 7 | O M não tem regra nova | **segura** | O estudo permite. |
| 8 | P = galpão de duas naves com a carreira | **segura** | Função antes da forma; não é caixa fechada. |
| 9 | ~14 / ~18 / ~21 provas | **segura na direção, errada no número** | Quem decide é o robô. Partir de menos (§5). |
| 10 | Vinho e ocre; paredes verde-mar | **dono precisa ver** | Identidade é gosto dele (D054). A pergunta 9 de `identidade-visual.md` (paleta do Porto) ainda está aberta. E há a colisão vinho × vermelho de boia. |
| 11 | Estreia com os 3 acontecimentos; Gigante depois | **segura** | Não cria dependência. |
| 12 | Carroça na porta de terra; artefato do G no convés | **segura com gatilho** | A D043 já resolveu o mesmo problema na Torre trazendo o artefato para perto. Aplicar a saída antes de medir, e contar ao dono. |
| 13 | Garrafa e pato de borracha | **dono precisa ver** | A D059 diz que a graça é a lógica de empresa, "não o lado bobo". O pato é o lado bobo. E a crosta "que não é prova" ensina a esfregar mancha sem contorno, ao lado de uma mancha de prova da mesma família. |

**Seguras (7):** 1, 6, 7, 8, 9, 11, 12. **O dono precisa ver (6):** 2, 3, 4, 5, 10, 13.

---

## 8. Mudanças obrigatórias, em ordem (8)

1. **O mar não transporta.** Escolher um vetor do §2.1 (devolver perto, devolver molhado, ou assumir com métrica) e reescrever as densidades do §11 com ele. *Verificável:* `porto_mar_nao_e_correio`: o robô que joga todo objeto de fogo e de guardar na água não fecha mais de 5 pontos abaixo do robô que carrega, nos 3 tamanhos. O artefato quebrado no mar não encurta a entrega.
2. **A maré é booleana na regra e contínua na imagem.** `mare_leva` vira no instante exato da virada, nunca pela profundidade. A régua ganha uma marca que anda os 20 s inteiros e uma faixa vermelha no limiar: o jogador lê **quanto falta**. A linha de devolução tem lugares marcados fora do eixo da rampa e nunca empilha corpo físico na passagem. *Verificável:* restos lançados 0,5 s antes e 0,5 s depois de cada virada têm resultado determinado em 10 de 10; 8 restos na lama voltam sem bloquear a rampa (`porto_pranchas10` passa com eles lá).
3. **O fogo não pode ser 20 s de porta fechada na janela de fecho.** Escolher um vetor do §2.3. Trocar "no máximo 20% das provas" por um limite em **segundos de trabalho de baixa por baixa disponível**, contado com o dragão. *Verificável:* nas 18 rodadas do robô, ≤ 5 s parado com fogo na mão; um cenário de laboratório entrega um objeto de fogo ao jogador aos 100 s do M e mede a espera.
4. **O G perde a rajada como está.** Sai o cone, sai o atiçar, sai a jogada errada da tabela de 4 estados. Escolher um vetor do §3 e resolver a causa: o convés não pode ter dois lados de água permanente ao lado de 50–60% dos restos. *Verificável:* no G, o robô que ignora a maré no convés fecha pior que o que lê.
5. **Números de partida da realidade, não do papel.** Provas ~12 / ~15 / ~17, já contando o conserto vivo; carroça do G no portão do cais; toda distância do §3 reescrita com ×1,5 até o robô medir; a tabela de carga do §11 refeita. *Verificável:* `porto_robo_PMG` com 18 rodadas em 70–85% e 0 erros, **antes** de o greybox ser mostrado.
6. **O Porto se declara contra o Relógio de Flores.** A tabela do §1 ganha a linha "regra de tempo" para a Torre, e o conceito diz o que o Porto tem que **não** é relógio. A água do Porto não usa `#3a7e88` nem o mesmo quadro de textura do canal do Moinho. *Verificável:* a linha existe e difere em ≥ 2 de 5 itens da tabela do §4 desta crítica; captura lado a lado Moinho × Porto com a luz do jogo.
7. **Legibilidade medida antes da arte.** `porto_lama_legivel` (já previsto) e mais dois: vinho e ocre contra o vermelho de boia, a ferrugem e a lama, com a luz do jogo (ΔL* ≥ 25 ou matiz ≥ 60°); e toda borda onde caixote + pulo passa da barreira tem barreira **visível** ≥ 1,0 m. *Verificável:* capturas e o teste `porto_sem_parede_invisivel` (o jogador pula de cima de cada caixote contra cada borda).
8. **O corte de escopo entra no contrato antes do greybox,** com a lista do §6 e as datas, e as regras novas (o mar filtra, a maré, o fogo por fase) entram no GDD por Change Request antes de qualquer código (regra 11 do laboratório). *Verificável:* `porto-r2.md` com a lista de assets marcada "nesta rodada / depois", e a entrada no changelog do GDD.

## 9. Corte de escopo recomendado (resumo)
- **Rodada do greybox (até o dono jogar):** P e M, maré corrigida, 3 consertos vivos, provas em cor chapada, robô com a tabela. O G em caixa, sem vento.
- **Só depois do veredito do dono:** arte do lote 1; torção do G (vetor escolhido); castelos e escondidos.
- **Fora da jam, se o prazo apertar:** o convés inteiro, o lote 2, o sino do cais, o guindaste animado, o Gigante.

## 10. O que fica para o dono
1. **Mira ou hora?** O Porto que você descreveu devolvia "o que você jogou mal". O r1 devolve o que você jogou na hora errada. Qual dos dois é o Porto? (Recomendado: a hora no P e no M; a mira como torção do G, vetor 3B.)
2. **O fogo pode ficar apagado 20 s?** Ou a maré cheia deve só encarecer o fogo? (Recomendado: encarecer, vetor 2.3B.)
3. **Os primeiros 20 s sem mar** e o primeiro arremesso que cai na lama: é o momento memorável ou é chato? Só jogando.
4. **A maré depois do Relógio de Flores:** parece o mesmo truque? Só jogando os dois em seguida.
5. **Paleta e provas** (pergunta 9 de `identidade-visual.md`, ainda aberta): verde-mar com vermelho de boia, e prova em vinho ao lado desse vermelho.
6. **O pato de borracha** (D059).
7. **Porto com P e M na jam e o convés depois,** se a Mansão apertar: aceita?

## Perguntas ao designer (não pedem resposta do dono)
- Por que o mar devolve o resto que estava na lama e leva o que cai 1 s depois? Qual é a frase de ficção?
- O que o jogador faz no convés que não faz no cais?
- Se a rua não tem provas nem custo diferente, o que ela decide?
- Existe upgrade que mexe no relógio do contrato (`relogio_bolso` em `economia.json`)? Se existir, a paridade da maré quebra.

## Plano de validação (depois de jogar, sem induzir)
- **Perguntas:** "Quando dava para queimar?" · "Como você sabia quanto faltava para o mar mudar?" · "O que aconteceu com o que você jogou na lama?" · "Em algum momento você ficou parado esperando? O quê?" · "Você jogou alguma coisa no mar de propósito que não era lixo?" · "Isso te lembrou outro cenário?"
- **Telemetria:** segundos parado com objeto de fogo na mão (meta < 5 s por contrato); restos caídos na lama por contrato (> 3 no 2º contrato = a lama não se lê); objetos que não são resto jogados na água (subindo de um contrato para o outro = o correio foi descoberto); uso do arremesso longo (< 10% = saída morta); maré no instante do sino; no G, restos devolvidos pelo vento por contrato (não cair do 1º para o 3º = a rajada não se aprende).
