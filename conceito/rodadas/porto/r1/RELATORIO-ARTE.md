# Arte do Porto r1 (D063, D065): lote 1, o que o programador precisa (25/11)

**Estado: gerado e medido pelo produtor. Não montado no jogo, não visto pelo dono, sem crítica isolada.** A versão que está no jogo é a de verão (D066, seção 0). As notas da seção 8 são minhas, da versão de tarde; valem como pré-filtro.

- **GLB e texturas:** `game/assets/modelos/porto/` (19 GLB), `porto/agua/` (água e espuma), `porto/fundo/` (céu e horizonte). Metros.
- **Refazer tudo:** `bash projects/frame-and-deny-jam/constroi_porto_r1.sh` na raiz da Forge (`--so-textura` mantém modelo e UV; aceita ids `po_*`).
- **Refazer as capturas:** `bash projects/frame-and-deny-jam/lineups_porto_r1.sh`.
- **Medidas:** `medidas.json` (caixas), `nos.json` (nós e triângulos), `texturas.md`, `medidas/metricas.md`.
- **Referencial das peças presas à planta:** o mar fica em −Z, a terra em +Z, y 0 é o piso do cais.
- **Meshy:** não usei. 0 créditos, nada lançado no `custo.md`. O bote saiu da Forge porque o rombo precisa de 2 estados com geometria controlada.


## 0. D066: o Porto virou dia de verão (vale esta versão)
Depois da primeira volta, o dono trocou a "tarde de maresia" por **dia claro e ensolarado, estilo verão, mas porto e não praia**. Repintei tudo pelo script (modelo e UV iguais; nós e medidas não mudaram) e refiz céu, horizonte, água e lama.

**Onde está cada versão**
| | Antes: tarde de maresia | Depois: verão (está no jogo) |
|---|---|---|
| Capturas | `antes_tarde_maresia/lineup_tarde_*.png`, `montado_tarde_*.png` | `lineup_verao_*.png`, `montado_verao_*.png` |
| Medidas de cena | `antes_tarde_maresia/medidas/metricas.md` | `medidas/metricas.md` |
| Medidas de textura | `antes_tarde_maresia/texturas.md` | `texturas.md` |
| Céu e água | `antes_tarde_maresia/ceu_porto.png`, `horizonte_porto.png`, `folha_agua_porto_x4.png` | os mesmos nomes, nesta pasta |

**O que mudou na pintura**
| | Antes | Depois |
|---|---|---|
| Bandeira do vão de carga | tábua verde-mar | **cal branca quente**, descascada em manchas |
| Tinta de guarda-corpo, borda do bote, régua | verde-mar `#245460`–`#3a7e88` | turquesa `#2c7c88`–`#56b6b8` |
| Piso do cais e da varanda | cinza de sal escuro `#494244` | cinza-areia clareado `#9e9686` |
| Estacas, vigas, casco | quase preto `#211a20` | sombra azulada `#544e54`–`#6a6160` |
| Carreira | `pedra_fria` (L* ≤ 35) | `pedra_cais` `#70747a`–`#a4a8a8` |
| Caixotes | palha `#a89878` | **mais escuros que o piso**: `#624a36`–`#7c5e44` |
| Mar | fundo `#16343c`, raso `#2a5a5c` | fundo `#1e6e7c`, raso `#3aa6aa`, crista `#62c4c0` |
| Espuma e brilho | `#d8d0ba` | `#f0ecdc` (branco quebrado) |
| Lama | `#9a9a8c` | `#a6a898` (cinza-esverdeada; não é areia) |
| Céu | nublado creme-acinzentado, clarão baixo | azul limpo `#2c66b0` → `#b8d8ea`, 9 nuvens brancas, sol alto, 14 gaivotas, navios com vela de lona |
| Horizonte | silhuetas na bruma | ilhas verdes-azuladas, farol de cal, casas caiadas com telhado |
| Água | 4 quadros | os mesmos 4 quadros, mais **14 brilhos de sol que piscam** (2 quadros acesos cada) |

**É porto, não praia:** não há areia, guarda-sol nem coqueiro. O que conta o lugar continua sendo corda, lona, caixote marcado, pau de carga, boia, breu e estaca.

