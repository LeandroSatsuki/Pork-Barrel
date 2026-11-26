# Torre, lote "placeholder" de arte (inventário do crítico, D068 a D073)

26/11. Forge, 0 créditos de Meshy (nada novo no `custo.md`). Objetos na paleta A3t, muro na A3tc.
Estado: **construído e visto em lineup com `--lab-luz=noite`; não montado no jogo, não jogado por uma pessoa.** Nada é "aceito": só o dono.
Não toquei em `game/scripts` nem em nenhum JSON; por isso **os danos novos ainda não aparecem no jogo**: falta o programador apontar cada um no `torre.json` (tabela abaixo).

Fonte: tabela 6 de `conceito/rodadas/porto/r4/INVENTARIO-PLACEHOLDER.md` (T1 a T3) e as capturas `evidencias/auditoria-placeholder/to_*.png`.

## T1. Danos trocados (gravidade 1): 6 GLB de dois estados

D046: nada de tábua na Torre; pedra, latão e ferro. Cada GLB tem os nós irmãos `estado_estragado` e `estado_consertado` e os nós `prego_0` e `prego_1`, no mesmo formato dos danos do Porto que o `dano.gd` já lê (r32). Pivô no centro da base, frente em +Z; os de parede têm o pivô na parede.

Em `game/assets/modelos/torre/`. A coluna "o que escrever" é a chave `"modelo"` que falta em cada entrada de `trocar_danos` do `torre.json`:

| Dano de origem | Nome na Torre | GLB (`"modelo": "res://assets/modelos/torre/..."`) | Tamanho do dano (jogo) | Tamanho do GLB | Tri | Estragado lê como | Consertado |
|---|---|---|---|---|---|---|---|
| `p_dano_mesa` | `p_dano_aro` | `dano_aro.glb` | 1,0 x 0,44 x 0,6 | 1,12 x 0,47 x 0,68 | 500 | aro de latão partido: meia-lua caída do cavalete, miolo tombado, um pé aberto | aros concêntricos e régua nivelados sobre o cavalete de ferro |
| `p_dano_cadeira` | `p_dano_grade` | `dano_grade.glb` | 0,48 x 0,90 x 0,53 | 0,65 x 0,90 x 0,66 | 484 | 2 barras dobradas para fora, travessa de cima partida, 1 barra e a roseta no chão | grade a prumo, 5 lanças, roseta de latão |
| `p_dano_gaveta` | `p_dano_bau` | `dano_bau.glb` | 0,70 x 0,51 x 0,58 | 0,74 x 0,48 x 0,46 | 444 | tampa arrancada de uma dobradiça, aberta e torta, fecho pendurado, fundo escuro | baú fechado, cintas e fecho de latão |
| `p_dano_cofre` | `p_dano_cofre_ferro` | já é `"modelo": "manter"` | | | | (não mexi) | |
| `p_dano_porta` | `p_dano_dobradica` | `dano_dobradica.glb` | 0,9 x 1,8 x 0,11 | 0,94 x 1,80 x 0,18 | 348 | folha de ferro solta da dobradiça de cima, caída 8 graus para fora da moldura; a dobradiça de latão pendurada na pedra | folha a prumo na moldura de pedra, 2 dobradiças e argola |
| `p_dano_prateleira` | `p_dano_suporte_latao` | `dano_suporte_latao.glb` | 0,9 x 0,22 x 0,32 | 0,90 x 0,22 x 0,32 | 196 | mão-francesa da direita partida (sobra o toco), laje caída 16 graus | laje nivelada em 2 mãos-francesas de latão com voluta |
| `p_dano_degrau` | `p_dano_degrau_pedra` | `dano_degrau_pedra.glb` | 0,9 x 0,11 x 0,18 | 0,90 x 0,12 x 0,30 | 108 | degrau partido em dois, um pedaço afundado e torto, lasca solta na frente | laje inteira com 2 grampos de latão |

Caixa que cada um troca: a caixa bege/latão com pregos que o `gerador.gd` deixa quando a entrada de `trocar_danos` não tem `"modelo"` (linhas do r32, "sem a chave, a caixa").

