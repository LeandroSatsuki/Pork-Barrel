# Frame & Deny — conceito r2 (com as respostas do dono de 22/11)

O dono responde no chat; o agente grava na Mesa com as palavras dele. Este arquivo é a leitura corrida do conceito, para o dono ler de uma vez.

## 1. Pitch (rascunho do agente sobre o que o dono disse)
> Você é o corretor de seguros mais cara de pau do reino. Um slime fez a festa na forja, um gigante tropeçou no telhado, um dragão espirrou porque estava resfriado. O segurado quer o dinheiro. Você tem 3 minutos para sumir com as provas: esfregar, esconder, consertar, jogar no fogo. O que não for pago vai para o seu bolso. E se sobrar alguma prova, sempre dá para dizer que "foi o gato".

**Tom:** absurdo e bobo, de cara. O jogador tem que pensar "nossa, que absurdo" já no primeiro contrato. Nada de burocracia séria: o contrato é só o pretexto, e a graça está nos motivos e nas desculpas bobas.

## 2. Roguelite e a pessoa que atrapalha (resposta à pergunta do dono)
O dono pensa assim: **"roguelite são regras bem definidas, o que acontece e o que não acontece, para o jogador prever o que tem que priorizar"**. Está certo, e é o que os bons roguelites fazem:
- **O sorteio fica na montagem, e as regras são fixas.** Em Slay the Spire, o inimigo mostra o próximo golpe antes. Em Hades, todo ataque tem aviso. Em Lethal Company, cada monstro segue uma regra que se aprende. O aleatório decide *o que* aparece; *como* cada coisa se comporta nunca muda.
- **Uma pessoa surgindo de surpresa para atrapalhar** quebra isso. O jogador perde sem ter como prever, e isso parece injusto, não desafio.
- **Uma pessoa anunciada e com regra visível** é outra coisa. Exemplo: o contrato avisa "o segurado está em casa", ele anda numa rota fixa e tem um cone de visão desenhado no chão. Aí ela vira **prioridade**: limpo primeiro o que ele vai ver? Isso soma ao jogo.

**Recomendação:** no protótipo, ninguém no local, só o relógio. Depois do portão do greybox, a testemunha entra como **condição escrita no contrato**, com regra fixa e visível. O jogador sempre sabe antes de aceitar. Vale o mesmo para todo sorteio: **tudo o que muda a partida aparece no contrato antes de assinar.**

## 3. Cenários: 3 lugares, escala crescente, nada preso ao sinistro
- O **cenário** é temático, e o **sinistro** é sorteado à parte. Qualquer sinistro pode cair em qualquer cenário: slime na forja, slime no moinho, gigante na forja.
- **Escala dentro do cenário:** cada lugar tem 3 tamanhos, e o tamanho cresce com a semana:
  - Forja: **P** a bancada da bigorna (1 sala); **M** a forja e o depósito; **G** oficina, depósito e quintal.
- **Os 3 cenários** (o dono escolhe 2 e 3 depois do protótipo):
  1. **Forja do ferreiro** (protótipo).
  2. Moinho.
  3. Torre do mago (opções).
- **O cenário fornece as superfícies, e o sinistro fornece as provas.** O gerador pinta as provas do sinistro *sobre* as superfícies do cenário, sempre com coerência: slime deixa gosma **verde** na parede e na bigorna, e não fuligem.

### Kits de prova por sinistro (o que é coerente)
| Sinistro (motivo bobo) | Manchas | Restos | Danos | Prova que cresce (regra fixa) |
|---|---|---|---|---|
| **Slime** "veio só tomar água" | gosma verde em parede, chão e teto | bolhas, objetos meio dissolvidos | prateleira derretida | **gota do teto**: a cada 20 s pinga e cria uma poça nova embaixo |
| **Gigante** "tropeçou no telhado" | pegadas enormes de lama | telhas, tábuas, **uma meia gigante** | viga torta, mesa achatada | nenhuma; as provas são grandes e pesadas |
| **Dragão** "espirrou, estava resfriado" | fuligem nas paredes | escamas, ouro derretido | porta chamuscada | **brasa**: se não for abafada em 30 s, espalha fuligem em volta |

A prova que cresce dá **prioridade previsível**: o jogador aprende a regra uma vez e decide a ordem.

## 4. Verbos: acabar com as provas de vários jeitos
O núcleo, nas palavras do dono: **"acabar com as provas, seja limpando, seja escondendo, seja consertando"**. Para não parar no mesmo núcleo, os verbos vão chegando pela árvore:

| Verbo | Como se faz | Quando entra |
|---|---|---|
| **Esfregar** | Clicar na mancha (vira esfregão sozinho) e **esfregar mexendo o mouse**. A mancha some sob o cursor no mesmo quadro | 1ª partida |
| **Jogar fora** | Pegar com física e arremessar no **ralo** do cenário. Na forja, a fornalha arrota e cospe moedas | 1ª partida |
| **Consertar** | Segurar no dano e martelar; 3 marteladas no ritmo dão o conserto perfeito | 1ª partida |
| **Esconder** | Cobrir com tapete, empurrar móvel por cima, enfiar no barril. Vale menos que limpar, mas é muito mais rápido | árvore |
| **Abafar** | Tampar a brasa (dragão) antes que espalhe | árvore / sinistro |
| **Raspar** | Gosma seca exige raspar com espátula (arrastar em linha) | árvore |
| **Endireitar** | Girar com o mouse a viga ou o quadro torto até "encaixar" | árvore |
| **Desculpa boba** | No laudo, tirar uma prova que sobrou com uma desculpa absurda ("a gosma verde? sopa de ervilha") | árvore (Lábia) |