**Luz para o programador** (também em `porto/agua/LEIA-ME.md`): sol alto (~65°), branco levemente quente `#fff8e6`, energia 1,0 a 1,2, sombra ligada e curta; ambiente claro azulado `#ccdfff`, energia ~0,6; sem névoa. No lineup medi com `--lab-luz=verao` (sol 1,0; ambiente 0,6). Com sol 1,15 e ambiente 0,7 o piso do cais chegou perto do branco: por isso baixei a tábua um passo.

**Medidas do verão contra I1–I10** (10 capturas, mesma cena e mesmas câmeras do antes)
| Regra | Antes (tarde) | Depois (verão) | Veredito do verão |
|---|---|---|---|
| Valor, L* p50 | 35–55 | **75–84**; p95 88–92 | claro, sem branco puro em massa |
| I1 arco de 90° (75–90%) | 46–97% | 81–98% | **passa em 1 de 10; nas outras passa do teto.** Céu e mar são o mesmo azul-ciano: está monocromático |
| I2 contratemperatura (8–20%) | 3–77% quente | 1–11% quente | **passa em 1 de 10.** Falta massa quente: a cal e a tábua têm croma baixo demais para contar |
| I3 massas/textura (≥ 1,4) | 2,13–3,71 | 1,41–1,70 | **passa em 10**, raspando |
| I4 calmos / agitados | 16–30 / 24–50 | 15–33 / 26–50 | **passa em 2 de 10.** Agita: mar longe sem mipmap, brilhos de sol, juntas do piso |
| I5 foco de 2–5% | 0,0–1,2% | 0,5–2,7% | **passa em 2 de 10** (vistas do mar para a terra) |
| I6 arquitetura (≤ 2,5; ≤ 40) | vão e varanda falham | lodo 1,20 / 23; carreira 1,37 / 34; **cais 1,97 / 42; varanda 2,92 / 51; vão 3,64 / 60** | **3 falham.** A cal descascada sobre madeira escura é o pior caso |
| I9 nenhuma cor > 35% | 27–47% | 21–46% | passa em 8 de 10 |
| I10 × outros cenários | 9 de 10 | ciano ~190 e L* ~80 em todas | **passa em 10** |

**Pares de cor no verão**
| Par | Medido | Meta | |
|---|---|---|---|
| vinho (prova) × piso de tábua | ΔL* 31 | ≥ 30 | passa |
| vinho × tinta turquesa | 160° | ≥ 90° | passa |
| vinho × vermelho de boia | ΔL* 17, 22° | ΔL* ≥ 25 ou 60° | **falha** (igual ao antes: a mancha pede borda clara) |
| caixote × piso | ΔL* 20 | ≥ 25 | **falha por 5**; na captura lê pelo matiz e pela sombra |
| preto-breu × caixote | ΔL* 37 | ≥ 30 | passa |
| lama × canal fundo | ΔL* 26 | ≥ 25 | passa |
| lama × mar raso | ΔL* 6 | ≥ 25 | **falha em valor**; separam por croma (9 × 31) e matiz (87°). Só se tocam na virada da maré |
| mar do Porto × canal do Moinho (hex `#3a7e88`) | ΔL* 6, 5° | 25 | **falha.** O turquesa pedido cai na família do canal do Moinho. Contra o PNG do Moinho (L* 27): mar fundo ΔL* 19, mar raso ΔL* 32. O desenho e o movimento são outros; quem decide é a captura lado a lado |
| ocre, lama e piche (outras provas) | não medi: não há hex definido | ΔL* ≥ 30 contra `#9e9686` | por fazer no lote das provas |

**O que o verão deixou fraco**
1. **Falta quente** (I2) e o foco é pequeno (I5). Sugestão para o lote 2: toldo e lonas em creme mais saturado, paredes de cal com rodapé de tijolo ou telha, e o vermelho em uma massa maior (porta ou barco pintado).
2. **Vão, varanda e cais falham a I6.** A cal descascada precisa de manchas menores, ou a madeira de baixo um passo mais clara.
3. **O mar longe chia** mais do que antes, por causa dos brilhos. Mipmap resolve; não testei.
4. **Caixote a ΔL* 20 do piso.** Dá para escurecer mais um passo.
5. **As notas da seção 8 são da versão de tarde.** Não refiz a nota peça a peça no verão: a forma é a mesma, a pintura mudou. Fica para a crítica isolada.
6. As seções 4 a 7 continuam valendo (nós, estados, encaixes, ordem dos quadros); onde citam cor, vale a tabela acima.

