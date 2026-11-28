# Moinho à noite: céu, mata, grama e água (D097, D100, D101)

**Estado:** feito por script e Forge, conferido só em lineup e em folha de textura. **Ainda não visto no jogo, nem pelo dono.** Nada "aceito".

Sem Meshy, 0 créditos. Não mexi em `game/scripts` nem em JSON. Todos os arquivos são novos: nada do que o jogo já usa mudou.
Gerador: `E:\Pixel Art\noct-asset-forge-3d-bb-v2\projects\frame-and-deny-jam\scripts\moinho_noite.py` (importa o `forja_noite.py` e o `chao_noite_forja.py` da frente da Forja, sem alterá-los).

## As peças e onde vai cada uma

| Arquivo (em `game/assets/modelos/`) | Tamanho | O que é | Onde entra |
|---|---|---|---|
| `fundo/ceu_noite_moinho.png` | 2048 × 1024 | O céu do reino (mesmas cores e a mesma lua da Forja) com outros detalhes | Panorama do céu do Moinho à noite |
| `moinho/fundo/mata_noite_perto.png` | 256 × 112 (8 px/m) | Mata de beira de rio, 6,5 a 11,5 m: copas redondas e alguns choupos, luar no alto das copas | Anel 1, a 36 m |
| `moinho/fundo/mata_noite_meio.png` | 240 × 108 (6 px/m) | Mata de 9,5 a 15,5 m, um passo mais azul, mato alto no pé | Anel 2, a 46 m |
| `moinho/fundo/mata_noite_longe.png` | 208 × 96 (4 px/m) | Cumeeira de 12 a 20 m, quase na cor do horizonte, pé fechado | Anel 3, a 60 m |
| `moinho/fundo/chao_grama_moinho_hd.png` | 128 × 128 (32 px/m) | Grama de várzea, ladrilha nos dois eixos, repete a cada 4 m | Chão de fora (o plano liso de 60 × 40 m) |
| `moinho/exterior/agua_quadros_noite.png` | 192 × 96, 3 quadros | A água do riacho de noite, com a faixa da lua no meio | No lugar da `agua_quadros.png`, só do lado de fora |
| `moinho/fundo/tronco_caido.glb` | ver abaixo | Tronco caído com musgo | Chão entre as árvores |
| `moinho/fundo/moita_junco.glb` | ver abaixo | Moita de junco e taboa | Beira do rio e pé da mata |

## 1. Céu

Usei o céu da Forja como base, como o dono pediu ("é o mesmo reino; mude os detalhes"): mesmo degradê, mesmo halo, **a mesma lua, na mesma fase**. O que mudou:
- **nuvens:** fiapos longos e baixos, em duas faixas (8 a 22 e 26 a 44 graus), em outras posições; na Forja eram manchas mais curtas numa faixa só;
- **estrelas:** outra disposição, e duas constelações só do Moinho: **a Roda** (aro de 8 estrelas e o cubo, azimute 250, elevação 50) e **a Foice** (arco de 7, azimute 318, elevação 40);
- **via láctea:** em outro ângulo (sobe do sudoeste e cruza o alto).

### A lua mudou de posição, e por quê
- **Forja:** azimute 135, elevação 32. **Moinho: azimute 15, elevação 30.**
- O azimute é medido a partir de −Z, girando para +X (a convenção que a frente da Forja mediu; conferi no lineup: a lua aparece para −Z, um pouco à direita).
- **Motivo:** no Moinho o jogador sai para o terreiro e a ponte e olha rio abaixo, para −Z. Com a lua da Forja (135) ela ficaria atrás da casa do moinho e ninguém a veria do terreiro. A 15 graus ela fica **sobre o rio**: a mata do fundo entra em contraluz e a faixa da lua na água (item 4) passa a fazer sentido.
- **Direção da lua** (do chão para ela): (0,22; 0,50; −0,84).
- **Luz que casa com ela:** `DirectionalLight3D.rotation_degrees = Vector3(-30, 165, 0)`. As sombras caem para +Z, na direção da casa: quem sai pela porta dos fundos vê as faces em contraluz e a roda recortada.
- Se preferir manter a luz da Forja nos dois cenários, a alternativa é girar o céu no ambiente (`sky_rotation`), mas aí a lua não fica sobre o rio.

O céu não vem pré-escurecido (na Forja o programador escureceu por multiplicador; vale o mesmo aqui).

## 2. Mata em silhueta

Não usei o pinheiral da Forja: o Moinho é várzea de rio, então a mata é de **copas redondas** (carvalho, salgueiro) com **choupos** altos e finos. Lê como outro lugar do mesmo reino. Cada cartão tem 2 planos, alfa recortado e repete na horizontal.

