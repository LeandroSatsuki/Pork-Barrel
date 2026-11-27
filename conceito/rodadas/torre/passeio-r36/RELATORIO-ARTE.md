# Torre, arte do passeio do dono no r36 (D085 a D087)

26/11. Forge e scripts diretos, 0 créditos de Meshy (não precisei do Meshy para o fogão nem para o telescópio; nada novo no `custo.md`).
Estado: **construído e visto em lineup com `--lab-luz=noite`; não montado no jogo, não jogado por uma pessoa.** Nada é "aceito": só o dono.
Não toquei em `game/scripts` nem em JSON.

Print do dono: `dono_01.png` (a fornalha). Peças em `game/assets/modelos/torre/`. Os GLB que troquei estão guardados em `antes/` nesta pasta (escadas, pátio) e em `conceito/rodadas/torre/r-placeholder/antes/` (atanor, telescópio, ponteiro).

## Resumo: o que entra sozinho e o que pede uma linha do programador

| Item | Entra sozinho (mesmo arquivo e contrato) | Pede montagem |
|---|---|---|
| 1 Fogão de alquimista | `atanor.glb` | nada |
| 2 Teto pontudo | | **`teto_cone.glb`**, **`teto_cone_colunas.glb`** (novas) |
| 3 Escadas | `escada_espiral_mureta`, `escada_espiral_08_mureta`, `escada_espiral_suave_mureta`, `escada_enchimento` | **`escada_patamar_mureta.glb`** (nova, conexão) |
| 4 Jardim | `patio_chao`, `patio_sebes`, `patio_sebe_portao`, `jardim/flor_magenta`, `jardim/flor_ciano`, `jardim/relogio_ponteiro` | **`jardim/flor_magenta_dormindo`, `jardim/flor_ciano_dormindo`, `jardim/relogio_numeros`, `jardim/sebe_remate`** (novas) |
| 5 Disco mágico (D090) | | **`disco_magico.glb`, `disco_pouso.glb`, `disco_anel_luz.png`, `laje_terraco_vao.glb`, `parapeito_vao_disco.glb`** (novas) |
| 6 Telescópio | `jardim/telescopio.glb` | nada |

## 1. Fornalha vira fogão de alquimista

`atanor.glb` refeito no **mesmo contrato** (corpo de 1,0 x 2,16 x 1,0 m; a prateleira da retorta sai até x -0,66; pivô no centro da base, boca em +Z, nó `boca` em (0; 0,475; 0,475)): nada muda no código.
- soco oitavado e corpo em tambor de **pedra** em fiadas (um passo mais clara que a parede, para destacar), duas cintas de **latão**;
- **boca em arco** com moldura de latão, grelha de ferro e leito de **brasa em pixels**: carvão escuro em cima, brasa viva no fundo do leito, câmara escura atrás. Saiu o retângulo amarelo chapado;
- **cúpula de cobre** de alambique com capitel e azinhavre discreto, **pescoço de cisne** que desce até uma **retorta de vidro** com licor numa prateleira de ferro;
- **fole** de couro do lado e 2 **frascos** no soco.

Para a luz: a brasa da textura não é emissiva. Se o jogo ligava emissão na face amarela antiga, agora o melhor é a `OmniLight` quente que já existe na boca; a brasa pintada dá a leitura.
Evidência: `lineup_atanor.png` (novo e antigo).

## 2. Teto pontudo no topo da torre

- **`teto_cone.glb`**: cone de ardósia de 10,6 m de boca e 6,4 m de altura, levemente em sino, 12 gomos com cumeeiras claras, cornija de pedra sob o beiral, ponta de latão com esfera, haste, **cata-vento em seta** e **estandarte** bordô. Por baixo o forro é de tábuas escuras em leque. Topo do cata-vento a 8,3 m do beiral. Pivô no eixo, na linha do beiral.
- **`teto_cone_colunas.glb`** (só para o G): 6 colunas oitavadas de pedra com base, anel de latão e capitel, de pé no parapeito, e a viga em anel. Pivô no eixo, no piso do terraço.

