# Mansão: arte do passeio do dono r36 (D082–D084)

## Como foi feito
- Tudo na Forge. Meshy não foi preciso, nem para o lustre nem para a limusine: nenhum crédito gasto e o `custo.md` não muda.
- Não toquei em `game/scripts` nem nos JSON.
- **Estado:** pronto para o programador. Nada aqui está aceito; quem aceita é o dono.
- Julguei com `--lab-luz=gala`.
- Para refazer, na raiz da Forge: `bash projects/frame-and-deny-jam/constroi_mansao_r1.sh [--sem-modelo] [ma_id ...]`.
- Código novo: `scripts/mansao_r4_geo.py` e `mansao_r4_pinta.py`, chamados por `mansao_gen.py` e `mansao_pinta.py`.
- Peças em `game/assets/modelos/mansao/`.
- As peças refeitas guardam o **mesmo nome, pivô e nós**: o jogo as pega sem mudar código, salvo onde digo.

## Lineups (nesta pasta)

| Arquivo | O que mostra |
|---|---|
| `lineup_gala_salao.png` | Lareira e espelho, estante, aparador, escrivaninha |
| `lineup_gala_fachada_janela_lustre_fogao.png` | Fachada, janela alta, lustre, fogão com coifa |
| `lineup_gala_cozinha.png` | Fogão, prateleira de cobre, prateleira de louça, mesa de trabalho, réstia |
| `lineup_gala_sinuca.png` | Mesa de sinuca e as 16 bolas |
| `lineup_gala_patio_portao.png` | Do portão: fachada, árvores, limusine, canteiros, isolamento |

## Onde cada peça vai

### 1. Lareira e espelho (dono_02)
`lareira_gala.glb` foi refeita. Mesmo lugar (2,0; 0; −3,0), mesmo pivô (centro da base, costas em z 0) e os mesmos nós `boca`, `fogo`, `console`, `copinho`.

**Lareira:**
- Mármore claro de veio fino e baixo contraste (o veio largo saiu).
- 2 pilastras com coluna torneada canelada e capitel.
- Friso com cartela dourada e dentilhões.
- Cornija em 3 degraus.
- Boca com fundo de tijolo, grelha de ferro e 3 achas com a ponta queimada.
- A cama de brasa na malha `brasa` (para emissivo; o fogo animado é do programador, no nó `fogo`).
- Guarda-fogo de latão com pomos.

**Espelho:**
- Vidro escuro (tons 0–1) com um só reflexo largo e sutil.
- Moldura dourada em 2 camadas, entalhada em pérola (alterna 2 tons a cada 2 texels, aresta clara).
- 4 rosetas e a crista com medalhão e volutas.

**Mudou de tamanho:** ficou 2,6 m de largura (era 2,4) e a soleira chega a 0,65 m. Confira a colisão da lareira; o espelho vai até 2,75 m.

### 2. Lustre
`lustre_gala.glb` foi refeito, com os mesmos estados e nós (`estado_estragado`, `estado_consertado`, `velas`) e o pivô no gancho do teto.
- Dossel e corrente, haste com 3 bulbos.
- 8 braços em S, bobeches e velas; no consertado, as chamas nas malhas `chama_*`.
- 16 pingentes de cristal nos braços e um aro de 16 gotas embaixo (cristal no tom claro, com brilho).
- Estragado: torto 12°, apagado e com 9 cristais faltando.
- 1,4 m de diâmetro, 1,34 m de altura.

### 3. Móveis com acabamento (dono_03)
Os 3 mantêm nome, pivô e nós (`lugar_pasta_*`, `lugar_prata_*`, `porta`, `dobradica`, `artefato`, `copinho`, `abajur`, estados).
- **Em todos:** veio fino no comprimento da tábua (risco de 1 texel, não mancha) e aresta clara. Nada de fio laranja: o ouro é só de acento.

