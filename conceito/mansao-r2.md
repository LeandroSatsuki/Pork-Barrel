# Mansão do Barão r2: uma casa, um fogo, uma água (contrato de construção)

Substitui o `mansao-r1.md`. Aplica as 8 mudanças obrigatórias de `conceito/critica-mansao-r1.md` (nota 5/10, ENTRA SE), na ordem. Escrito em 25/11/2026 pelo level designer (subagente), com o dono fora (D063: onde a crítica recomenda, segue-se a crítica).
Estado: **proposta de papel.** Nada foi construído, jogado nem medido. Os segundos são conta sobre os números do projeto (andar 4,5 m/s, artefato 2,7 m/s, alcance 2,2 m, pulo medido 0,54 m, cápsula de 0,6 m, um objeto na mão por vez, o Balde só leva restos). Onde a Torre mediu, uso a medida da Torre e digo.

Lido além do r1: `conceito/critica-mansao-r1.md`, `conceito/porto-r1.md` (a superfície do Porto é **maré com hora**), D064. Não lido: `reserva/`, `frame-and-deny-proto`.

---

## 0. As 8 mudanças, na ordem, com o teste de cada uma

| # | Mudança da crítica | O que o r2 faz | Teste verificável |
|---|---|---|---|
| 1 | Duas alas vivas ao mesmo tempo em todo tamanho | **Opção A da crítica:** o salão e a cozinha abrem juntos desde o P. E as alas passam a depender uma da outra: a casa tem **um fogo só** (a lareira do salão) e a louça e a prata sempre nascem na ala oposta à do móvel delas. A onda só entra no M | `mansao_cruzamento`: no robô, ≥ 15% das provas do P e do M resolvidas com ralo ou fogo de outra ala; no gerador, 3 acontecimentos × P/M/G × 12 sementes, toda onda com ≥ 25% das provas de destino em outra ala |
| 2 | O cordão sai | Saiu. A porta de onda não tem interação nenhuma. Abre por progresso ou pelo teto | `mansao_porta_sem_interacao`: mirar a porta fechada não mostra ícone de verbo; nenhum nó `cordao` nos dados. Segurar E ali é o sino de sempre, igual ao resto do mapa (a crítica pedia "não encerra o contrato": sem cordão, não há mais gesto para confundir) |
| 3 | Contagem 12 / 17 / 17, tetos com folga, número na tela | Contagem de partida **12 / 17 / 17**, escrita em fração da densidade. Teto de cada onda ≥ 1,3× o tempo medido do robô naquela onda. "Faltam N nesta ala" no quadro de campainhas e ao lado do pedido | tabela 3 × 3 do robô em 70–85%; `mansao_teto_folga`: um jogador-modelo a 80% da velocidade do robô abre menos de 50% das ondas pelo teto; `mansao_faltam_na_ala` |
| 4 | Invariante do gerador | **Toda prova da onda N tem ralo, fogo e lugar de guardar numa ala aberta até N,** incluindo os objetos do kit do acontecimento. O artefato (e o tesouro do roubo) nasce em ala aberta no segundo 0, e a carroça é alcançável desde o segundo 0 | `mansao_onda_fechavel`: 3 × P/M/G × 12 sementes, 0 provas sem destino aberto; `mansao_artefato_segundo0` |
| 5 | A planta fecha na régua | Planta nova, com a soma por parede (§5). A escadaria tem 4,4 m de rampa (34°) e o patamar é o piso da galeria (3,0 m). Portas de onda **de correr** (não varrem chão). Nenhuma peça de 0,36–0,54 m a menos de 1 m de bancada, mesa ou balaustrada | tabela de somas em `niveis/mansao.md`; `mansao_escadas10`; `mansao_sem_degrau_de_pulo`; `mansao_porta_de_correr` |
| 6 | O ralo de cada ala visto da porta dela, com função | Ângulos calculados (§5): todos ≤ 20° em FOV de 80°. A cozinha se lê **ao longo** da pia. O monta-pratos fica na ponta da pia e sobe ao escritório: a boca de baixo é na cozinha | `mansao_marcos`: captura da porta de cada ala com o ralo a ≤ 20° do centro do quadro |
| 7 | O pátio vira chegada sem provas; o G com uma regra só | O pátio é a chegada: carroça, portão, lampião, a fachada. Saem tanque, repuxo, beco, rampa e objetos trocados. A torção do G é outra, tirada do que a casa é: **o baile está no salão; entra-se pelos fundos e o fogo chega por último** | `mansao_chegada_sem_provas`; `mansao_g_centro_por_ultimo` |
| 8 | Change Request à narrativa | Proposta escrita (§9): quem assina, quem dá o baile, 5 capítulos, o crachá na cena final, copinho no máximo 1 por contrato, escondidos fora do conserto obrigatório e sem lanterna. O conceito funciona com a recomendada | perguntas ao dono (§16), a recomendada primeiro; a skill dona atualiza `narrativa-r3.md` com changelog e 5 capítulos |

---

## 1. A ideia em uma frase

**A Mansão é uma casa só: o fogo fica no salão, a água na cozinha e o arquivo no andar de cima. Nenhuma ala se limpa sozinha.**

O jogador não aprende verbo nem ralo novo. O que ele traz dos outros capítulos (o ponto, a linha, a coluna) agora funciona junto, na mesma hora.

Linha da ficha do contrato (D055; EN primeiro, PT sem acentos): `One fire. One sink. One house.` (30) · `Um fogo. Uma pia. Uma casa.` (27)

### Contra os cenários que já existem

| | Forja | Moinho | Torre | Porto (`porto-r1.md`) | **Mansão** |
|---|---|---|---|---|---|
| **Formato** | sala quadrada | salão comprido cortado pelo canal | andares redondos em volta de um poço | galpão aberto para o mar, cais e convés | **três alas com função própria: salão de pé-direito alto, cozinha comprida, andar de cima sobre a cozinha; duas escadas** |
| **Ralo** | um ponto | uma linha | um anel por andar | uma área que muda com a maré | **três de tipos diferentes, vivos ao mesmo tempo: a lareira (ponto), a pia corrida (linha) e o monta-pratos (coluna, que desce do escritório para a ponta da pia)** |
| **Queima** | no próprio ralo | estufa no fundo | atanor em outro andar | caldeira que só acende na maré baixa | **um fogo para a casa inteira: a lareira. A cozinha e o andar de cima não queimam nada** |
| **Guardar** | painel na parede | estante no celeiro | cruza andares | a carga anda para a terra | **cruza alas, sempre: a louça suja volta para a cozinha, a prata limpa vai para o salão, o papel sobe para o arquivo** |
| **Volta** | em torno da sala | escolher a margem | uma viagem por objeto | ler a maré | **um laço de casa: salão ↔ cozinha ↔ escada de serviço ↔ escritório ↔ galeria ↔ escadaria ↔ salão** |
| **Atmosfera** | noite de fogo | manhã de farinha | noite de lua | tarde de maresia | **noite de gala: verde-garrafa, madeira nobre, ouro** |

**Onde a Mansão poderia parecer reskin, e o que mudou do r1 por isso:**
- *Da Forja (o salão):* no r1 o salão era "a fornalha de casaca", sozinho por 45 s. Agora ele nunca está sozinho: a lareira recebe o que a cozinha e o andar de cima mandam, e a louça dele sai para a cozinha.
- *Do Moinho (a cozinha):* no r1 era a planta do Moinho P em miniatura (linha, 2 travessias, fogo no fundo, margem seca). Ficou só o ralo em linha. O fogo saiu da cozinha; a porta fica na ponta, não no lado.
- *Da Torre (o andar de cima):* fica a boca alinhada na vertical e a viagem do fogo. Não há poço, anel, selo nem relógio.
- *Do Porto:* **nada.** A maré é hora, e a casa não tem hora. O pátio com provas foi adiado (mudança 7).

---

## 2. Para que serve o lugar

### Função
- **O que é:** a casa do Barão Hogsworth, feita para **receber sem que convidado e criado se cruzem.** Tudo na planta sai disso: uma porta da frente e uma de serviço, uma escadaria e uma escada de serviço, um salão onde se é visto e uma cozinha onde ninguém entra.
- **Por que há sinistro ali:** na noite do Baile dos Acionistas, os desastres do reino acontecem na casa do dono da seguradora. O segurado é a Apólice nº 0001, e a ordem de serviço continua: negar (D059).
- **Quem dá o baile e quem assina, com o Barão preso** (capítulo 3 de `narrativa-r3.md`): proposta na §9. O conceito funciona com a recomendada: o baile acontece **por força do estatuto**, e o sinistro é aberto **por procuração**. Não há personagem em cena: a festa é som e luz atrás de uma porta.
- **Por que o baile importa para a fase:** você nunca limpa onde há convidado. É a festa que decide qual ala está fechada.

### O caminho das coisas (de onde sai a planta)