```gdscript
var dirf := DIR_MODELOS + "moinho/fundo/"
var cc := Vector2(0, (z0 + z1) * 0.5)   # o mesmo centro que o _fundo_moinho já usa: (0; -3)
_anel_cartoes(dirf + "mata_noite_longe.png", 52.0, 24.0, 60.0, 0.0, 8, cc)
_anel_cartoes(dirf + "mata_noite_meio.png",  40.0, 18.0, 46.0, 0.0, 8, cc)
_anel_cartoes(dirf + "mata_noite_perto.png", 32.0, 14.0, 36.0, 0.0, 8, cc)
```

Com 8 cartões, cada um cobre a corda: 32 ≥ 29,8, 40 ≥ 38,1 e 52 ≥ 49,7.

### Por que 36 m, e o que fica dentro
Medido a partir do centro (0; −3), lendo o `moinho.json` e o `sala.gd`:
- o canto mais longe do terreiro e da margem, (−7,6; −17,6), fica a **16,5 m**;
- a **ponte** (z −15) fica a 12 m;
- o **riacho** corre em −Z até z −30: **27 m**;
- o anel de **trigal** (`campo_trigal.png`) fica a **24 m**.

O anel 1 a 36 m fica **fora de tudo isso**: não corta o trigal, o rio nem a ponte. Ficou mais perto que o da Forja (56 m) pelo pedido da D100 ("traz as árvores mais pra perto pra evitar esse espaço vazio").

### O que esconder à noite
- `moinho/fundo/arvoredo.png` (anel a 50 m): cai entre os anéis 2 e 3 e é pintado de dia. **Esconder.**
- `moinho/fundo/colinas_longe.png` (140 m): a mata cobre. Esconder.
- `moinho/fundo/campo_trigal.png` (24 m): **fica**, mas é pintado de dia e sem luz (unshaded): à noite vai acender. Precisa de multiplicador escuro na cor do material, ou eu faço a variante de noite se o programador pedir.
- O plano do chão tem 60 × 40 m e acaba em z −49 e em x ±30; o anel 1 fica a 36 m. **O chão precisa crescer** até os anéis (uns 130 × 130 m centrados em (0; −3)), senão aparece a borda.

### O rio e a mata
O riacho acaba em z −30 e o anel 1 passa em z −39. Faltam 9 m de água para o rio "entrar" na mata. Sugestão: esticar o plano da água até z −40 (a textura repete). Não fiz peça para isso.

## 3. Grama

`chao_grama_moinho_hd.png`, na medida da Forja: **32 px/m, 128 × 128 px, 4 × 4 m por ladrilho**, ladrilha nos dois eixos.
- Hoje o chão de fora do Moinho é um plano de 60 × 40 m com **cor lisa** (0,30; 0,36; 0,22). Trocar pelo PNG com `uv1_scale = tamanho do plano / 4` (15 × 10 no plano atual), repetição ligada, `TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC`.
- **Sem pixel claro isolado:** as lâminas são traços de 2 a 4 px sempre **um** tom acima do fundo, e o gerador faz um passe final que baixa qualquer pixel 2 tons acima de todos os vizinhos. O script imprime a contagem: **0**.
- 5 tons, verde um pouco mais frio e úmido que o da Forja (é várzea). Albedo médio, não pré-escurecido.
- Tirei as "moitas pisadas" da primeira versão: viravam manchas ovais que denunciavam a repetição.
- Não mexi nos módulos de chão do terreiro e da margem (`quintal/chao_terra` e `chao_terra_grama`): são GLB do kit, dentro da área jogável. Se a emenda entre eles e a grama nova aparecer, digo como casar.

## 4. Água de noite

`agua_quadros_noite.png` tem **o mesmo formato** da `agua_quadros.png` (3 quadros de 64 × 96 lado a lado, 2 m de largura por 3 m ao longo), então entra sem mudar UV nem animação:
- água azul-noite em manchas, espuma fria e curta nas duas margens;
- **a faixa da lua no meio:** traços horizontais frios de 3 a 10 px, que serpenteiam e falham; cada quadro desloca a faixa um terço do período (corre rio abaixo).
- Use **só do lado de fora** (riacho). O canal de dentro da casa usa a mesma textura de dia, e lá dentro não há lua: ali fica a de dia, escurecida pela luz.
- A faixa é pintada: não acompanha a câmera. Olhando rio abaixo (para a lua) ela está certa; olhando rio acima ela continua lá. Se incomodar, o programador pode ligar a variante só no trecho depois da ponte.

## 5. Chão entre as árvores