| Peça | O que ganhou |
|---|---|
| `estante_pastas.glb` | Soco, pilastras com almofada, bordo moldado nas prateleiras, cornija em degraus e crista |
| `aparador_cristaleira.glb` | 2 gavetas e 2 portas almofadadas, puxadores de latão, pés torneados, tampo de mármore com borda, cristaleira com portas de vidro em grade (vidro escuro com reflexo sutil), cornija e crista. Estragado: a porta direita pendurada. Altura nova 2,06 m (com a crista) |
| `escrivaninha_barao.glb` | 2 gaveteiros de 3 gavetas com puxadores, gaveta do meio, pés em bolacha, tampo com borda moldada, couro verde com friso dourado, galeria de balaústres atrás, abajur de cúpula verde (2 estados) |

### 4. Janelas
- `parede_janela_alta_2x55.glb` (o mesmo vão):
  - caixilho de 8 cm de verniz em grade de 3 × 4;
  - vidro escuro com reflexo sutil (malha `vidro`);
  - peitoril de mármore com 2 mísulas e moldura dourada fina;
  - frontão sobre a janela.
- A cortina azul do r-placeholder continua (`cortina_veludo.glb`).
- **Janelas da fachada:** ver o item 6.

### 5. Cozinha legível (dono_04). O ponto focal é o fogão
| Peça | Medida e pivô | Onde (a cozinha vai de x −11,5 a −4,5, z −3,0 a 2,5) |
|---|---|---|
| `fogao_fechado.glb` (refeito) | 1,6 × 0,8 × 1,0 m de fogão; pivô e nós `chapa_no`, `panela_vapor` iguais. Agora com 2 fornos de porta com puxador e respiro, trilho de latão, 4 bocas, caldeirão com tampa, frigideira, chaleira, **coifa de cobre** (y 1,74–2,25) com a chaminé até 2,9 m, concha e escumadeira penduradas | O mesmo lugar (−9,7; 0; −2,55) |
| `prateleira_cobre.glb` | 1,6 × 0,35 × 1,2 m; pivô no centro da base, na parede, frente +Z. 5 panelas de cobre penduradas no trilho e 3 tachos em cima | Parede norte, ao lado do fogão: (−7,6; 0,9; −2,98), giro 0 |
| `prateleira_louca.glb` | 1,2 × 0,25 × 1,0 m; pivô igual. 8 pratos de borda azul em pé, 2 travessas, 6 xícaras penduradas | Parede oeste: (−11,48; 1,0; −1,0), giro 90 |
| `mesa_trabalho.glb` | 1,6 × 0,8 × 0,85 m; pivô no centro da base. Tábua de corte com faca, pão, queijo, presunto, cesto de batatas, cebolas, garrafa e tigela | (−6,6; 0; −1,7), giro 0; colisão 1,6 × 0,85 × 0,8 |
| `restia.glb` | 0,7 m de alho e cebola trançados; pivô no prego (topo) | 2 na parede norte: (−8,4; 2,1; −2,97) e (−5,6; 2,1; −2,97) |

### 6. Pátio olhando do portão
| Peça | Medida e pivô | Onde |
|---|---|---|
| `fachada.glb` (refeita) | 8,0 × 6,95 m; mesmo pivô e nós (`janela_1..4_no` com as malhas `janela_*` acesas, `porta_no`) | O mesmo lugar (0; 0; 3,82). Ganhou cunhais nas quinas, friso no embasamento, cornija com dentilhões e frontão, janelas com moldura, mísula e peitoril (as de cima com frontão), e a **porta de entrada imponente**: 2 folhas almofadadas com aldrabas, 2 colunas, entablamento, frontão e 2 degraus. Os degraus avançam até z 4,72 (x ±1,3): confira com os lampiões em (±1,5; 4,7) |
| `arvore_jardim.glb` (refeita) | 5,2 m, copa em 8 massas de folha em pixel, nada de bola | Os mesmos 3 lugares |
| `limusine.glb` | 5,4 × 1,85 × 1,85 m, anos 1920: capô comprido, radiador, para-lamas soltos, estribo, cabine de 3 janelas, capota, estepe, faróis, 4 rodas de raio. Laca escura e frisos de prata, apagada (é noite); pivô no centro da base, frente +X | Estacionada no pátio leste, vista do portão: (1,6; 0; 7,5), giro 0 (ocupa x −1,1..4,3); colisão 5,4 × 1,8 × 1,85 |
| `canteiro_2m.glb` | 2,0 × 0,64 × 0,76 m: borda de pedra, sebe de buxo aparada, topiárias e flores brancas miúdas; pivô no centro da base, ao longo de X | Ladeando a porta: (−2,6; 0; 4,6) e (2,6; 0; 4,6). Ao pé do muro sul por dentro: z 8,4, x −10,5, −8,5, −0,5 e 1,5 |

