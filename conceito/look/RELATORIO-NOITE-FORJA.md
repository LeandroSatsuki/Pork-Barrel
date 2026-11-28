# Forja à noite: céu e floresta (D097)

**Estado:** feito, conferido só no lineup. **Ainda não visto no jogo, nem pelo dono.**

Fiz tudo por script, sem Meshy e sem custo. O gerador é `E:\Pixel Art\noct-asset-forge-3d-bb-v2\projects\frame-and-deny-jam\scripts\forja_noite.py`.
Não mexi em scripts nem em JSON. Os arquivos são novos, então nada do que o jogo já usa mudou.

## As peças e onde vai cada uma
Todas ficam em `game/assets/modelos/fundo/`.

| Arquivo | Tamanho | O que é | Onde entra |
|---|---|---|---|
| `ceu_noite_forja.png` | 2048 × 1024 | Panorama: degradê azul-noite com o horizonte mais claro, lua com halo, estrelas, via láctea discreta e nuvens finas com luar | `ceu` da Forja à noite, no lugar de `fundo/ceu_fim_de_tarde.png` (PanoramaSkyMaterial) |
| `floresta_forja_perto.png` | 384 × 144 (8 px/m) | Pinheiral escuro de 9 a 15 m, com luar nas pontas | Anel 1, a 56 m |
| `floresta_forja_meio.png` | 384 × 144 (6 px/m) | Pinheiral de 13 a 21 m, um passo mais azul | Anel 2, a 68 m |
| `floresta_forja_longe.png` | 288 × 120 (4 px/m) | Cumeeira de pinheiros de 16 a 27 m, quase na cor do horizonte | Anel 3, a 84 m |

Os cartões têm alfa recortado e se repetem na horizontal. Cada um traz 2 planos de árvores e o mato no pé. Servem direto no `_anel_cartoes(cam, w, h, dist, y0, n, centro)` que a Torre já usa (sem luz, alpha scissor, nearest):

```gdscript
var dirf := DIR_MODELOS + "fundo/"
var cc := Vector2(0, 4)   # centro do quintal
_anel_cartoes(dirf + "floresta_forja_longe.png", 72.0, 30.0, 84.0, 0.0, 8, cc)
_anel_cartoes(dirf + "floresta_forja_meio.png",  64.0, 24.0, 68.0, 0.0, 8, cc)
_anel_cartoes(dirf + "floresta_forja_perto.png", 48.0, 18.0, 56.0, 0.0, 8, cc)
```

Com 8 cartões por anel, cada um cobre a corda inteira do polígono (w ≥ 2·dist·tan(π/8)): 48 ≥ 46,4, 64 ≥ 56,3 e 72 ≥ 69,6.

## A lua e a luz direcional
Medi a convenção do panorama no Godot com um lineup de teste:
- u = 0 olha para −Z;
- u = 0,25 olha para +X;
- u = 0,5 olha para +Z;
- u = 0,75 olha para −X.

O azimute é medido a partir de −Z, girando para +X.

- **Lua:** azimute **135°**, ou seja, entre +X e +Z, sobre a vila. Elevação **32°**. Raio aparente de 3,4°: lê como lua grande.
- **Direção da lua** (do chão para ela): (0,60; 0,53; 0,60).
- **Luz que casa com ela:** `DirectionalLight3D.rotation_degrees = Vector3(-32, 45, 0)`. A luz vem do lado da lua, e as sombras caem para −X −Z.
- **Por que essa posição:** quem olha a vila vê a lua acima dos telhados. A floresta do lado da lua fica em contraluz contra o horizonte mais claro, e as casas mostram a face iluminada para o quintal.

Os cartões trazem o luar pintado no flanco esquerdo e nas pontas, como a floresta da Torre. Como são sem luz, o lado aceso é o mesmo em todo o anel. Não muda com a luz direcional.

