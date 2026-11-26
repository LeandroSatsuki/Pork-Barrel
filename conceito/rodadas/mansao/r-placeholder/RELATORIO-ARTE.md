# Mansão: arte da rodada placeholder (M1–M8 do inventário do Porto r4, e o que o coordenador acrescentou)

## Como foi feito
- Tudo na Forge, sem Meshy, com a paleta `A3ma`.
- Na paleta só acrescentei, no fim de `estilo_fd.py`: `cristal`, `veludo_azul`, `lasca`, `hera`, `cipreste`, `telhado_noite` e `parede_noite`.
- Peças em `game/assets/modelos/mansao/`, unidade em metro.
- Para refazer, na raiz da Forge: `bash projects/frame-and-deny-jam/constroi_mansao_r1.sh [--sem-modelo] [ma_id ...]`.
- Código novo:
  - `scripts/mansao_r3_geo.py` e `mansao_r3_pinta.py`, chamados por `mansao_gen.py` e `mansao_pinta.py`;
  - `ceu_noite_mansao.py` e `agua_pia_mansao.py`, que geram os PNG.
- Medidas em `.cache/mansao_r1/medidas.json`.
- Não mexi em `game/scripts` nem nos JSON.
- **Estado:** pronto para o programador. Nada aqui está aceito; quem aceita é o dono.

## Lineups em luz de gala (nesta pasta)

| Arquivo | O que mostra |
|---|---|
| `lineup_gala_patio_ala.png` | Do pátio (−3,5; 1,6; 8,3) olhando a ala da cozinha: fachada de baixo com a porta de serviço, o andar de cima recuado com 2 janelas acesas, a fachada do salão à direita |
| `lineup_gala_patio_fundo_sul.png` | Do pé da casa olhando o portão: muro com hera, ciprestes, telhados vizinhos e o céu novo |
| `lineup_gala_patio_fundo_leste.png` | Ao longo da fachada para o sudeste |
| `lineup_gala_danos_a.png`, `lineup_gala_danos_b.png` | Os 7 danos, cada um estragado ao lado do consertado |
| `lineup_gala_andar_de_cima.png` | Paredes de cima, divisória, verga, laje com o parquet novo, cortina azul |
| `lineup_gala_taca_carruagem.png` | Carruagem nova, taça e taça quebrada |

As 3 vistas do pátio são cenas montadas nas coordenadas do jogo (`cena_patio.json`, nesta pasta), com a opção nova `--lab-cena` do `lineup.gd`. Elas provam as distâncias e as alturas das camadas de fundo do ponto do jogador.

## Item por item: onde cada peça vai e qual caixa troca

### M7: danos trocados (os 7 de `mansao.json` `trocar_danos`)
Todos seguem o formato dos `dano_*` do Porto:
- os nós irmãos `estado_estragado` e `estado_consertado`, mais `prego_0` e `prego_1`;
- pivô no centro da base, frente +Z;
- medidas iguais ao `tam` do gerador.

O estrago está desenhado de propósito: a quebra mostra a lasca crua (madeira clara) ou o vão escuro. Não é a peça torta.

**Para o programador:** em `trocar_danos`, troque `"modelo": "manter"` por `"modelo": "res://assets/modelos/mansao/<glb>.glb"`, como no Porto. Hoje a caixa de cor vem daí (`gerador.gd`:566).

| Chave | Nome | GLB | `tam` (m) | Estragado | Consertado |
|---|---|---|---|---|---|
| `p_dano_mesa` | `p_dano_mesa_jantar` | `dano_mesa_jantar` | 1,0 × 0,44 × 0,6 | Tampo de mármore partido em 2 (a metade direita escorregou e escora no chão, com a face da quebra clara); perna da frente lascada (toco em pé e o resto deitado); saia pendurada | Tampo inteiro, friso dourado na saia |
| `p_dano_cadeira` | `p_dano_cadeira_torneada` | `dano_cadeira_torneada` | 0,477 × 0,9 × 0,526 | Travessa do encosto partida (a metade direita pendurada), balaústre caído no assento, perna lascada, estofado rasgado | Inteira, estofado de veludo com botões dourados |
| `p_dano_gaveta` | `p_dano_gaveta_mansao` | `dano_gaveta_mansao` | 0,7 × 0,51 × 0,575 | Gaveta de cima arrancada (meio para fora, caída para a frente, o miolo de madeira crua à vista), espelho da fechadura no chão, 2 papéis, o vão escuro | 2 gavetas fechadas, puxadores de latão |
| `p_dano_cofre` | `p_dano_cofre_escritorio` | `dano_cofre_escritorio` | 0,562 × 0,61 × 0,588 | Porta arrombada aberta 70° e caída na dobradiça, risco de metal claro, mostrador arrancado no chão, interior escuro com 2 pastas | Fechado: verde-garrafa com quadro dourado, mostrador e alavanca de latão |
| `p_dano_porta` | `p_dano_porta_mansao` | `dano_porta_mansao` | 0,9 × 1,8 × 0,106 | Folha despencada da dobradiça de cima (7° e saindo da parede), uma almofada arrancada (rombo escuro com a borda lascada; a almofada caída no pé) | A prumo, 4 almofadas, maçaneta de latão |
| `p_dano_prateleira` | `p_dano_prateleira_mansao` | `dano_prateleira_mansao` | 0,9 × 0,216 × 0,32 | Mão-francesa esquerda arrancada (pendurada, os 2 furos na parede), tábua caída 13° | Nivelada, borda dourada |
| `p_dano_degrau` | `p_dano_degrau_marmore` | `dano_degrau_marmore` | 0,9 × 0,11 × 0,18 | Mármore rachado em 2, a metade direita afundada e inclinada, uma lasca solta, vão escuro na racha | Inteiro, com bocel de latão |