### 7. Sinuca (D084)
| Peça | Medida e pivô | Onde |
|---|---|---|
| `mesa_sinuca.glb` | 2,7 × 1,5 × 0,86 m (feltro a 0,80 m); pivô no centro da base, ao longo de X. 6 pernas torneadas, saia com cantos de latão, bordas de madeira com diamantes de latão, tabelas e feltro verde de sinuca, 6 caçapas com aro de latão e bolsa, o triângulo e o taco em cima | No lugar da `mesa_banquete`, no centro do salão: (0; 0; 0,8), giro 0. Colisão 2,7 × 0,86 × 1,5. Nós: `lugar_bola_1..15` (o triângulo de 5 fileiras, vértice para −X, em y 0,80), `lugar_bola_branca` (−0,7; 0,8; 0), `cacapa_1..6`, `mesa` |
| `bola_sinuca_1..15.glb`, `bola_sinuca_branca.glb` | Ø 0,08 m (um pouco maior que a real, 57 mm, para ler no chão); pivô no centro da base. 1–8 lisas e 9–15 listradas (faixa colorida no meio, branco em cima e embaixo), nas cores de sinuca; o número preto num disco branco dos 2 lados | Provas pequenas pela casa (D084); `tam` = (0,08; 0,08; 0,08) |

### 8. Isolamento de porta (D080/D081)
| Peça | Medida e pivô | Onde |
|---|---|---|
| `isolamento_reforma.glb` | Cavalete de obra em A de 1,4 × 1,0 m, tábuas listradas verde-garrafa e marfim, a fita "EM REFORMA" em vinho, lata de tinta e pano; pivô no centro da base, ao longo de X, frente +Z | Porta salão ↔ cozinha (o vão em x −4,25, z −1,6..−0,6): (−3,95; 0; −1,1), giro 90 (a frente para o salão). Vão da galeria no alto da escadaria: em cima do piso do vão (−4,25; 3,0; −2,35), giro 90. Porta de serviço da ala (x −9,5..−8,5, z 2,8): (−9,0; 0; 3,1), giro 0 |

## O que não é arte (do D082, fica com o programador)
- Z-fighting.
- Fechar o muro e pôr colisão nele.
- Porta principal que abre e fecha.
- A porta quebrada só num lugar de porta.
- Móveis tapados pela cortina.
- Estrelas piscando: dá para fazer com o mesmo `ceu_noite_mansao.png` mais um shader de cintilação, ou eu faço uma 2ª versão do céu com outras estrelas acesas para alternar. É só pedir.
- **D083, o ambiente novo do 2º andar:** espero a lista do `conceito/mansao-r3.md`.

## O que conferi e o que não conferi
- **Conferi:**
  - Tudo com `--lab-luz=gala`.
  - O pátio montado de dentro do portão (`cena_patio36.json` nesta pasta) e a cozinha montada nas posições sugeridas (`cena_cozinha.json`).
  - Toda peça passou na validação da Forge.
- **Corrigido depois do 1º lineup:**
  - A textura de 5 peças falhou num índice de máscara (o GLB saiu com a textura velha) e foi refeita.
  - A madeira saía em manchas grandes: agora é veio fino.
  - O vidro da cristaleira tinha riscos claros demais: agora é escuro com reflexo sutil.
  - O feltro da sinuca saía manchado: agora é liso com fio de pelo.
- **Não conferido:**
  - No jogo de verdade.
  - As colisões novas (lareira mais larga, mesa de sinuca, limusine, mesa de trabalho).

---