O antigo "reenquadrar" se **funde** em *Esconder* e *Desculpa boba*: deixa de ser um puzzle à parte e vira o jeito engraçado de acabar com a prova. Recomendo assim.

## 5. Tempo na tela
O dono disse: **"o tempo tem que ser bem claro na tela... ampulheta não deixa claro"**. Então o relógio é **numérico e grande** (`2:47`), no topo da tela:
- nos últimos 30 s fica vermelho, pulsa e tica;
- segundos ganhos aparecem como `+10s` voando até ele.

A ampulheta sai.

## 6. Artefatos com o nosso toque
Ficam como ganância em coroas, com teto de ~25% do contrato. O toque nosso é que **o artefato é a coisa mais boba do lugar, e o segurado sente falta dela**. A meia do gigante, a dentadura de ouro do ferreiro, o ovo que a galinha botou no susto. Se o jogador leva, o laudo mostra o segurado reclamando: "e cadê a minha dentadura?!". Isso fica **na comédia, e não na mecânica** de outro jogo.

## 7. A árvore do escritório (3 ramos, r1 para o dono ler)
Não é guilda: é **o seu escritório**. A árvore é um quadro de cortiça na parede, com barbante entre os papéis. Regra: **todo nó muda um verbo, uma regra, um visual ou traz alguém**. Os de "+%" só aparecem como degrau entre dois nós de verdade, marcados com ·.

### Ramo A: Maleta (ferramentas e verbos)
1. **Tapete Enrolável:** libera *Esconder*. Mancha de chão some sob o tapete; tapete torto conta meia prova.
2. **Esfregão de Três Cabeças:** o esfregão vira três na tela e limpa uma faixa larga.
3. **Espuma Teimosa:** onde você esfregou, a espuma continua limpando sozinha por 3 s. Dá para esfregar e já correr.
4. **Martelo de Arremesso:** jogue o martelo num dano longe; ele conserta e volta (com risco de quebrar outra coisa).
5. · Bolsos fundos: carrega 2 objetos de uma vez.
6. **Vassoura-Ventania:** um arremesso puxa os restos perto junto, numa bola de lixo.

### Ramo B: Lábia (desculpas bobas e laudo)
1. **Culpar o Gato:** no laudo, 1 prova que sobrou vira "foi o gato". Um gato aparece no retrato do laudo, lambendo a pata.
2. **Letra Miúda:** o contrato passa a mostrar 1 prova-alvo dourada que vale o triplo.
3. **Carimbo Pesado:** o carimbo final vira um tempo de clique. Carimbo perfeito = laudo em dobro, com tela tremendo.
4. **Hora do Chá:** uma vez por contrato, toque o sino: o relógio para por 10 s e o Fiscal toma chá.
5. · Comissão gorda: +10% do não pago.
6. **Dois Contratos na Mesa:** passam a chegar 2 contratos por dia e você escolhe. É escolha de rota, roguelite puro.

### Ramo C: Contatos (gente duvidosa que ajuda)
1. **Estagiário Goblin:** o que você larga perto da porta ele leva até o ralo, desastrado e cantando.
2. **Rato Faxineiro:** come sozinho as migalhas pequenas que estão perto dele. Dá para ver a barriga crescer.
3. **Corvo Fofoqueiro:** nos últimos 30 s, pousa em cima das 3 últimas provas. Acaba com a caça ao último 1%, como no vídeo do Magma.
4. **Primo Marceneiro:** em todo contrato já chega com um dano consertado (e cobra uma coroa).
5. · Rede de contatos: o goblin anda mais rápido.
6. **Bode Comilão:** um ralo que te segue pelo local, para não perder viagem.

**Sinergias que surgem sozinhas:**
- Tapete + Culpar o Gato + Hora do Chá: o build "não limpo nada, só disfarço".
- Três Cabeças + Espuma + Rato: o build "faxina relâmpago".
- Martelo de Arremesso + Primo + Corvo: o build "conserto à distância".

## 8. Som (ElevenLabs sem soar artificial)
- Voz só onde é piada curta: o grito do segurado no contrato e a frase do Fiscal no laudo. Sempre **escolhida entre vários takes**, nunca o primeiro.
- Todo áudio passa no `tools/audio-check` antes de o dono ouvir: loudness por categoria, pico máximo de −1 dBTP e silêncio aparado. Mixagem por canais (voz, efeitos, música, ambiente), com a ação do jogador na frente. Segue a skill `opengame-audio`.
- Se faltar crédito na ElevenLabs, avisar o dono.

## 9. Decisões de 22/11 (registradas em `DECISOES-DO-DONO.md`)
- Idioma: inglês primeiro, depois português.
- Trilha: Simulation & management.
- Primeiro cenário: forja do ferreiro.
- Ferramenta: clicou na mancha, vira esfregão; esfrega mexendo o mouse.
- Núcleo: acabar com as provas (limpar, esconder, consertar).
- Tempo: numérico e claro, sem ampulheta.
- Artefatos: ganância em coroas, com toque próprio.
- Árvore: do escritório, 3 ramos agora e maior depois, com nós criativos.
