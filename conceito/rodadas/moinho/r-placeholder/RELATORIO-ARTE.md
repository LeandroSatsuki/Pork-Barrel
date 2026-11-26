# Moinho, lote "placeholder" de arte (inventário do crítico, D068 a D073)

26/11. Forge, 0 créditos de Meshy (nada novo no `custo.md`). Paleta A3m_calmo.
Estado: **construído e visto em lineup e numa cena de teste montada com as posições do `sala.gd`; não montado no jogo, não jogado por uma pessoa.** Nada é "aceito": só o dono.
Não toquei em `game/scripts` nem em nenhum JSON.

Fonte: tabela 5 de `conceito/rodadas/porto/r4/INVENTARIO-PLACEHOLDER.md` (O1 a O5) e as capturas `evidencias/auditoria-placeholder/mo_*.png`.

## O que o crítico viu e a causa, peça a peça

Li o `sala.gd` (só leitura) para achar de onde vinha cada caixa:

| Linha | O que aparecia | Causa no código | Resposta |
|---|---|---|---|
| O1 fachada da chegada | retângulo cinza-azulado liso sobre o canal | `_casa_da_roda`: 2 `_caixa_visivel(2,0 x 3,2 x 0,3)` "lintéis dos arcos do canal" (frente e fundos) | **`arco_canal.glb`** (peça nova) |
| O1 / O5 casa por fora | "blocos escuros", laje no lugar do telhado | a casa não tinha telhado: via-se o forro `teto_2x2` de lado | **`telhado_2m.glb`** e **`empena_moinho.glb`** (novas) |
| O2 mezanino | lajes e vigas em prismas marrons lisos | o `r2/mezanino.glb` existia, mas era uma mesa lisa de uma cor só | **`mezanino.glb` refeito** (mesmo arquivo, mesmo contrato) |
| O2 tremonha | funil em prisma | `props/tremonha.glb` era um funil solto em 4 varetas | **`tremonha.glb` refeita** (mesmo arquivo, mesma caixa) |
| O4 painel marrom em pé junto ao canal | `mo_A_moenda_5` | `_mezanino`: `_caixa_visivel(0,08 x 1,8 x run)`, a lateral da escada ("não se passa por baixo") | **`escada_fecho.glb`** (nova) |
| (não listado, mas é caixa) | faixa marrom lisa sobre as 2 janelas de veneziana | `_casa_da_roda`: `_caixa_visivel(0,3 x 1,2 x 2,0)` em y 3,6 | **`sobre_janela.glb`** (nova) |
| O3 painéis cinza lisos no salão | `mo_A_moenda_1`, `mo_B_fundo_0` | são os módulos `parede_alta_cal` (cal em manchas); é arte da outra frente e decisão pendente do dono (manchas x faixas) | **não mexi**; ver "O que ficou de fora" |

## Onde cada peça vai e qual caixa troca

Todas em `game/assets/modelos/moinho/`. `_r2("nome", pos, rot_y)` é a função que já existe no `sala.gd`.

| GLB | Tamanho (m) | Tri | Pivô | Onde (mundo) | Caixa que sai |
|---|---|---|---|---|---|
| `r2/mezanino.glb` | 2,06 x 1,80 x 2,08 | 236 | canto, no chão (igual ao anterior) | **nada muda**: `_r2("mezanino", (a.x, 0, a.y), 0)` = (1,0; 0; -6,4) | o próprio GLB antigo |
| `props/tremonha.glb` | 1,0 x 1,65 x 1,0 | 348 | centro da base (igual) | **nada muda**: `pm + (0; 1,26; 0)`, escala 0,6 | o próprio GLB antigo |
| `r2/escada_fecho.glb` | 0,10 x 1,80 x 1,45 | 164 | pé do pilarete, embaixo do topo da escada; o pé da escada fica em +Z | `_r2("escada_fecho", (e0.x - 0,04; 0; e1.y), 0)` = (2,11; 0; -4,4) | `_caixa_visivel(Vector3(0.08, y, run), ...)` do `_mezanino` (a colisão da linha seguinte fica) |
| `r2/arco_canal.glb` | 2,0 x 3,2 x 0,38 (de y 1,0 a 4,2) | 132 | centro, **no chão (y 0)**, eixo da parede | `_r2("arco_canal", (0; 0; z0 - 0,15), 0)` e `(0; 0; z1 + 0,15)` = z -9,15 e z 3,15 | as 2 caixas "lintéis dos arcos do canal" (só com parede alta, teto 4,2) |
| `r2/sobre_janela.glb` | 2,0 x 1,2 x 0,30 | 60 | centro da base | `_r2("sobre_janela", (-3,15; 3,0; zw - 1,0), 90)` nas 2 janelas (zw -3 e 3) | `_caixa_visivel(Vector3(0.3, 1.2, 2.0), ...)` cor (0,42; 0,3; 0,2) |
| `r2/telhado_2m.glb` | 7,70 x 2,85 x 2,10 | 168 | eixo da casa (x 0), **topo da parede (y 4,2)**, ponta z 0; vai até z +2,1 | 6 módulos: `_r2("telhado_2m", (0; 4,2; z0 - 0,3 + 2,1 * k), 0)`, k 0..5 (cobre z -9,3 a 3,3) | nenhuma: é o que faltava por fora |
| `r2/empena_moinho.glb` | 6,6 x 2,04 x 0,33 | 132 | centro da base (y 4,2) | `(0; 4,2; z0 - 0,15)` e `(0; 4,2; z1 + 0,15)` | nenhuma: fecha as 2 pontas do telhado |