## D090: sinuca nas medidas novas e Sala de Bilhar (`mansao-r3.md` §6)
- Código: `scripts/mansao_r5_geo.py`. A pintura fica em `mansao_r4_pinta.py`.
- Todas as peças estão em `game/assets/modelos/mansao/`.
- **Substitui o item 7 acima:** a mesa e as bolas foram refeitas nas medidas do §6.

### Sinuca do salão (substitui o item 7)
| Peça | Medida e pivô | Onde |
|---|---|---|
| `mesa_sinuca.glb` | 2,6 × 0,85 × 1,4 m (comprimento em X, pano a 0,79 m, borda a 0,85 m), 6 pernas torneadas, cantos de latão, diamantes, 6 caçapas, taco e o **triângulo de madeira de 7 lugares**; pivô no centro da base | No lugar da `mesa_banquete`: (0; 0; 0,8), giro 0. Colisão 2,6 × 0,85 × 1,4. Nós: `lugar_bola_0..6` (fileiras 1-2-3 com o vértice para −X e a 7ª atrás, no meio; y = 0,79, a base da bola), `cacapa_1..6`, `mesa` |
| `bola_sinuca_1..7.glb` | Ø 5,7 cm; pivô no centro da base. Amarela 1, azul 2, vermelha 3, roxa 4, laranja 5, verde 6, grená 7, cada uma com o número preto num disco branco dos 2 lados | Provas pequenas; `tam` (0,057; 0,057; 0,057). As bolas 8–15 e a branca da 1ª entrega saíram da lista (o §6 pede 7) |

### Sala de Bilhar: kit (pé-direito 3 m, piso em y 3,0)
**Estilo:** mais íntimo que o salão.
- Lambri escuro alto (1,2 m) em almofadas.
- Friso dourado.
- Papel de parede vinho com damasco.
- Cornija escura.
- Janelas de caixilho grosso com vidro escuro.

As paredes usam o pivô do kit: canto de baixo-esquerdo de trás, com a **frente +Z para dentro da sala**. A espessura é 0,25 m, com a face de dentro nas medidas do §6.

| Parede | Peças, em ordem | Pivô (y 3,0) e giro |
|---|---|---|
| Norte (face z −8,0, olhando +Z) | `parede_bilhar_1x3` com escala X 0,5 (x −11,5..−11), `parede_bilhar_janela_2x3` (−11..−9, janela em x −10), `parede_bilhar_1x3` (−9..−8), `parede_bilhar_janela_2x3` (−8..−6, janela em x −7), `parede_bilhar_1x3` com escala X 0,5 (−6..−5,5) | Giro 0, pivô em (x_início; 3,0; −8,25) |
| Oeste (face x −11,5, olhando +X) | `parede_bilhar_15x3` (z −3..−4,5), `parede_bilhar_janela_2x3` (−4,5..−6,5, janela em z −5,5), `parede_bilhar_15x3` (−6,5..−8) | Giro 90, pivô em (−11,75; 3,0; z_início), com a peça descendo para −Z |
| Leste (face x −5,5, lisa) | `parede_bilhar_2x3` (z −8..−6), `parede_bilhar_2x3` (−6..−4), `parede_bilhar_1x3` (−4..−3) | Giro −90, pivô em (−5,25; 3,0; z_início), subindo para +Z |
| Sul (face z −3,0, a porta da galeria) | `parede_bilhar_2x3` (x −11,5..−9,5), `parede_bilhar_2x3` (−9,5..−7,5), `parede_bilhar_porta_2x3` (−7,5..−5,5) | Giro 180, pivô no canto direito (x_fim; 3,0; −2,75) |

- **A porta não cabe centrada em x −6,0.** Com 1,2 m de largura ela iria de −6,6 a −5,4 e entraria 0,1 m na parede leste (face em −5,5). Na peça o vão ficou centrado em **x −6,6** (−7,2..−6,0), com 0,5 m de parede até a quina. O nó `vao` marca o centro. Se o programador preferir outro x, refaço a peça.
- **Piso:** `piso_parquet_2x2.glb` em y 3,0 (3 × 3 módulos; a última fileira com escala Z 0,5).
- **Teto:** `teto_2x2.glb` em y 6,0.