- **Reaproveite as três da Forja**, que já estão em `fundo/`: `arbusto_escuro.glb`, `toco.glb`, `pedra_musgo.glb`. São do mesmo reino e não fazia sentido duplicar.
- **Duas novas, do Moinho**, em `moinho/fundo/` (Forge, paleta do Moinho, 32 px/m, pivô no centro da base, qualquer giro Y):

| Arquivo | Medida | O que é |
|---|---|---|
| `tronco_caido.glb` | 2,5 × 0,9 × 1,2 m | Tronco de 2,2 m deitado, com a roda da raiz numa ponta (4 raízes para cima e para os lados), 2 tocos de galho, musgo por cima, 3 orelhas-de-pau apagadas e uma pedra encostada |
| `moita_junco.glb` | 0,9 × 1,6 × 0,75 m | Monte de terra molhada com 14 hastes de junco em leque e 4 taboas (a espiga escura no alto) |

As duas são pintadas com a paleta de dia do Moinho (a luz da noite escurece). De dia o junco é verde vivo; se um dia forem usadas de dia ao lado do trigal, baixo um tom.

**Sugestão de uso:** entre 24 e 34 m do centro (depois do trigal, antes do anel 1), 30 a 40 peças sorteadas com giro Y livre e escala de 0,8 a 1,3; as moitas de junco de preferência a até 3 m do riacho. Sem colisão, sombra desligada.

## Lineups

Em `conceito/look/` (luz `noite` do lineup, não a do jogo; anéis montados num GLB de teste, sem o deslocamento de U que o jogo faz):
- `noite_moinho_lineup_rio.png`: da ponte, olhando rio abaixo, a lua sobre a mata.
- `noite_moinho_lineup_leste.png` e `noite_moinho_lineup_sul.png`: os outros lados.
- `noite_moinho_ceu_panorama.png`: o panorama inteiro, reduzido.
- `noite_moinho_mata_cartoes.png`: os 3 cartões, 2 repetições.
- `noite_moinho_grama_agua.png`: a grama (2 × 2 ladrilhos) e a água (3 quadros, 3 repetições).
- `noite_moinho_chao_mata.png`: tronco caído, moita de junco e as três peças da Forja, na luz de noite do lineup.

## A ver / não conferido

- Nada foi visto no jogo, com a luz de noite de verdade, a névoa e o pós-processo.
- **Luar das copas:** traços contínuos no alto, do lado esquerdo. Como os cartões são sem luz, o lado aceso é o mesmo no anel inteiro e não muda com a posição da lua. Se parecer enfeite, apago.
- **Copas grandes do anel 1:** algumas massas ficaram largas e lisas. De longe leem como mata; se no jogo parecerem "nuvens pretas", recorto mais.
- **Constelações:** são pontos mais fortes, sem linhas. Podem passar despercebidas; é de propósito.
- **Casa do moinho à noite:** janelas e lampiões acesos não fazem parte deste lote.

## Adendo r42c (27/11): a mata recortada

No jogo (`evidencias/auditoria-placeholder/_f_r42c_moinho.png`) as copas do anel de perto viravam manchas pretas lisas, só com a borda de luar. Refiz os **três cartões, nos mesmos arquivos e medidas** (os anéis e o GDScript não mudam):
- **massas menores:** cada copa é um cacho de 10 a 20 massas pequenas na ponta de 2 ou 3 galhos, em vez de um disco grande com bolhas em volta;
- **vazios para o céu:** entre as massas e em furos dentro da copa; entre uma árvore e outra o céu (ou o anel de trás) aparece;
- **troncos e galhos visíveis** pelos vazios e por baixo da copa;
- **azul-escuro em vez de preto:** o corpo do anel de perto passou de #05080f para **#0c1628** (o plano de trás, #142138); os outros dois anéis subiram junto, mantendo a escada perto < meio < longe < horizonte (#23304f);
- **meio-tom no alto de cada massa**, do lado da lua (16% do caminho até a cor do luar), para a copa ter volume e não ser chapada;
- o luar continua em traços no alto, sem pixel solto.
- O mato no pé dos anéis de trás subiu (4,6 m no do meio, 8,5 m no de longe): com os vazios novos, sem isso o horizonte claro aparecia em retângulos entre os troncos.

Lineups refeitos (mesmos nomes): `noite_moinho_lineup_rio.png`, `_leste.png`, `_sul.png` e `noite_moinho_mata_cartoes.png`. Os cartões anteriores estão em `conceito/look/antes/`. **Não visto no jogo.**

A ver: o meio-tom é um pontilhado de baixo contraste. Se cintilar de longe no jogo, desligo (é um parâmetro, `volume=0`).
