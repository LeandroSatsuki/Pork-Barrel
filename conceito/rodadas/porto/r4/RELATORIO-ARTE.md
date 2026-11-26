# Arte do Porto r4 (D068–D073): fim das caixas (26/11)

**Estado: gerado e julgado pelo produtor em lineup com luz de verão. Nada montado no jogo, nada visto pelo dono, sem crítica isolada. Nada está aceito.**

- **Keep do dono, não mexi:** o chão (`piso_tabua_2x2`, `calcada_2x2`, `cais`), o movimento da água (`agua_mar_0..3`) e o anel de navios distantes (`horizonte_porto.png`).
- **GLB:** `game/assets/modelos/porto/`, agora 68 (39 + 29). PNG novos em `porto/fogo/`, `porto/agua/`, `porto/provas/`, `porto/fundo/`.
- **Nesta pasta:** `lineup_verao_l4_*.png` (7), `_folha_fx_x4.png`, `_folha_fundo.png`, `medidas.json`, `nos.json`.
- **Meshy:** não usei. 0 créditos, nada no `custo.md`.
- Não toquei em `game/scripts` nem em `porto.json`. Os IDs P01–P29 e V1–V6 são do `INVENTARIO-PLACEHOLDER.md`.

## 1. O que foi feito, por linha do inventário
| Inventário | Peça entregue | Situação |
|---|---|---|
| P21 estopa (bloco magenta) | `prova_estopa`, `prova_estopa_molhada` | feito |
| Outras provas de queimar | `prova_rede_podre`, `prova_corda_alcatroada`, `prova_caixote_quebrado`, cada uma com a versão `_molhada` / `_molhado` | feito |
| P22 espinha | `prova_espinha` | feito |
| Manchas de vinho e de maresia | `provas/mancha_vinho.png`, `provas/mancha_maresia.png` (decalques com alpha) | feito |
| P23, 7 danos trocados | `dano_banca`, `dano_barril`, `dano_arca`, `dano_cofre_alfandega`, `dano_portinhola`, `dano_estrado`, `dano_tabua`, todos com `estado_estragado` / `estado_consertado` e `prego_0..1` | feito |
| D073 "placa sem modelo" | `placa_parede` (conserto vivo, 2 estados). A `placa_carga` em poste já existia | feito |
| P08 pilares | `pilar` (+ `viga_6m` para cima deles) | feito |
| P09, P10 vergas | `verga_4m` (carreira), `verga_2m` (2,3 m, passagem para o cais) | feito |
| P05 trecho de parede sem módulo | `parede_1x3` | feito |
| P01 porta do carrinho cortada | `parede_carroca_4x3` (um módulo só, vão de 2,16 × 2,5 m, folhas abertas para fora) | feito |
| P03 fundo da janela | `parede_janela_2x3` regravada com vidro pintado (céu do dia, pinázio) | feito |
| P02, P04 paredes por fora | as paredes já são de duas faces; é montagem | PROG |
| P06, P07 teto | `telhado_agua` e `tesoura` já têm a face de dentro (ripado e caibros). Faltava o triângulo da ponta: `empena` | feito |
| D073 "shader sobre um quadrado no triângulo" | `empena` substitui | feito |
| P13 cerca do barco | `estacas_cabo_rampa` (desce 0,4 m em 2 m, mesmo desenho da cerca aprovada) e `estacas_cabo_1m` | feito |
| P19 fumaça | `fogo/fumaca_0..3.png` | feito, fraco (seção 5) |
| P20 fogo | `fogo/chama_0..3.png` (o nome que o r32 procura) e `fogo/fogo_caldeira_0..5.png` (6 quadros), `fogo/brasa_0..1.png` | feito |
| P17 banca de peixe | `banca_peixe` regravada: o peixe deixou de ter ferrugem | feito |
| P29 borda quadrada | `agua/espuma_borda_0..3.png`, `agua/espuma_anel_0..3.png`, `borda_pedras_2m`, `pedra_limo` | feito |
| P28 faixa de raso | não gerei raso novo; os `agua_raso_*` ficaram na pasta, sem uso | PROG |
| V1–V6 vazio | `rua_fundo.glb`, 3 cartões de terra, 2 navios, 1 ilha | feito |