## 1. Paleta A3p (objetos) e A3pc (arquitetura, um passo abaixo), versão de verão
Acrescentada no fim de `estilo_fd.py`. Índices 0 a 5: tinta, 4 tons, filete.

| Material | Papel na ficha | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|---|
| `tabua_mar` | tinta turquesa (guarda-corpo, borda, régua) | `#123a44` | `#1e5a66` | `#2c7c88` | `#3c9aa2` | `#56b6b8` | `#9adcd6` |
| `tabua_sal` | piso cinza-areia, clareado de sol e sal | `#443f3a` | `#645e55` | `#827b6e` | `#9e9686` | `#b2aa98` | `#ccc5b2` |
| `madeira_molhada` | estaca, viga, casco: sombra azulada | `#2a2834` | `#3e3a44` | `#544e54` | `#6a6160` | `#80766f` | `#a0958a` |
| `lona` | contratemperatura | `#3a3430` | `#6a6054` | `#8e8474` | `#b4aa98` | `#d8d0ba` | `#ece6d4` |
| `corda` | corda e cabo; tábua nova do remendo | `#2e2620` | `#5a4c3a` | `#847258` | `#a89878` | `#c8ba98` | `#e2d8bc` |
| `cal` | cal branca quente (parede, régua, marcas do estrado) | `#6c6a6a` | `#9a968e` | `#c2bcae` | `#dcd6c6` | `#ece6d6` | `#f6f2e6` |
| `caixa` | tábua de caixote, abaixo do piso | `#2a2018` | `#463426` | `#624a36` | `#7c5e44` | `#967656` | `#ba9a74` |
| `pedra_cais` | cantaria da carreira | `#3c4048` | `#565a62` | `#70747a` | `#8a8e92` | `#a4a8a8` | `#c4c6c2` |
| `boia` | acento e foco, **reservado** | `#2a080a` | `#5c1014` | `#8e1e1c` | `#b83026` | `#d24030` | `#f08060` |
| `ferro_sal` | ferro salgado | `#1c1c28` | `#30303e` | `#484856` | `#62626e` | `#7e7e88` | `#a4a4aa` |
| `ferrugem` | manchas no ferro (só tons 2 e 3) | `#1e0e0c` | `#3e1a12` | `#62281a` | `#843a22` | `#a04a2a` | `#c87a4a` |
| `breu` | piche e marca preto-breu | `#040406` | `#0a0a10` | `#12121a` | `#1c1a24` | `#2a2632` | `#4a4458` |
| `cinza_brasa` | brasa abafada | `#161214` | `#2a2224` | `#40343a` | `#5a4a4c` | `#7a3a22` | `#b4a69c` |
| `lodo` | lama de maré, cinza-esverdeada | `#4a4c48` | `#6a6c64` | `#8a8c80` | `#a6a898` | `#babcac` | `#d0d2c2` |
| `limo` | linha d'água | `#0e2014` | `#1a3622` | `#284e30` | `#3a6a3e` | `#52884e` | `#84ae72` |
| `mar` | fundo, raso turquesa, espuma | `#145060` | `#1e6e7c` | `#2a8a94` | `#3aa6aa` | `#62c4c0` | `#f0ecdc` |

Já existiam e foram usados: `quente` (brasa e vidro aceso), `latao` (sino), `vidro`, `carvao`.
O vermelho de boia aparece só na régua, na boia, nas fitas das estacas, nos pontos de devolução e nas 2 faixas do farol do horizonte.

## 2. Peças, medidas e nós
Todo nó sai como `nome` com um filho `nome_content` (padrão da Forge). Posições em metros, no referencial da peça.