Notas de encaixe:
- **Telhado:** vão de 6,6 m, beiral de 0,45 m (passa 0,15 m da face de fora da parede), cumeeira a 6,5 m do chão. O forro `teto_2x2` (de 3,9 a 4,3) fica inteiro debaixo dele; por dentro nada muda. Caibros escuros à vista só no beiral. Sem colisão (ninguém sobe).
- **No M** o celeiro (x 3,3 a 7,3) fica debaixo do beiral leste só em 0,45 m; ele precisa do próprio telhado ou de um puxado. Não fiz: ver "O que ficou de fora".
- **Arco:** as aduelas saltam 3 a 4 cm da parede (z ±0,19 na chave). A água passa por baixo; a flecha do arco é 0,42 m (de y 1,0 nas pontas a 1,42 no meio).
- **Fecho da escada:** cobre só o 1,4 m da escada visível (`escada_moinho`). A caixa antiga tinha 2,4 m (o comprimento da rampa de colisão); o trecho de 1,0 m na frente do pé da escada fica sem nada visível, como deve ser (ali não há escada).
- **Mezanino:** pilar no mesmo canto (x 0,15 / z 1,85 do módulo), agora com sapata de pedra de 0,24 m: confira se não fecha passagem do robô (a colisão do jogo já era uma caixa cheia sob o mezanino, então não deve mudar).
- Os GLB antigos de mezanino e tremonha estão em `antes/` nesta pasta, para desfazer.

## O que mudou no desenho (D062: caibro com contraste; "nada de caixa de madeira")

- **Mezanino:** 8 tábuas soltas claras (com fresta e variação de tom por tábua) sobre 4 caibros e 2 vigas mestras em `madeira_velha`, pilar chanfrado com 2 mãos-francesas. Visto de baixo, que é como o jogador o vê, lê estrutura e não tampo.
- **Tremonha:** funil de tábuas com cinta de ferro dentro de um quadro escuro de 4 pés com cruzetas, gargalo, bica e o monte de grão na boca.
- **Arco, pano sobre a janela e empena:** mesmo pano de tábuas e mesmo frechal escuro do `parede_alta` (a junção não aparece); enxaimel com prumo e escoras escuras; postigos em `pano_azul` na empena (o acento do Moinho).
- **Telha:** fiadas desencontradas, poucas telhas fora do tom (massa calma), musgo raro e escuro.
- **Lição do Porto aplicada:** nenhum claro grande. Tábua clara fica nos tons 1 a 3 e filete 4; a estrutura escura subiu um passo (2 a 4) porque na sombra o tom 1 virava preto chapado; tirei a farinha branca da boca da tremonha.

## Mundo contínuo (D071): fundo em cartões

O crítico não achou vazio no Moinho ("o campo vai até o horizonte"), mas o horizonte é uma linha reta sem nada (`mo_D_fora_1`). Cartões RGBA com recorte, sem luz (`shading unshaded`, filtro nearest), repetem em U, base cheia. Em `game/assets/modelos/moinho/fundo/`:

| PNG | px | Escala | Cartão | Distância do centro da casa | Altura da base | Observação |
|---|---|---|---|---|---|---|
| `campo_trigal.png` | 512 x 48 | 16 px/m | 32 x 3 m | 22 a 26 m | y 0 | sebe baixa, trigo e cerca; anel de 5 ou 6 cartões, ou só nos lados que se veem (terreiro e chegada) |
| `arvoredo.png` | 512 x 96 | 8 px/m | 64 x 12 m | 45 a 55 m | y 0 | copas redondas e choupos; anel de 5 cartões, alternando o U inicial para não repetir |
| `colinas_longe.png` | 512 x 96 | 2 px/m | 256 x 48 m | 140 m | y -6 (a faixa de baixo some atrás do arvoredo) | colinas em 2 planos com campos em retalho, um moinho de vento e uma torre; anel de 4 |
| `rio_longe.png` | 256 x 32 | 4 px/m | 64 x 8 m, **deitado** | continuação do riacho além de `riacho.x` (para os dois lados) | y 0,01 | o riacho segue em curva com junco na margem, em vez de acabar em reta |

