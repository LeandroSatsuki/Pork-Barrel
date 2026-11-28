# Brief: Frame & Deny

Escreva uma vez, com calma, antes de chamar o laboratório. O orquestrador lê este arquivo na fase 0 e só pergunta o que ficar faltando. Anexe as imagens de referência em `referencias/` (moodboard, jogos parecidos, clima).

**Legenda:**
- **[REQUISITO]** é obrigatório: o agente não pode mudar sem perguntar.
- **[EXEMPLO]** ilustra a ideia; não precisa ser seguido ao pé da letra.
- **[VOCÊ DECIDE]** fica a critério do agente, que registra a decisão no `PROJETO.md`.

Gênero: <um ou dois de `knowledge/generos/ccgs/chipsets.yaml`> · Tuning: <caminho do arquivo único de tuning, ex.: `game/scripts/tuning.gd`>

---

## 1. A ideia central (a fantasia que sustenta o jogo inteiro)
**[REQUISITO]** Em 2–4 frases: quem o jogador é, o que ele faz e por que isso é divertido ou engraçado.
> **[EXEMPLO]** "Monstros capitalistas administram masmorras como negócio. Aventureiros saqueiam tudo e deixam o lugar destruído. O jogador trabalha no serviço de limpeza contratado depois."

## 2. Estrutura de uma partida / run
**[REQUISITO]** Começo, pressão (tempo? inimigos? recurso?), fim de uma run e o que o jogador leva para a próxima.
**[VOCÊ DECIDE]** Duração exata da run, número de fases por run.

## 3. Progressão e economia
**[REQUISITO]** O que o jogador compra ou desbloqueia, e o que abre conteúdo novo (áreas, biomas, ferramentas).
**[REQUISITO]** Metas de ritmo: em quantas runs um jogador mediano termina? Todas as áreas precisam ser usadas? (Isso vira o `economia.json`, ver `game-economy-sim`.)

## 4. Mecânicas de interação e equipamentos
**[REQUISITO]** As ações principais, ligadas à fantasia. Diga quando usar segurar, clicar, arrastar ou nenhum.
**[REQUISITO]** Restrições (ex.: "sem inventário direto", "não é roguelike de combate; é roguelike só na geração procedural").
**[EXEMPLO]** Ferramentas que aceleram, automatizam ou melhoram o trabalho.

## 5. Mundo, áreas e conteúdo
**[REQUISITO]** Quantos ambientes ou biomas, e o que muda entre eles.
**[VOCÊ DECIDE]** Lista de props, inimigos e eventos de cada área (o agente gera o `manifest.json`).

## 6. Direção de arte e som
**[REQUISITO]** Estilo (ex.: low-poly com textura pixelada, voxel, cartoon), paleta ou clima, e as imagens de referência anexadas.
**[REQUISITO]** Fontes: importadas (Google Fonts / OFL), **nunca geradas**.
**[VOCÊ DECIDE]** Música e efeitos dentro do clima pedido.

## 7. Stack e entrega
**[REQUISITO]** Engine e versão, plataforma, prazo, escopo (`prototype` | `vertical_slice` | `small_complete`), orçamento de geração paga e o que pode ser feito por IA.

## 8. O que NÃO pode acontecer
**[REQUISITO]** Erros que você já viu e não quer repetir (ex.: "não crie fontes", "não use clipes humanos em criaturas", "nada de tutorial em pop-up").

## 9. Referências e precedentes
**[EXEMPLO]** Jogos parecidos que você conhece. O agente pesquisa outros antes do GDD e diz o que vamos fazer **diferente** de cada um (teste do reskin).

---

*As seções abaixo crescem depois que você joga (`processes/rodada-com-o-dono.md`). O agente escreve com as suas palavras e nunca reescreve o que já está aqui.*

## Keep
- a composição e o estilo de arte do cenário da forja *(você disse: "questão de composição no cenário está muito bacana")*
- barril e bigorna são referências aprovadas *(você disse)* · pins: estilo A3, `scripts/estilo_fd.py` da Forge, 64 px/m
- a parede, a janela e o caibro do teto *(você disse: "são referências")* · pins: kit r04b, 32 px/m

- os controles responsivos e a interação ao chegar perto do objeto *(você disse: "Os controles estão muito responsivos, então tá bem intuitivo... já sei o que eu preciso fazer")* · pins: `feel.gd` de 22/11 (andar 4,5, correr 6,5, alcance 2,2 m)