| GLB | Medida L × A × P | Tri | Pivô | Nós |
|---|---|---|---|---|
| `vao_carga` | 5,08 × 3,72 × 3,22 | 524 | centro da base, no eixo da parede | `roldana` (0; 2,50; −2,38) |
| `varanda` | 5,00 × 2,43 × 2,04 | 1036 | meio da borda de terra, no piso; avança para −Z | `devolucao` (1,75; 0; −1,0) |
| `grade_varanda` | 4,50 × 2,86 × 2,16 | 828 | igual ao do vão | `estado_estragado`, `estado_consertado`, `grade` (0; 2,14; −0,2), `prego_0..1` (±1,9; 2,84; −0,24) |
| `carreira` | 4,00 × 1,79 × 4,00 | 260 | meio da borda de cima; desce para −Z | `pe` (0; −0,8; −4), `devolucao` (−1,3; 0; 0,7), `bote` (0; −0,31; −1,8) |
| `baixio` | 52 × 1,8 × 37,4 | 30 | **no mundo**: ponha em (0, 0, 0) | `vala` (0; −1,0; −8,75), `canal` (0; −1,0; −10,5) |
| `regua_mare` | 0,88 × 4,76 × 0,48 (2,76 acima do piso) | 312 | pé da estaca, no piso; frente +Z | `marca` (0; 1,6; 0), `limiar` (0; 1,6; 0,16) |
| `boia_sino` | 0,86 × 1,36 × 0,90 | 444 | fundo do flutuador | `sino` (0; 0,9; 0), `corrente` (0; −0,07; 0) |
| `estacas_fita` | 1,20 × 1,85 × 0,36 | 216 | meio, no topo do patamar (vai em y −1,0) | — |
| `caldeira_breu` | 1,23 × 2,21 × 1,09 | 836 | centro da base | `brasa_viva`, `brasa_abafada`, `boca` (0; 1,13; 0), `brasa` (0; 0,68; 0), `fumaca` (0; 1,2; 0) |
| `cais` | 4,00 × 2,71 × 4,04 | 472 | centro do topo | — |
| `estacas_cabo` | 2,12 × 1,40 × 0,22 | 512 | meio, no piso; ao longo de X | — |
| `estaca_cabo_ponta` | 0,22 × 1,40 × 0,22 | 160 | pé da estaca | — |
| `ponto_devolucao` | 1,42 × 0,17 × 1,34 | 372 | centro, no piso | `lugar_1..4` (±0,3; 0; ±0,3) |
| `estrado_carga` | 4,00 × 0,16 × 1,24 | 156 | centro da base | `lugar_caixote_1..4` (−1,5 / −0,5 / 0,5 / 1,5; 0,16; 0) |
| `caixote` | 0,61 × 0,40 × 0,61 | 248 | centro da base | — |
| `caixote_marcado` | 0,62 × 0,40 × 0,61 | 284 | centro da base; marca em +Z e na tampa | — |
| `lampiao_poste` | 0,80 × 2,40 × 0,30 | 384 | centro da base | `estado_*`, `chama` (0,42; 1,96; 0), `prego_0` (0,42; 2,17; 0) |
| `lampiao_parede` | 0,35 × 0,50 × 0,33 | 180 | base da chapa, na parede; frente +Z | `estado_*`, `chama` (0; 0,23; 0,22), `prego_0` (0; 0,44; 0,22) |
| `bote` | 1,35 × 0,84 × 3,31 | 768 | meio da quilha, embaixo; proa em −Z | `estado_*`, `rombo` (0,52; 0,34; −0,2), `prego_0..2` |

Densidade: 32 px/m em `vao_carga`, `varanda`, `carreira`, `cais` e `baixio`; 64 px/m no resto.

## 3. Onde cada peça entra (planta do porto-r2, seção 2)
Foi assim que montei a cena de teste (`porto_montagem.py`).