| Fluxo | Caminho | O que ele pede |
|---|---|---|
| **Convidado** | portão → pátio → porta da frente → salão → escadaria → galeria | salão no centro, de frente para o portão; a escadaria dentro do salão, à vista |
| **Comida** | despensa → bancada → porta do salão | cozinha comprida, colada ao salão, com a água ao longo da bancada |
| **Louça suja** | salão → cozinha | a única porta entre os dois fica na ponta da bancada |
| **Prato do patrão** | cozinha → monta-pratos → escritório | **o escritório fica em cima da cozinha**, e o duto sobe da ponta da pia |
| **Criado** | porta de serviço → cozinha → escada de serviço → escritório | uma segunda entrada e uma segunda escada, que não passam pelo salão |
| **Patrão** | escritório → galeria → escadaria → lareira | do alto ele desce direto para o fogo e para a festa |
| **Papel** | escritório (arquivo) | o arquivo fica longe de fogo e de água: lá em cima |

Se esta planta fosse trocada pela de uma oficina, a casa não receberia ninguém.

### Ficha de composição por ambiente (`composicao-de-cenario`)

| Ambiente | Quem usa, para quê | O que aconteceu | Foco ao entrar | Ação pedida | Pergunta de teste |
|---|---|---|---|---|---|
| **Pátio da chegada** (sem provas) | cocheiros e fornecedores | as carruagens estão lá; a carroça de serviço ficou no canto | a fachada com as janelas douradas | escolher a porta | "Por qual porta você entrou?" |
| **Salão de Gala** | convidados | mesa posta pela metade, lustre apagado | a **lareira**, 18° à direita; a escadaria à esquerda | trazer ao fogo o que a casa manda | "De onde vinha o que você queimou?" |
| **Cozinha** | cozinheiros | pararam no meio do serviço; o fogão está tomado pelas panelas | a **água correndo** ao longo da bancada e, no fim dela, a moldura de latão do monta-pratos | jogar na água de qualquer ponto; levar o que é de fogo ao salão | "Tinha onde queimar na cozinha?" |
| **Galeria** | o patrão e os íntimos, olhando o baile de cima | copos e bengalas largados no parapeito | a balaustrada com o salão e a lareira lá embaixo | descer pela escadaria até o fogo | "O que você via lá de cima?" |
| **Escritório do Barão** | o Barão: assinar, arquivar, negar | reviraram os arquivos | a escrivaninha e a **boca de latão** na parede | jogar o resto na boca; guardar o papel | "Para onde foi o que você jogou no buraco?" |

---

## 3. A composição: quem tem o quê

### A casa em uma tabela

| Ala | Regra que volta | Ralo de restos | Fogo | Recebe para guardar | O que nasce aqui e sai para outra ala |
|---|---|---|---|---|---|
| **Salão de Gala** | **Forja: o ponto** | a lareira (resto e fogo no mesmo lugar) | **a lareira: o único fogo da casa** | a prata, no **aparador**; as bengalas, no **bengaleiro** | a **louça suja** (taça, prato, bandeja) → despensa da cozinha |
| **Cozinha** | **Moinho: a linha** | a **pia corrida**: 4,7 m de água corrente na bancada; vale qualquer ponto, dos dois lados | não há (o fogão está com o jantar do baile: chapa fechada, panelas em cima) | a louça, na **despensa** | a **prata polida** → aparador do salão; **tudo o que é de fogo** → lareira |
| **Andar de cima** (Galeria + Escritório) | **Torre: a coluna** | a **boca do monta-pratos**, no escritório. O que cai nela sai na ponta da pia, lá embaixo. Só restos | não há (regra da casa: nada de fogo perto do arquivo) | as pastas, na **estante do escritório** | a **papelada** → lareira (uma viagem por papel); as **bengalas** → bengaleiro |

**Como o jogador reconhece em 2 s** (ângulos na §5):
- **Salão:** o único fogo grande da casa, âmbar, pulsando, a 18° do centro de quem entra pela frente. O mesmo crepitar e as mesmas moedas da fornalha.
- **Cozinha:** entra-se pela ponta e olha-se **ao longo** da água; no fim da linha, a moldura de latão acesa. O som é o do canal do Moinho.
- **Andar de cima:** a mesma moldura de latão, exatamente em cima da de baixo. O resto some com "puf", e ouve-se o barulho dele na água lá embaixo.

### O que cruza, e por quê (mudança 1)

| Cruzamento | Quando existe | Garantia |
|---|---|---|
| **Fogo da cozinha → lareira** | todo tamanho | a Mansão tem 2 provas de fogo **próprias e fixas** na cozinha (pano de prato chamuscado, guardanapo queimado), além das do acontecimento. No P são 2 de 12: 17% só com isso |
| **Fogo do andar de cima → lareira** | M e G | a papelada só nasce lá em cima; no máximo 2 por contrato |
| **Resto do escritório → sai na cozinha** | M e G | a boca é a ponta de cima da pia |
| **Louça do salão → despensa** | todo tamanho | o gerador só põe louça suja no salão e na galeria |
| **Prata da cozinha → aparador** | P, M e a onda 2 do G | o gerador só põe prata na cozinha (no G, na galeria) |
| **Bengala do andar de cima → bengaleiro** | M e G | idem |
| **Fogo do salão → lareira** | nunca é a maioria | o gerador põe prova de fogo primeiro nas alas **sem** fogo |

- **Cota do gerador (em fração):** em toda onda, **≥ 25%** das provas têm o destino em outra ala. Abaixo disso, a semente é refeita.
- **A "decisão de rota do capítulo" que acontece de verdade:** com a cozinha e o salão vivos juntos, quem está na cozinha com as mãos vazias leva um pano queimado na ida ao salão e volta com um prato sujo. Toda travessia da porta pode ir e voltar carregada. Quem cruza de mãos vazias perde ~1,5 s por viagem.

### Invariante do gerador (mudança 4)

1. **Toda prova da onda N tem ralo, fogo e lugar de guardar numa ala aberta até N.** Se o destino só abre depois, a prova pertence à onda de depois e nasce na ala de depois.
2. **Vale para o kit do acontecimento.** O `mansao.json` declara, para cada classe de guardar que os 3 kits emitem, um móvel que a aceita e a ala dele. Classe sem móvel não é emitida na Mansão. (A Torre tropeçou nisso no r23.)
3. **Nenhuma prova nasce numa ala já entregue.** Onda nova é ala nova.
4. **O artefato nasce numa ala aberta no segundo 0,** e a carroça é alcançável desde o segundo 0. Há um artefato por contrato, como sempre: no roubo é o saco de tesouro do kit; nos outros, o da Mansão (§8). A etiqueta "pertence a: ?" do contrato final é um nó do artefato que estiver no contrato, não um objeto a mais.
5. **Se o ataque "Trocado" do roubo voltar,** ele obedece ao item 1 como qualquer prova.

### O que acontece com o que não é resto

| Jogado em | Resto | Objeto de fogo | Objeto de guardar | Artefato |
|---|---|---|---|---|
| Lareira | some, moedas | queima (com o fole) | volta ao chão em ≤ 2 s, com "puf" | quebra (metade do valor) |
| Pia corrida | some, moedas na saída | volta molhado à beira de quem jogou, em ≤ 2 s | idem | quebra |
| Boca do monta-pratos | some; cai na pia; moedas na boca de cima | a tampa cospe de volta em ≤ 2 s | idem | quebra |
| Fogão da cozinha | nada entra: a chapa está fechada | idem; aviso "o fogao esta ocupado" na 1ª tentativa | idem | não quebra (bate na chapa e cai) |

Testes: `mansao_lareira_filtra`, `mansao_pia_filtra`, `mansao_boca_filtra`, `mansao_fogao_fechado`.

---

## 4. As ondas (só no M e no G)

### A regra
**A ala fechada abre quando as abertas ficam sem prova.** Se isso não acontecer até o teto do relógio, abre do mesmo jeito. Não há terceira forma: o cordão do r1 saiu (mudança 2).

| Peça | Como é |
|---|---|
| **Na ficção** | os convidados estão na ala fechada. Ouve-se o piano abafado e o murmúrio atrás **daquela** porta (som 3D), com uma faixa de luz por baixo. Quando a ala atual fica pronta, o baile muda de sala e a porta é liberada |
| **Aviso, 3 s, sempre nesta ordem** | 1) toque suave de sineta, sem posição, que se ouve de qualquer ala; 2) a sineta **em cima da porta** que vai abrir toca duas vezes (3D) e a lâmpada dela pisca dourado; 3) linha na tela, ao lado do pedido: `Ala liberada: <nome>`. Aos 3 s a porta **corre para dentro da parede** e a luz da ala nova acende |
| **Mais de uma porta** (no G abrem três) | toca primeiro a mais próxima do jogador; as outras, 0,5 s depois, uma de cada vez |
| **Quantas faltam** (mudança 3) | ao lado do pedido: `Nesta ala: faltam N` (provas das alas abertas). O **quadro de campainhas**, na cozinha, repete o número numa plaquinha por ala e mostra o estado: em festa, abrindo, liberada, entregue |
| **O valor do pedido** | aparece inteiro desde o segundo 0, com a parte da ala fechada em cinza ("a liberar") |
| **Teto** | regra: **teto ≥ 1,3 × o tempo medido do robô na onda,** e o que sobra depois do teto ≥ o tempo do robô na onda seguinte (quem abriu pelo teto ainda consegue fechar jogando bem). Se as duas não couberem, sai prova, não segundo |
| **O que nunca acontece** | prova nova em ala entregue; porta que fecha; porta que varre o chão; prova à vista antes de a porta abrir (portas cheias; janelas com peitoril a 1,8 m) |