## Recomendação: a vila e o trigal ficam dentro do anel
- **A vila fica.** Ela vai até z 44 (`casa_alta` em (13; 44) fica a 42 m do centro (0; 4)), então cabe dentro do anel a 56 m. À noite, as janelas acesas são a melhor coisa do horizonte. No lineup, as casas na frente do pinheiral leem bem.
- **O trigal fica.** A grade vai até |x| 36 e de z −36 a 20. O canto mais longe, (−36; −36), fica a 53,8 m, dentro do anel de 56 m. Por isso o anel não ficou entre 20 e 60 m: a 20 m ele cortaria o trigal e a vila.
- **Esconder à noite:**
  - `fundo/trigal_longe_40m`, que fica a 56–58 m, na linha do anel 1;
  - `fundo/colinas_90m`, a 110 m, que a floresta já cobre;
  - `fundo/morro_moinho`.
- **Névoa:** se houver névoa de distância, pare antes de 50 m ou use a cor do horizonte do céu (#23304f). Assim o anel não some cinza.

## Lineups (luz `gala` do lineup, sem a noite do jogo)
Estão em `conceito/look/`:
- `noite_forja_lineup_lua.png`: de (0; 1,7; 4) olhando para a lua, com 3 casas da vila na frente da floresta.
- `noite_forja_lineup_norte.png`: olhando para −Z, os 3 anéis em camadas.
- `noite_forja_ceu_panorama.png`: o panorama inteiro, reduzido.

O lineup monta os anéis num GLB de teste (`scripts/aneis_cartoes_glb.py`), com o U sem deslocamento entre cartões. No jogo, o `_anel_cartoes` desloca o U em 0,37 por cartão, e a repetição some.

## A ver / não conferido
- No jogo, com a luz da noite de verdade, a névoa e o pós-processo.
- **Luar dos cartões:** é um pixel por degrau no flanco. De perto lê como "pó de luar", e pode parecer enfeite de Natal. Se o dono achar demais, apago o 2º pixel ou deixo o luar só nas pontas.
- **Pixel do céu:** o céu foi desenhado em 1024 × 512 e ampliado 2× (pixel de 0,35°). As estrelas e a lua ficam nítidas, e o degradê tem dither de meio degrau, sem faixas. Se o WebGL pedir menos memória, a versão de 1024 × 512 sai trocando um número.

## Adendo D100 (retoque depois do r41b)
Feito por script e Forge, sem Meshy. Não mexi em scripts nem em JSON.

### 1. Chão de fora (grama, terra e caminho)
Fiz na medida que o programador pediu: **32 px/m, como o piso do quintal. Cada ladrilho tem 128 × 128 px e cobre 4 × 4 m.** Use `uv1_scale` = tamanho do plano / 4.

O gerador é `scripts/chao_noite_forja.py`. Os arquivos ficam em `game/assets/modelos/fundo/`.

| Arquivo | O que é |
|---|---|
| `chao_grama_hd.png` | Grama de pasto em 4 tons com manchas grandes, tufos de 2 a 4 px (ponta um tom acima) e trevos apagados de 2×2 |
| `chao_terra_hd.png` | Terra batida em manchas, com pedrisco de 3 px e sombra. Não tem sulco, porque o módulo cai em qualquer giro |
| `chao_caminho_hd.png` | Caminho de terra de 1,6 m que corre em V e ladrilha ao longo de si. Os lados são a mesma grama da `chao_grama_hd`, então um ladrilho de caminho entre ladrilhos de grama não deixa emenda. Na beira, a grama invade em tufos soltos, sem contorno |

- **Mipmap:** nenhum pixel isolado muito claro. O tom mais claro da paleta não aparece sozinho, e o tufo mais vivo fica só um tom acima do corpo.
- **Cores:** albedo médio, um pouco frio e menos saturado. A luz da noite escurece; o PNG não vem pré-escurecido.
- **Uso sugerido:** trocar o material do `fundo/campo_120m`, que tem 1024 × 512 esticados sobre 120 m (~8,5 px/m), por um plano com `chao_grama_hd.png` em `uv1_scale` 30, repetição ligada, `TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC`. A estrada vira faixas de `chao_caminho_hd.png` por cima, 1 mm acima.
- **Prévia:** `noite_forja_chao_hd.png` mostra, da esquerda para a direita, grama, caminho, grama e terra, 2 ladrilhos na vertical.

### 2. Céu mais escuro
Não entregue. O programador já escureceu o céu no jogo por multiplicador e avisou que a variante não é mais necessária. O gerador ainda sabe fazê-la (`forja_noite.py`, `ceu(escuro=True)`), mas o PNG não foi para o jogo.

### 3. Peças de chão entre as árvores (22–40 m)
São GLBs baratos da Forge, na paleta da vila (`A3fv`). O pivô fica no centro da base, e servem em qualquer giro Y. Estão em `game/assets/modelos/fundo/`:

| Arquivo | Medida | O que é |
|---|---|---|
| `arbusto_escuro.glb` | 1,6 × 1,0 m | 5 massas de folha escura, com a de cima mais clara |
| `toco.glb` | Ø 0,5 m × 0,46 m (raízes até 0,55 m) | Toco de pinheiro cortado, com anéis no corte e 4 raízes |
| `pedra_musgo.glb` | 1,1 × 0,55 m | 2 blocos de pedra com musgo no alto |

**Sugestão de uso:** 3 a 5 peças por pinheiro trazido para perto, sorteando giro Y e escala de 0,8 a 1,3. Não dê colisão (estão fora do quintal) e desligue a sombra das pedras e tocos a mais de 30 m.

**Lineup das peças:** `noite_forja_pecas_chao.png`, com luz `tarde` do lineup. Mostra o arbusto, o toco, a pedra com musgo e um 2º arbusto girado em escala 0,8.

**A ver:**
- O musgo é o verde mais vivo das 3 peças; à noite deve baixar.
- Nada disso foi conferido no jogo nem com a luz da lua.

## Adendo r42 (27/11, frente de arte do Moinho/Torre): `fundo/muro_rua_8m.glb` com relevo

**Estado:** refeito na Forge (sem Meshy, 0 créditos), visto em lineup de noite. **Não visto no jogo.** Não mexi em scripts nem em JSON.

No r42 (`evidencias/auditoria-placeholder/_f_r42_forja_rua.png`) o muro da rua virava um bloco quase preto visto do quintal. Causa: a face que olha o quintal fica de costas para a lua (azimute 135), e o muro era uma caixa lisa de pedra escura; só o alto das capas pegava luz, e ele fica acima do olho.

**Mesmo arquivo e mesmo contrato** (pivô no canto, corre em +X, frente +Z, 8,0 × 0,6 m; as capas chegam a 1,92 m, eram 1,86):
- **Relevo que pega o luar.** Fiz a conta com a direção da lua da Forja: numa face de costas para ela, só acende o que está a menos de ~40 graus da horizontal. Então:
  - **capas em duas águas** de 23 graus: a água que desce para o quintal aparece de baixo e acende;
  - **fiada saliente** a 1 m de altura, com o alto em rampa de 27 graus: um risco claro ao longo do muro;
  - **rodapé saliente** com o alto em rampa de 22 graus;
  - **12 pedras salientes por face**, de 3 a 5 cm, com o alto plano.
- **Tom menos escuro.** O pano de pedra usa os tons 2 a 4 da paleta do fundo (era 1 a 4, com a face de trás pintada mais escura); os altos usam os dois tons mais claros. Musgo no pé e no rodapé, como antes.
- As duas faces são iguais agora (o muro é visto dos dois lados).

Evidência em `conceito/look/`: `noite_forja_muro_costas.png` (o lado de costas para a luz do lineup: **novo à esquerda, antigo à direita**) e `noite_forja_muro_frente.png` (lado iluminado: antigo à esquerda, novo à direita). O antigo está em `conceito/look/antes/muro_rua_8m.glb`.

A ver:
- No lineup a luz não é a do jogo. Se no jogo o muro ainda ficar escuro demais, o que falta é luz ambiente nessa face (é do programador), não relevo.
- A paleta é a A3c apagada 32% para a névoa, refeita no meu script; pode diferir um fio da A3f original do lote 5. Ao lado das casas da vila, à noite, não deve aparecer; de dia, conferir.
- Os módulos encostam ponta com ponta; o corpo do muro termina 6 mm antes de cada ponta (para não disputar profundidade com o rodapé), o que não se vê.
- Receita: `muro_rua_relevo` em `scripts/ph_geo.py` (id `ph_fj_muro_rua`). O `lote5_geo.py` da outra frente não foi alterado; se ela reconstruir o lote 5, o muro antigo volta por cima.