- **Danos de parede (porta e prateleira):** frente +Z e costas na parede (z −0,053 e −0,16).
- **Partes caídas fora do `tam`:** a perna deitada, a almofada e o mostrador ficam no chão, então o contorno do estragado passa um pouco do `tam`. O maior é a mesa: 1,13 × 0,82 m.

### M2: a ala da cozinha por fora (o "creme liso embaixo e verde liso em cima")
São cascas para a face de fora das paredes do greybox. O pivô é o canto de baixo-esquerdo de trás, com frente +Z (para o pátio) e sem giro.
- **Pedra:** a mesma pedra quente da fachada do salão.
- **Correção nas duas fachadas:** a junta das pedras saía na vertical e lia como tábuas. Inverti a fiada para 0,3 m de altura × 0,8 m de comprimento. Isso também corrige `fachada.glb`, cuja textura foi refeita sem mudar a geometria.

| Peça | Medida | Posição (mundo) | Troca |
|---|---|---|---|
| `fachada_ala_2x3` | 2 × 3 m (casca de 0,1 m; cornija de 0,28) | (−11,5; 0; 2,8) | Face de fora do trecho sul de 2 m (`mansao_sala.gd`:59–63, caixa em x −10,5) |
| `fachada_ala_porta_1x3` | 1 × 0,82 m, só sobre o vão (y 2,18–3,0) | (−9,5; 0; 2,8) | Face de fora da verga 1,0 × 0,6 da porta de serviço; o vão de 1,0 × 2,2 m continua livre |
| `fachada_ala_2x3` ×2 | — | (−8,5; 0; 2,8) e (−6,5; 0; 2,8) | Face de fora do trecho de 4 m (caixa em x −6,5) |
| `telhado_ala_7x2` | 7,0 × 2,17 m, meia-água de ardósia com rufo de cobre | (−11,5; 3,0; 0,8) | A laje lisa por cima da cozinha, vista de fora |
| `fachada_ala_sup_janela_2x25` | 2 × 2,5 m, janela 0,8 × 1,0 acesa (nó `janela_1_no`) | (−11,5; 3,0; 0,8) | Face de fora da parede sul de cima (7,0 × 2,5 m em z 0,65), na frente do escritório |
| `fachada_ala_sup_2x25` | 2 × 2,5 m | (−9,5; 3,0; 0,8) | Idem |
| `fachada_ala_sup_janela_2x25` | — | (−7,5; 3,0; 0,8) | Idem, na frente da galeria |
| `fachada_ala_sup_1x25` | 1 × 2,5 m | (−5,5; 3,0; 0,8) | Idem, até x −4,5 |
| `fachada_ala_janela_2x3` | 2 × 3 m com janela acesa | **Reserva** | Só se a cozinha ganhar o vão por dentro. Não pus janela no térreo para não abrir por fora uma janela que por dentro é parede |

- As janelas acesas usam as malhas `janela_1` (emissivo, como as `janela_` da fachada do salão).
- As 2 de cima casam com a `parede_cima_janela_2x25` por dentro (mesma altura e mesmo x quando a de dentro vai girada 180°).

### O "bloco verde chapado" do andar de cima (coordenador)
A parede é verde e lisa porque são as caixas `COR_PAREDE` do greybox. As peças novas trocam as 3 caixas:

| Caixa do greybox | Peça | Como |
|---|---|---|
| Parede sul 7,0 × 2,5 × 0,3 em (−8; 4,25; 0,65) | `parede_cima_janela_2x25` ×2, `parede_cima_2x25` ×1, `parede_cima_1x25` ×1 (2 × 2,5 m e 1 × 2,5 m, pivô do kit, frente +Z) | Face de dentro virada para o norte: giro 180°, pivô em (x_direito; 3,0; 0,75). A sequência de oeste para leste: janela, lisa, janela, 1 m. Casa com a fachada de fora |
| Divisória 0,3 × 2,5 × 1,4 em (−7,5; 4,25; −2,3) | `parede_cima_dupla_14` (1,4 × 2,5 × 0,3 m, 2 faces, pivô no centro da base, ao longo de X) | Em (−7,5; 3,0; −2,3), giro 90° |
| Peça de cima 0,3 × 0,5 × 2,0 em (−7,5; 5,25; −0,6) | `verga_cima_2x05` (2,0 × 0,5 × 0,3 m, pivô no centro da base) | Em (−7,5; 5,0; −0,6), giro 90° |

- **Acabamento:** lambri até 0,9 m, friso dourado, papel com damasco e cornija, iguais às paredes do salão.
- **Placeholder que sobra:** a parede norte e a oeste de cima (`htopo` 5,5) são `COR_COZINHA` até 5,5 m. Pela altura, a faixa de cima delas pode usar `parede_cima_*` empilhada em y 3,0.

### `laje_cima` (coordenador)
Refeita só a textura: o topo agora usa o parquet novo (a mesma rampa e as mesmas juntas de 0,4 m do `piso_parquet_2x2`). O forro de baixo não mudou. Mesmo GLB, mesmo lugar: (−11,5; 3,0; −3,0).

### M1: o pátio acaba no vazio. Fundo barato em camadas (D071)
O pátio vai de x −11,5 a 4,5 e de z 3,5 a 9,0, com o portão em (−4,5; 0; 8,9). Camadas de perto para longe:

| Camada | Peça | Onde | Distância do centro do pátio (−3,5; 6,25) | Altura |
|---|---|---|---|---|
| 1. Muro do jardim | `muro_jardim_4m` (4,06 × 2,72 × 0,66 m, pivô no centro da base, ao longo de X, as 2 faces iguais com hera) | Divisa sul, z 9,0: centro x −8,9 com escala X 1,3 (cobre −11,5..−6,3, até o pilar do portão) e centros x −0,9 e 2,7 com escala X 0,9 (cobrem −2,7..4,5). Divisa leste: (4,75; 0; 6,25), giro 90°, escala X 1,375 | 2,8–8 m | Muro 2,37 m, pilares 2,72 m |
| 2. Jardim | `cipreste_6m` (Ø 1,3 m, 6,0 m) ×9, escala 0,9–1,15; `arvore_jardim` (3,6 × 4,8 × 3,0 m) ×3 | Ciprestes em z 11–12,2 (x −13, −10, −7, −1,5, 1,5, 4,5, 7,5) e no leste (8; 7) e (7,6; 3,5). Árvores em (−4,5; 15), (10,5; 14) e (−15; 15,5) | 5–12 m | 5,4–6,9 m (passam 3–4,5 m do muro) |
| 3. Telhados vizinhos | `telhados_vizinhos_16m` (16,2 × 10,4 × 3,4 m, cartão de 4 casas com janelas acesas `janela_*` e chaminés; só a frente +Z é pintada) | (−18; 0; 34) giro 180°; (−1; 0; 38) giro 180°, escala 1,15; (17; 0; 33) giro 180°, escala 0,9; (32; 0; 8) giro −90° | 27–37 m | 9,4–12 m |
| 4. Céu | `ceu_noite_mansao.png` (1024 × 512, equirretangular, pixel art) | Panorama do `Sky` (`PanoramaSkyMaterial`, `filter = false`, energia ~0,6, como o `CEU_TORRE` em `sala.gd`:318) | ∞ | Lua a ~25°; mata e ciprestes em silhueta no horizonte; brilho âmbar da cidade de um lado |
| Chão além do pátio | Sem peça: um plano escuro de 120 × 120 m em y −0,02, cor `#0c1410` (gramado à noite), ou névoa por cima | Fora do pátio | — | — |

- No lineup sul, o fundo fecha a vista pelo portão: muro com hera, ciprestes, telhados acesos e o céu.
- Dá para cortar a camada 3 se custar: o céu já tem a silhueta da mata no horizonte.