### Tetos de partida (papel; o robô corrige)

| | Onda 1 | Robô na onda 1 (papel) | **Teto** | Jogador mediano (robô ÷ 0,8) | Sobra depois do teto | Robô na onda 2 (papel) |
|---|---|---|---|---|---|---|
| P (100 s) | salão + cozinha, a casa toda | — | **sem onda** | — | — | — |
| M (140 s) | salão + cozinha (60% das provas) | 10 × 6,2 = 62 s | **85 s** (1,37×) | 78 s: abre por mérito, 7 s antes do teto | 55 s | 7 × 7,5 = 52 s |
| G (180 s) | cozinha + escritório (55%) | 9 × 8,0 = 72 s | **100 s** (1,39×) | 90 s: abre por mérito, 10 s antes | 80 s | 8 × 8,0 = 64 s |

No r1 o robô fechava a 1–12 s do teto e a pessoa mediana nunca abria por mérito. Aqui a folga do robô é de 23 e 28 s.

### Por que não parece injusto
1. A folha do contrato diz "Vistoria em 2 partes" e qual ala está em festa. A ordem é a mesma em toda tentativa daquele tamanho.
2. O jogador sabe onde a próxima abre desde o segundo 0 (o piano está atrás daquela porta).
3. O número "faltam N" acaba com a caça à prova esquecida. O "ding" a 96% do FEEL acaba com a caça ao pixel.
4. O teto solta quem empacou, e fica longe o bastante para não ser a regra de fato.
5. Nada é desfeito e nada fecha.
6. Espera: 3 s de aviso com a porta a no máximo 10 m (2,2 s andando). Meta de telemetria: < 3 s parado diante de porta por contrato.

### Casos de borda (para o programador)
- Objeto largado no trilho da porta: "puf" para 1 m dentro da ala de onde veio.
- Prova pela metade quando a porta abre pelo teto: o progresso fica.
- O quadro de campainhas e as sinetas **nunca** são dano de conserto.
- O aviso reaproveita `relogio_aviso` (3 s).

Testes: `mansao_onda_fecha`, `mansao_onda_teto`, `mansao_teto_folga`, `mansao_porta_de_correr`, `mansao_porta_sem_interacao`, `mansao_faltam_na_ala`.

---

## 5. A planta, na régua

Eixos: x para leste, z para o sul. A frente da casa olha para +z. Tudo no nível 0, menos o andar de cima (+3,0 m). **Não há rampa no pátio:** soleiras rentes (≤ 2 cm; 5 cm já travaram o robô no Moinho).

### Ambientes

| Ambiente | x | z | Medida | Área | Pé-direito | Nível |
|---|---|---|---|---|---|---|
| **Salão de Gala** | −4,0..4,0 | −3,0..3,5 | 8,0 × 6,5 m | 52 m² | 5,5 m | 0 |
| **Cozinha** | −11,5..−4,5 | −3,0..2,5 | 7,0 × 5,5 m | 38,5 m² | 2,8 m | 0 |
| **Galeria** | −7,5..−4,5 | −3,0..0,5 | 3,0 × 3,5 m | 10,5 m² | 2,5 m | **+3,0** |
| **Escritório do Barão** | −11,5..−7,5 | −3,0..0,5 | 4,0 × 3,5 m | 14 m² | 2,5 m | **+3,0** |
| Escada de serviço (sem provas) | −11,3..−4,5 | −4,2..−3,0 | 6,8 × 1,2 m | — | — | 0 → +3,0 |
| **Pátio da chegada** (sem provas) | −11,5..4,5 | 2,5/3,5..9,0 | ~16 × 6 m | ~85 m² | céu | 0 |

Área com provas: **P 90,5 m²; M e G 115 m².** O G não cresce em área jogável (o pátio com provas foi adiado): cresce em caminho, porque muda a entrada e a ordem.

### Soma por parede (mudança 5)

| Parede ou eixo | Comprimento | Soma das peças |
|---|---|---|
| Salão, parede norte | 8,0 m | escadaria 4,4 (x −4,0..0,4) + vão 0,4 + lareira 2,4 (x 0,8..3,2) + 0,8 = **8,0** |
| Salão, parede oeste | 6,5 m | faixa da escadaria 1,3 (z −3,0..−1,7; a porta da galeria fica a +3,0 m) + 0,1 + porta da cozinha 1,0 (z −1,6..−0,6) + parede 4,1 (aparador 1,8 e retrato) = **6,5** |
| Salão, parede sul | 8,0 m | 3,2 (relógio de pêndulo) + porta da frente 1,6 + 3,2 (bengaleiro) = **8,0** |
| Cozinha, eixo comprido | 7,0 m | duto do monta-pratos 0,8 + bancada A 2,1 + passagem do meio 1,0 + bancada B 1,6 + passagem leste 1,5 = **7,0** |
| Cozinha, eixo curto | 5,5 m | corredor norte 2,8 (0,5 de móveis + 2,3 livres) + bancada 0,9 + corredor sul 1,8 = **5,5** |
| Cozinha, parede leste | 5,5 m | 1,4 + porta do salão 1,0 + 3,1 = **5,5** |
| Escada de serviço | 6,8 m (cabe nos 7,0 da cozinha) | patamar de baixo 1,2 + rampa 4,4 + patamar de cima 1,2 = **6,8** |
| Andar de cima | 7,0 × 3,5 m | galeria 3,0 + escritório 4,0 = **7,0**; a porta entre os dois tem 2,0 m (z −1,6..0,4) |

### As duas escadas, com a conta

| | Sobe | Rampa no plano | Inclinação | Percurso | Largura | Patamares | Tempo |
|---|---|---|---|---|---|---|---|
| **Escadaria** (no salão, ao longo da parede norte, do pé em x 0,4 até a parede oeste) | 3,0 m | 4,4 m | atan(3,0 ÷ 4,4) = **34,3°** | 5,3 m | 1,3 m | em cima: o piso da galeria (3,0 m de fundo). Embaixo: 0,9 m livres até a lareira e o salão aberto para o sul | 1,2 s andando; 2,0 s com o artefato |
| **Escada de serviço** (atrás da parede norte da cozinha) | 3,0 m | 4,4 m | **34,3°** | 5,3 m | 1,0 m | 1,2 m em cima (porta para o escritório) e 1,2 m embaixo (porta para a cozinha, em x −5,6..−4,6) | 1,2 s; 2,0 s com o artefato |

O limite do contrato é 37° (o corpo trava em 45°). A escadaria do r1 pedia 7,3 m num hall de 6,5 m; esta usa 4,4 m dos 8,0 m da parede e o patamar de cima fica dentro da galeria. O hall do r1 deixou de existir: é uma sala a menos para construir.

### O ralo visto da porta (mudança 6; FOV 80°, meio-ângulo 40°)

| Da porta | Olhando para | Alvo | Conta | Ângulo |
|---|---|---|---|---|
| Frente do salão (0; 3,5) | norte | boca da lareira (2,0; −2,8) | atan(2,0 ÷ 6,3) | **17,6°** ✔ |
| Salão → cozinha (−4,5; −1,1) | oeste | meio da pia (−8,35; 0,25) | atan(1,35 ÷ 3,85) | **19,3°** ✔ |
| idem | oeste | boca de baixo do monta-pratos (−10,7; 0,25) | atan(1,35 ÷ 6,2) | **12,3°** ✔ |
| Serviço → cozinha (−9,0; 2,5), a entrada do G | norte | a pia, de lado, a 1,8 m | de frente | **0°** ✔ |
| Escadaria → galeria (−4,5; −2,35) | oeste | boca de cima (−11,5; 0,15), pela porta de 2,0 m | atan(2,5 ÷ 7,0) | **19,7°** ✔ |
| Escada de serviço → escritório (−10,7; −3,0) | sul | boca de cima (−11,5; 0,15) | atan(0,8 ÷ 3,15) | **14,3°** ✔ |

Dois ângulos ficam a menos de 1° do limite (cozinha e galeria). Se a captura do `mansao_marcos` passar de 20°, a porta se desloca 0,2 m; a régua tem folga para isso.

### Limites conferidos no papel
- Corredores ≥ 1,2 m (o mais estreito: a passagem do meio, 1,0 m, que é passagem e não corredor; os corredores da cozinha têm 1,8 e 2,3 m). Portas ≥ 0,9 m. **Nenhum pulo obrigatório.**
- **Nada serve de degrau:** bancada 0,9 m, mesa de banquete 0,75 m, balaustradas 1,0 m, todas acima do pulo de 0,54 m. Nenhuma peça de 0,36–0,54 m (caixote, banco, poltrona) fica a menos de 1 m delas. A escrivaninha fica **contra a parede**, não contra a balaustrada.
- Portas de onda de correr: não há zona de varredura.
- O lustre estragado fica **no alto**, torto e apagado. Não desce, não vira prateleira.
- Sem parede invisível.