- o puzzle de consertar (anel nos pregos) *(você disse: "amei o puzzle de consertar as coisas, tá muito legal... foi bem aprovado")* · pins: `feel.gd` bloco r3: anel 0,8 s, perfeito ±0,06, bom ±0,15, pregos_P 4
- limpar é legal e as manchas estão bacanas *(você disse: "Limpar tá sendo muito legal"; "achei as manchas bacanas")*
- o tempo do contrato *(você disse: "achei o tempo tá razoável")* · pins: P 100 s, M 140 s, G 180 s
- o carimbo do laudo *(você disse: "Gostei muito do carimbo")*
- a semana com cota e os dias *(você disse: "isso aqui é genial, parabéns")* · pins: cota_frac 0,65, cota_sobe 0,15
- o estilo do quadro do escritório, ligando os pontos como numa investigação *(você disse: "amei do estilo... ligar os pontinhos como se fosse uma investigação")*
- quebrar o selo do contrato *(você disse)*
- os nomes no estilo da nossa história *(você disse: "Tô gostando muito da associação... trocando nomes com o estilo da nossa história")*

- tudo ligado à empresa: a árvore do escritório, as palavras e a narrativa *(você disse: "vincular tudo à empresa... está tornando bem autoral")*

## Avoid
- gosma 3D com volume *(você disse: "ficaram muito artificiais... antinatural, anticlimático com o projeto")*
- jogo fácil demais, só limpar e correr do tempo *(você disse: "o ponto mais fraco foi a facilidade... sinto falta de uma mecânica que me dê uma tensão")*; a resposta não é mais tempo nem só números
- os pilares de canto em xadrez *(você disse: "não combinou com o cenário, com essas paredes")*

- menu inicial de cor sólida, sem tema *(você disse: "não quero um sólido assim... algo mais temático, que é o contrato")*
- linhas retas no quadro da árvore *(você disse: "não faria linhas retas... eu gosto muito de trabalhar com teias")*
- o "quadrado" que se forma no fim da mancha ao limpar *(você disse: "eles formam um quadro no finalzinho e tá bem ruim")*

- misturar a história com a mecânica dentro da fase (pistas secretas, charadas) *(você disse: "Misturar mecânica com a história, eu acho que vai tirar a magia do roguelite")*
- relato do segurado que contradiz o que o jogador vê *(você disse: "O bandido arrumou tudo... entrei, tava tudo bagunçado... tem coisas que não fazem sentido")*
- história que começa já explicando a situação *(você disse: "não chegar já falando da situação")*

- soltar o cursor do mouse para esfregar *(você disse: "quando eu solto o mouse, eu tô como eu estivesse controlando alguma outra coisa")*
- travadinha no fim da limpeza *(você disse: "continua bugado ali o game feel da limpeza... uma travadinha no final")*

## Depois de jogar
<!-- Depois de jogar (AAAA-MM-DD): "<suas palavras, sem edição>" -->
- Depois de olhar (2026-11-22, sem conseguir jogar por causa da pausa em laço): "questão do ambiente está muito, eu gostei... as gosmas eu não gostei muito, porque elas ficaram muito artificiais, principalmente as 3D... aqueles pilares do fundo... não combinou... tente colocar alguma coisa, algum rodapé, nas paredes para que essa ligação entre o chão e a parede seja mais natural."
- Depois de jogar (2026-11-22): "Os controles estão muito responsivos, então tá bem intuitivo... a Gosma, quando estou limpando no finalzinho dela, ela dá uma leve travadinha... algumas manchas, elas estão destoando no cenário... precisam ser mais despojadas... A UI do jogo, a UI do menu, a árvore incremental não existe... a ideia é que seja uma árvore incremental mesmo, com artes... a gente precisa criar algumas mecânicas ligadas ao tipo de acontecimento... roubo, furto, assassinato... se eu achar a faca do assassinato... destruo ela... se eu achar um livro fora do lugar... guardar ele na estante... nos primeiros níveis... não estou gastando nem na metade do tempo... consertar deveria ter uma mecânica e ter mecanicamente guardar, organizar o local... umas 2 mecânicas a mais que sejam ações diferentes... limpar é esfregar. Consertar, tem que fazer outra mecânica. Guardar, outra mecânica. Levar o carro, então, tem que segurar. Desfazer prova, queimar... o ponto mais forte foi o entendimento do que eu tenho que fazer, e o ponto mais fraco foi a facilidade... a gente está indo para um caminho muito bom."
- Depois de jogar (2026-11-23), resumo fiel (texto inteiro no chat de 23/11): menu inicial com textura pixel e como um contrato que fecha e reabre a cada opção; apresentação estilo visual novel, com o chefão "porcão" apontando o dedo e o protagonista barrigudo e caricato ("impeça que eles consigam seguro"); retratos com 3 a 4 expressões conforme o valor; o segurado fala rápido no início, com uma dica e palavras-chave para um "puzzle secreto"; "a gente vai ter que contar uma narrativa como pontuação"; uma história boba e engraçada contada pelas missões, com textos de 3 linhas ("quanto mais bizarra a história, a pessoa vai querer ler"), sem precisar mudar a mecânica; o chefão volta quando sobe de nível ou muda de local; capítulos com nomes; capítulo final com desfecho num cenário novo "mais tipo mata-mata"; contrato mais estilizado e textos mais claros; "as pixel art deixou a desejar... depois que a gente finalizar a parte mecânica, a gente volta mudando os pixels"; árvore em teia com post-its rabiscados; som "bem ruim", buscar sons profissionais; botão de "modo ajuda"; "ache o contorno dele" não ficou intuitivo; laudo final "podia ser um contrato surgindo"; "as letras estão bugando" no fim do laudo; escolher entre contratos para assinar; criar o nome da nossa empresa e usar o selo dela muitas vezes.
- Depois de jogar (2026-11-23, r5): "a gente precisa mudar a forma que ela é contada... Vamos deixar a história para as pausas... do porcão... usa técnicas de comunicação, de contagem de história... falta um contexto breve... qual é as regras de uma comunicação de comédia?... como se fosse uma novelinha de TikTok... rápido... mas que tem essas camadas... melhorar os relatos, sem ficar usando charadas... Cada invasão, cada missão tem uma pitada dessa pessoa que invadiu... uma intrigazinha, uma novelinha, a pessoa fica curiosa... registra que a gente vai trabalhar futuramente com estilo pixel art, meio que anime... como se estivesse lendo um mangá... a gente já pode avançar... adicionar mais ambientes ou adicionar quartos a mais... fazer um levantamento... começa já a substituir os placeholder... quando a gente escolhe o contrato da semana, tem que ser um formato de um contrato mesmo, com brasãozinho, com folhinha de contrato... clica em assinar, aí o carimbo aparece e a nossa assinatura... tô gostando muito do resultado."
- Depois de jogar (2026-11-23, r11): "Eu quero limpar com o mouse mesmo, entendeu? Pra dar a impressão que eu tô limpando... E continua bugado ali o game feel da limpeza. Ele tá dando tipo uma travadinha no final."