Ordem de trás para frente: colinas, arvoredo, trigal. O `morro_vila.glb` e o `trigal.glb` que já existem continuam valendo; os cartões entram atrás deles. Folha de conferência: `_folha_fundo_moinho.png` (as 4 camadas sobre a cor do horizonte do `ceu_manha.png`, que foi de onde tirei a névoa de cada plano).

## Evidências (nesta pasta)

- `montado_chegada.png`: fachada da chegada com arco, empena e telhado (era o retângulo cinza do `mo_D_fora_0`).
- `montado_fundos.png`: a casa vista do lado do terreiro (era o `mo_C_terreiro_3`).
- `montado_mezanino.png`, `montado_sob_mezanino.png`: mezanino, fecho da escada, tremonha e o pano sobre a janela por dentro (sem o forro, para se ver o telhado).
- `lineup_mezanino.png` e `lineup_tremonha.png`: novo à esquerda, antigo à direita.
- `lineup_parede.png`: `parede_alta` (referência), arco, sobre-janela, empena. `lineup_telhado.png`, `lineup_escada_fecho.png`.
- `medidas.json`, `nos.txt`.

A cena montada é do `lineup --lab-montado` com luz de dia padrão e o `ceu_manha.png`; **não é a luz do jogo** (faltam os lampiões quentes e os feixes das venezianas). Serve para ver encaixe e leitura, não cor final.

## O que ficou fraco ou de fora

- **Não vi nada dentro do jogo.** I1 a I10 não foram medidos (precisam de captura do jogo com as peças montadas).
- **O3 (painéis cinza do salão):** é a `parede_alta_cal`, não uma caixa. Existe a alternativa em faixas (`parede_alta_cal_faixas.glb`) esperando o dono comparar. Não troquei.
- **O5, resto:** o crítico cita "blocos escuros" na casa vista do terreiro; parte disso é a face de fora dos módulos de parede na sombra, que é textura e não caixa. Com telhado e empena a leitura muda, mas só a captura no jogo confirma.
- **Celeiro (M):** sem telhado próprio. Se o dono for jogar o M, peço um lote curto (puxado de 4 x 4 m).
- **Telhado por baixo** é telha lisa escura; só aparece se o forro sair.
- **Tremonha em escala 0,6** fica pequena em cima da mó (0,6 m de boca); a peça foi feita para 1,0 m. Se o programador puder subir para 0,8, lê melhor; a decisão é dele por causa do ponto de ralo.
- **Cartões:** julgados só na folha, não em cena. As distâncias são proposta.

## Reproduzir

Na raiz da Forge (`E:\Pixel Art\noct-asset-forge-3d-bb-v2`):
- `bash projects/frame-and-deny-jam/constroi_ph.sh ph_mo_mezanino ph_mo_tremonha ph_mo_escada_fecho ph_mo_arco_canal ph_mo_sobre_janela ph_mo_telhado ph_mo_empena` (`--so-textura` para repintar).
- Cartões: `py -3.12 projects/frame-and-deny-jam/scripts/ph_fundo.py <saida> <ceu_manha.png> <ceu_estrelas.png>`.
- Cena de teste: `scripts/ph_montagem.py`; lineups: `lineups_ph.sh`.
- Fontes: `scripts/ph_geo.py`, `ph_pinta.py`, `ph_gen.py`. Não editei `moinho_*.py` nem `moinho2_*.py`.

---

# r2 (depois da auditoria r34: G 74, P/M 62)

26/11. Forge, 0 créditos. Mesmo estado: **visto em lineup e na cena de teste montada; não visto no jogo.** Nada "aceito". Não toquei em `game/scripts` nem em JSON.

## Mezanino "lembra Minecraft": concordo, e a causa é a altura dos olhos

Vi `_f_r34_moinho_B.png`. O piso do mezanino fica a 1,8 m e o olho do jogador a cerca de 1,6 m: a estrutura que pus embaixo do piso (vigas de 17 x 21 cm em `madeira_velha`) fica **na cara do jogador** e, com a luz baixa do salão, vira um bloco preto sem desenho. O erro foi meu: julguei de longe no lineup, não da distância do jogo.