### P, M e G

| | **P: apresenta** | **M: desenvolve** | **G: torce** |
|---|---|---|---|
| Alas com provas | Salão + Cozinha | + Galeria e Escritório | as mesmas do M |
| Onde está o baile | lá em cima, o contrato inteiro | lá em cima; sai quando o térreo fica pronto | **no salão;** sai quando a cozinha e o escritório ficam prontos |
| Entrada | porta da frente | porta da frente | **porta de serviço** (a da frente está fechada, com o baile atrás) |
| Ondas | nenhuma | 2: (Salão + Cozinha) → (Galeria + Escritório) | 2: (Cozinha + Escritório) → (Salão + Galeria) |
| **Regra nova do tamanho** | **a casa é uma só:** um fogo, uma água; a louça e a prata cruzam | **a onda:** uma ala só abre quando as outras ficam prontas | **o centro por último:** entra-se pelos fundos, e o fogo e a escadaria só chegam na 2ª onda |
| Regras antigas juntas | ponto + linha | ponto + linha + coluna | as três, em outra ordem |
| Área com provas | 90,5 m² | 115 m² | 115 m² |
| Travessias obrigatórias | 2 (porta salão–cozinha, bancada) | 3 (+ uma escada) | 3 (+ a escada de serviço como único caminho de subida na onda 1) |
| Desníveis | 0 | 1 (+3,0 m) | 1 |
| Provas de partida | **12** | **17** (60% / 40%) | **17** (55% / 45%) |
| Carroça | no pátio, entre as duas portas (−4,5; 6,0) | idem | idem |
| Artefato nasce | no salão ou na cozinha | no salão ou na cozinha | na escrivaninha do Barão |
| Momento memorável | o primeiro pano queimado que atravessa a porta e encontra a lareira | a porta da galeria corre e a casa ganha um andar | entrar pela cozinha ouvindo o baile do outro lado da parede; a porta do salão abre e o fogo está lá |

**Por que o G é a torção, e não regra nula.** Na onda 1 do G, a casa fica **sem fogo e sem a escadaria**:
- não há prova de fogo nem prata na onda 1 (a invariante as empurra para a onda 2);
- a cozinha e o escritório só se ligam pela escada de serviço e pelo monta-pratos;
- o artefato desce pela escada de serviço (1,0 m de largura) e sai pela porta dos fundos;
- na onda 2, todo o fogo do contrato vem de uma vez: o do salão e a papelada da galeria, que desce pela escadaria.

Muda 4 verbos (jogar fora, guardar, queimar, artefato). Sai do que a casa é: uma casa com entrada de serviço. Não tem ciclo, não tem hora, não tem planta. Teste: `mansao_g_centro_por_ultimo`.

**Por que o P já tem duas alas:** com uma só, o P é a Forja. Com duas vivas ao mesmo tempo e um fogo só, o P já é a Mansão. (Muda o `ROTEIRO.md`: ver §15.)

**O pátio da chegada:** chão de pedra, muro com hera, portão de ferro, lampião aceso, 2 carruagens paradas (caixa de cenário), a carroça da Pork Barrel no canto de serviço. O jogador nasce nele, a 2 m da porta por onde vai entrar, e vê a fachada. Sem provas, sem ralo, sem regra. O jardim formal é só vista, atrás do portão (§10). O pátio com provas volta depois da jam, se o dono quiser, já com o Porto jogado.

**Porta reservada (D064):** no fundo da galeria há uma porta fechada com a placa "Aposentos do Barao". Não abre e não é construída. É o lugar da fase secreta.

---

## 6. Os 6 verbos, por tamanho

| Verbo | P | M | G |
|---|---|---|---|
| **Esfregar** | fraco: a mancha é a mesma em toda ala | fraco | fraco |
| **Jogar fora** | médio: dois ralos vivos; joga-se no que estiver mais perto, e o Balde decide a viagem | **forte:** o resto do escritório cai na cozinha pela boca | **forte:** na onda 1 não há lareira; tudo é pia e boca |
| **Consertar** | médio: o aparador quebrado trava a prata que vem da cozinha | médio | médio |
| **Guardar** | **forte:** sempre cruza a porta (louça para lá, prata para cá) | **forte:** cruza ala e andar (bengala desce, pasta sobe) | **forte:** a prata e a bengala só entram na onda 2 |
| **Queimar** | **forte:** a cozinha não queima; cada pano é uma viagem ao salão | **forte:** + a papelada do andar de cima | **forte:** nenhum fogo na onda 1; todo o fogo na onda 2 |
| **Artefato** | médio: duas portas para a carroça (frente ou serviço) | médio | **forte:** do escritório pela escada de serviço até os fundos |
| **Total** | 2 fortes + 3 médios | 3 fortes + 2 médios | **4 fortes** + 1 médio |

Não inflei: a regra 4 (≥ 4 de 6) **passa no G, passa com médios no M e fica curta no P** (2 fortes). Está declarado na conferência (§16).

Regras do artefato que valem: segurado é seguro (D044); jogado em ralo, quebra; passa nas duas escadas.

---

## 7. Consertos vivos da Mansão (D049)

Material (D046): madeira nobre envernizada com filete dourado, latão, ouro, mármore, veludo. Nada de tábua crua. Cada peça tem 2 estados no mesmo GLB.

| # | Peça | Ala | Tipo | Estragada | Consertada | Onde se martela |
|---|---|---|---|---|---|---|
| 1 | **Aparador-cristaleira** | Salão | **destrava o guardar** (a prata) | porta de vidro pendurada na dobradiça; range | fecha; as prateleiras ganham filete de luz dourada | na dobradiça de latão. Antes: aviso "conserte antes" e a peça treme |
| 2 | **Lustre do salão** | Salão | volta a funcionar | no alto, torto, velas apagadas | endireita e acende (emissivo; a luz do salão vai de fraca a cheia) | no **guincho** da parede oeste, a 1,2 m |
| 3 | **Relógio de pêndulo** | Salão, junto à porta da frente | volta a funcionar | parado, porta do pêndulo aberta | o pêndulo bate (tique-taque 3D) | na caixa, a 1,2 m |
| 4 | **Retrato do Barão** | Salão | volta ao lugar | torto 20°, moldura solta num canto | no prumo | na moldura, a 1,5 m. **Não é dano fixo e não esconde nada** |
| 5 | **Abajur verde da escrivaninha** | Escritório | volta a funcionar | cúpula caída, apagado | acende (emissivo) | na base de latão |

- **Um destravamento só:** o aparador. É o armário da Forja, que o jogador conhece desde o cenário 1. No máximo 1 por contrato; nunca atrás de outro; no G só entra na onda 2 (o aparador fica no salão). Nunca há beco: o conserto fica na mesma sala do móvel.
- **Saíram do r1:** a bomba d'água (um ralo trancado seria regra nova), o lampião como conserto, o retrato como dano fixo.
- **Danos comuns, presos ao lugar** (`trocar_danos`): pé de cadeira torneado (`provas/cadeira_ok` e `cadeira_quebrada`), puxador da gaveta (`provas/gaveta_ok` e `gaveta_arrombada`), cofre do escritório (`provas/cofre_ok` e `cofre_arrombado`), balaústre da galeria, degrau de mármore (`torre/degrau_ok` e `degrau_rachado`). Sem ponto de ancoragem livre, o dano não nasce.

Teste: `mansao_destrava`.

---

## 8. Provas próprias da Mansão (somam ao kit do acontecimento)

| Verbo | Prova | Nasce em | Vai para | Cor (I8) |
|---|---|---|---|---|
| Esfregar | **vinho derramado** (`provas/vinho.glb`) | salão, galeria | — | vinho `#8e1e3a`, reservado |
| Jogar fora | **cacos de louça, taça quebrada** | salão, cozinha, galeria | lareira, pia ou boca | branco de louça, reservado |
| Guardar | **louça suja:** prato, taça, bandeja | salão, galeria | despensa (cozinha) | branco e cristal |
| Guardar | **prata polida:** castiçal, talher | cozinha (no G, galeria) | aparador (salão) | ouro e prata |
| Guardar | **pasta de apólices** | escritório, galeria | estante do escritório | creme com lacre vinho |
| Guardar | **bengala** | galeria, escritório | bengaleiro (salão) | madeira e latão |
| Queimar | **pano de prato chamuscado, guardanapo queimado** (2 fixas na cozinha) | cozinha | lareira | creme com borda preta |
| Queimar | **papelada do arquivo** (até 2) | escritório, galeria | lareira | creme sobre madeira escura, ΔL* ≥ 30 |
| Consertar | os da §7 | — | — | — |
| Artefato | troféu "Funcionário do Mês" (com o nome do Barão), busto dourado, Apólice nº 0001 emoldurada | §5 | carroça | ouro |