**Onde vai:**
- **P e M:** `teto_cone` em (0; 8,0; 0), em cima da parede. A abóbada do laboratório (`teto_laboratorio.glb`, r2) fica dentro dele: por dentro vê-se a abóbada, por fora o cone.
- **G:** `teto_cone_colunas` em (0; 8,0; 0) e `teto_cone` em (0; 12,45; 0). O terraço continua aberto para o céu pelos lados, entre as colunas (o telescópio aponta por ali); visto do terraço, por cima fica o forro de madeira.
- Sem colisão nova, a não ser as 6 colunas no parapeito (raio 4,6), que ficam fora da área de andar.

Evidência: `lineup_teto_cone_fora.png` (cone sobre as colunas) e `lineup_teto_cone_baixo.png` (visto de baixo).
Dúvida que é do dono ou do coordenador, não minha: no G o céu de estrelas visto do terraço fica tampado no zênite pelo cone. Se o Relógio de Flores ou o segredo do telescópio precisarem do céu de cima, use o cone só no P e no M.

## 3. Escadas

**O que o dono viu:** escadas confusas, misturando com a parede. Causa de arte: piso do degrau, espelho, mureta e parede eram a mesma pedra azul.

Refiz os 3 módulos de espiral com mureta e o enchimento, **nos mesmos arquivos, com os mesmos nós `base` e `topo`** (script `torre_passeio.py`, em cima do `torre_lajes.py`):
- **piso do degrau em pedra clara** ("pedra de luar"), em lajes grandes;
- **nariz saliente** claro, 5 cm de espessura, que avança sobre o espelho;
- **espelho escuro**, com sombra debaixo do nariz;
- a mureta continua de pedra azul com aro (é ela que deve se parecer com a parede).

**Peça de conexão nova: `escada_patamar_mureta.glb`**: patamar plano de 22,5 graus, mesma largura (r 3,55 a 4,45) e mesma mureta, nós `base` e `topo` na mesma altura. Vai entre dois lances, ou no topo de um lance antes da laje, **na mesma posição e giro de um módulo de espiral** (é um módulo que sobe 0).

Não mexi em: `escada_espiral.glb`, `_08`, `_suave` (as versões sem mureta, da Forge), `escadinha_atalho*`, `galeria`. Quando o programador listar o que falta, faço no mesmo padrão (piso claro, nariz, espelho escuro). A colisão e as "barreiras placeholder" são do programador.
Evidência: `lineup_escada.png` (novo com piso claro, antigo, patamar).

## 4. Jardim

**Chão do pátio (`patio_chao.glb`, mesmo arquivo, mesmo retângulo):** relva escura no lugar da terra lisa; caminho de lajes da porta com **guia clara** dos dois lados; **anel do relógio com guia clara por dentro e por fora** (lê como mostrador mesmo sem os canteiros); passeio de lajes junto dos 3 muros. Evidência: `montado_patio_chao.png`.

**Sebes (`patio_sebes.glb`, `patio_sebe_portao.glb`, mesma planta):** **tufos de topiaria em todos os encontros e pontas** (onde o muro de folha acabava em corte reto), 22 cm mais altos que a sebe; e a folhagem ganhou **massas**: a mesma folha miúda das sebes do jogo, com uma onda larga que clareia um tom nas massas e escurece um tom nos vãos. Tirei o ponto claro solto de 1 px (cintilava de longe). Tentei antes uma folhagem toda em moitas redondas e descartei: lia como bolinhas e não casava com as `sebe_aberta`/`sebe_fechada` que continuam no jogo.
**`jardim/sebe_remate.glb`** (nova, 0,7 x 1,35 m): o mesmo tufo como peça solta, para o programador pôr onde ainda sobrar ponta reta (por exemplo nas pontas de `sebe_aberta`/`sebe_fechada`).

