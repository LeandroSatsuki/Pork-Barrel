# Pork Barrel: log de dev

Feito para mostrar no fim da jam como o jogo foi construído: as ferramentas, as decisões e as decisões que mudaram. A fonte de cada decisão, nas palavras do dono, é `DECISOES-DO-DONO.md` (Dnnn). **Atualize a cada sessão:** acrescente uma entrada datada embaixo e, se entrar uma ferramenta nova, ponha-a na tabela.

## Ferramentas
| Ferramenta | Para quê | Desde |
|---|---|---|
| Godot 4.6.2 (GL Compatibility, export Web single-thread) | o jogo | 22/11 (D002) |
| Claude Code (Opus) no laboratório `E:\Laboratory Game` | orquestra, programa, critica e faz QA, com subagentes isolados | 22/11 |
| Mesa do Conceito (`tools/mesa-do-conceito`) | o dono escreve o pitch, escolhe a arte e assina o portão do conceito | 22/11 (D017) |
| Noct AssetForge 3D | modelos low-poly procedurais, estilo A3 "Pintado Quente" com pixels grandes | 22/11 (D003, D016) |
| Blender (MCP) | ajustes de malha, nós de encaixe e retexturização | 22/11 (D003) |
| Sonda `lab_probe` + robô `lab_rota` (godot-lab) | testa o feel e joga os contratos sozinho para medir o tempo | 22/11 |
| `pacing-sim` | simula a economia da árvore do escritório (preços dos nós) | 23/11 (D036) |
| ElevenLabs | som e vozes | 22/11 (D014) |
| `serve-web` (carimbo do build + servidor sem cache na 8124) | o dono joga sempre o build certo no navegador | 23/11 |
| **Meshy** (créditos da promoção da OpenGame) | modelo base de peças difíceis; a textura é sempre a nossa | 24/11 (D040) |
| Press Start 2P (Google Fonts, SIL OFL 1.1) | fonte de todo o texto do jogo; português sem acentos | 25/11 (D050) |
| fal | ainda sem uso: o Meshy já gera as imagens de referência (Nano Banana Pro). Fica para os retratos e painéis de mangá (D028) e o trailer; o dono já resgatou os créditos | 24/11 |

## Linha do tempo
### 22/11: recomeço
- O protótipo anterior não convenceu. O dono recomeçou do zero, e só o nome foi herdado (D001).
- Stack: Godot Web e teto de R$ 100 (D002). Inglês e português, com o inglês primeiro (D004). Trilha Simulation & management (D005).
- Ideia: um corretor de seguros medieval que apaga as provas de sinistros bobos (D009, D010). O tempo fica claro na tela (D011).
- Cenário 1: a forja do ferreiro (D006). Esfregar é clicar e mexer o mouse (D007).
- Estilo: "Pintado Quente" (D016). O portão do conceito foi assinado (D017).
- Greybox r1 → r3: cada ação ganhou mecânica própria (esfregar, consertar com anel, guardar por contorno, queimar com fole, levar segurando), e os acontecimentos são slime, dragão e roubo (D018, D019).

### 23/11: história, nome e escala
- **Mudança de decisão:** o título passou de "Frame & Deny" para **Pork Barrel**, sem subtítulo (D023, D024). A empresa é a Pork Barrel Assurance (D022).
- **Mudança de decisão:** a história saiu da fase e foi para as pausas do Barão. A pista secreta dentro da fase caiu (D026).
- Mistério: o culpado é o estagiário, nunca o Barão (D029, D030).
- **Mudança de decisão:** a meta foi de 3 cenários (D008) para 4 a 5, cada um com salas que escalam P/M/G (D032, D033): Forja, Moinho, Torre, Porto e Mansão.
- Árvore r2 com 18 nós. Os primeiros nós ficaram mais caros depois do simulador (D034, D036).
- Começou o cenário 2, o Moinho (D037).

### 24/11: cenário não é reskin
- **Mudança de decisão:** o Moinho r17 era a planta da Forja com outra pele e uma fornalha. O dono reprovou: "Por que tem uma fornalha dentro do moinho?" Regra nova: **cada cenário tem uma ideia de espaço que muda a estratégia** (D038). O Moinho virou "a linha d'água": um canal que leva o lixo, um mezanino com tremonha e a queima numa estufa.
- Correção na Forja: um resto sumia com um puf ao ser levado para outra sala do contrato (r18b).
- Estudo de estratégia de cenários (`pesquisa/estrategia-de-cenarios.md`): uma ideia de espaço por capítulo (ponto, linha, coluna, superfície, composição) e 14 regras verificáveis.
- Torre do Mago: conceito r1 → crítica (7 de 14 regras falharam) → **r2**. A Torre é uma coluna com um poço no meio, o atanor lá em cima e um jardim mágico com relógio de flores (D039).
- **Ferramenta nova:** o Meshy, para peças difíceis. O nosso passo é retexturizar com a paleta do jogo (D040). A primeira prova é o telescópio da Torre.
- **Primeira prova do Meshy:** o telescópio do terraço.
  - Imagem de referência no próprio Meshy (Nano Banana Pro, 2 imagens, 18 créditos).
  - Imagem para 3D com Topologia inteligente, 2.000 polígonos e sem textura (25 créditos).
  - Veio uma malha de 1.990 triângulos, sem UV e sem material: forma pronta para receber a nossa pintura A3t.
  - A frente de arte retexturiza a peça e a compara, com luz de noite, ao telescópio feito na Forge.
- Este log de dev começou hoje, a pedido do dono, para a apresentação final.
- **r19:**
  - O robô de teste passou a subir escadas: uma grade por andar, ligada pelas escadas.
  - O Moinho ficou menos denso (14–17 / 17–22 / 25–32 provas).
  - Robô: 0 erros, mas o G ainda estoura o relógio.
- **r20, a Torre jogável em greybox:**
  - poço, galeria, laboratório com o atanor, terraço com o Relógio de Flores e a calha;
  - a quebra do artefato agora usa a componente normal do impacto, no jogo todo.
  - Ficaram dois problemas:
    - o atalho do selo economiza só 0,63 s por subida, porque a planta põe a galeria no caminho da espiral;
    - o robô se prende entre as sebes do jardim.
- **Mudança de decisão (D041):** a espiral da Torre muda de traçado. Entre a galeria e o laboratório ela dá a volta pelo outro lado, para o atalho do selo valer a pena.
- **Arte da Torre pronta:** 50 modelos da Forge no estilo A3t (biblioteca, laboratório, espiral, calha e jardim mágico), com 2 voltas de crítica.
  - O telescópio do Meshy, retexturizado, ficou no mesmo traço das peças da Forge: **a rota D040 está provada**.
  - As peças orgânicas (plantas mágicas, alambique, caldeirão, erva daninha, muda, folhas do canteiro) vão para o lote Meshy, com teto de 400 créditos.
- **Lote Meshy da Torre:** 10 peças orgânicas (5 plantas mágicas, alambique, caldeirão, erva daninha, muda, folha do canteiro). Custou 190 créditos (1.341 → 1.151).
  - **Lição de ferramenta:** no Meshy pela web, a configuração "Topologia inteligente" volta ao padrão quando a página recarrega. 5 peças saíram em Alto Detalhe (100–300 mil faces, 25 créditos em vez de 5) e precisam de redução. Ajuste a configuração em cada geração.
  - A folha saiu como um arco vazio: forma plana e fina não funciona bem em imagem → 3D.
- **r21, a espiral nova da Torre (D041):**
  - **Traçado:** entre a galeria e o laboratório, a espiral dá a volta pelo leste e pelo norte (~8 m de rampa). A espiral do G passou a sair do patamar do laboratório e chegar ao terraço em 146°, e o jardim foi espelhado.
  - **Atalho do selo:**
    - subindo da galeria, economiza 2,55 s por subida (3,83 s → 1,28 s);
    - com 4 subidas num contrato M, isso dá 10,2 s, contra 7,8 s de 2 × o custo de guardar o selo: cumpre;
    - do térreo, ganha só 0,93 s por subida.
  - **Escadinha:** só passa a existir para o corpo quando a estante-selo gira. O robô subia por ela pelo lado, sem o selo.
  - **Robô:**
    - lê o Relógio de Flores e deixa para depois o canteiro que dorme;
    - escolhe o caminho de andares mais curto no total;
    - a grade vê chão e dano baixo.
  - **Resultado:** 0 erros em 2 rodadas. O P e o M terminam, mas acima do alvo (até 97%). O G ainda estoura, e a decisão fica com o coordenador.
  - **Lição:** o robô achou um atalho que um jogador também acharia (subir a escadinha pelo lado). Robô preso costuma apontar falha da planta, não só do robô.
- **Lote Meshy retexturizado em A3t** (lineups de noite em `conceito/rodadas/torre/meshy/`): **6 ficam no Meshy, 4 voltam para a Forge.**
  - Ficam no Meshy: planta_a (globos), planta_c (flor-cristal), planta_d (cogumelos), erva daninha, alambique e caldeirão (900–1.800 triângulos, contra 160–340 da Forge).
  - Voltam para a Forge: a samambaia (frondes finas viram listras à noite), o novelo (ruído mesmo reduzido), a muda (o torrão parece vaso, e a prova é "fora do vaso") e a folha do canteiro (arco vazio).
  - As malhas em Alto Detalhe foram reduzidas no Blender com `meshy_reduz.py` (de 195 mil a 1,8 milhão para ~1.600–3.300 triângulos).
  - **Lição:** o Meshy ganha em peças volumosas e de silhueta (vasilhas, cristais, tufos) e perde em peças finas, planas ou que precisam ler uma função exata.
- **r21b: o dono decidiu aliviar o G da Torre.** O G passou de 23–25 para 17 provas (menos fogo, guardar, manchas e restos; a erva daninha e o relógio ficaram).
  - O robô ainda não fecha os 3 G em 70–85%: a descida do artefato do terraço pela espiral nova e as repassadas no jardim é que pesam agora.
- **Decisões do dono:** aliviar o G da Torre (D042); depois, o artefato do G passa a nascer no laboratório (D043), porque cortar provas não bastou: a descida de 8 m com o artefato pesava mais que as provas.
- **Peça nova:** `escada_espiral_suave`, um módulo de 22,5° que sobe 0,32 m em 2 degraus rasos (5 módulos = 1,6 m em 112,5°). É o trecho galeria → laboratório da D041, feito na Forge com os mesmos nós da espiral.
- **r21c (D043): no G da Torre, o artefato nasce no laboratório.** O slime G passou a fechar pelo sino em 74%.
  - Dragão e roubo ainda passam do alvo: a repassada no jardim e a pegada do tesouro no barril é que pesam.
- **Peça nova:** `escada_espiral_08`, um módulo de 22,5° que sobe 0,8 m em 4 degraus de 0,20 m. 3 módulos dão 2,4 m em 67,5° no trecho térreo → galeria, que ficou menos íngreme para encaixar as peças. Feito na Forge.
- **Bug achado pelo robô:** segurar o artefato perto de uma parede o quebrava com o jogador parado, porque a mola da mão o empurrava contra a parede a até 6 m/s. A regra muda: com o artefato na mão, conta só a velocidade do próprio jogador contra a parede. Correr de frente com ele ainda quebra; jogado, a regra continua a mesma. **Lição:** quando o robô erra sempre no mesmo lugar, meça antes de ajustar o robô.
- **r21d e r22:**
  - **Quebra do artefato:** segurar o artefato perto da parede o quebrava, porque a mola da mão o empurrava a até 5 m/s. Regra nova: segurado, conta só a velocidade do jogador.
  - **Arte da Torre:** a espiral passou a encaixar na arte: 3 módulos de 0,8 m (67,5°) e 5 suaves (112,5°). Entraram as paredes, o chão, o poço, o atanor, as escadas, o telescópio e as plantas.
  - **Robô:** os 3 G fecham pelo sino: 76%, 87% e 75%.
  - **Lição de ferramenta:** a pasta de originais do Meshy (70 MB) entrava no export Web. Agora ela leva `.gdignore`.

### 25/11
- **Decisão do dono (D044):** o artefato na mão fica seguro. A tensão passa a estar em largar e em jogar o artefato, não em carregá-lo.
- **Primeira jogada do dono na Torre (r22b, link `?cenario=torre`).**
  - **Keep:** a mecânica da Torre e o andar de baixo.
  - **Avoid:** o jardim lá em cima ("ficou horrível"), placeholders bugados, z-fighting, escada sem parede, linhas no chão, madeira em todo lugar.
  - **Decisões novas:** pulo (D045), consertos que fazem sentido no lugar e material por cenário (D046), rebrand de arte da Torre (D047) e o jardim descendo para baixo (D048).
- **Decisão do dono (D049), consertos vivos:** consertar passa a ser em peças de verdade do cenário (bigorna, lampião, armário, tocha, quadro). O conserto muda o lugar à vista, e alguns destravam outro verbo (o armário quebrado precisa ser consertado antes de receber o que se guarda). Entra depois do r23.
- **Decisão do dono (D050):** a fonte do jogo passa a ser a **Press Start 2P** (Google Fonts, SIL OFL), porque a atual quase não se lê. O português fica sem acentos e sem cedilha. A revisão de texto sobreposto fica para uma rodada de UI mais adiante.
- **Rebrand de arte da Torre (D047/D048), 29 peças:**
  - espiral com mureta de pedra e vão fechado (acaba a escada voadora);
  - piso do térreo num disco só, sem as linhas;
  - lajes de pedra nos andares;
  - Torre sem madeira: pedra, ardósia, latão e ferro;
  - pátio-jardim refeito do zero, com relógio de sol;
  - Observatório: mesa de cartas, lentes e astrolábio;
  - janelas novas.
  - Ferramenta nova na Forge: `torre_lajes.py`, que gera pisos e lajes com UV no mundo. O lineup ganhou o modo montado com luz de noite.
- **r23:**
  - O jogo ganhou **pulo** (0,5 m, para sair de obstáculos).
  - Os consertos **nascem presos a um suporte** (parede, mesa, escada, poço), e na Torre são de pedra, latão e ferro.
  - O jardim desceu para um **pátio ao pé da torre**, e o alto virou o **Observatório**.
  - Entraram os itens da crítica (z-fighting de 776 para 130 pares, paredes invisíveis, telescópio duplicado, vaga-lumes) e a arte r3 (espiral com mureta, lajes, piso, pátio, Observatório).