**A viagem do fogo, em números (papel):**
| De | Até a lareira | Ida e volta + 8 bombadas |
|---|---|---|
| meio da cozinha | 10,1 m | ~7 s |
| meio da galeria, pela escadaria | 8,8 m | ~6,5 s |
| escrivaninha, pela galeria e pela escadaria | 12,3 m | ~8 s |

Na Torre, o papel errou para menos por um fator de 1,25 a 1,6. Conte **9 a 13 s** por viagem até o robô medir (`mansao_fogo_viagem`).

**Ataque Armação:** não é pré-requisito (a crítica dos ataques o adiou). Se vier, a papelada é dele e a casa não muda.

---

## 9. Escondidos, o fim do mistério e a narrativa

### Dois escondidos, com verbos que existem (ponto 7)

| Escondido | Onde, sempre | Verbo | Sinal no lugar | Por que é escondido de verdade |
|---|---|---|---|---|
| **O retrato do Barão bebê** | salão, na parede de retratos embaixo da escadaria | **esfregar o que não é prova** | entre as plaquinhas douradas dos retratos, uma está embaçada de azinhavre, sem contorno de prova | não conta, não tem contorno, não fica no caminho de nada. Esfregar a placa abre a gavetinha do pedestal |
| **A meia do Gato** | pátio da chegada, no nicho da base do lampião | **pular** (D045) | um caixote fixo de 0,45 m encostado na mureta de 0,9 m, atrás da carroça | o pátio não tem provas: ninguém vai lá por obrigação. Do caixote sobe-se na mureta e vê-se o nicho |

- Nenhum fica atrás de conserto obrigatório. A lanterna não existe no jogo e saiu.
- O caixote do pátio fica longe de bancada, mesa e balaustrada.
- Não são prova, não valem coroa, não contam na onda. Teste: `mansao_escondidos`.

### Como a Mansão fecha o mistério sem obrigar ninguém a achar pista
1. **A revelação é uma cena de pausa** (D026), logo depois do contrato G, **passada na própria mansão.** Nela Bart acha o crachá do Juninho e o copinho de café, como na batida aprovada (D030). O crachá **não é objeto da fase**: ninguém precisa procurá-lo.
2. **O artefato do G leva a etiqueta "pertence a: ?"** (mecânica de `narrativa-r3.md` §2). Entregue inteiro, a cena abre com a foto dele no quadro. Quebrado ou deixado para trás, a cena é a mesma, com uma linha trocada. Uma cena só.
3. **Copinho de café:** no máximo **1 por contrato**, em 1 de cada 2 contratos, num de 4 lugares fixos (console da lareira, beira do fogão, escrivaninha, parapeito da galeria). Sem contorno, sem destaque, não se pega. No contrato final há sempre 1, na escrivaninha.
4. **O Gato** fica sentado numa cadeira do escritório (`figuras/gato.glb` sobre `provas/cadeira_ok.glb`), parado. Não faz nada.
5. **Nenhum escondido é prova do culpado.**

### Change Request à narrativa (mudança 8): proposta, não decisão
A skill dona e o dono decidem. O conceito está escrito para funcionar com a **recomendada** de cada linha, e não depende de texto: a festa é som e luz atrás de uma porta.

| Pergunta | Recomendada | Alternativa | O que o cenário precisa |
|---|---|---|---|
| **Quem dá o baile, com o Barão preso?** | **Ninguém decide: é o estatuto.** O Baile dos Acionistas é obrigatório, e para cancelar seria preciso a assinatura do Barão, que está preso. O baile acontece sem o dono | o Barão solto sob fiança | só que haja festa atrás de uma porta |
| **Quem assina o sinistro da Apólice nº 0001?** | **A Rosana do RH, por procuração ("p.p."),** de má vontade: afastamento do titular é assunto do RH. Mantém a suspeita nela até o fim e não aponta o estagiário (D030). O Juninho "só ajudou a organizar, como sempre" | o Juninho por procuração (mais engraçado, mas aponta para ele); o Barão por carta, da cadeia | um nome na folha do contrato e um relato |
| **O arco tem 3 capítulos e o jogo tem 5 cenários** | **Esticar:** cap. 1 Forja (o Barão é o suspeito); cap. 2 Moinho (o carimbo da Rosana); cap. 3 Torre (o álibi da Rosana); cap. 4 Porto (**o Barão é preso por engano**); cap. 5 Mansão (o baile sem o dono; o final) | manter a prisão no cap. 3 e dar ao Porto uma batida de "o Barão manda ordens da cadeia" | nas duas, o Barão está ausente na Mansão |
| **O crachá** | **Fica a batida da D030:** Bart acha o crachá na mansão, na cena de pausa depois do G | o crachá como objeto dentro da fase | nada na fase |
| **Quem conduz as pausas dos capítulos sem o Barão?** | a Rosana, interina, gritando do jeito dela | o Barão por carta | nada na fase |

---

## 10. Atmosfera e identidade

| | Mansão |
|---|---|
| **Hora** | noite de gala, lua alta |
| **Luz-chave** | candelabro dourado (o lustre do salão), quente |
| **Preenchimento** | luar azul `#34508a` pelas janelas altas |
| **Predominante** | verde-garrafa `#1c4030` `#2c5a40` (lambri, papel de parede) |
| **Subordinada** | madeira nobre `#3a2024` `#52302c` (parquet, móveis, escadaria) |
| **Contratemperatura** | luar nas janelas e a água da pia: 8–20% |
| **Acento** | ouro `#d89a2a` `#f4cc4a` |
| **Reservado** | vinho e branco de louça |
| **Valor** | escuro-médio (L* p50 ~18) |
| **Material que quebra a monotonia** | papel de parede, mármore (lareira, degraus), moldura dourada, veludo, cobre (cozinha) |

### Foco por ala (I5)

| Ala | Foco | Segunda massa (I7) | Cuidado |
|---|---|---|---|
| Salão | o fogo da lareira | parquet escuro e tapete verde | o piso não é mármore claro: a louça branca sumiria |
| Cozinha | a água correndo; no fim dela, o latão aceso | ardósia escura, cobre nas paredes | azulejo claro só acima de 1,2 m |
| Galeria | o salão visto de cima, com a lareira | balaustrada de madeira e ouro | provas no piso da galeria com ΔL* ≥ 30 |
| Escritório | a escrivaninha sob o abajur verde | estante de pastas creme | papel creme sobre madeira escura passa |
| Pátio | a fachada com as janelas douradas | pedra cinza-quente e hera | sem água: nada aqui lembra o Porto |

### Os 5 elementos que contam o lugar
1. **Retratos do Barão com moldura dourada**, e as placas de "Funcionário do Mês", todas com o nome dele.
2. **O lustre** de candelabros.
3. **Cortinas pesadas de veludo** nas janelas altas.
4. **O relógio de pêndulo** junto à porta da frente.
5. **O quadro de campainhas** da cozinha, com uma plaquinha por cômodo.

### Som e partícula
- **Som:** crepitar da lareira, água da pia, o pêndulo (depois de consertado) e **o piano abafado com murmúrio, sempre atrás da porta da ala em festa.** No pátio: cavalos, grilos.
- **Partícula** (`CPUParticles3D`): poeira à luz de vela (20–30 por sala), fagulha na lareira, vapor numa panela, 6–10 mariposas no lampião. Nada de vaga-lume (é da Torre).

### Limites do Web (GL Compatibility)
- 1 direcional (a lua, fraca) e no máximo **2 omni por ala:** salão (lareira que pulsa + lustre), cozinha (1 lampião), andar de cima (abajur + 1). Teto de **5 omni** na casa. Pátio: nenhuma.
- Luz de ala fechada fica desligada até a porta abrir.
- Velas, molduras, lâmpadas das portas, plaquinhas, lampião do pátio e bocas do monta-pratos são **emissivos**, sem luz própria.
- O lustre que acende não cria luz: é a omni já orçada, de fraca a cheia.
- O contraste das provas é medido nos dois estados do lustre, com a luz do jogo, no build Web. Glow testado no build Web.

### O anel de mundo (D054, I9)

| Faixa | Na Mansão | Técnica | Arte nova |
|---|---|---|---|
| 1. Barreira | muro com hera e portão de ferro | `quintal/muro_2m`, `portao_2m` retexturizados | 0 |
| 2. Meio | o **jardim formal como vista:** alameda de ciprestes e buxos, pelo portão e por cima do muro | `fundo/pinheiro`, `arvore_redonda` recoloridos, MultiMesh | 0 |
| 3. Horizonte | colina com a vila; a Torre do Mago e o Moinho em silhueta | anel de 1 malha, PNG 1024×128 | 1 PNG |
| 4. Céu | noite com lua e nuvens finas | `PanoramaSkyMaterial`, 1024×512 | 1 PNG |
| + Luz ao longe | 3 janelas da vila e a do alto da Torre | quad emissivo | 0 |

---

## 11. Lista de assets (com o corte)