| Peça | Posição no mundo | Observação |
|---|---|---|
| `baixio` | (0; 0; 0) | patamar em y −1,0, x −10..30, z −2,6..−10,5; a leste de x 12 a beira dobra até z −19,8; vala x ±0,6, z −7..−10,5; fundo −2,8; talude de 0,6 m |
| `cais` | x 4, 8, 12, 16; z −1 | módulo de 4 m, lado a lado em X |
| `carreira` | (0; 0; −3) | |
| `vao_carga`, `varanda`, `grade_varanda` | (−6; 0; −3), os três | vão livre de 4,4 × 2,2 m |
| `regua_mare` | (2,45; 0; −2,75) e (17,6; 0; −2,75) | canto da carreira e ponta leste do cais |
| `caldeira_breu` | (1,3; −0,78; −6,9) | **no pé da carreira**, ver 4 |
| `bote` | (−0,1; −0,36; −4,9), girado −11,3° em X | sobre os 2 trilhos (x ±0,53) |
| `estacas_cabo` | x 4..16 de 2 em 2; z −2,88; `estaca_cabo_ponta` em x 17 | cada módulo traz as estacas de x −1 e 0 e os cabos até +1 |
| `estacas_fita` | z −10,25, y −1,0, de 2 em 2 m; e ao longo da diagonal leste | gire em Y para variar |
| `boia_sino` | (6,5; nível − 0,27; −9) em pé; na baixa, deitada: gire ~74° em Z, y −0,58 | o flutuador afunda 0,27 m |
| `ponto_devolucao` | (−4,25; 0; −4,0) na varanda; (10; 0; −2,1) no cais | |
| `estrado_carga`, caixotes | (9; 0; 0,3); fileira em z −1,2 | |
| `lampiao_poste`, `lampiao_parede` | cais, z 0,7; poste do vão, y 1,75 | |

## 4. Régua de maré e caldeira (o relógio e o fogo)
**Régua.** Estaca escura, 2 tábuas de escala (frente +Z e costas, para ler dos dois lados), chapéu e pináculo vermelhos, faixa vermelha em relevo no limiar.
- Acima do limiar a tábua é verde-mar com riscos de cal; abaixo, cal com riscos pretos. O cursor na zona verde quer dizer "o mar chegou".
- `marca` é um grupo com 2 setas vermelhas que abraçam a tábua. Ele nasce no limiar: `marca.position.y = nivel_da_agua + 1,0` (o grupo já está em 1,6). Cheia máxima (−0,3) dá +0,7; baixa mínima (−1,9) dá −0,9.
- Para piscar no aviso de 3 s, alterne a visibilidade de `marca` ou dê emissivo às setas.
- A escala tem riscos a cada 0,2 m. Não têm número: de longe lê-se a distância do cursor à faixa, não o valor.

**Caldeira.** Tripé de 3 varas, panela bojuda na corrente, breu preto na boca com a pá de mexer, braseiro de ferro em 3 pernas.
- **Fica no pé da carreira (y −0,8).** O fundo do braseiro está 0,5 m acima do pé: na cheia máxima (−0,3) a água chega nele, e é isso que abafa a brasa. A boca fica a 1,13 m do pé, na altura da mão de quem está com os pés na água (os 0,5 m do conceito).
- Estados de maré, nós irmãos: `brasa_viva` (carvão e 4 línguas de fogo) e `brasa_abafada` (monte de cinza). Mostre um de cada vez.
- Sugestão: material emissivo em `brasa_viva` (emissão = a própria textura, energia ~1,5) e a omni da brasa em `brasa`. A fumaça sai de `fumaca`.
- **Desvio do conceito:** 1,23 × 1,09 × 2,21 m em vez de 0,9 × 0,9 × 1,3. Com 1,3 m a brasa ficava debaixo d'água na cheia e o fogo não lia de longe. Se o greybox já usa a caixa de 0,9, a colisão pode continuar a dela.

## 5. Consertos vivos (2 estados por GLB, nós irmãos)
| GLB | `estado_estragado` | `estado_consertado` | Para animar |
|---|---|---|---|
| `grade_varanda` | folha emperrada a 38°, torta 2,5°, uma corrente partida pendurada do olhal; barra a passagem e deixa ver o mar | folha erguida na horizontal (vira o toldo de ferro da varanda), 2 correntes esticadas | o eixo do giro é `grade`, ao longo de X |
| `lampiao_poste`, `lampiao_parede` | lanterna torta 26° / 28°, vidro escuro riscado | a prumo, vidro âmbar (`vidro_con`: use emissivo, sem omni nova) | `chama` é o centro da luz |
| `bote` | rombo de 0,8 × 0,25 m no costado de boreste (+X), 3 lascas de madeira clara, borda viva em dentes | vão fechado com tábua nova clara, 2 costuras de breu e pregos | `rombo` é o centro |