**Flores ("texturas muito ruins"):** `jardim/flor_magenta.glb` e `jardim/flor_ciano.glb` refeitas, maiores (corola de 0,34 m, 0,62 m de altura; o botão dormindo chega a 0,72 m) para a textura caber: 6 pétalas largas em ponta e 6 menores por dentro, miolo alto claro, cálice, 3 folhas em lança com nervura. A corola continua no nó **`petalas`**.
**Dormindo:** `jardim/flor_magenta_dormindo.glb` e `jardim/flor_ciano_dormindo.glb`, a mesma planta com um **botão fechado** em gota e 4 sépalas. Para dormir, troque o GLB (ou a visibilidade) em vez de encolher a corola: o botão lê "fechada" de longe, a corola encolhida lia "flor menor".
Não refiz `planta_a..e` (as do Meshy, do terraço/pátio); se "flores bugadas" for delas, preciso de um print.

**Ponteiro do relógio:**
- `jardim/relogio_ponteiro.glb` refeito no mesmo contrato (deitado, do centro para +X, 1,6 m; o contrapeso em meia-lua sai 0,63 m para -X, e a peça vai de y 0,02 a 0,12): ponteiro de relógio de torre em latão, com cubo torneado, contrapeso em meia-lua, losango vazado com esmalte bordô e ponta em lança com nervura.
- **`jardim/relogio_numeros.glb`** (nova): os **12 números romanos** em marcos baixos de pedra clara, tombados 20 graus para fora, no raio 1,82 (logo depois do aro de 1,6 m), com os algarismos em traços de latão; o XII é maior. Pivô no centro do relógio, XII em -Z, sentido horário visto de cima. Vai no mesmo ponto e giro do `relogio_flores`. É isto que faz ler "relógio" de cara.

Evidência: `lineup_flor_r2.png`, `lineup_relogio.png`, `montado_sebes.png`, `lineup_sebe.png` (remate, sebe do jogo, portão novo).

## 5. Portal de descer vira disco mágico (D087, aprovado na D090; medidas do `conceito/torre-r4.md`, seção 5)

| Arquivo | O que é | Onde vai |
|---|---|---|
| `disco_magico.glb` | o disco: **Ø 1,2 m, 0,18 m de espessura**, pedra azul em 12 lados com chanfro, cinta de latão, cristal no centro | pivô no centro da face de baixo. No alto: (-1,8; 8,0; 0,0). Embaixo: (0,9; 0,0; 5,8) |
| `disco_anel_luz.png` | o anel de luz debaixo do disco: 64 x 64, recorte de alfa, 3 faixas de latão e 12 raios | quad deitado de **1,3 x 1,3 m**, 3 cm abaixo do disco, sem luz (unshaded) e emissivo |
| `disco_pouso.glb` | anel de pouso: **Ø 1,4 m**, pedra com runas gastas e juntas, 2 cm de espessura | no pátio, centro em (0,9; 0; 5,8), em y 0 (o topo fica a +2 cm; para os +1 cm do conceito, afunde 1 cm) |
| `laje_terraco_vao.glb` | a laje do terraço **inteira**, igual à `laje_terraco.glb`, mas com o **vão de 1,4 m** no parapeito sul, 2 batentes (pilaretes mais grossos, 1,3 m) e soleira de pedra clara | no lugar da `laje_terraco.glb` (mesma origem: eixo da torre, y do mundo) quando o disco entrar |
| `parapeito_vao_disco.glb` | só os 2 batentes e a soleira, no mundo | alternativa: se o parapeito for cortado por código, isto veste o vão |

**Os 3 nós do disco** (irmãos, um por vez visível): `estado_apagado` (runas escuras, quase só relevo), `estado_aceso` (runas na cor do latão: ligue a emissão nas malhas deste nó) e `runa_nao` (as mesmas runas em vermelho, para quem carrega o artefato). O aro de runas é uma coroa de r 0,36 a 0,56 no topo; cada nó tem a sua, 3 mm uma acima da outra, para não brigarem de profundidade.

**O vão:** o disco sai por (0,9; 8,3; 5,8), ou seja, a 81,2 graus do eixo; no raio do parapeito (4,65 m) 1,4 m são 17,25 graus, então o vão vai **de 72,6 a 89,8 graus**. Os batentes ocupam 2,6 graus de cada lado. A colisão do parapeito nesse trecho é do programador.