Rota: **Forge** (procedural, medida exata, nós com nome), **Meshy** (forma orgânica, com a nossa textura), **Reuso** (peça que já existe, retexturizada). Prioridade **0** = greybox jogável (pode ser caixa); **1** = lote de arte. Não há prioridade 2 nesta entrega.

### Arquitetura e regras do lugar

| Peça | Medida (m) | Nós | Estados | Rota | Prio | Greybox mínimo |
|---|---|---|---|---|---|---|
| Paredes, piso, teto | módulos 2×3 e 2×2 | os do kit | — | Reuso (`kit/`) com 4 superfícies novas: lambri verde-garrafa, papel de parede, parquet, ardósia | 0 | ✔ P |
| `porta_onda_correr` | 1,0 / 1,6 / 2,0 × 2,4 | `folha`, `fresta_luz`, `sineta`, `lampada` | fechada / abrindo / aberta | Forge | 0 | ✔ M |
| `quadro_campainhas` | 0,9 × 0,6 | `plaquinha_1..3`, `lampada_1..3` | 3 lâmpadas × 4 estados; número | Forge | 0 | ✔ M |
| `lareira_gala` | 2,4 × 0,4 × 2,6 | `boca`, `fogo`, `console`, `copinho` | — | Forge | 0 | ✔ P |
| `mesa_banquete` | 4,0 × 1,2 × 0,75 | — | — | Forge | 0 | ✔ P |
| `bancada_pia` (A 2,1 m e B 1,6 m) | × 0,9 × 0,9 | `agua`, `boca_linha`, `saida` | — | Forge | 0 | ✔ P |
| `fogao_fechado` | 1,6 × 0,8 × 1,0 | `chapa`, `panela_vapor` | — | Forge | 0 | ✔ P |
| `monta_pratos` (duto + 2 bocas) | 0,8 × 0,8 × 5,5 | `boca_baixo`, `boca_cima`, `tampa`, `moldura` | — | Forge | 0 | ✔ M (no P, só a boca de baixo, como cenário) |
| `escadaria_gala` (com balaústres e base fechada) | 4,4 × 1,3 × 3,0 | `pe`, `topo` | — | Forge (rampa por script, inclinação medida) | 0 | ✔ M (no P, barrada no pé por uma faixa de veludo em dois postes de latão; a porta da galeria fica fechada) |
| `escada_servico` | 4,4 × 1,0 × 3,0 | `pe`, `topo` | — | Forge | 0 | ✔ M |
| `laje_cima` + `balaustrada_1m` | 7,0 × 3,5; módulo 1,0 × 1,0 | — | — | Forge | 0 | ✔ M |
| Carroça | — | — | — | Reuso (`guardar/carroca.glb`) | 0 | ✔ P |
| Água animada da pia | — | — | — | Reuso (material do canal do Moinho) | 0 | ✔ P |
| Pátio: chão, muro, portão, lampião | módulos de 2 m | — | — | Reuso (`quintal/chao_terra` em pedra, `muro_2m`, `portao_2m`, `poste_tocha`) | 0 | ✔ P |
| `janela_alta` | 2,0 × 2,6 (peitoril 1,8) | `vista` | — | Forge | 1 | |
| Carruagem parada (× 2) | 3,2 × 1,6 × 2,0 | — | — | Forge, caixa com rodas (saiu do Meshy) | 1 | caixa |

### Consertos vivos e guardar

| Peça | Medida (m) | Nós | Estados | Rota | Prio | Greybox mínimo |
|---|---|---|---|---|---|---|
| `aparador_cristaleira` | 1,8 × 0,5 × 1,9 | `porta`, `dobradica`, `lugar_prata_1..4` | quebrado / consertado | Forge | 0 | ✔ P |
| `prateleira_despensa` | 2,0 × 0,4 × 1,8 | `lugar_louca_1..5` | — | Reuso (`deposito/prateleira_alta`) | 0 | ✔ P |
| `estante_pastas` | 1,6 × 0,4 × 1,8 | `lugar_pasta_1..4` | — | Reuso (`guardar/estante.glb` em verniz escuro) | 0 | ✔ M |
| `bengaleiro` | 0,5 × 0,5 × 1,8 | `lugar_bengala_1..3` | — | Forge | 0 | ✔ M |
| `escrivaninha_barao` | 1,6 × 0,8 × 0,78 | `artefato`, `copinho`, `abajur` | abajur apagado / aceso | Forge | 0 | ✔ M (caixa) |
| `retrato_barao` | 1,0 × 1,3 | `moldura` | torto / no prumo | Reuso (`consertos/quadro.glb`) + pintura | 1 | |
| `lustre_gala` + `guincho_lustre` | Ø 1,6 × 1,4; 0,4 × 0,3 × 0,5 | `velas`; `manivela` | torto e apagado / aceso | **Meshy** (lustre) + Forge (guincho) | 1 | |
| `relogio_pendulo` | 0,6 × 0,4 × 2,2 | `pendulo`, `porta` | parado / batendo | **Meshy** | 1 | |
| Danos comuns | — | os de `trocar_danos` | quebrado / ok | Reuso (`provas/cadeira_*`, `gaveta_*`, `cofre_*`, `torre/degrau_*`) | 1 | |

### Provas, artefatos, escondidos e cenografia

| Peça | Medida (m) | Rota | Prio | Greybox mínimo |
|---|---|---|---|---|
| Vinho derramado | — | Reuso (`provas/vinho.glb`) | 0 | ✔ P |
| Cacos de louça | 0,2–0,3 | Reuso (`provas/cacos_ceramica.glb` em branco) | 0 | ✔ P |
| Prato, taça, bandeja; castiçal, talher | 0,15–0,45 | Forge | 1 | caixas com cor (P) |
| Pano e guardanapo chamuscados; papelada | 0,2–0,3 | Reuso (`provas/carta_lacrada`, `torre/pergaminho_chamuscado`) | 1 | caixas (P) |
| Pasta de apólices, bengala | 0,3–0,9 | Forge | 1 | caixas (M) |
| Artefatos: troféu, apólice emoldurada | 0,3–0,5 | Forge | 1 | 1 caixa (P) |
| Artefato: busto dourado do Barão (nó `etiqueta`) | 0,4 | **Meshy** | 1 | |
| Copinho de café; Gato na cadeira | — | Reuso (`provas/copinho_cafe_pb.glb`, `figuras/gato.glb`, `provas/cadeira_ok.glb`) | 1 | |
| Escondidos: retrato do Barão bebê + plaquinha embaçada; meia do Gato + caixote e mureta | 0,2–0,3 | Forge; caixote: Reuso (`deposito/caixote_p.glb`) | 1 | |
| Cortina de veludo, candelabro de parede, tapete, placas "Funcionário do Mês" | — | Forge | 1 | |
| Meio do mundo, horizonte e céu | — | Reuso + 2 PNG | 1 | |

### Totais

| | r1 | **r2** |
|---|---|---|
| Greybox mínimo do P | 14 peças | **12 linhas ✔ P** (5 novas da Forge: lareira, mesa, bancada-pia, fogão fechado, aparador; o resto é reuso ou caixa) |
| O M acrescenta | 7 | **9** (porta de onda, quadro, monta-pratos, 2 escadas, laje, estante, bengaleiro, escrivaninha) |
| O G acrescenta | 2 | **0 peças** (muda a ordem das portas no JSON) |
| Meshy | 8 | **3** (lustre, relógio, busto) |
| Superfícies novas do kit | 5 | 4 |
| Saíram | — | hall, tanque, repuxo, rampa, beco, suporte de arreios, lanterna, lampião-conserto, bomba, corrimão, cordão, armadura, poltrona, carruagem do Meshy |

---

## 12. Escalada e robô

### Carga, em fração (mudança 3)

A contagem não é número fixo: sai da densidade por verbo, como no `torre.json`. Valores de partida, derivados dos da Torre (que dão 14 / 19 / 17), ajustados para **12 / 17 / 17**:

| `densidade` | P | M | G |
|---|---|---|---|
| mancha | 0,47 | 0,45 | 0,20 |
| resto | 0,50 | 0,50 | 0,30 |
| guardar | 0,50 | 0,50 | 0,20 |
| queimar | 0,85 | 0,90 | 0,50 |

| Fração | Valor |
|---|---|
| Parte da onda 1 | M 60%; G 55% |
| Provas com destino em outra ala, por onda | ≥ 25% |
| Diferença entre as alas da mesma onda | no máximo 1 prova |
| Provas de fogo no andar de cima | no máximo 12% do contrato (2 de 17) |

O gerador confere a contagem (`mansao_contagem`: 12 ± 1 / 17 ± 1 / 17 ± 1 em 12 sementes por acontecimento).

### Estimativa, com a régua da Torre

| | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| Provas | 12 | 17 | 17 |
| Segundos por prova usados | 6,5 | 6,2 e 7,5 | 8,0 |
| De onde vem | Torre P medida: 5,1–6,9 | Torre M medida: 6,0–6,1; a onda de cima paga viagem | Torre G medida: 7,7–9,0 |
| Estimativa do robô (**papel**) | ~78 s (**78%**) | ~117 s (**84%**) | ~139 s (**77%**) |
| Meta | 70–85% | 70–85% | 70–85% |