### Sala de Bilhar: por fora (a ala nova na fachada norte)
- **2º andar** (y 3,0–6,0): pedra quente como a ala da cozinha, cornija com beiral.
  - Peças: `fachada_bilhar_2x3`, `fachada_bilhar_15x3`, `fachada_bilhar_1x3` e `fachada_bilhar_janela_2x3`.
  - A janela de 1,0 × 1,4 m, com o peitoril a 0,9 m, casa com a de dentro. O vidro aceso é a malha `janela_1`, com nó `janela_1_no`.
  - São cascas de 0,1 m; o pivô é o canto de baixo-esquerdo de trás, frente +Z para fora.
- **Térreo** (o alpendre fechado, y 0–3): `fachada_ala_2x3` e `fachada_ala_1x3` (nova), sem porta.

| Face | Peças, em ordem | Pivô e giro |
|---|---|---|
| Norte (z −8,25, olhando −Z) | Em cima, de oeste a leste: `fachada_bilhar_1x3` com escala X 0,75 (pivô x −11,0: cobre −11,75..−11, **fecha a quina**), `fachada_bilhar_janela_2x3` (pivô −9,0), `fachada_bilhar_1x3` (−8,0), `fachada_bilhar_janela_2x3` (−6,0), `fachada_bilhar_1x3` com escala X 0,75 (pivô −5,25, fecha a quina leste). As janelas ficam em x −10 e −7. Embaixo: `fachada_ala_2x3` com pivô em −9,5 (escala X 1,125), −7,5 e −5,25 (escala X 1,125) | Giro 180, pivô na ponta leste de cada peça: (x_fim; y; −8,25) |
| Oeste (x −11,75, olhando −X) | Em cima: `fachada_bilhar_15x3`, `fachada_bilhar_janela_2x3` (z −6,5..−4,5), `fachada_bilhar_15x3`. Embaixo: `fachada_ala_2x3` ×2 e `fachada_ala_1x3` | Giro −90, pivô em (−11,75; y; z_início), subindo para +Z a partir de −8 |
| Leste (x −5,25, olhando +X) | Em cima: `fachada_bilhar_2x3` ×2 e `fachada_bilhar_1x3`. Embaixo: `fachada_ala_2x3` ×2 e `fachada_ala_1x3` | Giro 90, pivô em (−5,25; y; z_início), descendo para −Z a partir de −3 |

- **Telhado:** `telhado_bilhar.glb`, meia-água de ardósia de 6,5 × 5,5 m, alta junto da casa (+0,9 m) e caindo para o norte com beiral de 0,3 m, rufo de cobre.
  - Pivô no canto sul-oeste em (−11,75; 6,0; −2,75), giro 0; cresce para +X e −Z.

### Sala de Bilhar: móveis (§6). Pivô no centro da base, frente +Z
| Peça | Medida | Onde (giro) |
|---|---|---|
| `mesa_bilhar.glb` (só cenário, com 3 bolas e o taco no pano) | 1,4 × 0,85 × 2,6 m, comprimento em Z | (−8,5; 3,0; −5,5), giro 0 |
| `porta_tacos.glb` (6 vagas, nós `lugar_bengala_0..5` na base de cada vaga, 2 tacos guardados, placar de lousa) | 1,2 × 1,6 × 0,15 m | Parede leste, frente −X: (−5,6; 3,1; −5,5), giro −90 (o centro em y 3,9, como no §6) |
| `poltrona_couro.glb` (capitonê, braços rolados) | 0,8 × 0,9 × 0,8 m | (−10,7; 3,0; −3,8) e (−10,7; 3,0; −7,2), giro 90 (de frente para a mesa) |
| `aparador_bebidas.glb` (2 portas, tampo de mármore, bandeja com 2 licoreiras de vinho, copos, charutos) | 1,4 × 0,9 × 0,45 m | (−5,8; 3,0; −7,2), giro −90 |
| `cinzeiro_pe.glb` (latão, com o charuto) | 0,3 × 0,7 × 0,3 m | (−9,6; 3,0; −3,6) |
| `luminaria_bilhar.glb` (3 cúpulas verdes em barra de latão; malhas `lampada_*` para emissivo, sem luz nova) | 1,6 × 0,4 × 0,4 m; pivô no topo das correntes | Pivô em (−8,5; 5,05; −5,5) (o centro da peça fica em y 4,85, como no §6), giro 90 (ao longo da mesa) |
| `quadro_caca.glb` (perdigueiro e cervo, moldura dourada) | 0,9 × 0,65 m; pivô no centro da base, na parede | Parede norte entre as janelas (−8,5; 4,6; −7,98), giro 0; parede oeste (−11,48; 4,6; −7,2), giro 90; parede sul (−9,5; 4,6; −3,02), giro 180 |
| `dano_porta_bilhar.glb` (2 estados, `prego_0..1`; mesmo contrato do `dano_portinhola` do Porto) | 1,2 × 2,2 m | No vão da porta, (−6,6; 3,0; −3,0), giro 180 (a frente para dentro da sala). No P/M vai a fita "em reforma" (`isolamento_reforma.glb`) |