### M4: a água da pia, faixa ciano chapada
- **`agua_pia_quadros.png`:** 192 × 96 px, 3 quadros de 64 × 96 lado a lado, o mesmo formato do `moinho/exterior/agua_quadros.png`, então a animação atual (`uv1_offset.x = quadro / 3` a cada 0,2 s) serve.
- **Outra água:** água de louça parada, ardósia azulada escura, ilhas de espuma de sabão creme que derivam devagar, e o luar em riscos nas cristas.
- **Para o programador:**
  - Em `mansao_sala.gd`:388–399, troque a textura por `res://assets/modelos/mansao/agua_pia_quadros.png`.
  - **Não** passe pelo `s._agua_viva()`: ele remapeia tudo para o ciano do canal (`AGUA_COR` / `AGUA_BRILHO`), e é isso que deixa a faixa ciano.

### Taça, carruagem e cortina (os 3 que eu mesmo apontei)

| Peça | Mudou | Onde |
|---|---|---|
| `taca.glb`, `taca_quebrada.glb` | O vidro A3 é verde-água: a taça lia "com água verde". Agora é `cristal` neutro, com o risco de brilho vertical no bojo, a borda clara e um fundo de vinho na taça inteira | Mesmos GLB, mesmo pivô |
| `carruagem.glb` | Era uma caixa simples. Agora é uma berlinda: caixa de barriga curva, porta com janela de luar e quadro dourado, macaneta, estribos, molas de lâmina em C, 2 lanternas na frente (malhas `lanterna_*`, emissivo), rodas de raio com aro de ferro e cubo de latão, boleia com assento de veludo, pedaleira, os varais apoiados no chão e o bagageiro | Mesmo GLB, mesmo pivô e mesma planta: 3,86 × 2,09 × 1,72 m, x −1,05..2,81. A colisão `caixa_colisao(3,85 × 1,9 × 1,5)` em `mansao_sala.gd`:341 continua valendo; a altura subiu de 1,9 para 2,09 por causa do bagageiro |
| `cortina_veludo.glb` | Era verde sobre a parede verde. Agora é `veludo_azul` profundo (casa com o luar da janela alta e soma frio no salão), com dobras em brilho de veludo, bando azul com franja dourada, prendedores e varão dourados | Mesmo GLB |

### Os que não são arte (ficam com o programador; as peças já existem)
- **M3:** o painel bege é o `porta_onda_vis`. Existem `porta_onda_100`, `porta_onda_160` e `porta_onda_200.glb`.
- **M5:** o andar de cima não tem teto. Use `teto_2x2.glb` em y 5,5, sobre x −11,5..−4,5 e z −3..0,5.
- **M6:** o teto da cozinha é uma laje verde lisa em y 2,9. Use `teto_2x2.glb`, como no salão.
- **M8:** as caixas de reserva estão ok.

### O que não existia no greybox (coordenador)
- **`escada_servico.glb`:** o greybox só tem a escadaria do salão. A sala `servico` (x −10..−8, z 2,5..3,5) tem 1 m de fundo, e a escada pede 4,4 × 1,0 m. Ela só entra se o jogo ganhar uma segunda subida (pela cozinha, ao longo da parede norte, x −10,9..−6,5). Até lá, fica de reserva.
- **`parede_janela_2x3.glb`** (a do salão, com janela de 3 m): foi superada pela `parede_janela_alta_2x55`, que o programador já usa no r31b. Fica de reserva.

## O que conferi e o que não conferi
- **Conferi:**
  - Os 7 danos nos 2 estados.
  - A carruagem, a taça e as paredes, na luz de gala do lineup.
  - O pátio montado de 3 pontos do jogador.
  - Toda peça nova passou na validação da Forge (sem z-fighting, sem rotação em caixa nativa).
- **Corrigido depois do 1º lineup:**
  - O tampo de mármore da mesa consertada saía manchado: era o contato com a metade caída do outro estado.
  - A cornija do cofre lia como mármore: o ferro agora fica nos 2 tons de baixo.
  - O primeiro GLB da cômoda saiu sem textura (exportado antes de a textura gravar). Reexportei e conferi a imagem embutida.
- **Não conferido:**
  - No jogo, com a luz real.
  - Métricas (I1–I5) nas capturas da Mansão: o `capturar.ps1` ainda não tem posições da Mansão.

## Linhas para o DEVLOG
- **Mansão (placeholder):**
  - 7 danos trocados com 2 estados (estragado de propósito: lasca crua e vão escuro).
  - Fachada da ala da cozinha (térreo, andar de cima recuado com 2 janelas acesas, telhadinho de ardósia).
  - Paredes de cima vestidas (lambri, papel, cornija, janela que casa com a de fora).
  - Fundo em 4 camadas: muro com hera a 3–8 m, ciprestes a 5–12 m, telhados vizinhos a 27–37 m, céu de gala com lua e mata no horizonte.
  - Água da pia de louça em 3 quadros.
  - Taça de cristal, carruagem-berlinda, cortina de veludo azul.