- **Abaixo de 70%:** a carga sobe em camada, nesta ordem: 1) mais uma prata ou louça que cruza; 2) mais uma papelada lá em cima; 3) o aparador quebrado. Só depois, +1 prova.
- **Acima de 85%:** sai primeiro uma mancha por onda, depois um resto. As 2 provas de fogo da cozinha **não saem** (são a garantia do cruzamento).
- O M está a 1 ponto do teto da faixa no papel: é o primeiro candidato a perder uma mancha.

### O que o robô precisa saber fazer antes de o greybox ser mostrado
1. **Porta de onda:** ligação com `requer`, como o atalho do selo da Torre. Durante o aviso ele anda até a porta.
2. **Duas escadas para o mesmo andar:** `andares` e `ligacoes` já existem; ele escolhe a mais curta.
3. **Três ralos com filtro:** escolhe o aberto mais perto; não tenta queimar no fogão.
4. **Carregar na ida e na volta:** ao cruzar a porta salão–cozinha, leva o que vai para o outro lado.
5. **Destravar:** conserta o aparador antes de guardar a prata.

### Testes nomeados

| Teste | O que prova | Mudança |
|---|---|---|
| `mansao_cruzamento` | ≥ 15% das provas do P e do M resolvidas com ralo ou fogo de outra ala (log do robô); cota de 25% no gerador | 1 |
| `mansao_porta_sem_interacao` | a porta de onda não tem verbo; não existe `cordao` | 2 |
| `mansao_contagem` | 12 / 17 / 17 (± 1) em 12 sementes × 3 acontecimentos | 3 |
| `mansao_teto_folga` | jogador-modelo a 80% do robô abre < 50% das ondas pelo teto; teto ≥ 1,3× o robô | 3 |
| `mansao_faltam_na_ala` | o número ao lado do pedido e a plaquinha batem com as provas abertas | 3 |
| `mansao_onda_fechavel` | 3 × P/M/G × 12 sementes: 0 provas sem ralo, fogo ou móvel em ala aberta até a onda dela | 4 |
| `mansao_artefato_segundo0` | artefato e carroça alcançáveis no segundo 0, nos 3 tamanhos, nos 3 acontecimentos | 4 |
| `mansao_escadas10` | as duas escadas, 10 subidas e descidas cada, sem travar; inclinação medida ≤ 37° | 5 |
| `mansao_sem_degrau_de_pulo` | nenhuma peça de 0,36–0,54 m a menos de 1 m de bancada, mesa ou balaustrada; o jogador não sobe em nenhuma das três | 5 |
| `mansao_porta_de_correr` | jogador e objeto no trilho na hora de abrir: ninguém é empurrado; o objeto vai com "puf" | 5 |
| `mansao_marcos` | captura da porta de cada ala: o ralo a ≤ 20° do centro, iluminado | 6 |
| `mansao_chegada_sem_provas` | 0 provas no pátio em 36 gerações | 7 |
| `mansao_g_centro_por_ultimo` | no G, a onda 1 não tem prova de fogo nem prata; a porta da frente, a do salão e a da galeria abrem juntas na onda 2 | 7 |
| `mansao_onda_fecha`, `mansao_onda_teto` | o gatilho por progresso e o teto; o progresso fica | — |
| `mansao_lareira_filtra`, `mansao_pia_filtra`, `mansao_boca_filtra`, `mansao_fogao_fechado` | o que não é resto volta em ≤ 2 s; o artefato quebra; o fogão não aceita nada | — |
| `mansao_fogo_viagem` | os 3 trajetos da §8, medidos | — |
| `mansao_destrava` | guardar a prata antes do conserto mostra o aviso; depois aceita; nunca 2 destravamentos | — |
| `mansao_escondidos` | os 2 são alcançáveis e não contam como prova | — |
| Tabela do robô | 3 acontecimentos × P/M/G, 2 rodadas, 0 erros, 70–85% | 3 |

Evidência em `evidencias/greybox/`, tabela em `niveis/mansao.md`. Sem a tabela, o nível não passa do greybox e o QA marca `BLOCKED`.

---

## 13. Escopo (ponto 6)

Estimativa da crítica com o corte: **~4,5 dias de programador e ~3 de arte.** O r2 fica dentro disso porque também tirou o hall.

| Frente | Dias | O que entra |
|---|---|---|
| Programador | ~4,5 | planta de 3 alas e 2 andares, 3 ralos e filtros (1,0); portas de onda, aviso, teto, número na tela (0,75); gerador por onda, invariante, cota de cruzamento, classes de guardar (1,0); robô: porta, 2 escadas, ida e volta carregado (0,5); rodadas do robô até os 9 casos na faixa (1,0); testes e casos de borda (0,25) |
| Arte | ~3 | 4 superfícies do kit; ~16 peças novas da Forge; 3 do Meshy (lustre primeiro, como peça de prova); ~12 retexturas; 2 PNG de mundo; luz de 3 alas |
| Portões do dono | 2 | greybox (P e M) e arte |

- **Calendário:** cabe até 14/12 se o greybox do P e do M começar até ~04/12, em paralelo com a arte do Porto. O G não tem peça nova: sai no mesmo greybox.
- **Ordem de corte, se apertar:** 1) abajur e retrato como consertos vivos; 2) os 2 escondidos; 3) o lustre vira peça fixa; 4) a linha trocada da cena final.
- **Nunca cortar:** aviso e teto; os filtros; a lareira como único fogo; a escada de serviço; a invariante; a tabela do robô.

---

## 14. Riscos

| # | Risco | O que pode dar errado | Saída |
|---|---|---|---|
| 1 | **Vai e volta chato** | a porta salão–cozinha vira corredor de formiga | o Balde junta restos; toda travessia pode ir e voltar carregada; telemetria: travessias de mãos vazias (> 50% = o cruzamento não se lê) |
| 2 | **"Por que não queima no fogão?"** | o jogador tenta o fogão e se irrita | chapa fechada e panelas em cima, à vista; aviso na 1ª tentativa; o brilho da lareira aparece pela porta, a 1,5 m do começo da cozinha |
| 3 | **O P continua parecendo a Forja** | a lareira engole resto e fogo, como a fornalha | é de propósito (o que o jogador já sabe), mas quem julga é o dono, jogando. Se parecer, a lareira passa a só queimar e os restos do salão vão para a pia |
| 4 | **Regra 4 curta no P** | 2 verbos fortes, não 4 | declarado. O robô e o dono dizem se o P entrega "uma casa só"; a camada 1 da §12 sobe o cruzamento |
| 5 | **Duas escadas com custo parecido** | 0,9 a 1,8 s de diferença por viagem; uma vira enfeite | no G a de serviço é a única na onda 1 (diferença total). No M, telemetria: uma escada com > 90% do uso |
| 6 | **G do tamanho do M** | mesma área, mesma contagem: o G parece o M ao contrário | a entrada, a ordem e a falta de fogo mudam 4 verbos. Se o dono achar pouco, o pátio com provas volta depois da jam |
| 7 | **Onda 1 do G sem fogo** | o acontecimento com muito fogo (dragão) concentra tudo nos 80 s finais | o robô mede o dragão G primeiro; a fração `queimar` do G já é 0,50 |
| 8 | **Verde contra verde** | gosma verde-limão no lambri: 58° de matiz, ΔL* ~38 | medir com a luz do jogo, nos 2 estados do lustre; se falhar, gosma de parede só sobre madeira |
| 9 | **Mansão × Porto na miniatura** | ~42° de matiz, no limite da I10 | valor escuro (L* ~18) e ouro; não há água grande na Mansão |
| 10 | **Ângulos no limite** | 19,3° e 19,7° | folga de 0,2 m nas portas; a captura decide |
| 11 | **Narrativa aberta** | o texto do greybox precisa de segurado e relato | o greybox usa texto provisório com a recomendada (§9); o Change Request anda em paralelo |
| 12 | **Regras fora do GDD** | fogo único, onda, invariante, filtros | Change Request ao GDD antes do greybox (regra 11 do laboratório) |
| 13 | **Custo no Web** | pé-direito de 5,5 m e a galeria aberta para o salão | luz de ala fechada desligada; medir draw calls e ms do G no build Web antes da arte final |

---

## 15. Decisões tomadas sem o dono

### Seguras (seguem a crítica, decisões antigas dele, ou só mudam número de partida)