## 2. Provas e danos
| GLB | Medida L × A × P | Tri | Observação |
|---|---|---|---|
| `prova_estopa` (+ `_molhada`) | 0,38 × 0,12 × 0,29 | 208 | a caixa do jogo é 0,35 × 0,12 × 0,25 |
| `prova_rede_podre` (+ `_molhada`) | 0,44 × 0,23 × 0,35 | — | monte de rede com limo e 3 cortiças |
| `prova_corda_alcatroada` (+ `_molhada`) | 0,49 × 0,17 × 0,34 | — | rolo preto de breu com a ponta desfiada |
| `prova_caixote_quebrado` (+ `_molhado`) | 0,49 × 0,31 × 0,38 | — | fundo, 2 lados e 3 tábuas partidas |
| `prova_espinha` | 0,44 × 0,05 × 0,13 | 204 | caixa do jogo: 0,4 × 0,06 × 0,12 |
| `dano_banca` (troca a mesa) | 1,19 × 0,45 × 0,67 | 192 | partida em V, uma perna no chão |
| `dano_barril` (cadeira) | 0,60 × 0,91 × 0,60 | 404 | aro do meio caído no pé, 2 aduelas abertas |
| `dano_arca` (gaveta) | 0,70 × 0,58 × 0,53 | 156 | tampa arrancada, aberta e torta; frente +Z |
| `dano_cofre_alfandega` (cofre) | 0,57 × 0,62 × 0,53 | 152 | porta aberta 55° e caída; frente +Z |
| `dano_portinhola` (porta) | 0,90 × 1,80 × 0,11 | 192 | folha caída 13°; pivô no centro da base, na parede |
| `dano_estrado` (prateleira) | 0,90 × 0,24 × 0,31 | 156 | ripas caídas 15°; na parede |
| `dano_tabua` (degrau) | 0,90 × 0,11 × 0,18 | 84 | ponta levantada 12°, pregos tortos |
| `placa_parede` | 0,94 × 0,65 × 0,06 | 132 | caída 24° de um gancho; pivô na linha dos ganchos |

- **Pivô e tamanho** dos 7 danos seguem as peças que eles trocam (`mesa_ok`, `cadeira_ok`, `gaveta_ok`, `cofre_ok`, `porta_ok`, `prateleira_ok`, `tabua_quebrada`), para a colisão e os pregos servirem.
- **Formato:** um GLB por dano, com os dois estados como nós irmãos, igual aos consertos vivos. As provas antigas usam dois arquivos (`x_quebrada.glb` + `x_ok.glb`); se o `gerador.gd` precisar desse formato, me avise e eu exporto os pares.
- **Molhado:** a versão molhada é a mesma malha, um tom abaixo, com brilho nas quinas e pingos azuis em cima. Para os objetos de fogo que vêm de outros cenários há `provas/pingos_0..3.png` (16 × 24, pingos caindo) para sobrepor.
- **Vinho:** `mancha_vinho.png` (48 × 36 px = 0,75 × 0,56 m) usa o vinho novo `#5e1438` com borda creme, que era a saída do conceito para não brigar com o vermelho de boia.

## 3. Onde cada peça vai e qual caixa troca
| Peça | Onde | Troca |
|---|---|---|
| `pilar` | (−2; 0; −0,3) e (−2; 0; 2,0); as mãos-francesas correm em Z | os 2 prismas marrons (P08) |
| `viga_6m` | (−2; 3,0; 0), ao longo de Z, em cima dos pilares | a viga marrom de x −2 (P07) |
| `tesoura` (já existia) | x −10, −6, 2; y 3,0 | as outras vigas marrons (P07) |
| `empena` | x −10 e x 2; y 3,0; z 0 (ela corre em Z) | o quadrado com shader (D073) |
| `verga_4m` | (0; 2,6; −3,1), ao longo de X. A peça tem 0,6 de altura: o topo fica em 3,2, como a caixa | o prisma de (0; 3,2; −3,1) (P09) |
| `verga_2m` | (2,1; 2,6; −1,85), girada 90° (ao longo de Z) | o prisma do vão para o cais (P10) |
| `parede_1x3` | (2,0; 0; 0,5) e onde sobrar 1 m; girada 90° | a caixa branca nua de z −0,7..1,0 (P05). Com a verga de 2,3 m o vão vai de z −3 a −0,7; de −0,7 a 1,0 são 1,7 m: um módulo de 1 m + 0,7 m que a `parede_2x3` de z 2 cobre se andar para z 1,35 |
| `parede_carroca_4x3` | (−6; 0; 3), girada 180° (o lado de fora, com as folhas, para a rua) | as 2 lajes e o portão cortado (P01). Ocupa x −8..−4; as janelas ficam nos módulos de x −9 e −3 |
| `parede_janela_2x3` (regravada) | os mesmos lugares | o retângulo creme (P03): o vidro agora é da peça; a caixa de trás pode ficar |
| `estacas_cabo_rampa` | 2 de cada lado da carreira: pé da 1ª estaca em (±2; 0; −3), girada para descer para −Z (+90° num lado, −90° no outro); o 2º módulo começa em (±2; −0,4; −5) | o corrimão laranja horizontal (P13) |
| `estacas_cabo_1m` | fechos curtos (pé da carreira, cantos) | — |
| `placa_parede` | onde nasce o dano de placa; sugestão fixa: parede norte por dentro, (−9,5; 2,2; −2,88) | a "placa sem modelo" |
| `dano_*` | no lugar do dano que cada um troca (`trocar_danos`) | as 7 caixas de cor com pregos (P23) |
| `prova_*` | `p_queimar_estopa`, `p_resto_espinha` e as provas de queimar do kit quando o cenário é o Porto | o bloco magenta e o bloquinho branco (P21, P22) |
| `banca_peixe` | (4,5; 0; 2,4), girada 180° | a caixa creme (P17) |
| `borda_pedras_2m` | y −1,0, com +Z encostado na face: ao pé do cais (z −3,1), dos 2 lados da carreira (x ±2,2; z −4..−7), no pé da varanda e na beira do canal em z −10,5 (aí girada 180°). Gire e alterne com `pedra_limo` | quebra a aresta reta (P29 a, b, d, e) |
| `pedra_limo` | cantos: (−2,4; −1,0; −7,2), (2,4; −1,0; −7,2), pé das réguas, ponta da vala | idem |