O `disco_magico.glb` que eu tinha feito antes da D090 (1,4 m, sem estados) foi substituído por este, no mesmo arquivo.

Evidência: `lineup_disco.png` (os 3 estados e o pouso), `montado_vao_parapeito.png` (o vão visto do terraço).

## 6. Telescópio (D086: é obstáculo e aponta para a lua)

`jardim/telescopio.glb` refeito (o antigo era um tubo liso num cavalete): tripé de 3 pernas de madeira escura com sapatas e travessas, coluna com cubo, garfo de latão, **tubo em 3 seções** (ocular, corpo forrado de couro bordô, objetiva com para-sol), luneta buscadora, ocular em cotovelo e contrapeso. 1,9 x 2,6 x 1,0 m, pivô no centro do tripé; o tubo sobe 38 graus para **+X**.
- **Apontar para a lua:** gire o GLB em Y até o +X dele olhar para o azimute da lua. A elevação é fixa em 38 graus; se a lua do céu estiver muito mais alta ou baixa, eu refaço com o ângulo certo (me diga a elevação).
- Colisão: cilindro de raio 0,65 m e 1,3 m de altura no tripé resolve; o tubo passa por cima da cabeça.

Evidência: `lineup_telescopio.png`.

## O que ficou fraco

- **Nada visto no jogo**; a luz do lineup de noite não tem o atanor nem as velas.
- **Escadas:** só os módulos com mureta e o enchimento. As peças da Forge sem mureta e a escadinha do atalho continuam com a pedra da parede.
- **Teto no G:** depende da decisão sobre o céu do terraço (acima).
- **Números do relógio:** traços de 2 cm; a mais de 8 m viram ponto de latão (o marco de pedra continua lendo).
- **Disco:** runas em textura a 64 px/m (traços de 1,5 cm); o estado apagado quase não mostra runa, de propósito. O anel de luz é PNG de 64 px para 1,3 m: de perto o recorte é em pixel grande.
- I1 a I10 não medidos.

## Reproduzir

Na raiz da Forge (`E:\Pixel Art\noct-asset-forge-3d-bb-v2`):
- `bash projects/frame-and-deny-jam/constroi_ph.sh ph_to_atanor ph_to_teto_cone ph_to_teto_colunas ph_to_disco ph_to_disco_pouso ph_to_telescopio ph_to_ponteiro ph_to_numeros ph_to_sebe_remate ph_to_flor_magenta ph_to_flor_ciano ph_to_flor_magenta_d ph_to_flor_ciano_d`
- Escadas, chão e sebes: `py -3.12 projects/frame-and-deny-jam/scripts/torre_passeio.py <saida>` e copiar os GLB para `game/assets/modelos/torre/`.
- Fontes: `scripts/ph_geo.py`, `ph_pinta.py`, `ph_gen.py`, `torre_passeio.py`. Não editei `torre_*.py` nem `jardim_geo.py`.

---

## Adendo (26/11, depois da medida do programador)

- **Telescópio a 55 graus.** A lua do céu da Torre está a ~55 graus de elevação; o tubo subia 38. `jardim/telescopio.glb` refeito no mesmo arquivo e pivô, com o tubo a **55 graus para +X** (o giro de -60 graus em Y do jogo continua valendo). A peça ficou mais alta e mais curta: 1,47 x 2,84 x 0,97 m (antes 1,9 x 2,6). O cilindro de colisão de raio 0,65 m continua servindo. Evidência: `lineup_telescopio.png`. Não visto no jogo.
- **Escadas sem mureta, deixadas prontas fora do jogo.** Em `prontas/` nesta pasta: `escada_espiral.glb`, `escada_espiral_08.glb` e `escada_espiral_suave.glb` no mesmo estilo (piso de pedra clara, nariz, espelho escuro), na mesma caixa das atuais (r 3,55 a 4,45; 22,5 graus) e com os nós `base` e `topo`. **Não estão em `game/`**: as atuais são peças da Forge de outra frente e eu não sei se o jogo ainda as usa onde há mureta; quando a lista do programador chegar, é copiar.
- **Escadinha do atalho e outras:** a receita do degrau está em `scripts/torre_escadas_prontas.py` (`degrau_estilo`: corpo com espelho escuro até 5 cm do topo, laje clara de 5 cm com nariz). Serve para qualquer degrau em cunha; para lance reto preciso das medidas da lista.