| # | Decisão | Base |
|---|---|---|
| S1 | O cordão sai; a onda abre por progresso ou pelo teto | crítica, mudança 2 |
| S2 | Contagem de partida 12 / 17 / 17, em fração; o robô ajusta | crítica, mudança 3; D042 ("Aliviar o G") |
| S3 | Teto ≥ 1,3× o robô; "faltam N" na tela | crítica, mudança 3 |
| S4 | Invariante do gerador; um artefato por contrato; a etiqueta é um nó | crítica, mudança 4 |
| S5 | Um acontecimento por contrato | D008, D055 |
| S6 | A Mansão não depende do ataque Armação | crítica dos ataques |
| S7 | Sem fogo no andar de cima | crítica: "segura"; é a viagem da Torre |
| S8 | Portas de correr; lustre que não desce; nada que sirva de degrau | crítica, mudança 5 |
| S9 | O monta-pratos sobe da ponta da pia ao escritório | crítica, mudança 6 (corrige a função) |
| S10 | Saem bomba, corrimão, objetos trocados, lanterna, Meshy de prioridade 2 | crítica, corte recomendado |
| S11 | Copinho: no máximo 1 por contrato | crítica §6; `narrativa-r3.md` ("de vez em quando") |
| S12 | Porta reservada para a fase secreta, sem construir | D064 |

### Ele precisa ver

| # | Decisão | Por que é dele | Alternativa |
|---|---|---|---|
| V1 | **O P já abre salão e cozinha juntos** | muda o `ROTEIRO.md` aprovado (D033: "P salão, M + cozinha") | P só com o salão |
| V2 | **O lado de fora é só a chegada, sem provas e sem jardim** | muda o roteiro ("+ jardim") e esbarra na D032 (o G tem uma sala ao ar livre) | o pátio com provas volta depois da jam |
| V3 | **O hall saiu:** a escadaria fica dentro do salão e o escritório em cima da cozinha | é planta nova, que a crítica não pediu assim; resolve a régua e a função de uma vez | manter o hall e alongá-lo |
| V4 | **A lareira é o único fogo; o fogão não queima** | é a base do cruzamento e pode irritar ("por que não no fogão?") | fogão que queima, e o cruzamento só pelo guardar |
| V5 | **A torção do G: o baile no salão, entrada pelos fundos, fogo por último** | é gosto e é a cara do contrato final | o G igual ao M, com mais carga em camada |
| V6 | **O Baile dos Acionistas, o estatuto, a Rosana assinando por procuração, o arco em 5 capítulos com a prisão no 4** | é narrativa aprovada por ele (D030) sendo esticada | §9, coluna "Alternativa" |
| V7 | **O crachá fica na cena de pausa passada na mansão,** não como objeto da fase | mantém a batida da D030, mas escolhe onde ela acontece | crachá dentro da fase |
| V8 | **Os dois escondidos e onde ficam** (placa embaçada no salão; meia no lampião do pátio) | D052 pede "bem escondidas": o grau é dele | a lista de `escritorio-ecossistema.md`, com outro verbo |
| V9 | **O Gato como figura parada dentro da fase** | personagem da narrativa em cena | Gato só nas pausas |
| V10 | **Nasce no pátio, vendo a fachada** | a crítica pediu para mostrar no greybox | nascer dentro da casa |

---

## 16. Conferência contra as 14 regras, com número

| # | Regra | Estado | Número ou evidência |
|---|---|---|---|
| 1 | Uma ideia de espaço, numa frase | **passa** | §1. A frase agora descreve o que acontece no P: 2 alas abertas no segundo 0 e ≥ 17% das provas indo de uma para a outra |
| 2 | Tabela contra os anteriores, ≥ 3 de 4 | **passa; por ala, com ressalva** | 5 linhas diferem dos 4. Por ala: o salão ainda usa "resto e fogo no mesmo ponto" (risco 3); a cozinha perdeu 2 das 4 marcas do Moinho (fogo no fundo e porta de lado) |
| 3 | Uma regra nova por tamanho; a torção do G anterior não volta | **passa** | P: a casa é uma só (1). M: a onda (1). G: o centro por último (1). Saíram cordão, bomba, objetos trocados, repuxo. O quadro de campainhas e o teto fazem parte da onda |
| 4 | A regra do lugar muda ≥ 4 de 6 verbos | **G passa (4 fortes); M passa com médios (3 + 2); P fica curto (2 fortes + 3 médios)** | §6. Não corrigi inflando: o P é o risco 4, medido por `mansao_cruzamento` |
| 5 | Tempo fixo; menos provas; robô em 70–85% | **passa no papel, não medido** | 12 / 17 / 17; 0,13 / 0,15 / 0,15 prova por m²; 78% / 84% / 77% com os segundos por prova **medidos na Torre**, não os do r1 |
| 6 | Duas rotas com custos diferentes | **passa em 2 pares, com número; o salão não tem** | Escadas: 0,9 a 1,8 s por viagem conforme a origem, em 4 a 6 viagens (5–10 s por contrato); no G onda 1, só uma existe. Carroça: da cozinha, 7 m pela porta de serviço contra ~20 m pela frente (**4,8 s** com o artefato). A volta da mesa de banquete dá 0,65 s: **não conta** |
| 7 | Toda sala do M e do G com 2 saídas ou atalho que abre | **passa** | Salão: frente, cozinha, escadaria. Cozinha: salão, serviço (pátio), escada de serviço. Galeria: escadaria, escritório. Escritório: escada de serviço, galeria (no G, a galeria é o atalho que abre na onda 2) |
| 8 | Marco visível ou a 1 curva | **passa no papel** | 6 ângulos de 0° a 19,7° (§5). Da galeria vê-se o salão e a lareira. `mansao_marcos` confere |
| 9 | Aviso com imagem e som, ≥ 2 s, mesma ordem | **passa** | 3 s; som sem posição + sineta 3D na porta + linha na tela, que não depende de para onde se olha; 3 portas no G tocam em fila, a 0,5 s |
| 10 | Nada que se move recebe objeto | **passa** | portas de correr (sem varredura); o lustre não desce; a cabine do monta-pratos não existe como peça móvel |
| 11 | O erro custa tempo ou valor; nada desfaz | **passa** | onda nova é ala nova; o teto não tira nada; filtro devolve em ≤ 2 s |
| 12 | Fogo e ralo têm razão de estar ali | **passa** | lareira no salão; pia na cozinha; monta-pratos da cozinha ao escritório, com a boca de baixo **na cozinha**; fogão existe e está ocupado; sem tanque |
| 13 | Andar novo com razão e descida rápida | **passa** | razão: arquivo, papelada, escrivaninha, boca de cima. Descidas: 2 escadas de 1,2 s; a escadaria cabe (4,4 m de 8,0 m) e chega a 0,9 m da lareira |
| 14 | O robô prova o nível | **não cumprida ainda (condição)** | 5 capacidades, 22 testes e a tabela 3 × 3 antes de o greybox ser mostrado |

**Resultado honesto:** 10 passam no papel; a 2 e a 6 passam com ressalva escrita; a 4 fica curta no P; a 14 é condição. O r1 dizia "14 de 14" e a crítica contou 8.

---

## Perguntas ao dono (a recomendada primeiro)
1. **A Mansão pode abrir salão e cozinha juntos desde o P?** Recomendado: sim.
2. **O lado de fora pode ser só a chegada, sem provas, nesta entrega?** Recomendado: sim.
3. **Com o Barão preso, quem dá o baile e quem abre o sinistro?** Recomendado: o estatuto obriga o baile; a Rosana assina por procuração.
4. **A prisão do Barão pode ir para o capítulo 4 (Porto), para o arco cobrir os 5 cenários?** Recomendado: sim.
5. **O crachá aparece na cena de pausa na mansão, e não como objeto da fase?** Recomendado: sim (mantém a D030 e a D026).
6. **No contrato final, entra-se pelos fundos, com o baile no salão?** Recomendado: sim; julgue jogando.

Para ele julgar jogando, não no papel: se o salão parece "a Forja de novo"; se atravessar a porta carregado é gostoso ou é formiga; se o fogão fechado irrita; se entrar pelos fundos tem graça.

## Plano de validação (depois de jogar, sem induzir)
- Perguntas: "Você usou alguma coisa de uma sala para resolver outra?" · "Onde dava para queimar?" · "O que fez a porta abrir?" · "Teve hora em que você não sabia o que faltava?" · "Por onde você subiu? Tanto fazia?" · "O que foi diferente na sexta?"
- Telemetria: provas resolvidas com ralo ou fogo de outra ala (≥ 15%); ondas abertas pelo teto (< 50%); segundos entre a penúltima e a última prova de uma onda (> 8 s = caça à última); travessias de mãos vazias (> 50% = o cruzamento não se lê); escada usada no M (> 90% numa só = a outra é enfeite); tentativas de queimar no fogão depois da 1ª (> 2 por contrato = não se lê).

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-25 | r1 | D063 |
| 2026-11-25 | **r2.** Salão e cozinha abrem juntos; um fogo só; louça e prata cruzam; invariante e cota do gerador. Cordão fora. 12 / 17 / 17 em fração; teto ≥ 1,3×; "faltam N". Planta nova (sem hall; escadaria no salão; escritório sobre a cozinha; monta-pratos na ponta da pia), com somas e ângulos. Pátio vira chegada; torção do G = o centro por último. Escopo cortado (3 Meshy). Escondidos sem lanterna e fora de conserto obrigatório. Proposta de narrativa | `critica-mansao-r1.md`, 8 mudanças obrigatórias |
