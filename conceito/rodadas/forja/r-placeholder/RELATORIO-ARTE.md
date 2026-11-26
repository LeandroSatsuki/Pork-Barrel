# Forja: arte da rodada placeholder (F1–F3 do inventário do Porto r4)

Fiz tudo na Forge, sem Meshy, com a paleta `A3ff` (a A3 mais o reboco caiado da vila, sem a névoa do fundo). A paleta foi só acrescentada no fim de `estilo_fd.py`.
- Para refazer, na raiz da Forge: `bash projects/frame-and-deny-jam/constroi_forja_fora.sh [--sem-modelo] [ff_id ...]`
- Código: `scripts/forja_fora_geo.py`, `forja_fora_pinta.py`, `forja_fora_gen.py`.
- O GLB anterior fica guardado em `.cache/forja_fora/antes_*.glb`.
- Medidas em `.cache/forja_fora/medidas.json`.
- Não mexi em `game/scripts` nem nos JSON.
- **Estado:** pronto para o programador. Nada aqui está aceito; quem aceita é o dono.

## O que cada item era e o que entra no lugar

| nº | O que o inventário viu | Causa | Peça | Onde vai e o que troca |
|---|---|---|---|---|
| F1 | Oficina vista do quintal: bloco escuro liso, sem telhado nem textura | As peças de parede do kit só vestem a face de dentro. Por fora aparece o verso escuro, e não existe telhado (o `teto` é o forro de dentro, a 3,0 m) | `oficina_fora/parede_fora_2x3.glb`, `oficina_fora/parede_fora_porta_2x3.glb`, `oficina_fora/telhado_oficina.glb`, `oficina_fora/telhado_deposito.glb` | Ver a tabela de montagem abaixo |
| F2 | Bigorna do quintal sobre um bloco azul-acinzentado liso | O bloco é a "pedra" do próprio `quintal/bigorna_velha.glb` (lote 3), uma caixa lisa | `quintal/bigorna_velha.glb` (**sobrescrito**; 0,62 × 0,69 × 0,62 m, as raízes entram 6 cm no chão) | Mesmo nome, mesmo pivô e mesma bigorna, agora sobre um toco. O `forja.json` não muda. A colisão `caixa [0,6; 0,63; 0,5]` continua valendo |
| F3 | Cubo cinza-claro no chão perto da carroça, ~(1,5; 8,5) | **Não é placeholder.** É a prova `p_guardar_livro` (no log do seed 2 está em (1,61; 7,07)), com o GLB `guardar/livro_*.glb` de 0,067 × 0,26 × 0,194 m. O livro nasce **em pé** no chão; de longe, pela capa lisa, lê como um cubinho escuro (confirmado com zoom em `fo_C_quintal_1` e `_5`: miolo creme, fitinha vermelha e canto dourado em cima) | nenhuma | **Sugestão para o programador:** o livro largado no chão nasce deitado (giro de 90° em X ou Z, com `tam` trocado para 0,26 × 0,067 × 0,194). Deitado, a capa vira para cima e ele lê como livro. Não mudei a arte do livro, porque ele também mora na estante |

## Montagem da casca de fora (F1)

**Regra:** cada casca usa a **mesma posição e o mesmo giro** da peça de parede do kit que ela veste (`sala.gd` `_sala_kit`).
- A casca fica atrás da peça, de z local −0,10 a 0 (as vigas vão até −0,135), virada para fora.
- A porta tem o vão igual ao do kit: x local 0,525–1,5 e altura de 2,2 m.

| Parede | Peça do kit (já existe) | Casca nova (mesmo transform) |
|---|---|---|
| Sul (quintal) | `parede_2x3` em (3; 0; 3,3) e (−1; 0; 3,3), 180° | `parede_fora_2x3` nos mesmos 2 lugares |
| Sul, porta | `parede_porta_2x3` em (1 + porta_dx; 0; 3,3), 180° | `parede_fora_porta_2x3` no mesmo lugar |
| Oeste | z0 = −1, 1, 3 em (−3,3; 0; z0), 90° | `parede_fora_2x3` nos 3 (o de z0 = 1 é o da janela: a casca não tem vão de janela; ver "Não feito") |
| Norte | x0 = −3, −1, 1 em (x0; 0; −3,3), 0° | `parede_fora_2x3` nos 3 (não se vê do quintal; serve à rua) |
| Leste | z0 = −3, −1 em (3,3; 0; z0), −90° | `parede_fora_2x3`. Em z0 = 1 só no P, onde não há depósito; no M/G ali é a passagem para o depósito |

**Telhados:**
- `telhado_oficina.glb` vai em **(0; 3,0; 0)**, sem giro.
  - Duas águas de telha, cumeeira ao longo de X a +2,2 m sobre o topo das paredes (5,2 m no mundo), beiral de 0,5 m, oitão de reboco e enxaimel sobre as paredes leste e oeste.
  - A chaminé da fornalha sai na água de trás; o nó `chamine_topo` fica em (0; 6,32; −1,6) no mundo, para a fumaça. Há também o nó `cumeeira_no`.
  - Tamanho: 7,34 × 3,7 × 7,68 m; o beiral desce até y −0,39 (2,61 m no mundo).