## 4. Fogo, fumaça, borda da água e fundo
**Fogo (P20).** `fogo/chama_0..3.png` e `fogo/fogo_caldeira_0..5.png`: 32 × 48 px = 0,5 × 0,75 m a 64 px/m, alpha recortado.
- 2 quads cruzados, sem luz, emissivos, com a base na brasa (nó `brasa`, 0,68 m acima do pé da caldeira). 0,10 s por quadro.
- `fogo/brasa_0..1.png` (32 × 16): leito de brasa deitado no braseiro, alterna a cada 0,4 s.
- Na cheia (brasa abafada): esconda a chama e deixe só a brasa com a energia baixa.

**Fumaça (P19).** `fogo/fumaca_0..3.png`, 32 × 48, cinza claro neutro para o jogo tingir (escura na baixa, branca na cheia). 0,25 s por quadro, em quad virado para a câmera a partir do nó `fumaca`.

**Borda da água (D070, P29).**
- `agua/espuma_borda_0..3.png`: 128 × 24 px = 4 m × 0,75 m a 32 px/m, repete em U. **Deita na água**, colada na borda: a linha de cima da textura (v = 0) encosta no cais, na rampa ou na estaca; a de baixo é em lobos redondos, com bolhas e respingos soltos. Substitui os quads em pé.
- Ritmo: troque junto com `agua_mar_0..3` (0,30 s por quadro): 0 chega, 1 estoura, 2 espalha, 3 some.
- `agua/espuma_anel_0..3.png`: 32 × 32 = 1 m, anel irregular para o pé de cada estaca e de cada pedra.
- As pedras (`borda_pedras_2m`, `pedra_limo`) sobem 0,85 a 1,02 m do patamar: aparecem na cheia (0,7 m de água) e na baixa.
- A emenda reta em z −10,5 some quando a água for um plano só (D069); não fiz peça para ela.

**Mundo contínuo (D071).** Tudo cartão sem luz, com alpha recortado; cada cartão é 1 draw call.
| Peça | Tamanho no mundo | Onde | Base em y |
|---|---|---|---|
| `rua_fundo.glb` | 88 × 40 m, calçada que repete (2 m por ladrilho) | já no mundo: x −40..48, z 7..47 | topo em 0 |
| `fundo/fundo_casario_perto.png` (512 × 128) | 32 × 8 m por repetição; 3 repetições = 96 m | z 24, de x −44 a 52 | 0 |
| `fundo/fundo_casario_longe.png` (512 × 96) | 51 × 9,6 m por repetição; 3 repetições | z 40; e nas pontas, em x −40 e x 48, girado 90°, para fechar V2 e V3 | 1,0 |
| `fundo/fundo_morro.png` (512 × 128) | 128 × 32 m por repetição; 2 repetições | z 70 | 0 |
| `fundo/navio_longe_a.png` (96 × 72) | 48 × 36 m | (−60; −0,3; −180) | linha d'água |
| `fundo/navio_longe_b.png` (64 × 56) | 32 × 28 m | (70; −0,3; −240) | linha d'água |
| `fundo/ilha_longe.png` (192 × 48) | 192 × 48 m | (110; −0,3; −320) | linha d'água |