Notas:
- O GLB estragado passa um pouco do tamanho do dano no aro e na grade (peça caída no chão). É só visual; a colisão e o alvo do martelo continuam os do jogo.
- **Estrago desenhado, não giro da peça** (lição do lampião do Porto): em todos, a base fica reta nos dois estados e só a parte quebrada muda.
- **Laje e degrau são de cantaria pálida** (`pedra_areia`), não de pedra azul: na primeira versão sumiam no piso azul da Torre (ver "o que ficou fraco").
- Ferro escuro com pouca ferrugem; na primeira versão a chapa clara com manchas lia como lata camuflada.
- Já existem `degrau_ok.glb` e `degrau_rachado.glb` na pasta (lote antigo, um arquivo por estado). O novo `dano_degrau_pedra.glb` é o de 2 estados para o `trocar_danos`; não apaguei os antigos.

Evidência: `lineup_danos_a.png` (grade e portinhola), `lineup_danos_b.png` (aro e baú), `lineup_danos_c.png` (suporte e degrau). Em cada par, estragado à esquerda.

## T2. Pátio: volumes azul-violeta lisos (gravidade 2)

Causa: `_patio_torre` levanta o muro em 5 `_caixa_visivel` de 0,3 x 2,2 m.

Peça nova **`muro_patio_2m.glb`**: 2,0 x 2,2 x 0,3 m (2,56 com a pinha), 116 tri. Embasamento saliente, pano de cantaria azul em fiadas desencontradas, capa em duas águas, hera fria subindo do pé e um contraforte com pinha na ponta x -1,0 que cobre a junta com o vizinho. Pivô no centro da base, ao longo de X, as duas faces iguais.

Onde vai (retângulo do pátio x -5,2..5,2, z 4,8..16,2), trocando as 5 caixas:

| Trecho | Caixa atual | Módulos | Posição e giro |
|---|---|---|---|
| Oeste | 0,3 x 2,2 x 11,4 em x -5,35 | 6, escala X 0,95 | centros em z 5,75 + 1,9 k, x -5,35, giro 90 |
| Leste | idem em x 5,35 | 6, escala X 0,95 | idem, x 5,35, giro -90 |
| Fundo | 11,0 x 2,2 x 0,3 em z 16,35 | 5, escala X 1,1 | centros em x -4,4 + 2,2 k, z 16,35, giro 0 |
| Frente, 2 panos | de x ±0,75 a ±5,2 em z 4,65 | 2 por lado, escala X 1,11 | centros em x ±1,86 e ±4,09, z 4,65, giro 180 |

Vire o módulo para o contraforte cair nos cantos e nunca no meio do vão da porta. A colisão continua a das caixas.

Evidência: `lineup_muro.png` (2 módulos emendados).

## T3. Retângulos rosa chapados nas sebes (gravidade 2)

Causa: no jardim (`sala.gd`, laço `for j in 5` dos canteiros) cada flor é uma `BoxMesh` de 0,22 x 0,05 x 0,22 emissiva (magenta ou ciano) sobre um caule em caixa.

Peças novas em `game/assets/modelos/torre/jardim/`: **`flor_magenta.glb`** e **`flor_ciano.glb`** (208 tri cada, 0,25 x 0,49 m). Caule curvo, 2 folhas em ponta de lança e corola de 6 pétalas com miolo de latão.
- Pivô no pé. Põe em `_pol(rj, tj, y)` (o mesmo ponto do caule atual, sem o +0,22/+0,45); magenta nos `j` pares, ciano nos ímpares; gire em Y à vontade.
- As pétalas e o miolo estão no nó **`petalas`** (em y 0,45): para "as pétalas dobram 3 s antes", encolha esse nó (por exemplo escala 0,35 em X e Z) em vez de mexer na caixa.
- O GLB não é emissivo. Para manter o brilho que a caixa tinha, ligue `emission` com a própria textura (energia perto de 1,0) ou deixe só a cor: sob o luar do lineup a corola já é o ponto mais claro do canteiro.
- Trocam 2 caixas por flor: a da corola e a do caule.

Evidência: `lineup_flor.png`.