- `telhado_deposito.glb` vai em **(3,3; 3,0; 1,0)**, sem giro, **só no M/G**.
  - Meia-água encostada na parede leste da oficina: alta (+1,4 m) junto dela, desce para o leste com beiral de 0,4 m.
  - Oitões triangulares sobre as paredes norte e sul do depósito (z −1,3 e 3,3).
  - Tamanho: 4,77 × 1,89 × 5,22 m.

## A bigorna no toco (F2)
- **Toco de carvalho:** 0,5 m de diâmetro e 0,34 m de altura (a altura da pedra antiga). Casca sulcada nos lados, topo serrado e claro com anéis, uma racha, 2 cunhas de ferro, uma marca de martelo e 3 raízes entrando no chão.
- **A bigorna:** a mesma, com a mesa trincada e o chifre.
- **Antes e depois:** `lineup_bigorna_antes_depois.png`, com a pedra lisa à esquerda e o toco à direita.

## Lineups (luz `tarde` e céu `fundo/ceu_fim_de_tarde.png`, as peças montadas nas coordenadas do jogo)
O `lineup.gd` ganhou a opção `--lab-cena=<json>`, que monta os GLB em posição, giro e escala dados. A cena usada aqui está em `cena_forja.json` (cópia nesta pasta).

| Arquivo | O que mostra |
|---|---|
| `lineup_quintal_porta.png` | De (1,6; 1,6; 8,6), a mesma vista de `fo_C_quintal_4`: a fachada com porta, o enxaimel, o embasamento de pedra, o telhado e a chaminé |
| `lineup_quintal_poco.png` | Do canto do poço |
| `lineup_quintal_canto_oeste.png` | A quina sudoeste |
| `lineup_bigorna_antes_depois.png` | F2 |

**O que vi nos lineups e corrigi:**
- O musgo do telhado saía em manchas grandes e verdes demais. Agora é raro e miúdo.
- O reboco tinha manchas largas de "massa". Agora fica só a fuligem descendo do beiral e o respingo de barro embaixo.

**Ainda não visto:**
- No jogo de verdade, com a luz do quintal (direcional fria de 0,3 e a tocha). Os lineups usam a luz `tarde` do laboratório.
- A quina usa o `canto.glb` do kit, que é escuro. Lê como um esteio de canto, mas convém olhar no jogo.

## Não feito
- **Janela por fora na parede oeste.** O `parede_janela_2x3` do kit tem uma veneziana cuja posição exata eu não medi. Não fiz uma casca com vão para não errar o encaixe. Do quintal ela não aparece.
- **Casca das paredes do depósito.** Elas usam as mesmas `parede_fora_*` com o mesmo transform das peças de lá; não montei no lineup.

## Linhas para o DEVLOG
- Forja (placeholder F1–F3): casca de fora das paredes do kit (reboco caiado, enxaimel e embasamento de pedra, no mesmo transform da peça de dentro), telhado de 2 águas com chaminé, meia-água do depósito, e a bigorna velha num toco (o bloco liso saiu).
- F3 não era placeholder: é o livro de guardar em pé no chão. Proposta: livro largado nasce deitado.
- `lineup.gd --lab-cena=<json>`: monta GLB em posições dadas, para ver uma fachada ou um fundo do ponto do jogador antes do programador.

---

## r2 (auditoria r34 / capturas r35)
Tudo na Forge, sem Meshy. Não toquei em `game/scripts` nem nos JSON. Nada aqui está aceito.

### B4 (a parte da arte) — a parede oeste sem o vão da janela
**Peça nova:** `oficina_fora/parede_fora_janela_2x3.glb`.
- **Onde vai:** no **mesmo transform** do `parede_janela_2x3` do kit, isto é, (−3,3; 0; 1,0) com giro de 90°. Ela troca a `parede_fora_2x3` que eu tinha indicado para esse lugar.
- **O vão:** casa com a janelinha do kit (x local 0,75–1,25, y 1,4–2,2). Por ele se vê a treliça de dentro.
- **Em volta do vão:** moldura de madeira escura, peitoril de pedra e 2 portadas abertas contra a parede.
- **Enxaimel ajustado:** a travessa é cortada pela janela e a mão-francesa termina antes dela.
- **Nó:** `janela_no`, no centro do vão.
- **Lineup:** `lineup_r2_parede_oeste_janela.png`, de fora, a 3,2 m da parede. A `cena_forja.json` desta pasta já usa a peça nova.

### O que a auditoria pede ao programador (as peças já existem)
- **B1/B2 (P e M sem fundo e com a oficina lisa por fora):** usar no P/M a mesma casca do G (as `oficina_fora/*`, no mesmo transform das peças do kit; a tabela está acima) e o mesmo fundo do G.
- **No P:** o `parede_2x3` leste em z0 = 1 é parede de fora (não existe depósito), então leva a `parede_fora_2x3`. O `telhado_deposito` não entra.

### B3 — o degrau laranja chapado
É o `p_dano_degrau` sem modelo no kit da Forja. Existe uma peça própria, mas na Mansão: `mansao/dano_degrau_marmore.glb` (0,9 × 0,11 × 0,18 m, 2 estados). Mármore numa forja destoa. Se o degrau nascer de verdade num contrato da Forja, eu faço uma versão em tábua; é só pedir.

### Linhas para o DEVLOG (r2)
- **Forja r2:** casca de fora da parede oeste com o vão da janelinha do kit (moldura, peitoril e portadas abertas), no mesmo transform do `parede_janela_2x3`.