- O chão cobre o que hoje é vazio ao sul da rua e esconde o pé do cilindro do horizonte.
- Os 2 navios em cartão são a versão polida (casco em 2 tons, velas ferradas, flâmula). O anel de navios que o dono aprovou continua.
- A leste do cais e a oeste da varanda (V4, V5) o que falta é água até o horizonte: é o plano d'água, não arte.

## 5. Julgamento em lineup (do produtor) e o que ficou fraco
| Peça | Nota | Observação |
|---|---|---|
| Chama | 88 | lê como fogo de pixel; 3 línguas que trocam de altura |
| Cartões de terra, navios, ilha | 86 | casario em cal e telha; a torre da 2ª fila saiu torta no telhado |
| `dano_portinhola`, `dano_arca`, `dano_banca` | 85, 84, 85 | a tampa da arca é turquesa demais e lisa |
| `dano_barril`, `dano_tabua`, `dano_estrado` | 84, 84, 82 | o estrado caído é pequeno e lê pouco |
| `dano_cofre_alfandega` | 80 | **a ferrugem saiu em manchas vermelhas**, perto do vermelho de boia |
| `pilar`, `viga_6m`, `verga_*`, `empena` | 85, 84, 84, 84 | corretos e simples |
| `parede_carroca_4x3` | 84 | a tinta turquesa das folhas é forte; pode competir com o guarda-corpo |
| `estacas_cabo_rampa`, `estacas_cabo_1m` | 86 | iguais à cerca aprovada |
| `placa_parede` | 84 | âncora legível; a caída lê |
| Espuma da borda | 84 | lobos redondos; não vi animada nem sobre a água do jogo |
| `borda_pedras_2m`, `pedra_limo` | 82 | 2ª volta (as primeiras pareciam cones). Ainda são muito "em pé"; o limo é uma faixa só |
| Provas secas | 82–85 | pequenas; a estopa e a corda leem, a rede é um monte escuro |
| Provas molhadas | 80 | diferença sutil de longe; depende dos pingos |
| Fumaça | 76 | **fraca:** 4 bolas com furos; em 32 × 48 lê pouco. Uma partícula com 1 bola por sprite ficaria melhor |
| `banca_peixe` | 85 | o peixe agora é cinza-azulado |

**O que ficou de fora ou por conferir**
1. **Nada foi visto no jogo.** Cerca de rampa, vergas, empena e parede da carroça têm encaixe calculado no papel, contra as medidas do inventário.
2. **Cena montada de teste não foi refeita** com as peças do r4; só os lineups.
3. **Fumaça e cofre** pedem outra volta. **Pedras** também, se o dono ainda achar a borda dura.
4. **Lajotas regulares da calçada:** não mexi, porque o chão é Keep do dono.
5. **Danos trocados da Torre e da Mansão** (T1, M7 do inventário): não são deste lote.
6. **Par quebrada + `_ok` em arquivos separados:** não exportei; só o GLB de 2 estados.
7. **Casco e mastro da coca**, rede de parede, painel de ganchos, gaivota: continuam faltando.
8. Sem crítica isolada das peças novas.

## Linhas para o DEVLOG
- **Arte do Porto, r4 (D068–D073):** 29 GLB novos e 1 regravado contra o inventário de placeholders. Provas: estopa, rede podre, corda alcatroada e caixote quebrado (secas e molhadas) e espinha. Danos trocados em 2 estados: banca, barril, arca, cofre da alfândega, portinhola, estrado e tábua, mais a placa de parede. Arquitetura: pilar, viga, 2 vergas, empena, meia parede, parede da porta da carroça num módulo só e janela com vidro. Cerca de rampa no desenho da cerca aprovada. Banca de peixe regravada.
- **Efeitos em pixel art:** chama da caldeira (4 e 6 quadros), brasa, fumaça (4 quadros), espuma de borda deitada em lobos (4 quadros) e anel de espuma para estaca, manchas de vinho e de maresia, pingos do molhado.
- **Borda e mundo contínuo:** pedras de enrocamento com limo para quebrar a aresta da água; chão de calçada de 88 × 40 m ao sul da rua; cartões de casario em 2 filas e morro; 2 navios polidos e uma ilha ao fundo. Distâncias no relatório.
- **Sem Meshy (0 créditos).** Nada montado no jogo nem visto pelo dono; fumaça, cofre e pedras ficaram fracos. Relatório em `conceito/rodadas/porto/r4/RELATORIO-ARTE.md`.