- **"Mesa de jogo" do pedido:** é a mesa de bilhar com a luminária baixa sobre ela.

### Lineups do D090 (gala)
| Arquivo | O que mostra |
|---|---|
| `lineup_gala_sinuca.png` | Mesa de sinuca do salão e as 7 bolas |
| `lineup_gala_bolas_perto.png` | As bolas de perto, no chão (o número lê) |
| `lineup_gala_bilhar_dentro.png` | A Sala de Bilhar montada nas medidas do §6, vista da porta |
| `lineup_gala_bilhar_porta.png` | A sala vista do canto noroeste, para a porta (o dano no estado estragado) |
| `lineup_gala_bilhar_fora.png` | A ala nova por fora, do noroeste |

- As cenas estão em `cena_bilhar.json` e `cena_bilhar_fora.json`, gerados por `cena_bilhar.py`.
- **A ver:**
  - Na quina noroeste de fora sobra uma fresta de 10 cm entre a casca norte e a oeste. Ou a casca oeste começa em z −8,35, ou eu faço um cunhal de canto (0,35 × 6 m). É só pedir.
  - A bola 7 do 1º lineup ainda era a de 8 cm; o GLB atual já é o de 5,7 cm.

## Adendo r38 (auditoria do crítico, nota 85)
**Lustre (`mansao/lustre_gala.glb`):** mesmos nós e estados.
- O aro fechado, que de baixo virava um disco laranja, foi trocado por 16 barras finas, que deixam ver o miolo.
- Embaixo agora há uma pinha de cristal (o arremate) e 24 contas de cristal em 3 voltas, visíveis de baixo.

**Limusine (`mansao/limusine.glb`):** mesmo nome e pivô (centro da base, frente +X).
- **Medidas:** passou de 5,4 × 1,85 m de altura para 6,2 × 1,8 × 1,62 m. Ficou mais longa e mais baixa.
- **Frente:** capô comprido com respiros, radiador, para-choques, faróis com vidro.
- **Lateral:** para-lamas em 3 segmentos, 3 janelas por lado com friso e maçaneta.
- **Traseira:** baú, estepe e para-choque.
- **Vidros:** um reflexo diagonal claro.

**Para o programador (não mexi em scripts):** a caixa de colisão em `mansao_sala.gd:502` ainda usa as medidas antigas. Com a limusine nova ela fica:
`s.caixa_colisao(Vector3(6.2, 1.62, 1.8), Vector3(1.6, 0.81, 7.5))`
Na posição (1,6; 0; 7,5) a peça ocupa x −1,5..4,7.

**Lineups (luz `gala`):**
- `lineup_r38_limusine.png`
- `lineup_r38_limusine_lado.png`
- `lineup_r38_lustre_de_baixo.png`

**Sobras:** em `game/assets/modelos/mansao/` ficaram `bola_sinuca_8.glb` e `bola_sinuca_9.glb`, que nada usa. Apago se pedirem.