---

## Adendo 2 (27/11): lista do programador (patamares, escadinha do atalho) e isolamentos de porta do CR-11

Estado: visto em lineup; **não visto no jogo**. Nada "aceito". Não toquei em `game/scripts` nem em JSON. 0 créditos.

### Patamares de conexão das espirais sem mureta

Todos em `game/assets/modelos/torre/`, no estilo das escadas (piso de pedra clara com borda de nariz, corpo escuro de 20 cm), raio 3,55 a 4,45 como os módulos.
**Pivô e giro: todos saem NO MUNDO. Pivô no eixo da torre, na origem; ponha em (0; 0; 0), giro 0.** A altura e o ângulo já estão na peça (como as lajes).

| GLB | Junta da lista | Arco (graus) | Altura do piso | Por que esse arco |
|---|---|---|---|---|
| `escada_patamar_s1_topo.glb` | s1 topo θ184, y 2,4 | 174,0 a 184,0 | 2,412 | a s1 tem 3 módulos de 22,5 a partir de 106,5 e acaba em 174; até 184 faltava chão |
| `escada_patamar_s2_base.glb` | s2 base θ10, y 2,4 | 354,0 a 370,0 (= 10) | 2,412 | do patamar da galeria (10) até o pé da s2 (354) |
| `escada_patamar_s2s3.glb` | s2 topo θ-118,5, y 4,0 **e** s3 base θ236, y 4,0 | 236,0 a 241,5 | 4,012 | -118,5 é 241,5: as duas juntas são o mesmo trecho de 5,5 graus, então é uma peça só |
| `escada_patamar_s3_topo.glb` | s3 topo θ146, y 8,0 | 144,5 a 146,2 | 8,012 | o que falta entre o topo da s3 e a laje do terraço (que começa em 144,5) |
| `escada_patamar.glb` | genérico | 0 a 10 | 0,012 | para outra junta: ponha em (0; y; 0) com giro Y = -ângulo de início (a mesma conta dos módulos) |

- **O piso fica 1,2 cm acima da cota**, de propósito: a laje do laboratório já cobre de 235 a 245 graus no raio da espiral, e um piso na mesma altura brigaria de profundidade com ela. É um ressalto de 1,2 cm, que o corpo sobe sem sentir.
- Sem mureta, como pedido. Sem colisão própria (a do jogo vale).
- Conferi os arcos lendo `espirais` no `torre.json` e as máscaras de `torre_lajes.py`; **não conferi no jogo**. Se algum módulo estiver espelhado de outro jeito, o arco muda e eu regero (é 1 linha em `scripts/torre_patamares.py`).

### Escadinha do atalho

`escadinha_atalho_arco.glb` refeita no **mesmo contrato da antiga** (pivô no eixo, piso da galeria: (0; 2,4; 0), giro 0; a antiga está em `antes/`):
- arco de raio 1,6 a 2,4 (largura 0,8 m, eixo em r 2,0), de **150 a 206 graus**, subindo 1,6 m (2,4 a 4,0) em **8 degraus de 7 graus e 0,2 m**;
- maciça até o piso da galeria (antes era uma escada de marinheiro vazada), piso claro com nariz, espelho escuro; nós `base` (r 2,0; 150; y 0) e `topo` (r 2,0; 206; y 1,6);
- **sem corrimão**: a estante-selo fica colada no pé e a mureta do laboratório na chegada; um corrimão ali atrapalha.
- A `escadinha_atalho.glb` (a reta, da Forge) não foi tocada; se o jogo ainda a usa em algum tamanho, me avise.