**Decisão minha na grade:** o conceito diz "emperrada a meia altura" e "sobe com um clanc de corrente". Uma grade de guilhotina de 2,2 m, aberta, furaria o telhado de uma parede de 3 m. Fiz basculante, presa em cima: aberta ela vira toldo. Se o dono preferir a guilhotina, é outra peça.

## 6. Água e espuma (D065)
A nota completa para o programador está em `game/assets/modelos/porto/agua/LEIA-ME.md`. Resumo:
- **Água animada:** `agua_mar_0..3.png` e `agua_raso_0..3.png`, 64 × 64 px = 2 m, 32 px/m, mais as folhas de 256 × 64. 0,30 s por quadro. As marolas andam 2 px por quadro para +V, que é +Z (o cais) com UV no mundo. A massa de cor não rola; o loop fecha sozinho e todos os quadros repetem nos 2 eixos.
- **Espuma de batida:** `espuma_batida_0..3.png`, 64 × 16 px = 2 m × 0,5 m, RGBA com recorte, repete em U. Ordem: chega, estoura, espalha, some. A linha de baixo da textura vai na linha d'água do cais, dos pilares e da carreira. Branco quebrado `#f0ecdc`.
- **`espuma_faixa.png`:** a faixa que anda sobre a água até a borda (as 3 faixas do conceito).
- **Material:** opaco, sem brilho, `NEAREST_WITH_MIPMAPS`. No lineup, sem mipmap, o mar longe chia.
- **Diferença para o Moinho:** lá a textura inteira rola em riscos compridos ao longo do canal; aqui a massa fica parada e só arcos curtos nascem e somem.
- Folha de conferência: `folha_agua_porto_x4.png`.

## 7. Anel de mundo
- **`fundo/ceu_porto.png`**, 1024 × 512, panorama equirretangular (versão de verão): azul limpo, 9 nuvens brancas, sol alto, gaivotas, mar claro abaixo do horizonte e 6 navios ao longe; do lado de terra, morro e casas caiadas.
  - **No PNG o mar está nas bordas** (u 0 e 1). Assim ele cai em −Z no `PanoramaSkyMaterial` sem girar o céu (conferido no lineup).
  - Sem névoa. Se usar, a cor do horizonte do céu é `#b8d8ea`.
- **`fundo/horizonte_porto.png`**, 1024 × 128, RGBA com recorte, repete em U: 2 ilhas, o farol, 2 navios fundeados e, do lado de terra, morro com casas de telhado de duas águas.
  - **Aqui o centro (u 0,5) é o mar (−Z)** e u cresce para leste (+X).
  - Num anel de raio R o desenho mede 2πR/1024 m por pixel. Com R 140 m: 110 m de altura de textura, farol de ~16 m. A linha d'água do desenho fica a 8 px do pé.
  - O farol piscando é um quad emissivo sobre a lanterna (u ≈ 0,406).

## 8. Volta de crítica da versão de tarde (do produtor; as medidas do verão estão na seção 0)
Luz: `--lab-luz=tarde` (ambiente verde-acinzentado 0,62; sol baixo branco-frio vindo de −Z, 0,6). É a ficha do Porto, não a luz do jogo: o Porto ainda não tem `sala.gd`.

| Peça | Nota | O que segura | O que falta |
|---|---|---|---|
| `regua_mare` | 88 | lê de longe: vermelho no alto e no limiar, verde em cima, cal embaixo | riscos sem número |
| `boia_sino` | 87 | silhueta, faixa de cal, sino | — |
| `bote` | 87 | o rombo lê como dano (madeira clara, lascas) | o remendo é liso demais |
| `estacas_fita` | 86 | marcam o canal nas duas marés | — |
| `estacas_cabo` | 86 | barreira visível de 1,0 m | o cabo é de seção quadrada |
| `caldeira_breu` | 86 | o fogo aparece ao lado da panela | corrente é uma barra |
| `caixote`, `caixote_marcado` | 86, 85 | separam do piso (ΔL* 35) | a marca da frente empasta no sarrafo |
| `varanda`, `carreira` | 85, 85 | | limo da rampa ainda pesado |
| `lampiao_poste` | 85 | os 2 estados leem | |
| `ceu_porto`, `horizonte_porto` | 86 | 3 faixas, navios e farol | nuvens com borda em pente |
| `ponto_devolucao`, `estrado_carga` | 84, 84 | corda vermelha; colchetes de cal | os pingos de 1 a 4 não leem |
| `baixio` | 84 | lama clara separa da água | o ladrilho de 4 m ainda repete as poças |
| `cais` | 83 | | é um chão plano; falta acidente (tábua solta é prova) |
| `lampiao_parede` | 83 | | pequeno; lanterna quadrada |
| `vao_carga` | 79 → 84 | 2ª volta: pau de carga de 2,6 m com pendural, escoras e estai | tinta descascada em manchas |
| `grade_varanda` | 80 → 83 | 2ª volta: barras de 6,6 cm, correntes em elos | ainda é fina de longe |
| água | 82 → sem nota | refeita em 4 quadros (D065) | não vi animada; só os quadros |