- **A fachada do salão lia como tábuas:** a fiada da pedra estava de pé. Agora corre deitada (0,3 × 0,8 m).
- **Lição para `knowledge/`:** num GLB de 2 estados, o contato (AO) da pintura vê as duas peças sobrepostas. Uma metade caída do estragado mancha o consertado. Pinte em tom fixo as faces grandes que os 2 estados dividem, ou separe os estados na pintura.

---

## r2 (auditoria r34 / capturas r35)
Tudo na Forge, sem Meshy. Não toquei em `game/scripts` nem nos JSON. Nada aqui está aceito.

### A3 — o cofre do escritório lia como cubo escuro
O `dano_cofre_escritorio.glb` foi refeito: mesmo nome, mesmo pivô, mesmo `tam` (0,562 × 0,61 × 0,588 m) e os mesmos nós (`estado_estragado`, `estado_consertado`, `prego_0..1`). Vai no mesmo lugar do `trocar_danos`.

O que mudou:
- **A caixa agora é oca.** O vão de 0,46 × 0,43 m tem uma prateleira e pastas dentro. Antes o corpo era maciço e as pastas ficavam escondidas nele.
- **Consertado:**
  - esmalte verde dois tons mais claro;
  - porta com almofada em relevo e quadro dourado largo;
  - mostrador grande, alavanca de 3 braços, espelho da chave;
  - 2 dobradiças, cantoneiras e pés de latão;
  - placa do fabricante na cornija.
- **Estragado:**
  - porta arrombada a 70°, com os 3 ferrolhos à mostra;
  - mostrador e alavanca arrancados no chão;
  - vão preto com as pastas reviradas e uma pasta caída.
- **Lineup:** `lineup_r2_cofre.png`, com o estragado à esquerda e o consertado à direita.

### A4 e r35 — a aba creme lisa no alto da ala, vista do canto oeste
**Causa:** é a parede oeste do greybox (`mansao_sala.gd`:60). Ela tem 0,3 × 5,5 × 5,8 m em x −11,65, z −3,15..2,65. A ponta dela, sobre o terraço (z 0,8..2,65, y 3..5,5), ficava em pé como uma aba `COR_COZINHA` lisa. A face oeste inteira também era creme.

**Peça nova:** `fachada_ala_oeste.glb`, em **(−11,65; 0; −0,25)**, sem giro (pivô no centro da base da parede do greybox). Ela tem 3 partes:
- **Face oeste de pedra quente** (x −11,92..−11,8, z −3,15..0,8, do chão aos 5,5 m), com embasamento e cornija.
- **Chaminé da cozinha** em cima do terraço (z 0,8..2,97, até 6,5 m, mais a capa e 2 potes). Ela engole a aba inteira e dá uma razão para ela existir: o fogão da cozinha precisa de chaminé. O nó `fumaca` fica em (−11,7; 6,95; 1,85) no mundo.
- **Cunhal de canto no térreo** (z 2,6..2,97), que fecha a quina com a `fachada_ala_2x3`.

**Lineups:** `lineup_r2_patio_oeste.png` e `lineup_r2_patio_oeste_alto.png`, nos pontos do r35.

**Para o programador:** a caixa creme pode ficar só como colisão; a peça a cobre por fora até 5,5 m, e acima disso já é a chaminé.

### A2 — as janelas acesas estouravam
O vidro aceso agora é âmbar fundo: os tons 1–2 do ouro (`#6a4410` / `#a8721c`), com o tom 3 só em alguns pontos. Antes eram os tons 3–4 (`#d89a2a` / `#f4cc4a`), quase brancos sob o emissivo.

Refiz só as texturas, mantendo o nome e a malha `janela_*`:
- `fachada.glb` (as 4 janelas do salão);
- `fachada_ala_sup_janela_2x25.glb`;
- `fachada_ala_janela_2x3.glb` (reserva).

Com o emissivo que o programador já baixou, a soma deve ficar abaixo da lareira. **Não conferido no jogo.**

### Linhas para o DEVLOG (r2)
- **Mansão r2:**
  - cofre do escritório refeito, oco, com porta em relevo, latão e o arrombado com os ferrolhos à mostra;
  - a aba creme do alto da ala virou a chaminé da cozinha, com a face oeste de pedra (`fachada_ala_oeste`);
  - as janelas acesas passaram a âmbar fundo.