## Mundo contínuo (D071): fundo em cartões

O crítico não achou vazio visível do terraço nem do pátio, mas `_patio_torre` e `_fora_torre` fecham o mundo com um plano de 80 x 80 m de cor chapada (0,08; 0,10; 0,14) e o horizonte é uma faixa lisa (`to_C_terraco_3`). Cartões RGBA com recorte, sem luz (`unshaded`, nearest), repetem em U, base cheia. Em `game/assets/modelos/torre/fundo/`:

| PNG | px | Escala | Cartão | Distância do eixo da torre | Base | Observação |
|---|---|---|---|---|---|---|
| `chao_noite.png` | 64 x 64 | 8 px/m | ladrilha a cada 8 m | no plano de 80 x 80 m | y -0,15 (onde ele já está) | relva e pedra escuras no lugar da cor chapada; `uv1_scale` 10 x 10, filtro nearest com mipmap |
| `floresta_noite.png` | 512 x 128 | 8 px/m | 64 x 16 m | 38 a 46 m (anel de 4 a 5 cartões, logo depois da borda do plano) | y 0 | pinheiral em 2 planos, pontas com luar |
| `penhasco_noite.png` | 512 x 160 | 4 px/m | 128 x 40 m | 90 m (anel de 5) | y -4 | maciço de rocha em 3 planos serrilhados, faces de luar |
| `serra_noite.png` | 512 x 96 | 1 px/m | 512 x 96 m | 320 m (anel de 4) | y -10 | serra longe, um passo acima do céu de baixo, neve rala |

O céu de estrelas já existe (`torre/ceu_estrelas.png`) e não mexi nele; tirei dele a cor do horizonte para a névoa de cada plano.
Do terraço (8 m) a floresta fica abaixo da linha dos olhos, o penhasco cruza o horizonte e a serra fecha o céu baixo; do pátio o muro tampa a floresta e sobram penhasco e serra por cima dele.
Folha de conferência: `_folha_fundo_torre.png`.

## O que ficou fraco ou de fora

- **Nada foi visto dentro do jogo.** A luz do lineup (`noite`) é parecida com a da Torre, mas não tem o atanor nem as velas. I1 a I10 não medidos.
- **Laje do suporte e degrau:** a primeira versão, em pedra azul, sumia no piso (azul sobre azul). Troquei para cantaria pálida. Lê melhor, mas são as duas peças mais discretas do kit; se o dono achar que somem, o próximo passo é mais latão (cantoneiras), não mais brilho na pedra.
- **Aro:** estragado, lê "anel de latão amassado em cima de um cavalete". O que ele é (um aro graduado de instrumento) depende do contexto da sala; sozinho no lineup não é óbvio.
- **Muro:** a escala de 0,95 a 1,11 em X estica um pouco as pedras; não fiz módulos de 1 m para acertar o vão.
- **Cartões:** julgados só na folha. A cor do céu que usei é a média logo acima do horizonte do `ceu_estrelas.png`; se o jogo escurece o céu por código, a névoa dos cartões fica clara demais e eu repinto.
- **Não feito:** a caixa cinza do chão de `_fora_torre` (5 x 5 m na chegada) e as "folhas" que fecham o canteiro (caixa verde translúcida) continuam como estão; não estavam nas linhas de gravidade 1 e 2.

## Reproduzir

Na raiz da Forge (`E:\Pixel Art\noct-asset-forge-3d-bb-v2`):
- `bash projects/frame-and-deny-jam/constroi_ph.sh ph_to_dano_aro ph_to_dano_grade ph_to_dano_bau ph_to_dano_dobradica ph_to_dano_suporte ph_to_dano_degrau ph_to_muro ph_to_flor_magenta ph_to_flor_ciano` (`--so-textura` para repintar).
- Cartões: `scripts/ph_fundo.py`. Lineups: `lineups_ph.sh torre <nome> <args> -- <peças>`.
- Fontes: `scripts/ph_geo.py`, `ph_pinta.py`, `ph_gen.py`. Não editei `torre_*.py`.
- Achado para o laboratório: a Forge trava o registro (`asset init`) quando duas frentes registram ao mesmo tempo ("Another project registration is running") e quem roda em paralelo perde o asset; o `constroi_ph.sh` registra em série e tenta de novo.