Evidência: `lineup_escadinha_patamar.png` (escadinha nova, a antiga ao fundo, e o patamar da base da s2).

### Isolamentos de porta (CR-11)

| GLB | Cenário | O que é | Tamanho | Onde vai |
|---|---|---|---|---|
| `torre/barreira_grade_selo.glb` | Torre | grade de ferro batido: 2 montantes com pinha de latão em sapatas de pedra, 7 barras com lança, 2 travessas, corrente em X e o **selo** (disco de latão com lacre bordô e runa) | 1,3 x 2,0 x 0,3 m | pivô no centro da base, no meio do vão (até 1,1 m), selo (+Z) para o lado de onde o jogador chega |
| `porto/barreira_cordao.glb` | Porto | **cordão com boia e placa**: 2 estacas baixas com fita vermelha em sapata, 2 cabos com barriga, boia vermelha e branca pendurada e placa de tábua com moldura vermelha e X de breu | 1,6 x 1,05 x 0,3 m | pivô no centro da base, no meio do vão (até 1,3 m), placa (+Z) para o jogador |
| `moinho/props/barreira_sacos.glb` | Moinho | sacos empilhados com tábua (já entregue) | 1,32 x 0,91 x 0,62 m | idem |

O cordão do Porto tem 1,05 m de altura: lê "fechado", mas não tampa a vista do vão como a grade e os sacos. Se o CR-11 pedir que não se veja o outro lado, ele não serve sozinho.

Evidência: `lineup_barreiras.png`.

### Relógio de flores: o ponteiro agora é um gnômon em pé (auditoria r38: "lê como sol")

`jardim/relogio_ponteiro.glb` refeito no **mesmo arquivo e mesmo contrato** (pivô no centro do relógio, aponta para +X, gira em Y; nada muda no jogo):
- **De pé:** lâmina triangular de ferro quase preto, **0,85 m de altura no eixo** descendo até 0,2 m na ponta (1,7 m), com fio de latão no dorso, espigão de latão no topo e cubo de pedra na base. O anterior era uma seta de latão deitada, que de pé sumia no canteiro.
- **De cima:** debaixo da lâmina vai a "sombra clara": uma faixa de pedra de luar no chão, do centro até **1,74 m** (o pé dos números), com ponta em seta. De cima lê risco escuro sobre faixa clara apontando uma hora; os raios iguais que faziam o conjunto ler "sol" não existem nesta peça.
- A faixa clara é geometria pintada, não sombra de luz: gira junto com o ponteiro e não depende do sol do cenário.
- Sem colisão própria. A lâmina tem 4,4 cm de espessura: de frente (olhando ao longo do ponteiro) ela afina, e quem lê é a faixa do chão.

Evidência (lineup de noite, anel + ponteiro girado 35 graus + números): `lineup_relogio_gnomon_cima.png` e `lineup_relogio_gnomon_pe.png`. **Não visto no jogo.**

Fraco e dito: na vista de cima a faixa clara fica em parte debaixo da lâmina (aparece mais de um lado, conforme a câmera); se no jogo ainda não ler, o próximo passo é alargar a faixa (hoje 0,32 m na base) ou clarear os números do lado apontado, que é do programador.

O "selo" pedido para a trava da Torre está na `barreira_grade_selo.glb` (tabela acima).

---

## Adendo 3 (27/11): z-fighting dentro das peças e disco mágico mais forte à noite

Estado: medido no GLB e visto em lineup; **não visto no jogo**. Mesmos nomes e contratos. 0 créditos. Não toquei em `game/scripts` nem em JSON.

### Z-fighting

Medi com a mesma régua do programador (o `audit.mjs` da skill `godot-z-fighting`: 2 mm, 0,2 grau, mesmo lado visível), direto nos GLB, com uma ferramenta nova na Forge: `scripts/glb_zfight.py` (GLB, com posição, giro e espelho como no jogo, para o JSON do auditor) e `scripts/zfight_resumo.py`. Os números de antes batem com os do programador.