Correções feitas durante a volta: ferrugem laranja em todo o ferro (lia como vermelho de boia) virou mancha escura; cracas brancas espalhadas viraram poucas; casas do horizonte com topo redondo (liam como lápides) ganharam telhado; farol gigante encolheu; estrado da cor do piso ficou escuro com marcas de cal; um pedaço de corrente solto na grade (risco de R-006) saiu; bancos e paneiro do bote atravessavam o casco.

### Medidas contra I1–I10
Cena montada, 10 capturas (5 pontos × 2 marés), reduzidas a 640 × 360. **A cena não tem as paredes nem o telhado do armazém** (não são deste lote): o céu ocupa 35–47% da tela, e isso pesa em I1, I4 e I9. Tabela completa em `medidas/metricas.md`.

| Regra | Faixa | Medido | Veredito |
|---|---|---|---|
| I1 arco de 90° | 75–90% | cheia: 70–97%; baixa: 46–84% | **passa em 5 de 10.** Na baixa, lama e céu dividem a tela com o mar |
| I2 contratemperatura | 8–20% | cheia: 3–30% quente; baixa: 15–77% | **passa em 3 de 10** |
| I3 massas/textura | ≥ 1,4 | 2,13–3,71 | **passa em 10** |
| I4 calmos / agitados | 20–40% / 15–35% | calmos 16–30%; agitados 24–50% | **passa em 2 de 10.** Agita: mar longe sem mipmap, marcas de onda na lama, cabos |
| I5 um foco de 2–5% | 1 lugar | vermelho: 0,0–1,2% da tela, em vários lugares | **falha.** O vermelho é sinal espalhado (régua, fitas, boia), não uma massa |
| I6 arquitetura | vizinho ≤ 2,5; faixa ≤ 40 | cais 1,44 / 29; carreira 0,90 / 24; lodo 1,37 / 27; talude 1,88 / 38; **vão 2,64 / 52; varanda 2,46 / 52** | **falha no vão e na varanda**: corda creme e madeira quase preta no mesmo atlas |
| I7 nenhum material > 55% | 2ª massa ≥ 20% | maior massa 27–47% | passa na maioria; não conferi vista a vista |
| I8 prova × ficha | ≥ 90° ou ΔL* ≥ 30 | vinho × verde-mar: 150° | **passa** |
| I9 fora: 3 faixas, ≤ 35% | | 3 faixas presentes; maior massa 27–47% | **passa em parte** |
| I10 × outros cenários | ≥ 40° ou ΔL* ≥ 25 | cheia: ciano ~180 (× Moinho 157°). Baixa, 1 vista: amarelo 61, L* 55 (× Moinho 38° e ΔL* 8) | **passa em 9 de 10** |

Pares de cor (`texturas.md`):
- lama × canal fundo: ΔL* 43. Lama × mar raso: ΔL* 28. **Passam** (`porto_lama_legivel`, no papel).
- **vinho × vermelho de boia: ΔL* 17, matiz 22°. Falha** (`porto_cores_prova`). É a saída que o conceito já previa: a mancha de vinho precisa de borda creme e de um passo mais escuro. As provas não são deste lote.
- **Mar do Porto × água do Moinho:** contra o hex do conceito (`#3a7e88`), ΔL* 29. **Contra o PNG do Moinho (`agua_quadros.png`, L* 27), ΔL* 5 e matiz a 5°.** Só a captura lado a lado no jogo decide `porto_agua_x_moinho`. O desenho e o movimento são outros.

