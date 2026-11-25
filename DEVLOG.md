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