- Depois de olhar a UI (26/11/2026), **Keep**: “o que eu mais gostei foi a imagem do barão” *(você disse)*. Régua visual: `ui-proto/capas-da-seguradora/arte/barao.webp`.
- **Avoid**: “Não gostei do menu ali em si”; “todo mundo tem o mesmo destaque, entendeu? Todo mundo a mesma emoção.” *(você disse)*. Julgar a página completa com as falas.

- Depois de olhar a interface (26/11/2026), **Keep**: “a única coisa que continua aprovada é o porcão”. **Avoid**: “parece que eu tô jogando um jogo de 1988”. Novo pedido: “vamos focar só na UI do menu”.
- UI07, 27/11. Keep: “gostei da arte do porco”, “Gostei da fonte do título do jogo”. Avoid: “Não gostei dos botões”, “o menu não se integra com o resto do jogo”. Reservar a figura e rever composição, botões e acesso à progressão.
- UI08, 27/11. Keep: “Gostei do uso de cor, me lembra a cor da bandeira dos Estados Unidos” e “Gostei da estética do carimbo”. Avoid: “do nada acaba e fica um azul normal” e “parecendo um jogo criminal”. Próxima conversa parte das referências de organização e roguelite. O carimbo deve imprimir o próprio perfil do porco, com PB.
- UI10, 27/11. Keep da primeira gravura: carimbo levantado e retangular. Nova marca pedida: rosto gordo frontal e iniciais estilizadas, com impressão compatível no papel. O dono pediu menos contraste e hachura a lápis; discutir a capa e Contratos em cima de relatos reais.
- UI11, 27/11. Keep da disposição por setores e da marca do porcão. Avoid de UI10 nas palavras do dono: “só o nome tá pixelado”, “o carimbo tá de cabeça pra baixo” e “você me deu um recibo”. Julgar o contrato lendo o que aconteceu, quem se compromete e o que a assinatura autoriza. Comparar a mesa com as fotografias da fase real.

- UI12, 27/11. Keep da capa de UI11: “o formato do carimbo tá muito bacana, o estilo, a textura que ele é feito tá muito legal”. Avoid dos interiores: “os contratos parecem bilhetes”, “a tela do equipamento de armário parece um jogo de chat”. Pedidos: botões-objeto, marca proporcional nos dois eixos, salas de trabalho ilustradas e retrato de quem atende cada setor.
- UI18, 28/11. **Avoid**: “não gostei dos 0/0”. Keep do indicador: “a porcentagem por si ja é intitiva”. Pedido de nitidez: “dei mais resolução pra ela ta meio embaçado”.