## 9. O que ficou fraco ou por fazer
1. **Nada foi visto no jogo.** A luz do lineup é a da ficha; a régua, o fogo e a lama precisam ser medidos com a luz real.
2. **Sem crítica isolada.** As notas são de quem fez.
3. **I5 e I4 não passam.** O foco vermelho é pequeno e espalhado. O emissivo na brasa e nos lampiões pode resolver uma parte.
4. **A baixa perde o verde-mar** quando a vista é só lama e céu. As paredes de tábua verde-mar (lote 2) devem corrigir.
5. **Grade e vão ficaram em 83–84** depois de 2 voltas. Pela regra do crítico, a 3ª depende do dono.
6. **A água animada não foi vista em movimento.**
7. **Fora deste lote:** paredes, piso, pilar, viga e tesoura, banca, guindaste, barris, painel, varal, provas, escondidos, gaivota, tudo do G.
8. **Ferramenta do laboratório mexida:** `tools/godot-lab/lineup/lineup.gd` ganhou `--lab-luz=tarde`, `--lab-luz=verao` e `--lab-cam=x,y,z,ax,ay,az[,fov]`. Só acrescentei; o arquivo já tinha mudanças de outra frente.

## 10. Decisões tomadas sem o dono
1. Grade basculante em vez de guilhotina (seção 5).
2. Caldeira maior e no pé da carreira (seção 4).
3. Estrado escuro com marcas de cal. O preto-breu ficou só nos caixotes.
4. Régua com chapéu vermelho e zona verde acima do limiar.
5. Lama cinza-esverdeada clara e céu quase neutro, para o cenário não medir como o Moinho na baixa.
6. Bote na Forge, sem Meshy.
7. Uma estaca de ponta a mais (`estaca_cabo_ponta`), para fechar a fila da barreira.

## Linhas para o DEVLOG
- **Arte do Porto, lote 1 (D063, D065):** 19 GLB em `game/assets/modelos/porto/`: vão de carga com pau de carga, varanda, carreira, baixio em patamar com canal e vala, módulo de cais, régua de maré, boia com sino, caldeira de breu, estacas com fita e com cabo, ponto de devolução, estrado, 2 caixotes e os 3 consertos vivos em 2 estados (grade da varanda, lampião de poste e de parede, bote). Paleta A3p/A3pc no fim do `estilo_fd.py`. Sem Meshy: 0 créditos.
- **Água do Porto:** 4 quadros de mar fundo e de mar raso (64 px = 2 m), em que só as marolas andam para o cais, e a espuma de batida em 4 quadros. Nota em `porto/agua/LEIA-ME.md`.
- **Anel de mundo do Porto:** `ceu_porto.png` (tarde nublada, navios ao longe) e `horizonte_porto.png` (ilhas, farol, casario).
- **Ferramentas:** `porto_gen.py`, `porto_geo.py`, `porto_pinta.py`, `porto_baixio.py`, `porto_agua.py`, `porto_ceu.py`, `porto_montagem.py`, `porto_nos.py`, `constroi_porto_r1.sh` e `lineups_porto_r1.sh` na Forge. O lineup do laboratório ganhou `--lab-luz=tarde`, `--lab-luz=verao` e `--lab-cam`.
- **Porto de verão (D066):** a paleta passou de tarde de maresia para dia claro (cal branca quente, tábua cinza-areia, mar turquesa, sombra azulada), com céu de meio-dia, gaivotas e brilhos de sol na água. Tudo repintado pelo script; o antes está em `conceito/rodadas/porto/r1/antes_tarde_maresia/`.
- **Medida do verão:** cena montada em 10 capturas contra I1–I10. Passam I3 e I10; I1, I2, I4 e I5 não passam (monocromático em azul-ciano, pouco quente, foco pequeno); vão, varanda e cais falham a I6. O turquesa do mar ficou perto do canal do Moinho no matiz. Nada foi montado no jogo nem visto pelo dono. Relatório em `conceito/rodadas/porto/r1/RELATORIO-ARTE.md`.
- **Decisões sem o dono:** grade basculante, caldeira maior no pé da carreira, estrado com marcas de cal.