## Adendo r39 (portas ao vento, CR-10)
Forge (`scripts/mansao_r6_geo.py`), sem Meshy. Os GLB já estão em `game/assets/modelos/mansao/`. Não mexi em scripts nem em JSON.

### 1. Porta da frente: 2 folhas separadas
- **Peças:** `porta_frente_folha_e.glb` e `porta_frente_folha_d.glb`.
- **Medidas:** cada folha tem 0,71 × 2,58 m e 5 cm de espessura.
- **Detalhe:** almofadas com moldura por fora e almofadas lisas por dentro, rodapé de latão, aldraba por fora, puxador por dentro e 3 dobradiças. A folha direita tem a mata-junta que cobre a fresta do meio.
- **Pivô:** no eixo da dobradiça, na base da fachada (y 0; a folha vai de y 0,32 a 2,90) e no meio da espessura. Frente +Z é o lado de fora.

| Folha | Pivô no mundo | A folha vai para | Eixo | Aberta (90° para dentro) |
|---|---|---|---|---|
| esquerda (`_e`) | (−0,75; 0; 3,965) | +X | Y | giro Y **+90°** |
| direita (`_d`) | (+0,75; 0; 3,965) | −X | Y | giro Y **−90°** |

- **Encaixe:** é o mesmo pivô e o mesmo sinal que o `_porta_frente()` já usa (`piv` em x ±0,75 e `-lado * 90`). Basta pôr o GLB como `visual` em `pv.folha(...)`.
- **O que esconder na fachada:** os nós `porta_folha_0/1`, `porta_almofada_0/1_0/1`, `porta_aldraba_0/1` e `porta_vao`. A `porta_bandeira` fica.

### 2. Porta do vão cozinha → serviço (dano de porta do dragão)
- **Peça:** `dano_porta_servico.glb`, uma folha de 0,95 × 1,94 m.
- **Medida do vão:** medi na arte. O vão da `parede_cozinha_porta_2x3` (e o do greybox, x −9,5..−8,5) tem **1,0 × 1,96 m**, com 0,95 m entre batentes, e não 1,4 m. A folha de 0,9 × 1,8 deixava frestas sobretudo em cima (16 cm).
- **Variante de 1,4 m:** se o vão for alargado, existe `dano_porta_servico_14.glb` (uma folha de 1,4 × 1,94 m, mesmo contrato).
- **Estados:** `estado_estragado` e `estado_consertado`, **sem nós de prego**.
  - Estragada: a folha despencou da dobradiça de cima (caída 7° e saindo da parede), há um rombo na almofada de cima e a almofada caída no chão.
  - Consertada: a prumo.
- **Detalhe:** almofadas nas 2 faces, travessa no meio, maçaneta dos 2 lados e ferragem de ferro.
- **Pivô da peça:** centro da base, na parede, como todo dano. Frente +Z é o lado da cozinha (normal (0, −1) no mundo).
- **Pivô da folha:** o grupo `giro_con`, pivô em (−W/2; 0,3; 0) da peça (x −0,4735 na de 0,95 m; x −0,696 na de 1,4 m), eixo Y. Com −100°, como o `alternar_porta()` já faz, ela abre para a cozinha.
- **Peças da parede comum:** `batente_0/1`, `padieira` e `fundo` continuam com esses nomes (o jogo os esconde no vão).

**Para o programador:** o `tam` do dano no vão passa a ser (0,95; 1,94; 0,08), ou (1,4; 1,94; 0,08) na variante. Com o pivô na base, a altura do nó é y = tam.y / 2 = 0,97. O modelo novo é `res://assets/modelos/mansao/dano_porta_servico.glb`; hoje o `p_dano_porta` aponta para `dano_porta_mansao.glb`.

### Lineups (luz `gala`)
- `lineup_r39_porta_frente_fora.png`: do pátio, a esquerda fechada e a direita aberta para dentro. A bandeira está escondida só no lineup.
- `lineup_r39_porta_frente_dentro.png`: de dentro.
- `lineup_r39_porta_servico.png`: estragada e consertada.
- `lineup_r39_porta_servico_14.png`: a variante de 1,4 m.

**Não conferido:** dentro do jogo, girando.