- **r23b:** a fonte virou Press Start 2P, e o português ficou sem acentos (por script). Corrigido o artefato jogado que não quebrava no M/G: o contato chegava um passo depois da batida.
- **Pesquisa de meta de gerenciamento** (`pesquisa/meta-gerenciamento.md`): 14 jogos analisados (Hades, Moonlighter, Dave the Diver, Dredge, Lethal Company, Darkest Dungeon, entre outros). O padrão que funciona: o pedido aponta um lugar. Proposta: Quadro de Chamados (os cenários abertos continuam na mesa), Ordens do Barão (metas com endereço que dão contratos especiais) e Achados e Perdidos (coleção de artefatos por cenário). Aguarda as 5 respostas do dono.
- **Decisões do dono (D051, D052):** a meta entre contratos entra como recomendado (Quadro de Chamados, Ordens do Barão, Achados e Perdidos, 3 artefatos novos por cenário). O escritório vira um ecossistema: gerência do dinheiro extra, equipamentos que se levam ao local (como no Phasmophobia, mas sem cansar em uma semana) e colecionáveis bem escondidos nas dungeons, expostos num pedestal. Uma segunda pesquisa estuda isso a fundo.
- **Estudo de identidade visual** (`pesquisa/identidade-visual.md`, D054): medimos as cores das capturas. A Forja funciona por massas de sombra (34% de descanso), um foco só (o fogo) e 11% de frio. O Moinho embaralha porque a parede tem 10× o contraste de textura da Forja e só 2% de descanso. Saíram 10 regras mensuráveis, fichas de cor dos 5 cenários e o "anel de mundo" para o lado de fora. Aguarda as respostas do dono.
- **r23c/r24:** os textos que vazavam com a fonte nova descem um degrau na grade. A Forja ganhou **consertos vivos**: a tocha que acende, o armário que destrava a guarda de ferramentas e o quadro que volta ao lugar.
- **Mudança de decisão (D056):** os menus das funções novas serão provisórios; a arte de menu só entra com as funções fechadas. O "escritório diegético" da D053 sai da meta.
- **Pesquisa da ficção da economia** (`pesquisa/ficcao-da-economia.md`): o furo era o jogador embolsar 100% do que a seguradora economiza. Proposta: o dinheiro é a comissão de 10%; o Barão só dá o kit padrão gasto; o Seu Centavo, do Almoxarifado, vende as melhorias; o tempo que sobra no relógio vira Banco de Horas, gasto no RH em plano de carreira (a árvore); o Coach paga as metas em horas. Aguarda o dono.
- **Mais frentes em paralelo (pedido do dono):** programador no r25, arte na rodada barata de identidade, designer nos ataques e roteirista no elenco.
- **Ataques r1** (`conceito/ataques-r1.md`, D055): cada ataque ganha uma regra exclusiva e uma linha na ficha. Dragão "Ainda Quente" (a fuligem perto de brasa acesa sai devagar), Slime "Grudado" (objetos presos na gosma até esfregar) e Roubo "Trocado" (coisas na vaga errada, trocadas em corrente). Em crítica isolada.
- **Elenco e nomes r1** (`conceito/elenco-e-nomes-r1.md`, D059–D061): Edna's Corner (a venda da esquina, com o cesto na corda), Coach Max (metas exorbitantes pela corneta de latão), Commission e Banked Hours. Aguarda o dono.
- **Rodada 1 de identidade visual (D054), no portão do dono:** o Moinho ficou com a tábua calma (a medida massas/textura foi de 0,83 para 1,42), o piso mais escuro que a parede e o grão visível (contraste de 21 para 38). A Torre ganhou um céu de estrelas em pixel art. As portas do armário da Forja perderam o laranja chapado. Falta o programador ligar a luz do Moinho, a água do canal e o céu.
- **Crítica dos ataques r1** (`conceito/critica-ataques-r1.md`): a ficha entra primeiro; "Ainda Quente" e "Grudado" entram com mudanças; "Trocado" é refeito. O simulador de escolha de área tinha um defeito: dava 67% a qualquer área líder.
- **r25: começa a meta entre contratos (D051, D057, D058).**
  - **Quadro de Chamados (M1):** a mesa tem 3 chamados. O 1º é do capítulo; o 2º e o 3º vêm dos cenários já abertos, que ficam no save e não somem quando o capítulo vira; o 3º é o arriscado. O nó Contrato Duplo virou o 4º chamado. A ficha mostra o lugar.
  - **O pedido sobe com a dificuldade do lugar:** Forja 1,0, Moinho 1,45, Torre 1,9 (`dificuldade` no JSON do cenário). Saiu da comissão do robô r24: antes, a Forja pagava 28–45% mais que os outros; agora os três ficam a 5% um do outro, e o difícil paga um pouco mais (`evidencias/pacing-r25.md`).
  - **Loja de ferramentas (Armário, D058):** o ramo Almoxarifado saiu da árvore. Esfregão, martelo e fole vão sempre; balde e carrinho se compram e vão na maleta de 2 vagas. Cada ferramenta tem 2 melhorias diretas em coroas: esfregão mais largo, martelo que prega 2, fole com menos bombadas, balde que leva mais, carrinho que aguenta mais batida. Nada é trancado: sem balde, cata-se um resto por vez. Menu provisório (D056). A chave `vale` da moeda dos desafios já está no save, sem texto.
  - **Migração do save:** quem tinha nó do Almoxarifado recebe a ferramenta (o Fole de Bolso vira fole nível 2; o Balde Sem Fundo, balde nível 2).
  - **Economia (pacing-sim, antes × depois):** o ritmo ficou igual (mediano 29,2 → 29,4 contratos; rápido 16,3 → 16,4, abaixo da meta de 18 desde antes).
  - **Relógio do HUD:** o Label nascia a 32 px, crescia para 128 px e, depois de a fonte encolher, o texto ficava fora do centro. Agora tem 16 px fixos, e o papel estica (nine-patch) quando o tempo tem 5 caracteres.
  - **Forja P em camada:** uma mancha nasce por baixo de um resto (ou do que se guarda ou queima, no roubo) e só sai depois de tirar o objeto de cima. O robô P foi de 62–71% para 66–77%. Com 2 manchas por baixo, o roubo P travou na guarda, e por isso ficou 1.
  - **Lição:** o robô e os testes gravavam o save do jogador mesmo com `--lab-sem-save`, e agora não gravam mais.