`r2/mezanino.glb` refeito (mesmo arquivo, mesmo contrato, entra sozinho):
- borda fina: tábuas de 4 cm com **fresta de 3 cm** e pontas desiguais; 5 caibros de 7 x 9 cm com as pontas de fora como dentículos; vigas de 12 x 14 cm (antes 17 x 21); pilar de 14 cm;
- **mãos-francesas compridas** (0,75 m, antes 0,45), que é o que desenha "estrutura" de longe;
- madeira da estrutura dois passos mais clara (tons 3 a 5 da `madeira_velha`): continua mais escura que a tábua (D062), mas o veio aparece na sombra.

`r2/guarda_corpo.glb` refeito (mesmo arquivo e contrato: 2 m ao longo de X, 1,0 m, pivô no canto da base): 3 postes chanfrados escuros, corrimão largo claro, travessa baixa e **2 cruzes de Santo André**. O antigo eram 3 varas e 2 réguas. Antigos em `antes/`.

Evidência: `montado_r2_mezanino_perto.png` (a 2 m, altura dos olhos) e `montado_r2_mezanino.png`.

## Peças novas e onde vão

Todas em `game/assets/modelos/moinho/r2/`.

| GLB | Tamanho (m) | Tri | Onde vai | O que troca |
|---|---|---|---|---|
| `casca_2x3.glb` | 2,05 x 3,0 x 0,08 | 84 | **mesma posição e mesmo giro do módulo de parede do kit**; a casca ocupa z -0,08..0 (a face de fora). É o mesmo contrato da `oficina_fora/parede_fora_2x3.glb` que o `_casca()` já usa na Forja: basta o `_casca_arte()` aceitar o Moinho e apontar para este arquivo | a face de fora escura das `parede_2x3*` do kit: celeiro (norte, leste, sul) e qualquer parede de 3 m vista de fora |
| `casca_alta.glb` | 2,05 x 4,2 x 0,08 | 108 | mesma posição e giro de cada `parede_alta` e `parede_alta_cal` da Casa da Roda (pivô de canto igual; z 0..0,3 é a parede) | a face de fora escura das paredes altas |
| `telhado_celeiro.glb` | 4,63 x 0,88 x 5,2 | 204 | **a mesma linha que hoje põe a meia-água da Forja**: `tc.position = Vector3(x0, 3.0, z0 + 2.0)` = (3,3; 3,0; 1,0), sem giro | `oficina_fora/telhado_deposito.glb` emprestado |

Notas:
- **Cascas:** base de pedra fria de 0,9 m em fiadas, pano de tábuas claro, travessa, prumo no meio, escora e frechal escuros; um prumo de canto em x 0 cobre a junta com o vizinho. Não usar a casca no módulo que tem janela (`parede_janela_2x3`: taparia a veneziana) nem no que tem porta; ali fica o kit. No trecho da parede leste da casa que o celeiro cobre (z -1 a 3) a casca não é precisa.
- **Meia-água do celeiro:** sai debaixo do beiral da casa (topo a 3,72 m junto da parede; o beiral da casa passa a 3,74 m) e desce 8 graus até o beiral próprio, 0,25 m além da parede leste. Telha igual à da casa, 4 caibros escuros à vista, e **os 2 oitões** (triângulos de tábua com prumos) que fecham o vão entre o topo da parede do celeiro (3,0 m) e a telha, ao norte e ao sul.
- O forro `teto_2x2` do celeiro (3,0 m) fica inteiro debaixo dela.

Evidência: `montado_r2_celeiro.png` (chegada do M, casa e celeiro com cascas e as duas coberturas) e `montado_r2_celeiro_leste.png`.

## O que ficou fraco

- **A casca repete:** a escora sobe sempre para o mesmo lado; em 6 módulos seguidos lê como padrão. Se o programador puder alternar com uma casca sem escora, eu faço a variante lisa (é 1 peça); não fiz para não inventar contrato.
- A cor das cascas foi julgada com sol de frente no lineup. A queixa do crítico era "por fora continuam escuras": parte disso é a face na sombra, e só a captura no jogo diz se a casca resolve.
- Mezanino: a 0,5 m de distância qualquer viga na altura dos olhos ocupa a tela; a peça melhora a leitura a 2 m ou mais. Se ainda incomodar, a saída é de planta (piso a 2,2 m), não de arte.
- C3 do crítico (`p_dano_degrau`, tábua laranja): não é peça que falte no Moinho; não mexi.
- Continua sem medida de I1 a I10 no jogo.