| Par | Antes | Depois | Causa | Correção |
|---|---|---|---|---|
| `laje_terraco_vao` (dentro) | 0,95 m² | 0,011 m² | as pontas do parapeito terminavam no mesmo plano das pontas dos batentes do vão (0,81 m²); a soleira clara ficava na mesma cota da laje (0,13 m²) | o parapeito entra 1 grau dentro dos batentes; a soleira sobe 8 mm e entra 0,5 grau por baixo deles |
| `patio_sebes` (dentro) | 0,58 m² | 0 | nos encontros, o topo e a aba das sebes retas ficavam no plano das curvas | as retas ficaram 6 mm mais altas (os tufos já cobrem o encontro) |
| `laje_laboratorio` x `escada_espiral_suave_mureta` | 0,22 m² | 0 | o último degrau da espiral chega na cota 4,0 por cima da laje (de 241,5 a 245 graus) | o piso claro da suave sobe 8 mm (nas duas versões: `escada_espiral_suave.glb` e `_suave_mureta.glb`) |
| `escada_espiral` e `escada_espiral_08` (dentro, não estava na lista) | 0,13 e 0,09 m² | 0 | a célula da divisa entre dois degraus entrava nos dois (face de baixo dobrada, vista por baixo no lance do terraço) | divisa meio-aberta, nas versões com e sem mureta |

- `parapeito_vao_disco.glb` recebeu a mesma soleira (0 achados).
- Conferi a montagem inteira (3 lajes, as 3 espirais nas posições do `torre.json`, os 4 patamares), com e sem mureta: das minhas peças sobra só o 0,011 m² da laje do terraço.
- **O que sobra e não é meu:** `laje_laboratorio.glb` tem 0,28 m² (aro x aro) e 0,022 m² dentro dela, e as três lajes têm lascas de 0,0002 m² cada. Vêm do gerador das lajes (`torre_lajes.py`, de outra frente); não mexi. Na versão com mureta sobra 0,007 m² entre o aro da mureta da suave e o da laje do laboratório.
- Faces opostas coladas (junções de sólidos, que o auditor só manda revisar) continuam: 0,36 m² na laje do terraço e 1,07 m² nas sebes. Não disputam profundidade com o culling ligado.
- A soleira e o piso da suave ficaram com 8 mm de ressalto. O corpo sobe sem sentir; se a colisão do jogo acusar, baixo para 4 mm.
- Anteriores em `antes/zfight/`.

### Disco mágico

O jogo usa o albedo como emissivo, então o que acende é o contraste claro/escuro da textura. Antes: 12 runas de 9 cm com traço fino numa coroa de 20 cm sobre fundo médio; à noite sobravam pontos amarelos.

- **`disco_magico.glb`** (mesmos nós: `estado_apagado`, `estado_aceso`, `runa_nao`, `cristal`; mesmo tamanho e pivô):
  - a coroa das runas vai de r 0,21 a 0,565 (era 0,36 a 0,56); o miolo encolheu para r 0,2;
  - runas de **22 x 10 cm** com traço de 2 texels, uma por gomo;
  - **dois anéis cheios** de 2 texels (r 0,23 e 0,545) e marcas radiais entre as runas;
  - aceso: runa no latão mais claro, anéis um tom abaixo, **fundo quase preto** (o emissivo não levanta o fundo junto); "não": vermelho um tom mais claro, mesmo fundo;
  - cristal um pouco maior.
- **`disco_anel_luz.png`** (mesmo arquivo, 64 x 64): o material recorta o alpha, e a borda que sobra por fora do disco (o disco tem r 0,6 num quadrado de 1,3 m) tinha alpha 90, ou seja, **sumia**. Agora é tudo opaco ou vazio: halo de 3 px por fora do disco, faixa larga com 12 raios por baixo (aparece quando o disco sobe).
- Para o programador: o halo por fora do disco só tem 5 cm porque o quadrado tem 1,3 m. Se quiser halo maior, aumente o quadrado para 1,6 m (a textura estica junto; me avise para eu redesenhar a proporção). `disco_pouso.glb` não mudou.