- **r26: rodada 1 de arte ligada, ficha do ataque, correção do pacing-sim.**
  - **Moinho (D054):** ambiente 0,55 → 0,35, mais frio (0,78; 0,84; 1,0). Sol com direção (1,2) entrando pelas venezianas do oeste. Água recolorida pela ordem de valor (#3a7e88 → brilho #68b4b8), com 3 reflexos emissivos (~0,4) que tremulam na parede leste.
  - **Torre:** o céu de estrelas é um panorama (nearest, energia 0,6), e o ambiente continua em cor. Nativo (GL Compatibility), no terraço: 6,07 ms sem o céu e 6,11 ms com ele. No Web carrega sem erro; o número do Web não foi medido, porque o painel estava oculto.
  - **Medidas (antes → r26, `pesquisa/identidade-visual/rodada1/jogo_r26/`):** Casa da Roda, massas/textura 0,83 → 1,45 e agitados 83 → 45% (alvo ≤ 40); frio 3,6 → 4,5% (alvo ≥ 8: não chegou). Terraço: maior cor 59,7 → 43,2% (alvo ≤ 35: não chegou; o lineup dava 32).
  - **Ficha do ataque (D055):** a linha do motivo, no cartão, virou "o que o ataque exige" (o motivo continua no contrato aberto). A mesa sempre tem pelo menos 2 ataques: o 2º chamado tem ataque diferente do 1º.
  - **Regressões de texto:** o bilhete da META ficou 22 px mais largo; o carimbo ARRISCADO voltou aos 16 px, numa linha própria; a ida ao local dizia sempre "A Forja..." e agora diz o lugar do chamado.
  - **pacing-sim:** a escolha de área passou a ser proporcional ao ganho, com ruído (padrão novo, `"escolha": "proporcional"`). Antes, a líder ficava com ~67% com qualquer margem. Fatias: antes Forja 42–44%, Moinho 35–36%, Torre 20–22%; depois 32–33%, 35–37%, 29–33% (`evidencias/pacing-r26.md`).
  - **Ferramentas:** `capturar.ps1 -Saida` e `medir.py --dir`, para não gravar por cima do estudo; `--lab-fps=N` mede o tempo de quadro.
- **Linha de produção direta (D063):** com o dono fora, a produção segue sem interrupções e, na dúvida, pelo recomendado. Abertos os conceitos do Porto (superfície: o mar, o vento e a maré) e da Mansão (composição: as regras dos outros cenários, em ondas), com o modelo Fable. Cada cenário passa por conceito → crítica isolada → greybox com robô → arte com crítico, e fica "não jogado por uma pessoa" até o dono voltar.
- **Ataques r2** (`conceito/ataques-r2.md`) e a segunda crítica: o Grudado (slime) entra sozinho no r28, com dois caminhos (esfregar a poça ou arrancar à força e espirrar gosma) e um teste de passagem medido pelo robô. Ainda Quente, Gaveta Fechada e a ferramenta Malote esperam o dono.
- **Porto (cenário 4):** conceito r1 → crítica isolada (nota 6/10, com um veto: o mar virava "correio grátis") → **r2**. A maré deixa de trancar coisas e vira preço e alcance; o que o mar recusa é "devolvido ao remetente", molhado; a rajada de vento saiu e o G torce com a altura do barco encalhado. Greybox do P e do M na fila do programador, e uma segunda frente de arte faz as peças.
- **Mansão (cenário 5):** conceito r1 → crítica isolada (nota 5/10: a composição não acontecia e o G de 23 provas não fechava) → r2 em escrita.
- **Lição de processo:** os dois conceitos se deram 14 de 14 nas regras do estudo; o crítico isolado achou 4 e 6 falhas. Autoavaliação não substitui a crítica separada.
- **Mansão r2:** salão e cozinha abrem juntos e dividem um fogo só (a lareira; o fogão não queima), com provas que cruzam alas; as ondas abrem por progresso, sem cordão; 12 / 17 / 17 provas; o pátio é só a chegada; a torção do G é "o centro por último" (o baile está no salão e entra-se pela porta de serviço). Greybox do P e do M na fila, depois do Porto.
- **r27: a economia ganha ficção (Amarração A, D057–D062) e entram as metas do Coach Max.**
  - **Comissão:** os valores da empresa aparecem ×10 (pedido no HUD, nas fichas, no contrato e no laudo), e a comissão de 10% é a coroa de sempre. "Sua parte" virou Comissão, e "Economias" virou Saldo.
  - **Venda da Edna** (no lugar do Armário): mesmas ferramentas, preços e maleta. A Dona Edna fala ao abrir e ao comprar.
  - **Banco de Horas:**
    - a sobra do turno com laudo limpo (≥ 80%) vale 0,5 h por segundo, com teto de 15 h por turno, e a pressa não paga mais coroas;
    - aparece só no laudo e no escritório, nunca no HUD;
    - a árvore virou o **Plano de Carreira**, com a Rosana/Rhonda do RH, e custa horas (0,045 h por coroa antiga; 303 h no total). Não aceita coroas.
  - **Metas do Coach Max:**
    - 5 na oferta da semana; pegam-se até 3, e largar uma gasta a troca da semana;
    - pagam por fatia no fim de cada contrato (prêmio ÷ alvo por unidade, sem repetir o já pago). A 100%, o Coach triplica o alvo. Não existe falhar;
    - há um contador por verbo: manchas, restos, pregos, guardados, queimados, salvados inteiros e consertos vivos;
    - ganharam o botão COACH no escritório e o relato do Coach na volta do contrato.
  - **Textos:** salvado, desconto em folha e "recontratado na segunda como terceirizado", em PT sem acento. Os nomes do Barão e do Bart e a fala do bacon não foram tocados. As falas da `narrativa.json` que dizem "artefato" ficaram como estavam.
  - **pacing (`evidencias/pacing-r27.md`):**
    - o mediano acaba a árvore no contrato 26,9 (semana 9);
    - a cota foi de 0,65 para 0,64, e o mediano fecha 2,85 semanas seguidas (antes, 2,48);
    - **as coroas sobram:** a Edna se esgota no contrato 10,7, e o jogo pede outro sumidouro.
- **Arte, lote 2 (D062, D054):** no Moinho, os caibros e as vigas ficaram em madeira velha quase carvão, as travessas em X ficaram só numa variante de parede e o canal virou pedra fria. No jogo, a Casa da Roda caiu de 45% para 30% de área agitada e subiu de 4,5% para 19% de frio. Peças novas: parede caiada, sacos, cortina azul, bandeirolas e polia. Na Torre: candelabro, estandarte, tapete e ânfora. Falta montar no jogo (r28).
- **r27:** comissão de 10%, Venda da Edna, Banco de Horas (teto de 15 h por turno), Plano de Carreira em horas e metas do Coach Max por fatia. O simulador mostra que as coroas sobram depois do contrato 11; o destino delas vem com os Achados e Perdidos.
- **Decisões do dono (D065, D066):** o mar do Porto tem ondas leves animadas nos pixels, com espuma na batida no cais; o Porto é um dia ensolarado de verão, claro, e é porto, não praia.
- **Arte do Porto, lote 1:** 19 peças da Forge (cais, carreira, régua de maré, caldeira de breu, boia, bote, grade, lampiões), água em 4 quadros com brilhos de sol, espuma de batida em 4 quadros, céu de meio-dia e horizonte com farol e navios. Sem Meshy. Nas medidas, a cena ficou monocromática em azul; o lote 2 traz o armazém e o contraponto quente.
- **Arte do Porto, lote 2:** o armazém (paredes de cal, telhado de barro, tesouras), toldo de lona, pilha de caixotes, varal de rede e rolo de corda; mar fundo azul profundo e raso verde-claro, agora a 59° de matiz do canal do Moinho (antes, 5°). O quente subiu de 2–8% para 19–24% nas vistas do cais (meta de 25%); o que falta é montagem e luz. Segue sem Meshy. A arte do Porto pausa até o r28 entrar no jogo, para julgar com a luz de jogo.
- **r28: o Porto, P e M (CR-07, `conceito/porto-r2.md`), com a arte dos lotes 1 e 2 do Porto e o lote 2 do Moinho e da Torre.**
  - **Maré** (`porto_mare.gd`):
    - 40 s fixos, começando na cheia;
    - a regra vira no instante em que o nível cruza o patamar;
    - na cheia, qualquer borda leva o resto; na baixa, só o canal e a vala levam, e o resto fica na lama e volta ao remetente na virada;
    - debaixo d'água custa o dobro: o breu na cheia e a maresia da carreira.
  - **Devolvido ao remetente:** o que não é resto volta em 3 s ao ponto de devolução mais perto de onde saiu da mão, molhado se for de fogo (o dobro de bombadas). O salvado quebra e os cacos ficam no ponto.
  - **Robô:**
    - lê a maré: na cheia joga da borda mais perto; na baixa vai à varanda (se a grade estiver aberta) ou ao pé da carreira;
    - bombeia o breu enquanto a prova ainda arde;
    - não persegue o que está voando para o mar.
    - Em 2 rodadas: P 70–76%, M 68–93% (o dragão M passa do teto). 0 erros.
  - **Testes OK:** `porto_virada_exata` (10/10), `porto_devolucao_8`, `porto_mar_nao_e_correio`, `porto_grade_varanda`, `porto_fogo_preco`.
  - **Visual:** dia de verão (D066); ondas em pixel e espuma de batida que segue a linha d'água (D065); céu de meio-dia e horizonte da arte.
  - **Moinho e Torre:** entraram a parede caiada, os sacos, a cortina azul, as bandeirolas e a polia no Moinho, e as velas (uma omni só), o estandarte (na parede, θ 270), o tapete do poço e a ânfora na Torre.
  - **Lição:** `material_override` numa malha de GLB (as chamas das velas) dava "material is null" no renderizador dummy, e o robô contava como erro. `set_surface_override_material` resolve.

- **r38: CR-11 (D080/D081), o mesmo mapa nos 3 tamanhos** (em andamento; export em `game/build/web-r38`, não publicado).
  - **JSON:** cada tamanho lista as salas da planta maior, mais `travadas` (sem prova, sem parede de prova, sem móvel-dano) e `travas` (porta e tipo, ou posição própria para pé de escada e alçapão).
  - **`Cenario.de`:** a porta travada sai da lista de portas, e o robô e a rota não passam por ela. Função nova `Cenario.aberta(cen, sid)`.
  - **`Sala._trava()`:** colisão de 2,4 m no vão e um greybox por tipo, até a arte chegar em `modelos/travas/<tipo>.glb`:
    - tábuas e cavalete (Forja);
    - sacos (Moinho);
    - grade com selo (Torre);
    - cordão com boia e placa (Porto);
    - fita em X e cavalete (Mansão);
    - carrinho: a carroça estacionada na porta, com a parede atrás dela.
  - **Portas por cenário (tabela do GDD §4.5):**
    - **Forja:** P com depósito e quintal travados; M com o quintal travado.
    - **Moinho:** P com celeiro, fundos e rua travados; M com fundos e rua.
    - **Torre:** P com a chegada ao laboratório, o terraço e o pátio travados; M com o terraço e o pátio. O alto e a 3ª espiral existem nos 3 tamanhos.
    - **Porto:** P com o cais travado.
    - **Mansão:** P com o andar de cima travado (fita no pé da escadaria).
  - **Ajustes que a planta nova pediu:**
    - no Moinho P, o quadro saiu da parede norte (agora tem a porta dos fundos);
    - no Porto M, mais uma faixa sem visada para o lampião.

- **r41c: retoque da noite da Forja (D100)** (export em `game/build/web-r41c`, BUILD r41c; não publicado).
  - **Sombras e raio das luzes:**
    - sombra da lua com blur 3,0; luzes de fogo com blur 2,5;
    - fogo: alcance 6,2 m, queda 1,1;
    - preenchimento: 5,0 m, 0,4; rebote: 8,0 m, 0,12;
    - lampiões e tochas acesas: raio ×1,4 e queda 0,9.
  - **Pinheiros:** 160 pinheiros de verdade (MultiMesh por malha) a 38–54 m, fora do trigal e da vila, entre o quintal e os cartões da arte.
  - **Noite mais escura:** lua 0,8 → 0,65, ambiente 0,34 → 0,26, céu com `energy_multiplier` 0,6.
  - **Chão de fora:** `campo_120m` tem uma textura de 1024×512 esticada uma vez sobre 120 m, ~8,5 px/m (1 texel ≈ 12 cm), sem repetir. Os ladrilhos do quintal usam um atlas de 256×128.
  - **Custo:** Forja look+noite ~55 fps (18 ms) sem vsync, 1280×720.

- **r41b: a noite da Forja com o céu e a floresta da arte** (export em `game/build/web-r41b`, BUILD r41b; não publicado).
  - **Céu e floresta da arte:**
    - céu `fundo/ceu_noite_forja.png` em panorama;
    - floresta em 3 anéis de cartões (56, 68 e 84 m; centro (0; 4)), sem névoa (silhueta contra o céu);
    - à noite somem `trigal_longe_40m`, `colinas_90m` e `morro_moinho`;
    - os provisórios (estrelas, lua e pinheiros) só entram se faltar a arte.
  - **Luz:**
    - **Lua:** recorta os volumes: 0,8, fria, na direção da arte (−32, 45, 0), sombra com blur 1,5.
    - **Ambiente:** 0,34 no azul.
    - **Névoa:** de 14 a 48 m, na cor do horizonte do céu (#23304f).
  - **Dentro:**
    - A luz do fogo mora dentro da fornalha, e a sombra dela escurecia a chaminé e a coifa.
    - Entraram uma luz quente de preenchimento na frente da boca (0,55; 3,6 m; sem sombra) e o rebote quente da oficina (0,3; 6,5 m; sem sombra). Antes, o canto da porta ficava preto.
  - **Custo:** Forja com look=1 de 70–80 para 60–62 fps (sem vsync, 1280×720).

- **r41: teste `?noite=1` na Forja (D097), tochas que iluminam (D098) e o contorno que some depois do conserto (D099)** (export em `game/build/web-r41`, BUILD r41; não publicado).
  - **Noite (só Forja; combina com `look=1`):**
    - **Lua:** é a luz principal: fria (0,58/0,66/1,0), fraca (0,28), alta (−62°), com sombra suave (blur 2); as outras direcionais se apagam.
    - **Ambiente e névoa:** ambiente azulado baixo (0,16/0,19/0,34 × 0,3); névoa de profundidade escura de 7 a 32 m (94%).
    - **Fogo da forja:** quente, 4,6 m.
    - **Céu provisório:** degradê escuro, 140 estrelas que piscam (1 MultiMesh com shader) e a lua (disco).
    - **Floresta provisória:** anel de 70 pinheiros escuros a 28–42 m (`fundo/pinheiro`, um MultiMesh por malha).
    - **Custo:** ~2 ms por quadro (Forja 67–70 → 60 fps sem vsync, 1280×720).
  - **D098 (padrão):** a tocha e o lampião consertados acendem uma OmniLight quente, pequena e sem sombra, no nó da chama do estado consertado. O teste `conserto_tocha_acende` agora confere a luz.
  - **D099 (padrão):** o dano consertado não mostra mais o contorno nem o pulso de brilho, mesmo mirado.

- **r40: teste `?look=1` com as dicas de look do dono (D096)** (export em `game/build/web-r40`, BUILD r40; não publicado). Sem a chave, nada muda.
  - **Resolução, MSAA e mipmap:**
    - O 3D vai à resolução da janela pelo modo `canvas_items` com 640×360.
    - A HUD fica no mesmo layout, escalada inteira, sem sair dos cantos.
    - MSAA 4x e mipmap anisotrópico nas texturas opacas (`mip=2`).
  - **Glow e névoa:** glow 0,35 com limiar 1,3 e sem bloom; névoa de profundidade começando em 35 m (onde já havia, começa em 30 m ou mais).
  - **Forja (entardecer):**
    - sol baixo (−14°), fraco (≤ 0,35) e frio;
    - ambiente e névoa em azul-púrpura;
    - fogo da fornalha mais focado (alcance 4,2 m, atenuação 1,8).
  - **Sombra de contato** (o Compatibility não tem SSAO):
    - faixas de gradiente escuro na base das paredes, por dentro e por fora (o beiral), e manchas sob os objetos grandes no chão;
    - tudo em 2 MultiMesh (2 chamadas de desenho).
  - **Dither de Bayer 4×4:** só na faixa de luminância da penumbra, num passe de tela (CanvasLayer abaixo da HUD).
  - **Custo, do pck nativo, janela 1280×720, sem vsync:** +0,6 a 3 ms por quadro.
    - Forja 72 → 67–69 fps;
    - Moinho 29,5 → 27,2;
    - Torre 66,6 → 58,8;
    - Porto e Mansão dentro do ruído.
  - **Capturas:**
    - **Lab:** passo `shot` no LabProbe e `capturar_hd.py`, porque o Movie Maker só grava em 640×360.
    - **Arquivos:** `evidencias/auditoria-placeholder/_f_r40_*.png` (Forja de dentro e de fora, look=0 ao lado de look=1; os outros cenários com look=1).

- **r39f: desempenho e o mar que pisca** (export em `game/build/web-r39f`, BUILD r39f; não publicado).
  - **A Forja estava presa na CPU por uma checagem de arquivo por quadro:**
    - `Sala.arte_guardar()` fazia dois `ResourceLoader.exists` e era chamada por objeto de guardar, por lugar e por quadro (`local._checar_slot` → `_forma_ok`), só onde existe o painel de ferramentas (Forja e Moinho).
    - Agora o resultado fica em cache.
    - **Efeito no `_restos`:** 11–13 ms → 0,4–0,7 ms.
    - **Efeito no physics:** Forja 20 → 1,6 ms, Moinho 15 → 2 ms.
  - **Medida:** `--lab-fps` agora imprime as partes do `_physics_process` do local (PERF3), corpos e nós (PERF2), e com `--lab-perf-malhas` as malhas por peça.
  - **Quadro, do pck, com vsync (r37b → r39f):**
    - Forja P: 57 → 57 fps.
    - Forja G: 35,7 → 57.
    - Moinho M: 28 → 31,5. O Moinho já era o mais lento no r37b: 4 217 chamadas de desenho, ~960 malhas soltas das peças GLB.
    - Torre M: 58 → 57,7.
    - Porto M: 54,5 → 56,5.
    - Mansão M: 58,2 → 58.
  - **Mar do Porto:**
    - Os pontos brancos que piscavam são 8 pixels claros por ladrilho de 64 px da textura da água, repetida a cada 2 m e sem mipmap no import. De longe, cada quadro pegava um texel diferente.
    - Os `agua_mar_*` e `agua_raso_*` passaram a gerar mipmap. O material já era "nearest com mipmaps": de perto o pixel fica igual, de longe faz média.
    - Captura antes e depois: `evidencias/auditoria-placeholder/_f_r39f_mar_zoom.png`.

- **r39e: teste de serrilhado (pedido do dono)** (export em `game/build/web-r39e`, BUILD r39e; não publicado). O padrão segue igual.
  - **Chaves de teste na URL e na linha de comando** (combinam com `?res` e `?passeio`):
    - **`?aa=2|4`:** MSAA 3D na janela e em toda SubViewport.
    - **`?mip=1|2`:** os materiais 3D passam a usar o filtro "nearest com mipmaps", em tempo de execução, uma vez por material (o recurso é compartilhado).
      - 587 de 693 texturas dos modelos já vêm do import com mipmap.
      - Recorte por alfa fica de fora: a fumaça virava borrão.
      - Os quadros da água do Porto, gerados em tempo de execução, ganham mipmap.
  - **Medida e lab:**
    - `--lab-sem-vsync`; o `--lab-fps` agora imprime também uma linha PERF (process, physics, draw calls).
    - Em Compatibility, o tempo de GPU medido pelo RenderingServer volta 0.
    - Rodar do fonte (`--path`) deixa a Forja a ~9 fps; do pck, 35. A medida é sempre do pck.
  - **Custo no pck nativo (sem vsync):** MSAA 4x e mip saem dentro do ruído.
    - Porto M, ~11 ms em todas as combinações.
    - Forja G, 52–58 ms em todas.
  - **Achado à parte:** a Forja está limitada pela CPU.
    - 35 fps com vsync contra 55 no r37b;
    - process ~25 ms, physics 10–15 ms e 3 823 draw calls na Forja G vista de fora.

- **r39c: portas da arte na Mansão, robô levando o artefato a tempo e calibragem pela média de 3 sementes** (export em `game/build/web-r39c`, BUILD r39c; não publicado).
  - **Portas da Mansão:**
    - **Da frente:** a porta_frente_folha_e/d da arte entra como visual das folhas da `PortaVao`. As folhas fixas da fachada e o painel escuro somem; a bandeira fica.
    - **Cozinha → serviço:** `dano_porta_servico` (0,95 × 1,94 m, nó em y 0,97), para o vão real de 1,0 × 1,96 m. A anotação de "1,4 m" estava errada e foi corrigida no JSON.
    - **`trocar_danos`** aceita `tam`.
  - **Robô e o artefato** (o "100% sem entregar" era estratégia do robô, não do jogo):
    - O LabProbe pergunta a cada quadro (`lab_urgente_agora`, encaminhado pelo Jogador). Quando o relógio restante é menor que a ida estimada até a carroça + 15 s, o robô larga o que tem na mão e pula para "levar ao carro".
    - **A ida estimada** são 10 s até o artefato, mais a distância carregando × 2,6 / 2,7 m/s, mais 5 s por metro de altura.
    - **Como cheguei a essa conta:** contar de onde o robô está inflava a conta na escada e no disco e disparava cedo demais. No disco ou no ar a conta espera o pouso.
    - **Novo no lab:** `gerar_cenarios_r8.py` ganhou `R8_SEED0`, para rodar outras sementes.
  - **Média de 3 sementes** (1, 20, 40):
    - **Mansão** P 69,5–82,2% e M 75,1–84,7%: todas entregam.
    - **Torre G** (dragão ×0,85 e roubo ×0,85): dragão 83,0%, roubo 82,5%, slime 85,2%. Todas entregam.
    - **Moinho G:**
      - roubo 82,7% e slime 81,1%;
      - dragão 86–88%, com ou sem a pá e com densidade ×0,90 ou ×1,0: o ruído de layout entre sementes é maior que o efeito;
      - a pá ficou (o dono gosta de cenário cheio) e a densidade voltou;
      - numa das sementes o dragão ainda vai ao relógio sem entregar.
  - **Testes OK:** `deco_livre` (156 326), `dano_giro`, `painel_parede` e `mansao_onda_fechavel`.

- **r39b: adendo 3c da Torre** (export em `game/build/web-r39b`, BUILD r39b; não publicado).
  - **Z-fighting:** `patio_canteiros` e o par portão × sebes zeraram na análise. Ficam `laje_laboratorio` 0,022 m² e `laje_terraco_vao` 0,011 m².
  - **Disco:**
    - O disco sai de r 1,8 para r 2,1. A borda dele fica em 1,5, fora da guia rebaixada do parapeito (r ≤ 1,48, topo em 8,10), e não atravessa mais.
    - A colisão do parapeito fica: o disco não passa por ali.
    - Ligação `calha` e obstáculo do gerador atualizados.
    - Aparece aceso visto do lado leste pelo rebaixo.
  - **Robô, rodada final no build novo:**
    - Forja G 77–83%;
    - Moinho G 79–86%;
    - Porto P 77–82%, M 67–78%;
    - Torre G 81–86%;
    - todos entregando o artefato.
  - **A porta de duas folhas e a de 1,4 m da cozinha da Mansão** ainda não chegaram da arte.

- **r39: CR-10 (porta ao vento), as portas da Mansão, a entrega do Moinho e o disco** (export em `game/build/web-r39`, BUILD r39; não publicado).
  - **Moinho dragão P/M terminava sem entregar o artefato. Era defeito do robô, não do jogo:**
    - O robô chegava à carroça "pelo lado de onde vem". Com o carrinho na porta (CR-11), esse lado fica fora da casa.
    - Saindo do lado oeste do canal, ele não achava caminho, tentava em linha reta, entalava na beira do canal e o artefato caía na água.
    - Agora, com uma trava de carrinho a menos de 3 m, ele chega por dentro da porta.
    - Uma pessoa sempre conseguiu: larga o artefato no carrinho de dentro da porta.
    - Com a entrega funcionando, o Moinho P/M ficou rápido (61–70%), e a densidade subiu ×1,15.
  - **CR-10 (D077) e D082 itens 3 e 4:**
    - **`PortaVao`, classe nova:**
      - folha com pivô na dobradiça e colisão que gira junto (AnimatableBody3D);
      - abre e fecha no clique em 0,45 s, só com a mão livre;
      - o vento avisa por 0,6 s (balança e range), bate com som e puf de pó.
    - **O sorteio do vento** fica no `local.gd`: 25–40 s por porta, teto de 2 no M e 3 no G, nada no P, nunca nos 10 s depois de uma passagem.
    - **Porta da frente da Mansão:**
      - As folhas são as da fachada da arte, que eram fixas e tinham um painel escuro atrás (de dentro, o vão lia preto).
      - Elas passam para pivôs nas dobradiças (x ±0,75), começam abertas e abrem 90° para dentro.
    - **Porta quebrada num vão de verdade:**
      - O dano de porta do dragão nasce no vão cozinha → serviço (`porta_vao_dano` no JSON), fechado e trancando a passagem até o conserto.
      - Nesse vão, o batente da peça some, porque fica o da parede.
      - Consertada, a porta abre e fecha (a colisão sai com ela aberta) e entra no sorteio do vento.
    - **Robô:** abre a porta fechada em 0,45 s (`jog.parado_ate`). Com algo na mão, larga, abre e pega de novo (~1,5 s).
    - **Recalibragem:** 1 bola no M e nenhum castiçal no dragão M.
  - **Disco:**
    - Com o anel novo da arte (opaco), o brilho que eu tinha subido deixava a peça branca.
    - O anel agora é sombreado, com o brilho vindo da textura; as runas ficam em 0,7, e há uma luz baixa (0,35).
    - O disco fica no corredor entre o parapeito e o anel do vão, e o anel o esconde da maior parte do terraço.
  - **Patamares da Torre:** os arcos fecham pelas medidas dos GLB. s1 topo 174–184°, s2 base 354–10°, s2/s3 236–241,5° e s3 topo 144,5–146,3°, todos com r 3,55–4,45 e 1,2 cm acima do piso.
  - **Z-fighting da Torre depois do adendo 3:**
    - `laje_terraco_vao` foi de 0,95 para 0,011 m²;
    - `laje_laboratorio` foi de 0,30 para 0,022 m²;
    - ficam `patio_canteiros` 0,12 m² e `patio_sebe_portao` × `patio_sebes` 0,08 m².
  - **Ressalto de 8 mm da espiral suave:** o robô sobe sem falha (Torre P/M/G com 0 erros).

- **r38b: calibragem, assentar, auditoria r38 e arte do adendo 2** (export em `game/build/web-r38b`, BUILD r38b; não publicado).
  - **Calibragem (D063):**
    - **Mansão roubo P:** sem o prato. O ambiente aceita `n_<ataque>`, a contagem própria de um ataque.
    - **Moinho dragão G:** densidade ×1,30, de 63% para 86%. Com ×1,22 deu 93%: a contagem inteira pula com o layout.
  - **A mesa da cozinha mudou duas vezes:**
    - (−8,3; −1,55) deixava o corredor da pia com 0,95 m, e o robô com o artefato no colo entalava;
    - agora fica encostada no fogão (−8,1; −1,75), com 1,15 m de corredor.
  - **Objeto da mão preso do outro lado da parede:**
    - O artefato seguia por velocidade e, girando rente à quina da porta da cozinha, ficava na parede. O robô chegava à carroça de mãos vazias.
    - Agora, se o objeto passa de 2 m da mão por 0,4 s, ele volta para a mão quando o lugar está livre.
    - Na primeira versão ele caía, e isso derrubava a escama no meio da espiral da Torre.
  - **Assentar:**
    - **Erva e outras provas do pátio da Torre G:** nasciam na sebe que divide os canteiros. A faixa de cada canteiro encolhe 0,7 m de arco de cada lado.
    - **Objetos de guardar:** o raio de nascer vem da maior meia-medida. O prato tem 52 cm e a bengala 95 cm.
    - **Laje de cima da Mansão:** a colisão sobe para 3,006 m, acima do parquet novo.
  - **Textos:** os marcos `lareira`, `pia`, `breu`, `varanda`, `regua_leste`, `perto_mesa_cartas` e `perto_relogio` não tinham tradução e apareciam no lugar da prova no laudo.
  - **Z-fighting:**
    - Moinho limpo (0,002 m²).
    - Torre: o chão do pátio desce 2 mm na soleira. Ficam sobreposições dentro das peças da arte, para a arte: `laje_terraco_vao`, `patio_sebes` e `laje_laboratorio` × espiral suave.
  - **Auditoria r38:**
    - cavalete da Mansão P do lado da escada (`arte_giro`);
    - sacos do Moinho em duas camadas (~1,8 m);
    - grade da Torre com luz fria baixa e selo de lacre (sem o magenta);
    - grade e cordão da arte (adendo 2).
  - **Arte do adendo 2:**
    - patamares das espirais e espirais sem mureta;
    - escadinha em arco refeita;
    - gnômon, trigal, céu, lustre e limusine (colisão 6,2 × 1,62 × 1,8 m).
  - **Fica para uma rodada própria:** CR-10 (porta ao vento) e, na Mansão, a porta principal e a porta quebrada num vão real. Mudam a rota e o robô, que precisa abrir porta.

- **r38 (fechamento): robô nos 5 cenários, teste assentar e export em `game/build/web-r38`** (27/11, 00:36; não publicado).
  - **Robô (r38z, 1 seed por ataque, % do relógio):**
    - Forja: P 76–79; M 72–78; G 75–83.
    - Porto: P 77–83; M 67–77.
    - Moinho: P 70–87; M 68–80; G 63–81.
    - Torre: P 68–81; M 70–84; G 76–85, e o dragão G no relógio (o limite conhecido dos canteiros).
    - Mansão: P 78–93; M 83–88 (r38w e r38v, depois das correções abaixo).
  - **A Mansão ia ao relógio por dois defeitos, não pela carga:**
    - **A mesa de trabalho da cozinha (D082) estava na frente do quadro de ferramentas.** O robô parava a 0,69 m e perdia 16 s. Agora ela fica na frente do fogão (−8,3; −1,55), e o obstáculo do gerador e o `deco_dump` foram atualizados.
    - **A bola de sinuca tem 5,7 cm, e o clique passava ao lado.** O robô tentava 3 vezes e perdia 15 s. Ela ganhou uma esfera de mira de 13 cm, uma área que só o raio da mira enxerga.
    - Com isso, o dragão M desceu de 100% para 84%.
    - As bolas ficaram 1/2/7 (P/M/G).
  - **A densidade não desce de 1 por verbo.** Os multiplicadores do r38z não mudaram a contagem do roubo da Mansão nem a do dragão G do Moinho. O roubo da Mansão fica em 88–93% porque leva ~20 s carregando o artefato da cozinha até a carroça.
  - **Textos que faltavam:** `p_guardar_bola`, `p_guardar_carta`, `p_guardar_lente`, `p_mancha_poeira_estrela` e `l_patio_jardim`. Os quatro últimos vinham de antes do r38.
  - **Teste assentar (60 contratos por ataque, 200 no Porto):**
    - Forja 0,2%, 0,2% e 0,1%;
    - Moinho 0,4%, 0,4% e 0,6%;
    - Torre 0,1%, 0,3% e 1,1% (G);
    - Porto 0,3% e 0,4%;
    - Mansão 0,7% e 1,0%.
  - **Correções do assentar:**
    - Na Torre G, carta e lente nasciam em cima dos degraus da chegada ao terraço. Entraram obstáculos na beira de dentro da escada e nas 6 colunas do cone (61 → 42 falhas).
    - Na Mansão, o artefato caía na mesa nova porque o `deco_dump` estava velho (47 → 25 no P).
    - Fica de fora a erva do pátio da Torre G, que nasce num ponto fixo dentro do canteiro (11 casos).
  - **Testes OK:** `deco_livre` (152 921), `dano_giro` (2 014), `painel_parede` (13/13) e `mansao_onda_fechavel` (72 contratos).

- **r38 (continuação 2): Torre, Porto r6 e Moinho, com a arte do passeio.**
  - **Torre (D085–D087):**
    - teto em cone sobre 6 colunas nos 3 tamanhos;
    - telescópio novo com colisão (cilindro de 0,65 m), girado −60° para a lua;
    - o disco no lugar da calha: sobe, sai pelo vão do parapeito (72,6°–89,8°, laje com vão), desce 2 s com o jogador em cima e volta vazio em ~6 s, com as runas acesas, apagadas ou vermelhas;
    - flores trocam pela versão de botão fechado ao dormir (brilho 0,35);
    - escadas sem mureta da arte copiadas (a montagem usa as com mureta);
    - escadinha marcada como obstáculo no gerador do laboratório.
    - **D095:** o laboratório do P fica aberto e sem prova.
  - **Porto r6:**
    - bordas de areia da arte em todas as beiras retas (a língua do shader sai onde a borda entra);
    - berço da coca;
    - gaivotas (4 quadros) e golfinho (salto em 8 quadros) da arte;
    - o resto é reimport.
  - **Moinho (D088):**
    - **A escada do mezanino:** a máscara de colisão do jogador no Moinho tinha ficado só na camada 1, porque a linha do r18 caiu no bloco da Torre. Agora o jogador colide com a rampa (camada 32) e com a borda do canal (camada 16). Testado andando: chega a y 1,80 no P, no M e no G.
    - lama atrás do moinho (faixa de lama e lama seca) com borbulhas (4 quadros);
    - 5 esteios por fora;
    - barrancos nas margens do riacho (G);
    - trava de sacos da arte.
  - **Mansão:** bolas 2/3/7 (P/M/G) pela calibragem; com 3/5 o robô ia ao relógio. Elas nascem fora do salão (cozinha, galeria, escritório). O `mansao_onda_fechavel` voltou a OK.

- **r38 (continuação): Forja e Mansão do passeio, montadas com a arte nova.**
  - **Forja (D079):**
    - **Fazenda:** trigal de 4 m em grade, com um MultiMesh por malha. A função nova `_fundo_grade` lê as `grades` do fundo do JSON: oeste, leste e norte, ~210 módulos.
    - **Horizonte:** trigal ao longe em anel de 50–60 m, colinas a 80–110 m e duas casas altas na vila.
    - **Peças refeitas:** céu, parede de fora, casas, árvores e carroça.
    - **Lampião:** energia 0,9, queda 0,6, especular 0,2 e luz 10 cm à frente, como a arte sugeriu.
    - **Trava de tábuas:** usa `isolamento/tabuas_porta_1m` com o `cavalete_forja`.
    - **Z-fighting:**
      - a casca de fora saiu da parede leste quando ela é parede de dentro do depósito;
      - as faixas de sujeira das quinas ficam 0,8 mm acima uma da outra.
    - O fundo leva a meta `sem_deco`: as colinas eram 12 mil caixas no `deco_dump`.
  - **Mansão (D082/D084, Sala de Bilhar da D083):**
    - **Lareira:** colisão de 2,6 m com soleira de 0,65 m.
    - **Sinuca:** a mesa de sinuca fica no lugar da do banquete, com os 7 lugares de bola. A classe nova `bola` vem do ambiente da Mansão (3 no P, 5 no M, 7 no G): esfera que rola, com a bola da arte.
    - **Cozinha legível:** prateleira de cobre, louça, mesa de trabalho e réstias, e a luz quente desceu para cima do fogão.
    - **Muro fechado com colisão:** muro oeste, portão, fresta da casa e quina.
    - **Pátio:** lampiões fora dos degraus novos; limusine e canteiros com colisão.
    - **Estrelas que piscam:** 36 quads no céu, 3 trocam de brilho a cada 0,15 s.
    - **Móveis longe das janelas com cortina:** âncoras e faixas de parede.
    - **Greybox atrás da arte:** colisão inteira, malha 3 cm menor (z-fighting).
    - **Sala de Bilhar:** completa (kit, cascas, telhado, móveis). A sala desce 0,3 m porque a parede da casa ocupa z −3,3..−3,0. A porta fica em x −6,6 e a casca oeste começa em z −8,35. Travada com a fita no P e no M.
    - **Fica para depois:** a porta principal que abre e fecha e a porta quebrada num vão real. As duas dependem do G da Mansão, que ainda não existe.

- **r37b (correção da auditoria do r37, 83/100; export em `game/build/web-r37b`).**
  - **O "marcador" do print 05 era o serrote do cais.** A casca do contorno subia 5 cm nas provas rasas, e o fundo escuro dela ficava acima da peça de 2,4 cm, que virava uma silhueta preta.
    - Agora a casca sobe 1,5 cm (menos que os 2,2 cm da borda escura), a casca fina fica no lugar e afinou para 6 mm.
    - A peça mostra a própria cor (`_f_r37b_RESUMO.png`). Vale para toda prova rasa dos 5 cenários.
  - **Vala do bote:** as pedras de borda entram nos 2 lados (quebram a faixa reta até a peça da arte chegar).
  - **Golfinho:** o 1º salto sai em 3–8 s e os seguintes a cada 15–45 s, mais perto (22–45 m) e maior (3 m). O crítico não viu nenhum nas janelas curtas.
  - **Objetos finos:** a colisão nunca é mais fina que 3 cm (`Resto.ESP_MIN`), porque cacos arremessados entravam na parede.
  - **Teste `assentar`:** a penetração só reprova sozinha acima de 8 cm; o que conta é a caixa visual.
    - Na amostra do Porto, P 2/665 e M 2/764.
    - A rodada longa do r37 (código anterior) ficou em P 43/8900 e M 34/7034.
  - **Aprovados pelo dono (D090):** CR-10, CR-11, `mansao-r3` e `torre-r4`. As medidas para a arte da Sala de Bilhar estão em `mansao-r3` §6 e as do disco em `torre-r4` §5.

- **r37 (Porto, passeio do dono D075–D078; export em `game/build/web-r37`, não publicado).**
  - **Quadro de ferramentas:** ficava 10–14 cm dentro da parede da arte. Agora `_encostar_na_parede()` mede a face da parede com 10 raios e encosta o fundo do quadro nela, 5 mm para fora (vale para os 5 cenários).
    - O teste novo `painel_parede` deu 13/13 OK.
    - Na Torre, a vela de θ 270 atravessava o quadro e subiu para 2,0 m.
  - **Teste novo `assentar`** (5 cenários, 3 fases por contrato):
    - **nasce:** no quadro do nascimento;
    - **assenta:** depois de a física assentar;
    - **cai:** cada objeto sobe 1,5 m e é arremessado a 6 m/s.
    - Confere a colisão (mais de 3 cm dentro do mundo), a caixa visual contra cada triângulo do cenário (incluindo o MultiMesh da calçada) e o vão de porta, para provas e decalques.
    - **Porto antes:** P 0/4489 e M 8/5117 (panela afundando 2 cm nas tábuas do cais). Correção: a colisão do cais subiu 6 mm.
  - **Pregos:** saíram de todos os danos dos 5 cenários. O anel continua no ponto do prego, que agora é um nó invisível.
  - **Mancha:** o shader puxa a mancha 3 cm para a câmera ao longo do raio, e ela não afunda mais na tábua irregular.
  - **Portinhola:**
    - a folha despencada atravessava o batente e foi 6 cm para a frente;
    - consertada, a porta abre e fecha no clique (D076);
    - a D077 virou o CR-10 proposto no GDD §4.4.
  - **Z-fighting (skill godot-z-fighting, Porto inteiro):**
    - os portais da arte (ombreira, padieira, batente, moldura, poste, verga e frechal) engrossam 8 mm;
    - o pedaço de parede de 0,7 m sai 4 mm do plano;
    - o trapiche fica 6 mm abaixo do cais;
    - as fitas de espuma que se cruzam ganham 1,5 mm de diferença.
  - **Lampião a 2,0 m** (ambiente `"y"`), com 2 faixas de parede do P excluídas por falta de visada (deco_livre).
  - **Chama do caldeirão menor:** largura de 2,2 para 1,5 e altura ×0,65.
  - **Borda da areia (shader `orla.gdshader`):**
    - uma língua de água irregular com espuma na ponta, que vai e volta sobre cada beira reta (carreira, vala e canal);
    - na baixa, a espuma bate no pé do barranco;
    - um anel de espuma acompanha o casco da coca.
  - **Vida no mar (provisório até a arte):** 3 bandos de gaivotas em silhueta e um golfinho que salta a cada 20–60 s, com espirro (`porto_vida.gd`).
  - **Forja (D079, adiantado):**
    - saiu o cartão `janela_vista` (a casa pintada que boiava fora da janela);
    - as lanternas de prop ganharam queda suave, alcance maior e a luz 25 cm à frente;
    - o campo de trigo desceu 5 cm (cortava objetos deitados no chão).

- **r36 (pronto, não publicado; export em `game/build/web-r36`).** A 8124 continua com o r35.
  - **Mansão r2:**
    - o cofre do escritório refeito entrou por reimport;
    - a `fachada_ala_oeste` está em (−11,65; 0; −0,25), e a parede creme de greybox ficou só como colisão;
    - a chaminé solta uma fumaça clara e leve (nó `fumaca`);
    - as janelas âmbar continuam com emissão 0,2 e não ficam escuras.
  - **Forja:**
    - a casca com o vão da janela está na parede oeste;
    - o P e o M ganharam o mundo de fora do G e mantiveram a luz de dentro do r34 (`ceu_fora: fim_de_tarde`).
  - **Moinho r2:**
    - o mezanino e o guarda-corpo refeitos entraram por reimport;
    - a `casca_2x3` reveste as paredes do kit e a `casca_alta` as paredes altas e caiadas, nunca as de porta ou janela;
    - o celeiro ganhou a meia-água própria (`telhado_celeiro`).
  - **Torre r2:**
    - **D3:** a abóbada `teto_laboratorio` cobre o P e o M; a caixa do teto ficou só como colisão. Sem luz nova, a abóbada já não fica preta; ficou com emissão 0,08, porque a 0,25 virava um disco branco;
    - **D1:** a `estante_selo_giro` substituiu a caixa da estante que gira, e o livro-selo fica no nicho;
    - o brilho do livro-selo baixou de 0,5 para 0,25.
  - **Achado:** as nervuras da abóbada são malhas pequenas no alto. O `deco_dump` as juntava com o chão e criava colunas do piso ao teto: o robô ficou sem caminho e o Torre M dragão deixou 6 provas abertas. Agora o teto leva a meta `sem_deco` e o `deco_dump` o ignora.
  - **Carga:** os números estão no handoff do r36.

- **r35 (pronto, não publicado; export em `game/build/web-r35`).** A 8124 continua com o r34b, para o passeio do dono.
  - **Forja e Moinho P/M (D071):** o mesmo mundo do G (céu, chão até o horizonte, anel da vila ou trigal e morro). O `fundo` e a `luz` do G foram copiados para P e M no JSON.
  - **Casca e telhado:**
    - a casca da Forja agora veste também o depósito;
    - o celeiro do Moinho (M) ganhou a meia-água do depósito da Forja.
  - **Mansão:**
    - **M3:** o espelho `azulejo` das bancadas da pia ficou escondido (a bancada é ilha);
    - as janelas acesas baixaram de 0,45 para 0,2 e os telhados vizinhos de 0,6 para 0,3;
    - a face oeste da ala (térreo e andar de cima) ganhou pedra por fora, porque mostrava o verso do papel de parede.
  - **Moinho:** o mezanino e a tremonha da arte estão no jogo (reimport conferido; capturas de perto).
  - **`p_dano_degrau`:** não nasce em contrato normal da Forja nem do Moinho; só a vitrine o punha. Saiu da vitrine onde não há troca.
  - **Torre:**
    - **D2:** o selo da estante e o livro-selo viraram livro da arte, com brilho violeta leve;
    - **D4:** a laje sob a carroça no P/M ganhou o chão de noite;
    - **D1** (estante-selo de costas) e **D3** (teto do laboratório): ficam para a arte.
  - **Achado:** a Torre não tem lugar de ferramenta, então a ferramenta do dragão nascia sem lugar e não havia como guardá-la, nem para uma pessoa. Agora vira pote (`trocar_classe` no `torre.json`).
  - **Porto:** saturação do limo 0,8.
  - **Carga:**
    - Moinho P/M ×1,2–1,3 e G ×0,72;
    - Torre com menos guardar, mancha no P e fogo;
    - Forja G com resto e guardar 1,15.
  - `deco_livre` e `dano_giro` OK; robô com 0 erros nos 5 (tabela no handoff r35).
  - **Passeio:** começando em y −30, o jogador voltou ao ponto de partida (`_f_r35_passeio_queda.png`).

- **r34b: modo passeio (D074), para o dono navegar e printar todos os mapas.** BUILD r34b, `index.pck?v=71e2765a54`.
  - **Como abrir:** `?passeio=1` na URL (combina com `?cenario=`; sem cenário abre a Forja).
  - **Regras do passeio:**
    - o relógio não anda e mostra "TOUR";
    - não há laudo, cota nem fim de contrato;
    - nada grava no save;
    - o cenário nasce no G quando existe (Porto e Mansão: M), com as provas e os danos no lugar, e os verbos funcionam.
  - **Teclas:** 1–5 trocam de mapa sem recarregar; T alterna P/M/G; M alterna cheia/baixa no Porto; C conserta tudo; H esconde a HUD e, apertada de novo, também a linha de posição.
  - **Tela:**
    - linha no canto de baixo com cenário, tamanho, BUILD, posição e para onde a câmera olha (e a maré no Porto);
    - legenda EN/PT por 3 s, contada em tempo de parede, porque antes do clique de começar o jogo fica parado.
  - Se o jogador cair abaixo de y −20, volta ao ponto de partida.
  - **Código:** `scripts/local/passeio.gd`. Sem `?passeio=1` nada muda: o código de `local.gd` só é tocado atrás de `Passeio.ativo()`.
  - Testado no navegador na 8124: as 5 trocas de mapa, T, M, C e H, e `?cenario=porto`.

- **r34: arte "placeholder" dos quatro cenários montada.** BUILD r34, `index.pck?v=1ff8d4733a`.
  - **Mansão:**
    - os 7 danos trocados em 2 estados (`trocar_danos` com `modelo`);
    - a fachada da ala da cozinha (térreo, andar de cima com 2 janelas acesas, telhadinho);
    - as paredes de cima (janela, lisa, divisória dupla, verga) no lugar das 3 caixas verdes, que ficaram só de colisão;
    - **pátio:** a solução da arte no lugar da do r33. Muro com hera (com colisão), 9 ciprestes, 3 árvores, 4 cartões de telhados vizinhos, gramado escuro de 120 m e o céu de gala em panorama;
    - água da pia com a textura própria, sem passar pelo `_agua_viva`.
  - **Forja:**
    - casca de fora em cada parede do kit, no mesmo transform da peça de dentro;
    - telhado de 2 águas, mais a meia-água do depósito no M e no G;
    - **F3:** o livro largado nasce deitado e fica em pé ao encaixar na estante, em todos os cenários.
  - **Moinho:** arco do canal, pano sobre a janela, fecho da escada, telhado de 6 módulos com as 2 empenas, tremonha em 0,8 e cartões de trigal, arvoredo e colinas, com o rio deitado continuando o riacho.
  - **Torre:**
    - 6 danos em 2 estados;
    - muro do pátio em módulos;
    - flores da arte (o nó `petalas` fecha) com emissivo leve;
    - chão de noite e cartões de floresta, penhasco e serra.
  - **Porto:** fumaça e parede de maresia regravadas entraram com o reimport; a fumaça continua visível.
  - **Vitrine e deco:**
    - `--lab-vitrine-danos` vale nos 5 cenários.
    - `deco_dump` ignora telhado por fora (y ≥ 2,5 e mais de 4 m): ele juntava a célula com o chão raso e mudava onde as provas nascem.
  - **Robô, 0 erros nos 5:**
    - Porto e Mansão fecham tudo; a Mansão dragão M ficou em 85,8%.
    - Forja: dragão M em 85,5% com 1 aberta; dragão G com 8 e slime G com 3.
    - Moinho: slime G em 89,4%.
    - Torre: abertas como antes.
    - Os números de Moinho, Torre e Forja G estão só relatados, sem ajuste.
  - `deco_livre`: OK com 156.628 provas. `dano_giro`: OK com 2.109 danos.
  - Capturas do pck: `_f_r34_*.png`.

- **r33: os outros quatro cenários (inventário de placeholder) e o robô da Forja.** BUILD r33, `index.pck?v=9888804d80`.
  - **Mansão:**
    - O pátio não acaba no vazio: o calçamento continua até o horizonte, num MultiMesh de `piso_patio` alinhado com o pátio, e há casario em cartão tingido de noite (silhueta azulada) ao sul, aos lados e atrás.
    - O andar de cima ganhou teto (`teto_2x2` a 5,48 m) e o parquet novo por cima da `laje_cima`, que tinha o vermelho antigo.
    - O bloco verde chapado da divisória galeria/escritório ganhou papel de parede nas duas faces e na verga.
  - **Moinho:** os lintéis dos arcos do canal, que eram placas de pedra cinza-azuladas lisas por dentro e por fora (O1/O3), viraram o módulo de parede alta encurtado.
  - **Forja, conserto do armário que falhava no robô:**
    - Não é defeito de jogo.
    - O roteiro do robô tem um bloco por dano com um clique por prego. Um prego torto pede um clique a mais, o dano passa para o bloco seguinte, e o último (o armário, que destrava o guardar) ficava sem bloco.
    - Agora há um bloco de folga, que só roda se sobrou dano (`lab/gerar_cenarios_r8.py`). Com ele o armário é consertado e as abertas do dragão G caíram de 15 para 7.
  - **Forja M:** a carga do M subiu (mancha 1,2, resto 1,2, guardar 1,25), e o slime M ficou com a de antes (`densidade_slime`): dragão 76,6, roubo 76,3, slime 78,0.
  - **Robô, 0 erros nos 5 cenários:**
    - Porto, Mansão e Moinho fecham tudo.
    - Abertas que sobram: Forja dragão G (7) e slime G (3); Torre como no r31.
  - `deco_livre`: OK com 156.373 provas e 0 falhas. `dano_giro`: OK com 2.109 danos.
  - Capturas do pck: `_f_r33_{ma_C,ma_D,mo_A,mo_C,mo_D}.png`.

- **r32c: Porto, depois da reauditoria 81/100.** BUILD r32c, `index.pck?v=fb854ec78c`.
  - **Praça:** a mesma calçada da rua até o casario, sem emenda (os módulos `calcada_2x2` num MultiMesh, 1 draw call, com mipmap). O `rua_fundo` só entra se a calçada faltar.
  - **Quina sudeste no P:** janela e parede de maresia no lugar do pano liso.
  - **Limo da parede de maresia:** saturação 0,55 num shader que mantém o valor.
  - **Fumaça:** quads menores, alfa 0,55 caindo com a altura, escala crescendo e deriva lateral. A escura da baixa ficou discreta de longe.
  - **Chama:** miolo em energia 1,3, brasa 1,1.
  - Toda evidência agora sai do pck exportado (`_f_r32c_b.png`, `_f_r32c_n_fogo_3quadros_pck.png`).
  - **Robô Porto, 0 erros, 0 abertas:** P 79,6 / 76,8 / 74,5 e M 84,1 / 81,6 / 71,1 (dragão / roubo / slime).
  - `deco_livre`: OK com 154.318 provas. `dano_giro`: OK com 2.109 danos.
  - Os outros 4 cenários não mudaram desde o r32b.

- **r32b: o que a reauditoria (72/100) deixou para o programador, mais o lote r5 da arte.** BUILD r32b, `index.pck?v=c68ffa4fff`.
  - **Duas divergências, conferidas no build:**
    - Os 7 `dano_*.glb` do Porto estão em uso desde o r32 (o log mostra `modelo=dano_*.glb`). Tábua e barril só nascem com o degrau e a cadeira do kit, que são raros: em 4 contratos não apareceram. Prova: `--lab-vitrine-danos` (os 7 danos e o lampião lado a lado) e `--lab-consertar-tudo` (conserta tudo), folha `_f_r32b_d_danos.png`.
    - A chama já usava os PNG da arte, mas nascia no nó `brasa`, dentro do tacho: só a ponta aparecia pela boca e lia como provisório. Agora as línguas têm 1,1 m de largura e lambem os lados do tacho, e a brasa deixou de estourar em branco (laranja, energia 1,4). Folha `_f_r32b_n_fogo_3quadros.png`.
  - **N3:** o pontilhado amarelo era o decalque `mancha_maresia.png`; a maresia voltou à alga escura.
  - **N1:** a coca saiu até chegar casco e mastro.
  - **N2:** as pedras de borda ficam uma a cada ~3 m, giradas, de tamanhos diferentes, afundadas (na cheia só a espuma) e escurecidas.
  - **P29 (d, e):** pedras de limo miúdas nos lábios da vala e enrocamento no degrau leste do baixio.
  - **Grade da varanda:** não nascia no dragão nem no slime do M. A âncora fixa de 4,7 m media a folga pelo lado comprido (2,6 m), e qualquer prova perto do armazém a derrubava. Agora mede pelo lado fino.
  - **N5 e N8:**
    - casario perto em z 15 e o de longe em z 26;
    - o chão da rua tem mipmap, e o moiré sumiu;
    - uma laje só para o jogador na altura da lona impede subir nos caixotes debaixo do toldo.
  - **Lampião:** consertado, acende e fica reto (`_f_r32b_d_danos.png`).
  - **Mansão dragão M em 97,5%:**
    - Com o D072, o relógio quase não achava parede livre. Quando achava, atravessava a mesa de jantar da âncora (4,0; 2,4), e o robô perdia 22 s sem achar o prego.
    - Agora o relógio tem lugar fixo (parede leste, u 2,2), a mesa saiu dali, e nenhum dano de parede nasce sobre um móvel-dano de chão.
  - **Forja roubo M em 96,7%:** gaveta e cofre nasciam no mesmo canto, e o robô não tinha onde ficar de pé na frente do cofre. Agora há 0,6 m de passagem entre móveis-dano (menos no "junto", como a cadeira da mesa).
  - **Lote r5 da arte montado** (`conceito/rodadas/porto/r5/RELATORIO-ARTE.md`):
    - **Borda:** o trio `pedra_borda_g/m/p` em grupos espaçados (vão 1,5–4 m, uma g a cada ~8 m), giro livre, escala 0,85–1,15, pivô no patamar; m e p também nos lábios da vala e no degrau leste do baixio. A `pedra_limo` ficou só nos cantos. Espuma e anel refeitos, com alfa 0,65.
    - **Coca:** voltou como barco inteiro, em (20,6; 0; −4,5) e parada; na baixa assenta na lama. É cenário: a cerca de x 18 fecha o acesso e o convés fica a 1,2 m, longe do trapiche, então não ganhou colisão andável.
    - **Lampiões:** os de poste da rua e da praça ficam no estado consertado com a chama acesa. O dano de lampião acende o nó `chama` só consertado.
    - **Fundo:** casario de longe em card de 64 × 22 m em z 42. A praça ganhou pilhas de caixote, 3 barris (1 deitado), toldo, banca, 2 lampiões e a carroça, sem colisão (a cerca de z 7 fecha). Mipmap anisotrópico no chão da rua.
    - **Parede leste por fora:** `parede_2x3_maresia`, alternando com a lisa e a janela.
    - `empena` com moldura no óculo entrou com o reimport.
  - **Mansão:** a faixa do relógio fixo (parede leste, u 1,8–2,6) saiu das provas de parede; a prateleira nascia em cima dele.
  - **Porto, densidade:** dragão M e slime M passavam de 85%; ganharam `densidade_dragao` e `densidade_slime` (menos manchas e restos só no M).
  - **Robô, % do relógio, 0 erros:**

    | | Dragão | Roubo | Slime |
    |---|---|---|---|
    | Porto P | 79,7 | 76,6 | 74,4 |
    | Porto M | 83,8 | 81,7 | 71,1 |
    | Mansão P | 75,3 | 80,4 | 79,3 |
    | Mansão M | 84,7 | 77,0 | 74,3 |
    | Forja P | 71,5 | 79,2 | 76,2 |
    | Forja M | 69,7 | 62,9 | 77,7 |

    - Porto, Mansão e a Forja P e M fecham tudo.
    - Forja G: o dragão ainda deixa 15 abertas (o conserto do armário falha no robô, como no r31b P) e o slime 3.
    - Moinho: o slime G deixa 1 aberta.
    - Torre: deixa abertas como no r31.
  - `deco_livre`: OK com 154.947 provas e 0 falhas (Porto refeito: 20.591, 0 falhas). `dano_giro`: OK com 2.109 danos.
  - Capturas `_f_r32b_*.png` nos ângulos `q_*`/`n_*` do crítico; danos em `_f_r32b_d_danos.png`.
  - **Lição:** atribuir `Array.filter()` a um `Array[Dictionary]` aborta o `gerar_seed` em silêncio, e o contrato sai sem `trocar_danos`. Remova com `remove_at`.

- **r32: acabamento do Porto (D068–D073) com o lote r4 da arte montado; sem mecânica nova.** BUILD r32, `index.pck?v=b9cf34518c`.
  - **Lote r4 montado** (seção 3 do `conceito/rodadas/porto/r4/RELATORIO-ARTE.md`):
    - estrutura: pilar, viga, tesouras, empena, vergas, meia parede e a parede da porta da carroça num módulo só;
    - cerca de rampa na carreira;
    - os 7 danos trocados em 2 estados: `dano.gd` lê `estado_estragado`/`estado_consertado` e não pede `*_ok.glb`;
    - provas de fogo do Porto em 4 variantes (estopa, rede podre, corda alcatroada, caixote quebrado);
    - espinha, decalques de vinho e maresia;
    - versão molhada ou pingos no objeto de fogo devolvido pelo mar.
  - **Fogo e água:**
    - chama em 6 quadros na base do tacho, leito de brasa e fumaça da arte tingida (branca na cheia, cinza escuro na baixa);
    - espuma de borda deitada no passo da água, anel de espuma nas estacas;
    - pedras de enrocamento ao pé de todas as bordas retas.
  - **Mundo até o horizonte** (D071): rua que continua, casario em 2 filas, morro, 2 navios e a ilha. Conferido sem vazio de cima dos caixotes e pulando, nas duas marés.
  - **D072 nos 5 cenários:** a decoração é obstáculo de geração.
    - `deco_livre`: 154.592 provas, 0 falhas (antes 19.612 em 159.304).
    - `dano_giro`: OK com 2.091 danos.
  - **Regras novas de lugar:**
    - objeto solto não nasce em sala de rampa (`sem_objetos` na carreira);
    - as janelas do armazém ficam fora das provas de parede (P26);
    - no Moinho saiu a âncora junto da travessia do canal (com o D072 o roubo fechava o caminho);
    - `densidade_<ataque>` por cenário (roubo M e dragão M do Porto).
  - **Robô, % do relógio, 0 erros em todos:**

    | | Dragão | Roubo | Slime |
    |---|---|---|---|
    | Porto P | 79,7 | 76,8 | 74,8 |
    | Porto M | 81,0 | 81,6 | 85,0 |
    | Mansão P | 76,2 | 82,8 | 73,4 |
    | Mansão M | 97,5 | 72,9 | 71,0 |
    | Moinho P | 66,9 | 72,9 | 63,2 |
    | Moinho M | 57,3 | 59,7 | 59,7 |
    | Moinho G | 99,5 | 84,4 | 88,3 |

    - Porto, Mansão e Moinho terminam com 0 provas abertas.
    - Forja: P 70,2 / 78,2 / 76,2 e M 69,4 / 96,7 / 73,7. No G (56,9 / 84,6 / 82,9) o robô deixa provas abertas: 15 no dragão G, porque o conserto do armário falha (o mesmo do r31b P) e trava o guardar; 2 no roubo M e G, porque não chega ao lado de uma gaveta.
    - Torre: abertas em todas, como no r31 (limite do robô nos andares).
  - `porto_agua_x_moinho`: mar contra canal ΔH 20, ΔL* 1, falha. A cor do oceano não mudou.
  - Capturas `r32_porto_*` nos ângulos do crítico, em `evidencias/auditoria-placeholder/` (`_f_r32_porto_*.png`), mais `fogo`, `vazio` e `MNO`.

- **r31b: montagem do lote 2 da Mansão e o raso novo do Porto (sem mecânica nova).**
  - **Mansão:**
    - 3 janelas altas de 5,5 m (vão de luar) com cortina de veludo;
    - 6 candelabros com chama emissiva (sem omni nova);
    - 4 plaquinhas de funcionário na cozinha;
    - calçamento de paralelepípedo no pátio e uma carruagem parada junto do portão.
    - Entraram o parquet escuro, o espelho menor da lareira, as escadas em painel e a fachada de blocos grandes.
  - **Provas próprias da Mansão** (11, com modelo): prato, taça e bandeja (estante), castiçal e talher (aparador consertado), pasta de apólices (estante de pastas do escritório), bengala (bengaleiro), taça quebrada (jogar fora), pano, guardanapo e papelada (queimar).
    - O bengaleiro e a estante de pastas viraram lugares de guardar (nós `lugar_*`).
    - O robô agora para na frente da peça certa: o lugar guarda a normal dela.
  - **Artefatos da Mansão:** busto (slime), troféu (dragão) e apólice emoldurada (roubo). A plaquinha do dono vai no nó `etiqueta`.
  - **Consertos vivos da Mansão** (aparador, relógio, retrato): agora olham para fora da parede. O relógio aparecia de costas, e os lugares da prata ficavam dentro da parede.
  - **Porto:** o raso mais verde mede 151° no jogo; com isso, `porto_agua_x_moinho` passa (ΔH 37).

- **r31: fechar pontas antes do dono jogar (+ D067).**
  - **Comissão no Plano de Carreira (D067, CR-09):** um ramo "Folha", com a Rhonda, sobe a comissão de 10 para 11% (25 h) e 12% (45 h).
    - O simulador (`tools/gerar_pacing_r31.py`) recusou o 15%: as coroas paradas no contrato 30 subiam 39%, e elas ainda não têm destino.
    - A cota fica em 0,64.
    - O laudo mostra a porcentagem certa; conferido: 657 → 788 coroas com 12%.
  - **Robô:**
    - mirava a fornalha e clicava no mesmo quadro; a mira rápida contava como "arremesso com o mouse" e o resto saía de lado. Agora espera 0,12 s;
    - quando o objeto não encaixa de 1,25 m (lugar na ponta da estante), tenta de 0,85 m;
    - dá uma volta a mais no queimar e no guardar para o que o mar devolveu ou caiu da mão.
  - **Forja P de volta a 70–85%** com carga (resto ×1,5 e guardar ×1,3 só no P). Os 66,8% do dragão eram inflados por 8 s de robô preso numa mancha de parede.
  - **Contorno:** fora dos pregos; a casca sobe 5 cm em prova rasa.

- **r30: o Grudado (CR-06, ataque do slime), a Mansão vestida com o lote 1 e o contraste do Porto no sol.**
  - **Grudado:** no slime, todo pote do kit nasce preso numa poça de grude de 0,35 m (inclinado, afundado, 4 fios verdes). Duas saídas:
    - esfregar a poça (2,03 s medido);
    - ou segurar parado 0,60 s no pote e arrancar: ele vem para a mão e a poça rasga em 2 pedaços de gosma de metade do valor.
    - O pedido não muda. Clique curto: o pote estica 0,25 m e volta.
    - Ficha: "Stuck in goo. Scrub or rip." e 2 ícones (esfregão e mão puxando); a mão é placeholder meu de 16 px.
    - Carga do slime em fração: manchas ×0,6, restos ×2, potes ×0,6. A Mansão não dobra os restos, para manter os 25% de cruzamento da onda.
  - **Robô com 3 políticas de grude** (`--lab-grude=esfregar|arrancar|auto`) e com balde (junta e despeja). Na Forja: sem balde, esfregar ganha; com balde, arrancar ganha no P.
  - **Robô, parede atrás de móvel:** a mancha de parede atrás do barril da Forja deixava o robô preso 20 s (o ponto de pé caía dentro do barril). Agora ele anda ao longo da parede até achar chão livre. Uma pessoa sempre alcançou; não era defeito de geração.
  - **Mansão:**
    - montada com o kit de paredes, a faixa de cima, o caixotão, a laje do andar de cima, a fachada, o portão, os lampiões, o lustre, o bengaleiro, a estante de pastas e a água animada na pia;
    - relógio e retrato com estados;
    - o aparador-cristaleira é um conserto novo, que destrava o guardar da prata (como o armário da Forja).
  - **Porto no sol:**
    - contorno de destaque em borda dupla (escura e clara) como casca invertida;
    - o ícone do verbo ganhou 1 px de borda escura;
    - a maresia deitou na rampa (estava meio enterrada na carreira) e ficou alga escura.
  - **Lição:** o `grow` do material é em unidades da malha. A arte vem em pixels (escala 0,0625), então a casca de 2 cm virava 1 mm e não aparecia.

- **r29: a Mansão P e M (CR-08, `conceito/mansao-r2.md`) e as sobras do Porto, com o lote 3 do Porto.**
  - **Mansão:** salão de gala com escadaria, cozinha com pia corrida e monta-pratos, galeria e escritório no andar de cima (M), pátio. Portas de onda: o andar de cima abre quando o térreo esvazia (sineta, 3 s, porta corre). Ralos: lareira, pia e monta-pratos; o que não é resto volta à beira de quem jogou. G e a narrativa do Barão ficaram de fora; contrato com texto neutro.
  - **Robô:** a mancha de parede de 1,1 m parava em 82% porque a passada do robô só cobria ±0,3 m. Agora há uma 2ª passada mais alta só quando a 1ª não fecha (`lab/gerar_cenarios_r3.py`, `lab_tem("esfregando")`). Isso também consertou o slime M do Moinho, que acabava no relógio com 7 provas.
  - **Porto, lote 3:** piso de tábua no armazém e calçada na rua e no cais no lugar das caixas chapadas, guindaste, 3 cabeços, barris, 2 placas e 2 mastros de sinal de maré (bola içada na cheia, arriada na baixa). O estouro do piso caiu sem mexer na luz. A banca de peixe ficou fora.
  - **Achado:** a prova da banca do cais nascia atrás da caixa da banca de peixe. O robô do r28 terminava com ela aberta, e era isso que deixava o dragão M "bom". A âncora mudou de lugar.
  - **Ferramenta:** `--lab-sem-lote3` faz o "antes" do lote 3 na mesma câmera; `cap29.sh` (scratch) captura com posição, mira e maré.

- **25/11, arte do Porto, lote 3 (Forge, 0 creditos):** 8 pecas (piso_tabua_2x2, calcada_2x2, guindaste, cabeco, barril_porto, placa_carga, banca_peixe, mastro_sinal) e tabua do cais escurecida um passo. Medida no r28: piso estourava (p95 L* 100 na m_cais) por caixas chapadas do greybox; cheia e baixa mediam igual de dentro, dai o mastro de sinal (bola sobe na cheia). Ainda nao montado no jogo; entra no r29. Relatorio: `conceito/rodadas/porto/r3/RELATORIO-ARTE.md`.

- **25/11, arte da Mansao, lote 1 (Forge, 0 creditos, paleta A3ma):** 34 GLB do greybox P e M: salao de lambri verde com papel damasco e caixotao escuro, lareira de marmore (unico fogo), escadaria de 34,3 graus, cozinha de ardosia e azulejo com pia corrida e monta-pratos, quadro de campainhas, portas de onda, fachada, portao e lampiao. Consertos vivos (D049) com 2 estados: aparador-cristaleira (destrava o guardar), lustre com guincho, retrato do Barao, relogio de pendulo. Visto so em lineup (`--lab-luz=gala`, novo); montagem no r30. Relatorio: `conceito/rodadas/mansao/r1/RELATORIO-ARTE.md`.
- **25/11, Moinho, cal em faixas:** alternativa `moinho/r2/parede_alta_cal_faixas.glb` para o dono comparar com as manchas (`pesquisa/identidade-visual/rodada2/moinho_cal_manchas_x_faixas.png`).

- **26/11, arte da Mansao, lote 2 (Forge, 0 creditos):** janela alta de luar, cortina de veludo, candelabros, placas "Funcionario do Mes", carruagem, calcamento do patio; 11 provas proprias e 3 artefatos (trofeu, busto do Barao, apolice emoldurada). Medido no r30: salao com arco de matiz 52-55% (alvo 75-90%) por causa do parquet vermelho; parquet refeito escuro e de pouco croma. Escadas em painel almofadado, espelho da lareira menor, fachada mais calma (agitados 22% -> 13,5%). Montagem no r31b. Relatorio: `conceito/rodadas/mansao/r2/RELATORIO-ARTE.md`.
- **26/11, Porto, raso mais verde:** matiz da textura 170 -> 156 graus para separar do canal do Moinho; teste no jogo pendente (r31b).

- **26/11, playtest do dono no Porto (r31b), D068-D073:** jogabilidade aprovada, acabamento reprovado por placeholder. Keep: chao, movimento da agua, navios distantes. Critico isolado fez o inventario (`conceito/rodadas/porto/r4/INVENTARIO-PLACEHOLDER.md`): Porto 18 itens de gravidade 1, 9 de gravidade 2, 6 pontos de vazio, nota 52/100; Mansao 5/2, Moinho 3/2, Torre 1/2, Forja 0/3. Causas: magenta em prova de queimar sem GLB, danos sem giro para a normal da parede, `trocar_danos` apagando o modelo, fumaca em BoxMesh, forro tapando o telhado pronto, agua em dois planos retangulares.
- **26/11, arte do Porto, lote r4 (Forge, 0 creditos):** 29 GLB (provas de queimar com versao molhada, 7 danos em 2 estados, pilar, vigas, vergas, empena, parede da carroca, cerca de rampa, pedras de borda) e PNG de fogo, fumaca, espuma de borda deitada, fundo de terra (rua, casario, morro) e de mar (2 navios, ilha). Montagem no r32. Relatorio: `conceito/rodadas/porto/r4/RELATORIO-ARTE.md`.
- **26/11, arte do Porto, lote r5 (Forge, 0 creditos), resposta a reauditoria do r32 (72/100):** pedras de borda em 3 tamanhos, baixas, escuras e molhadas com limo (`pedra_borda_g/m/p`), para uso espacado no lugar da fila; espuma de borda e de anel finas e sem dentes; coca virou barco inteiro (casco, amurada, castelo, mastro, verga) no mesmo `coca_conves.glb`; lampiao estragado com braco caido e vidro rachado em vez da peca girada; segunda fileira do casario mais alta (card 64 x 22 m); chao da praca em blocos de 4 m contra o moire; `parede_2x3_maresia` para a parede leste por fora; oculo da empena com moldura de pedra. Visto so em lineup com sol 1,05; montagem pendente. Relatorio: `conceito/rodadas/porto/r5/RELATORIO-ARTE.md`.

- **26/11, placeholders da Mansao e da Forja (Forge, 0 creditos):** Mansao: 7 danos em 2 estados, fachada da ala da cozinha, paredes do andar de cima, fundo do patio em 4 camadas (muro com hera, ciprestes, telhados vizinhos, ceu de gala), agua da pia, taca de cristal, carruagem-berlinda, cortina azul; pedra da fachada do salao com fiada deitada. Forja: casca de fora da oficina, telhado de 2 aguas com chamine, meia-agua do deposito, bigorna velha no toco. Ferramenta nova: `lineup.gd --lab-cena=<json>`. Montagem no r34.
- **26/11, Porto, r5b (Forge, 0 creditos):** fumaca escura refeita (uma baforada irregular por quadro, meio transparente, no lugar das 4 bolas que liam como coluna de cruzes) e limo da `parede_2x3_maresia` com croma baixo. Adendo no relatorio r5.
- **26/11, arte do Moinho, lote placeholder (Forge, 0 creditos):** causa das caixas achada no `sala.gd`: lintel do arco do canal, pano sobre as janelas e lateral da escada eram `_caixa_visivel`; mezanino e tremonha tinham GLB, mas lisos; a casa nao tinha telhado. Pecas: `arco_canal`, `sobre_janela`, `escada_fecho`, `telhado_2m`, `empena_moinho` (novas) e `mezanino` e `tremonha` refeitos no mesmo arquivo (antigos em `antes/`). Estrutura escura com contraste (D062). 4 cartoes de fundo (trigal, arvoredo, colinas, rio). Visto em lineup e em cena de teste montada; montagem no jogo pendente. Relatorio: `conceito/rodadas/moinho/r-placeholder/RELATORIO-ARTE.md`.
- **26/11, arte da Torre, lote placeholder (Forge, 0 creditos):** 6 danos trocados em GLB de 2 estados (aro de latao, grade de ferro, bau de ferro, portinhola de ferro, suporte de latao, degrau de pedra; D046), `muro_patio_2m` para as 5 caixas do muro, `flor_magenta` e `flor_ciano` para as caixas rosa do Relogio de Flores, 3 cartoes de fundo (floresta, penhasco, serra) e textura de chao. Os danos so aparecem quando o `torre.json` ganhar a chave `modelo` de cada um (nao toquei em JSON). Relatorio: `conceito/rodadas/torre/r-placeholder/RELATORIO-ARTE.md`.
- **Ferramentas novas na Forge:** `ph_geo.py`, `ph_pinta.py`, `ph_gen.py`, `ph_fundo.py`, `ph_montagem.py`, `constroi_ph.sh` (registra em serie por causa da trava de registro com duas frentes) e `lineups_ph.sh`.

- **26/11, r35 publicado na 8124** a pedido do dono, com o modo passeio (D074).
- **26/11, arte, r2 do lote placeholder (Forge, 0 creditos), depois da auditoria r34:** Moinho: mezanino refeito outra vez (no jogo a estrutura ficava na altura dos olhos e virava bloco preto: borda fina, frestas, maos-francesas compridas, madeira mais clara), guarda-corpo com cruzes, `casca_2x3` e `casca_alta` para a face de fora das paredes (mesmo contrato da casca da Forja) e `telhado_celeiro` com oitoes no lugar da meia-agua emprestada. Torre: `teto_laboratorio` (abobada de nervuras em 12 gomos para o P e o M) e `estante_selo_giro` (a estante que gira era uma caixa; agora tem livros de um lado e verso almofadado do outro). Secao "r2" nos dois RELATORIO-ARTE.md de r-placeholder. Nada visto no jogo ainda.

- **26/11, r36 publicado na 8124** a pedido do dono (pecas r2 de Mansao, Forja, Moinho e Torre; luz de dentro da Forja P/M de volta ao r34).

- **26/11, r37b publicado na 8124** (Porto com as correcoes do passeio do dono; critico 83/100).
- **26/11, arte do Porto, lote r6 (passeio do dono no r36, D075-D078; Forge, 0 creditos):** telhado por dentro refeito para as madeiras se encontrarem (a linha da tesoura e a viga mestra furavam o ripado; as maos-francesas do pilar nao chegavam na viga) e madeira escura (`madeira_breu`); umidade subindo nas 6 paredes de cal; janela com umbral de pedra, caixilho grosso e vidro em pixel grande; cartoes da cidade redesenhados (reboco gasto, beiral, persianas, varais, toldos, fila recuada); casco da coca com tabuas e linha d'agua, mais `coca_berco` (lama e escoras); `borda_areia_4m/2m/lingua` para a aresta reta do patamar; lanternas com 4 vidros e telhadinho; gaivota (4 quadros) e golfinho (8 quadros). Tentativa de casco em 4 ou 5 fiadas nao coube no atlas. Relatorio: `conceito/rodadas/porto/r6/RELATORIO-ARTE.md`.
- **26/11, arte da Torre, passeio do dono no r36 (D085-D087, D090; Forge, 0 creditos):** `atanor.glb` virou fogao de alquimista (cupula de cobre, pescoco de cisne, retorta, fole, brasa em pixels) no mesmo contrato; `teto_cone` de ardosia com cata-vento e `teto_cone_colunas` para o G; escadas com piso de pedra clara, nariz e espelho escuro, mais `escada_patamar_mureta`; chao do patio com guias e relva; sebes com tufos nos encontros; flores refeitas com versao dormindo; ponteiro de relogio de torre e `relogio_numeros` (12 romanos); telescopio de latao em tripe; disco magico da D090 (Ø 1,2 m, nos `estado_apagado`/`estado_aceso`/`runa_nao`), `disco_pouso`, `disco_anel_luz.png`, `laje_terraco_vao` com o vao de 1,4 m. Relatorio: `conceito/rodadas/torre/passeio-r36/RELATORIO-ARTE.md`.
- **26/11, arte do Moinho, passeio do dono no r36 (D088; Forge, sem Meshy):** paredes e cal 2 passos mais escuras, escadas mais escuras e sacos/feno sem mancha branca por RETINTA da textura embutida (sem refazer modelo); `chao_lama` e `chao_lama_seca` no contrato do chao do quintal, sprite de borbulha (4 quadros); `arvoredo.png` em massas de folha; `ponte.glb` com cerca, `cerca_ponte_3m`, `cais_2x2`; `margem_barranco_4m/2m`; `esteio_moinho` (pilar de sustentacao por fora); `barreira_sacos` (isolamento de porta, D080/D081). Relatorio: `conceito/rodadas/moinho/passeio-r36/RELATORIO-ARTE.md`.
- **Ferramentas novas (regra 12, correcao que se repetiu):** `glb_retinta.py` (desce tons na propria rampa, tira ponto claro isolado, poe teto de luminancia, direto na textura embutida do GLB) e `glb_cores.py` (diz a que material/tom cada cor de um GLB pertence); `retinta_moinho_r36.sh`; `torre_passeio.py` e `moinho_passeio.py` (pecas diretas); `porto_vida.py`; `poe_glb.py`, `foto_montado_porto.sh`, `lineup_porto_avulso.sh`, `porto_montagem_telhado.py` (cenas de teste no lineup).

- **26/11, arte do passeio (Forge, 0 creditos):** Forja: parede de fora com reboco, fazenda em 3 camadas, vila e arvores menos cartoon, ceu novo, lampiao novo, carrinho refeito, isolamentos de porta. Mansao: lareira e espelho de luxo, lustre de cristal, moveis com veio e entalhe, janela alta, fachada com porta imponente, cozinha legivel, limusine e canteiros. D090: mesa de sinuca com 7 bolas e Sala de Bilhar completa. Montagem com o CR-11.

- **26/11, arte do passeio (Forge, 0 creditos):** Porto r6 (telhado com encaixe e madeira escura, umidade, janela, casario, casco pintado e berco de lama, borda de areia, lampioes, gaivotas e golfinho); Torre (fogao de alquimista, teto conico, escadas com mureta, jardim, flores acordada/dormindo, relogio com numeros romanos, disco magico e pouso, telescopio); Moinho (retinta de 15 pecas com ferramenta nova `glb_retinta.py`, lama com borbulhas, arvoredo, ponte com cerca, cais, barranco, esteios, barreira de sacos). Montagem na fila do r38.
- **26/11, Torre, adendo:** tubo do telescopio a 55 graus (elevacao da lua medida pelo programador), mesmo arquivo e pivo; escadas sem mureta no estilo novo deixadas prontas em `conceito/rodadas/torre/passeio-r36/prontas/` (fora do jogo, a espera da lista do programador); receita em `torre_escadas_prontas.py`.
- **27/11, arte para o r38 (Forge, 0 creditos):** Torre: 4 patamares de conexao das espirais sem mureta (pecas no mundo, `torre_patamares.py`) mais um generico, escadinha do atalho em arco (150 a 206 graus, 8 degraus), ponteiro do relogio refeito como gnomon em pe com faixa clara no chao; isolamentos de porta do CR-11 que faltavam (`torre/barreira_grade_selo.glb`, `porto/barreira_cordao.glb`). Moinho: tabua das paredes passa para a rampa do piso, um tom acima (3 passos na propria rampa juntavam os tons e foi descartado). Mezanino e tremonha a espera da confirmacao do programador. Nada visto no jogo.
- **27/11, Torre, z-fighting e disco (Forge, 0 creditos):** ferramenta nova `glb_zfight.py` mede z-fighting no GLB com o auditor da skill `godot-z-fighting` (mesmos numeros do jogo). Corrigidos `laje_terraco_vao` (0,95 para 0,011 m2), `patio_sebes` (0,58 para 0), a espiral suave sobre a laje do laboratorio (0,22 para 0) e a celula dobrada das espirais (0,13 e 0,09 para 0). Disco magico com runas grandes, dois aneis e fundo escuro para o emissivo; `disco_anel_luz.png` opaco (a borda de alpha 90 sumia no recorte). Nada visto no jogo.
- **27/11, Torre, laje do laboratorio:** muretas retas 6 mm mais altas no `torre_lajes.py` (aros coplanares com os das curvas, 0,28 m2 para 0); so a `laje_laboratorio.glb` foi regerada, versao anterior guardada em `passeio-r36/antes/zfight/`.
- **27/11, Torre, canteiros, portao e rebaixo:** `patio_canteiros` sem z-fighting (0,12 m2 para 0; cabeceiras 6 mm mais altas, terra termina dentro delas), `patio_sebe_portao` 6 mm mais baixo que as sebes, e rebaixo de 160 a 200 graus no parapeito do poco do terraco para o disco magico aparecer de longe (guia de 10 cm entre 2 pilaretes). Nada visto no jogo.

- **27/11, r39b publicado na 8124** a pedido do dono ("Publica o r39"): mesmo mapa P/M/G, arte do passeio, portas que abrem e porta ao vento, disco e z-fighting da Torre. Leva junto a interface da frente de UI.

- **27/11, r39c publicado na 8124** a pedido do dono: portas novas da Mansao e robo entregando o artefato antes do fim.

- **27/11, r39d publicado (teste do dono):** `?res=800` / `?res=960` na URL sobe a resolucao-base de 640x360 para comparar o pixelado; sem o parametro, tudo igual ao r39c.

- **27/11, r39e publicado (teste do dono):** `?aa=2|4` (MSAA) e `?mip=1|2` (texturas com mipmap) na URL; sem os parametros, igual ao r39d.

- **27/11, r39f publicado:** Forja de volta a ~57 fps (cache em `Sala.arte_guardar`) e pontos brancos do mar do Porto corrigidos (mipmap nas texturas de agua); testes `?aa`/`?mip`/`?res` mantidos.

- **27/11, r40 publicado (teste do dono):** `?look=1` aplica as dicas de look (D096): 3D na resolucao da janela com MSAA 4x, mipmap anisotropico, glow contido, entardecer frio so na Forja, nevoa de distancia, sombra de contato em faixas e manchas, dither Bayer na penumbra. Sem o parametro, igual ao r39f.

- **27/11, r41b publicado (teste do dono):** `?noite=1` (so na Forja; combina com `look=1`): lua como luz principal, ceu noturno e floresta em silhueta da arte, nevoa ate 48 m, fogo que ilumina a forja. No padrao: tocha consertada acende (D098) e sem contorno depois do conserto (D099).

- **27/11, r41c publicado:** retoque da noite da Forja (D100): sombras mais suaves, raios maiores, anel de pinheiros a 38-54 m, noite e ceu mais escuros. Grama em HD aguarda a arte.

- **27/11, r41e (Forja da noite fechada, sem publicar):** grama HD da arte no lugar do `campo_120m` (128 px por ladrilho de 4 m, `uv1_scale` 30, mipmap anisotropico); a rua da vila volta em faixa de `chao_caminho_hd` (z 27,2, ao longo de X, 4 mm acima da grama); sub-bosque de 613 pecas (`arbusto_escuro`, `toco`, `pedra_musgo`, 3 a 5 por pinheiro do anel, giro e escala 0,8-1,3, MultiMesh, sem colisao e sem sombra).
- **27/11, r42b (Moinho a noite, D101, sem publicar; no mesmo `?noite=1`):** ceu e mata de varzea da arte (`ceu_noite_moinho`, `mata_noite_*` em aneis a 36/46/60 m em volta de (0; -3), arvoredo e colinas de dia escondidos), lua sobre o rio (-30, 165, 0) com 2 cascatas ate 40 m (4 cascatas ate 100 m dobravam as chamadas: 5.093 para 3.253), grama de varzea HD em 132 x 132 m, riacho com a faixa da lua pintada e estendido ate z -42, sub-bosque de 36 pecas (tronco caido, moita de junco, arbusto, toco, pedra), lampioes com raio maior e menos energia, feixes de sol apagados, trigal e fundo sem luz puxados para o azul-noite. Correcoes: os cartoes repetidos do horizonte nasciam `@MeshInstance3D@N` e a noite so escurecia o primeiro (faixa amarela do trigal); o plano liso de fora (60 x 40 m, y -0,12) cobria a agua do riacho (y -0,25). Moinho a noite ~39 fps contra ~43 de dia (pck, sem vsync).

- **27/11, r42b publicado:** Forja a noite fechada (grama HD, rua, pecas entre as arvores) e Moinho a noite com a arte (ceu do reino, mata em 3 aneis, grama HD, agua com a lua, chao entre as arvores).
- **27/11, noite, retoque r42 (script e Forge, 0 creditos):** Moinho: os 3 cartoes de mata recortados (massas pequenas em galhos, vazios para o ceu, troncos visiveis, corpo azul-escuro, meio-tom no alto das massas). Forja: `fundo/muro_rua_8m.glb` refeito com relevo que pega o luar (capas em duas aguas, fiada e rodape em rampa, pedras salientes) e pedra um passo mais clara; mesmo contrato. Nada visto no jogo.
- **27/11, r42c (sem publicar):** o riacho do Moinho aparece de dia (o plano de fora de 60 x 40 m virou 3 pecas, aberto no rio enquanto ha agua); antes o rio era um canal verde liso. Forja recalibrada com 3 sementes (1, 20, 40) pela media, faixa de 70-85% do relogio.
- **27/11, r43 (Porto a noite, D103, sem publicar; `?noite=1`):** ceu do reino com a lua sobre o mar (azimute 15, elevacao 26), cartoes `_noite` da arte (casario com janelas acesas, morro, horizonte com farol aceso, ilha, navios), mar de noite da arte nos mesmos 4 quadros, faixa de reflexo da lua (`faixa_lua.gd`: quad de 24 x 96 m que segue o olho na direcao da lua, 4 quadros a 0,3 s, na altura da mare), lampioes de poste com luz de verdade, caldeira e armazem com raio maior, nevoa do mar de 22 a 95 m (o horizonte a 140 m fica fora). A mare continua legivel: bola do mastro vermelha acesa com lanterna que sobe e desce com ela, boia acesa fraca, marca das reguas acesa com uma luz no alto. Retoques: mata do Moinho recortada e muro da rua da Forja com relevo (reimport), e um rebote frio fraco no muro, que lia como bloco preto do quintal.

- **27/11, r43 publicado:** Porto a noite (D103) com ceu, cartoes com janelas acesas, mar noturno e reflexo da lua; mata do Moinho recortada; muro da Forja com relevo e luz fria; rio do Moinho visivel de dia; Forja recalibrada com 3 sementes.
- **27/11, r44 (sem publicar):** o robo so toca o sino depois de entregar o artefato (`lab_tem("artefato_pendente")`, ate 3 tentativas a mais de levar ao carro antes do sino); as medias de relogio dos 5 cenarios foram refeitas com 3 sementes. Torre e Mansao no `?noite=1` recebem so a luz da noite dos outros (D101): lua fria como luz principal com 2 cascatas ate 40 m e borda suave, luzes quentes com raio x1,4 e queda suave, nevoa de 22 a 90 m; cada um fica com o proprio ceu (estrelas e montanhas da Torre, ceu de gala da Mansao, com as estrelas piscando), comparados lado a lado com o ceu do reino (`--lab-noite-ceu=reino`).
- **27/11, r44, recalibragem com o robo entregando sempre (3 sementes, faixa 70-85%):** Forja toda na faixa; Moinho slime M x1,12 (66,8 para 80,2%), dragao G segue em 86,5% (ruido de layout, como no r39c); Torre slime M x0,88 (90,2 para 73,9%) e slime P x1,08 (68,8 para 70,6%); Torre roubo G fica em 87-95% e Mansao slime P em 69,7%: os multiplicadores nao mudam a contagem (poucas provas), testados e desfeitos. Porto e Mansao P/M na faixa. O Porto e a Mansao nao tem G (o robo caia na Forja).

- **27/11, r44 publicado:** Torre e Mansao com a luz da noite (lua fria, sombras suaves, luzes quentes com raio maior, nevoa); robo so encerra depois de entregar o artefato; faixa de tempo refeita com 3 sementes.
- **27/11, r44b (sem publicar):** Torre G, roubo: o bau do tesouro foi para o lado leste da biblioteca, perto da porta e do caminho ate a carroca (`tamanhos.G.barril` = [2,6; 1,9]; o obstaculo vai junto; `Sala.barril_pos`). Roubo G de 87-95% para 74,9% (3 sementes: 81,2/69,6/73,9); dragao e slime G seguem na faixa (81,2 e 83,5%). deco_dump refeito e deco_livre OK.

- **27/11, r44b publicado:** Torre G, bau do roubo perto da porta da biblioteca (roubo G 74,9% do relogio).
- **27/11, r45 (D104, sem publicar):** look e noite viram o padrao nos 5 cenarios (MSAA 4x, mipmap anisotropico, 3D na resolucao da janela, nevoa, sombra de contato, dither e a noite de cada cenario). `?look=0` / `?noite=0` (e `--lab-look=0` / `--lab-noite=0`) voltam ao teste antigo. As chaves visuais (look, noite, aa, mip) sairam do `Jogo.lab` para `Jogo.vis`: com `?look=1` o `lab` deixava de estar vazio e o jogo tratava o dono como laboratorio (captura do mouse, logs). A noite so vale dentro do cenario (titulo, escritorio, laudo e clausula nao mudam). O teste assentar ignora o que o look e a noite acrescentam (meta `so_visual`: faixas de contato, ceu, mata, pecas de chao, faixa da lua); com isso a noite fica igual ao dia no teste. Torre: obstaculos na borda do vao das espirais no laboratorio (as provas nasciam sobre ela: M de 115 para 9 falhas, G de 33 para 10).

- **27/11, r45 publicado (D104):** noite e look viram o padrao nos cinco cenarios; `?noite=0` e `?look=0` voltam ao dia para comparar.
- **27/11, r45b (sem publicar):** Torre G, o robo estourando o relogio. Causa 1: na galeria, a linha reta do topo da espiral ate a escadinha passava sob os degraus baixos da escadinha e o jogador ficava preso (55 s parado em (-2,6; 0,2)); a ligacao do atalho agora comeca por fora, em (-2,65; 1,41), e o robo ganhou recuo (sem progresso por 2,5 s, volta 0,7 s; na 3a vez pula o ponto). Causa 2: com o artefato ja na mao, o aviso de urgencia mandava "levar ao carro" de novo e o robo soltava o artefato na espiral (quebrava); a urgencia nao vale mais com o artefato na mao. Causa 3 (fica): o roubo G de uma semente leva a erva para o atanor pela espiral e ela prende na parede e cai no poco (98,9%); uma pessoa contorna. Torre G (3 sementes): dragao 85,0%, roubo 81,1%, slime 86,1%, todos entregues. Torre slime P: x1,1 nao muda a contagem (desfeito, 67,6%).

- **27/11, r45b publicado:** robo da Torre G sem ficar preso sob a escadinha e sem largar o artefato na espiral.
- **28/11, r45c (sem publicar):** Torre, galeria: rodape solido sob a escadinha (do piso da galeria ate o degrau, nos trechos com mais de 25 cm de vao), existe com o atalho fechado tambem; teste novo `vao_teste.py` anda e pula para baixo dela de 4 lados (M e G) e tenta sair: 0 presos. O r45b construia a colisao da rampa a partir dos pontos novos de aproximacao (rampa fora da arte); a rampa volta aos pontos originais (`via_rampa_ini`) e a aproximacao da rota passa por r ~ 2,9. Objeto carregado: a mao recua para antes da parede quando o jogador anda (raio do olho ate a mao) e o objeto preso volta para a mao a 0,9 m / 0,25 s (era 2 m / 0,4 s): a erva nao cai mais no poco. O recuo do robo (r45b) ficou desligado no padrao (atrapalhava a porta ao vento da Mansao). Torre (3 sementes): dragao P 79,8 / M 74,3 / G 82,8; roubo P 80,2 / M 70,9 / G 81,7; slime P 68,6 / M 68,1 / G 87,9; todos entregues, nenhum preso.

- **28/11, r45c publicado:** vao sob a escadinha da Torre fechado (0 presos em 256 tentativas), rampa da escadinha corrigida (erro do r45b), objeto carregado nao fica mais preso atras de quina (todos os cenarios).
- **28/11, r45d (sem publicar):** artefato largado perto da carroca. Nao era mira do robo: na Forja M e P a carroca fica na porta (D080) e de dentro nao se chega a menos de ~1,35 m do centro dela, fora da area de entrega (1,3 m); quem joga soltava encostado na carroca e nao contava (e o artefato podia quebrar na queda). Agora o artefato largado (nao arremessado) a ate 2,3 m do centro e abaixo de 1,8 m e puxado para dentro e entregue (`Local.puxar_para_carroca`). Robo, 5 cenarios x 3 sementes: todos os artefatos entregues, menos um (Torre slime M, semente 40: um objeto carregado bateu no artefato no chao do laboratorio a 3,9 m/s e ele quebrou, a regra de quebra); 12 puxoes, todos na Forja.

- **28/11, r45d publicado:** artefato largado a ate 2,3 m da carroca e puxado para dentro e entregue (na Forja P/M, com a carroca na porta, nao se alcancava a area antiga de 1,3 m).
