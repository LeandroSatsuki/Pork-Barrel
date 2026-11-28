# Porto à noite: céu, fundo e mar (D103)

**Estado:** feito, conferido só em prévia e lineup. **Ainda não visto no jogo, nem pelo dono.**

Tudo foi feito por script, sem Meshy e sem custo, com o gerador `scripts/porto_noite.py` da Forge.
Não mexi em scripts nem em JSON. Os arquivos de dia não mudaram; os de noite são novos, com `_noite` no nome.

## Onde fica o mar e onde fica a lua
O `porto_sala.gd` coloca o mar em **−Z**:
- os navios estão em z −180 e −240;
- a ilha está em (110; −320);
- o anel do horizonte tem o mar em −Z.

O casario e o morro ficam em +Z.

O azimute é medido a partir de −Z, girando para +X; é a mesma convenção do céu da Forja, medida no Godot.

- **Lua:** azimute **15°**, sobre o mar e um pouco para o lado da ilha. Elevação **26°**, mais baixa que na Forja, para o reflexo no mar ficar comprido.
- **Direção da lua** (do chão para ela): (0,23; 0,44; −0,87).
- **Luz que casa com ela:** `DirectionalLight3D.rotation_degrees = Vector3(-26, 165, 0)`. A luz vem do mar para a cidade, então o casario recebe o luar de frente.

## As peças e onde vai cada uma
Os arquivos de céu e de fundo ficam em `game/assets/modelos/porto/fundo/`.

| Arquivo | Substitui à noite | O que mudou |
|---|---|---|
| `ceu_noite_porto.png` (2048 × 1024) | `ceu_porto.png` | É o mesmo céu do reino da Forja (D102): degradê, halo, estrelas e via láctea. Muda a lua, que fica sobre o mar, além das estrelas, das nuvens (só baixas, entre 9° e 30°) e da via láctea, que corta o céu em outro ângulo |
| `fundo_casario_perto_noite.png` | `fundo_casario_perto.png` | 27 janelas acesas em 3 tons quentes, com o caixilho do meio. Paredes em azul-noite e borda de luar no contorno dos telhados. Algumas bandeirolas do varal viraram lanterninhas |
| `fundo_casario_longe_noite.png` | `fundo_casario_longe.png` | 25 janelas acesas, o resto igual ao de perto |
| `fundo_morro_noite.png` | `fundo_morro.png` | Morro em silhueta com luar na crista e casinhas com uma luz |
| `horizonte_porto_noite.png` | `horizonte_porto.png` | Silhueta com luar na crista, casas com uma janela acesa e a **lanterna do farol acesa** |
| `ilha_longe_noite.png` | `ilha_longe.png` | Silhueta, luar no contorno e a casa da ilha com uma luz |
| `navio_longe_a_noite.png`, `navio_longe_b_noite.png` | os de dia | Silhuetas com o cordame marcado de luar, uma lanterna de popa e outra no topo do mastro |

- Todos têm o mesmo tamanho, o mesmo recorte de alfa e a mesma linha d'água dos de dia. Entram na mesma tabela de `_fundo_arte()` e em `_horizonte()`, trocando só o nome do arquivo.
- **Cartões sem luz:** a noite já vem pintada neles. A luz do jogo não os escurece.

### Mar à noite
Os arquivos ficam em `game/assets/modelos/porto/agua/`.

| Arquivo | O que é |
|---|---|
| `agua_mar_noite_0..3.png` (+ `_folha`) | 64 × 64, 32 px/m. São os mesmos 4 quadros e as mesmas marolas do mar de dia, com a mesma ordem, tempo (0,30 s) e direção, recoloridos numa rampa de 6 azuis-escuros |
| `reflexo_lua_0..3.png` (+ `_folha`) | 192 × 768, RGBA com alfa 0/255. É a faixa de reflexo da lua, em 4 quadros |

- **Sem cintilação:** os 14 brilhos de sol por quadro saíram. Nenhum pixel fica 2 ou mais tons acima de todos os vizinhos. Use `NEAREST_WITH_MIPMAPS`, como o mar de dia.
- **Troca:** é só trocar `agua_mar_N` por `agua_mar_noite_N` em `_carregar([...])`. O raso já usa os quadros do fundo.

### Como pôr o reflexo da lua
1. **O quad:** um quad deitado no plano d'água, 1 cm acima dele, com **24 m de largura × 96 m de comprimento** (8 px/m).
   - V = 1 é a ponta perto, mais estreita; V = 0 é a ponta longe, mais larga.
   - Começa a ~4 m da câmera e vai para o largo.
2. **Seguindo o olho:** o reflexo de verdade aponta da câmera para a lua. A cada quadro:
   - direção no chão `d = (sin 15°, 0, −cos 15°) = (0,259; 0; −0,966)`;
   - posição = câmera.xz + d × 52 m, no y da água + 0,01;
   - `rotation.y` com o comprimento do quad ao longo de `d`.
   Assim ele não precisa de colisão nem de corte.
3. **Animação:** troque `reflexo_lua_0 → 1 → 2 → 3` a cada 0,25–0,35 s. Os traços acendem e apagam em fases diferentes, como os brilhos de sol de dia.
4. **Material:** sem luz, alpha scissor, nearest, sem sombra.
5. **Altura:** o quad acompanha o y da maré, como os planos d'água.

### Chão da praça e da rua
Não fiz versões, como pedido: a luz resolve.

## Prévias e lineup
Estão em `conceito/look/`:
- `noite_porto_lineup_mar.png`: do cais olhando para a lua. Mostra o céu, o mar à noite, o reflexo, os 2 navios com lanterna e a ilha. Foi montado com `scripts/quads_teste_glb.py`; a luz `gala` do lineup não importa aqui, porque tudo é sem luz.
- `noite_porto_cartoes.png`: os 7 cartões à noite sobre azul-noite.
- `noite_porto_ceu_panorama.png`: o panorama inteiro, reduzido.
- `noite_porto_agua.png`: os 4 quadros do mar e os 4 do reflexo.

## A ver / não conferido
- No jogo, com a luz da noite, a névoa e a maré andando.
- **Manchas do mar:** as manchas diagonais do mar de dia ainda se leem como ondulação larga. Se o dono quiser o mar mais liso à noite, aproximo os 2 tons do meio da rampa.
- **Janelas:** as acesas foram sorteadas, cerca de 1 em cada 3. Se o dono quiser mais ou menos, é um número por cartão.