Evidência: `lineup_disco_forte.png` (de noite, sem emissivo: aceso de antes, aceso novo, "não" novo, apagado novo). Com o emissivo do jogo as runas acesas vão para o latão quente; no lineup, sob a luz azul, saem quase brancas.

### Adendo 3b (27/11): `laje_laboratorio.glb`, com autorização do coordenador

- Os 0,28 m² (aro x aro) eram os aros das 3 muretas retas do laboratório (em z -0,4) no mesmo plano dos aros das muretas curvas que elas cruzam, em cima e embaixo. As retas ficaram **6 mm mais altas** (1 linha no `torre_lajes.py`). **Depois: 0.**
- Regerei só a `laje_laboratorio.glb`; as outras peças desse gerador não foram trocadas. Versão anterior do script e do GLB em `antes/zfight/` (`torre_lajes_antes_27-11.py`).
- Montagem inteira da Torre (lajes, espirais, patamares), com os arquivos do jogo: sobram só lascas do gerador de lajes (0,022 m² no laboratório, 0,011 no terraço, 0,0001 na galeria) e, na versão com mureta, 0,007 m². Não visto no jogo.
- Mezanino e tremonha do Moinho: confirmados no jogo pelo programador; **não refeitos**, por decisão do coordenador. Halo do disco fica em 1,3 m.

### Adendo 3c (27/11): canteiros, portão de sebe e rebaixo do parapeito do poço para o disco

Estado: medido no GLB e visto em lineup; **não visto no jogo**. Mesmos nomes e contratos.

- **`patio_canteiros.glb` (0,12 m² para 0).** Nos cantos, o aro das cabeceiras retas ficava no plano do aro das bordas curvas (0,10 m²), e a lateral da terra no plano da ponta das bordas (0,02 m²). As cabeceiras ficaram 6 mm mais altas e a terra termina meio grau antes, dentro da cabeceira. Gerador: `torre_lajes.py` (só esta peça foi regerada dele).
- **`patio_sebe_portao.glb` x `patio_sebes.glb` (0,08 m² no jogo).** O portão tem 1,05 m e o vão entre as sebes curvas tem 0,99 m: as pontas entram 3 cm nas sebes, na mesma altura. O portão ficou **6 mm mais baixo** (as curvas estão em 1,150 e as retas em 1,156). **Não consegui medir este par montado** (a posição do portão vem do jogo): peço ao programador que confirme na análise dele.
- **Rebaixo no parapeito do poço (`laje_terraco_vao.glb`).** O disco fica em (-1,8; 8; 0), encostado no parapeito do poço (raio 1,35, 90 cm de altura), que o tapava para quem está do outro lado do terraço; o disco inclusive atravessava o parapeito em 25 cm. Agora, de **160 a 200 graus**, o parapeito vira uma guia de 10 cm (fica por baixo do disco) entre dois pilaretes de 1,1 m. O resto do parapeito não mudou.
  - Evidência: `lineup_rebaixo_antes.png` e `lineup_rebaixo_novo.png` (olho a 1,6 m, do lado leste do terraço, de noite e sem emissivo): antes o disco não aparece; agora aparece pelo rebaixo.
  - Fraco e dito: de perto do poço, do lado leste, a borda de cá do parapeito ainda cobre parte do disco (ele é chato, 22 cm). De longe e de lado ele aparece. Se precisar de mais, o passo seguinte é baixar o parapeito inteiro para ~60 cm, o que muda a cara do poço: decisão sua.
  - A mureta de r 3,2 (154 a 206 graus, borda do vão da escada) continua com 1,0 m: ela só tapa o disco para quem chega pela escada. Não mexi.
  - **Para o programador:** se houver colisão de parapeito nesse arco, ela continua valendo (o rebaixo é só visual); quando o disco desce, o vão mostra o poço.
  - Z-fighting da peça depois do rebaixo: igual (0,011 m² de lascas).
- Anteriores em `antes/zfight/` (`laje_terraco_vao_antes_rebaixo.glb`, `patio_canteiros.glb`, `patio_sebe_portao.glb`).