---

# r2 (depois da auditoria r34: 83/100)

26/11. Forge, 0 créditos. Mesmo estado: **visto em lineup de noite; não visto no jogo.** Nada "aceito". Não toquei em `game/scripts` nem em JSON.

## D3. Teto do laboratório no P e no M

Nas capturas `_f_r35_torreM_lab.png` o que se vê olhando para cima é o céu com riscos finos: no P e no M a torre não tem a laje do terraço (só o G tem) e fica aberta.

Peça nova **`torre/teto_laboratorio.glb`** (9,84 m de diâmetro, 2,33 m de altura, 952 tri): abóbada baixa de nervuras em 12 gomos, um por setor da parede.
- 12 panos de pedra azul inclinados, da parede até o fecho (1,7 m acima do topo da parede), com fiadas em anel;
- 12 nervuras salientes por baixo, de pedra mais clara, cada uma apoiada numa mísula na parede; cornija em anel; fecho com um florão de latão pendurado;
- por cima lê como telhado cônico baixo de pedra (é o que se vê de fora no P e no M).

**Onde vai:** pivô no eixo da torre, **no topo da parede: (0; 8,0; 0)**, sem giro (as nervuras caem nas juntas dos setores de 30 graus; se as paredes do jogo estiverem defasadas, gire 15). Só no P e no M (`not g`); no G a `laje_terraco` já fecha. **Troca:** o vazio (ou a calota roxa lisa do r34). Sem colisão nova.
Cuidado: as mísulas descem 0,55 m abaixo do topo da parede (y 7,45), junto dela.

Evidência: `lineup_teto_lab.png` (visto de baixo) e `lineup_teto_lab_fora.png`.

## D1. Estante-selo vista de costas

Causa: a estante que gira não é o `estante_selo.glb` (esse é a estante curva da parede); é uma `BoxMesh` de 0,3 x 1,9 x 0,7 m no `sala.gd` (nó `_estante_selo`), madeira lisa com o contorno laranja.

Peça nova **`torre/estante_selo_giro.glb`** (0,34 x 1,90 x 0,73 m, 832 tri), com **as duas faces trabalhadas**, porque ela gira e as duas aparecem:
- face +X: 4 prateleiras com livros de lombada (vermelho, verde, azul) e filete de latão;
- face -X (o verso): almofadas bordô em moldura, 2 cintas de ferro, selo de latão no meio e argola em cima;
- **nicho vazado de lado a lado em y 1,20 a 1,50**: é onde o jogo já põe o livro-selo, em (0; 1,28; 0);
- rodapé e cornija de pedra azul.

**Onde vai:** filha do nó `_estante_selo`, em (0; 0; 0) (pivô no centro da base; o lado fino é X, como na caixa). **Troca:** a `MeshInstance3D` `est` (a caixa, que hoje fica em (0; 0,95; 0)). A colisão `_estante_selo_col` fica como está. Se o verso ficar virado para o lado errado, some 180 graus no giro do GLB (não no nó, que é o que anima).

Evidência: `lineup_estante_giro.png` (livros) e `lineup_estante_giro_frente.png` (verso).

## O que ficou fraco

- **Teto escuro visto de baixo:** no lineup só o ambiente ilumina a face de baixo, e a abóbada lê como roda de nervuras sobre pedra quase preta. Já subi os panos um passo e as nervuras dois. No jogo depende das luzes do laboratório; se continuar preta, a correção é uma luz fraca apontada para cima, não mais claro na textura.
- A textura do teto saiu em 1024 x 1024 (24 faces de pano a 32 px/m); o GLB tem 197 KB. Dá para baixar à metade pintando a face de cima a 16 px/m, se pesar no Web.
- Estante: o lado dos livros fica escuro na sombra; o livro-selo emissivo no nicho deve ser o ponto de leitura.
- D2 (livro-selo magenta) e D4 (laje lisa da chegada no P/M) são do programador; não fiz peça.
