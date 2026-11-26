# Identidade visual, rodada 1 (D054): antes e depois (frente de arte, 25/11)

Só textura e imagem. Nenhum script do jogo foi editado, e nada passou do que a rodada pede.
- **Reimportação:** rodei `godot --headless --import` para o jogo reimportar os GLB novos antes das capturas.
- **Capturas:** `capturar.ps1`, nas mesmas posições do estudo. Os PNG do estudo (`../moinho_1_principal.png` etc.) foram restaurados: as capturas novas ficam aqui como `*_depois_jogo.png`.
- **Medidas:** `medir_rodada1.py` e `medir_textura_r1.py` usam as funções de `../medir.py`.
- **Imagens lado a lado:** `lado_a_lado.py`.

## 1. Moinho: tábua calma (I3, I6)
`1_moinho_casa_da_roda.png`, `1b_moinho_meio.png`, `1c_moinho_textura_parede.png`

| No jogo (captura do estudo) | massas/textura | calmos / agitados % | chiado | L* p50 | maior cor % |
|---|---|---|---|---|---|
| Casa da Roda, antes | 0,83 | 1,8 / 83,2 | 4,71 | 47,3 | 41,4 |
| **Casa da Roda, depois** | **1,42** ✔ (alvo ≥ 1,4) | **20,4** / 46,3 | 2,18 | 43,7 | 29,4 |
| Meio, antes | 1,20 | 6,6 / 79,3 | 4,28 | 48,1 | 35,7 |
| **Meio, depois** | **1,68** ✔ | 17,7 / 51,9 | 2,38 | 44,0 | 30,9 |

| Textura | faixa de L* (alvo ≤ 40) | ΔL vizinho (alvo ≤ 2,5) | L* médio |
|---|---|---|---|
| parede baixa | 66 → **37** ✔ | 7,46 → **2,37** ✔ | 44 → 46 |
| parede alta | 61 → **37** ✔ | 8,18 → 2,81 (ainda acima de 2,5) | 43 → 45 |
| piso | 46 → **8** | 2,97 → **0,37** | 50 → **37** (mais escuro que a parede) |
| teto | 53 → **22** | 4,41 → **0,79** | 38 → 47 |

O que mudou:
- **Paleta nova `A3m_calmo`:** as rampas de madeira, cal e farinha ficaram comprimidas (faixa de L* ≤ 40). A pedra está um passo abaixo da madeira, e há uma rampa `madeira_piso` mais escura e menos amarela.
- **Massas em vez de veio:** o veio por tábua virou 3 massas largas de valor (células de 1 m, que se repetem a cada módulo).
- **Frestas mais rasas:** passaram de −2 a −1 tom.
- **Sem farinha decorativa:** saiu a farinha que pingava na parede e os montes de farinha no piso. O branco fica só para a prova.
- **Peças refeitas:**
  - `moinho/kit`: parede_2x3 (com as variantes b e c), parede_porta_2x3, parede_janela_2x3, piso_2x2 (com a variante b), teto_2x2, pilar e rodape_2m;
  - `moinho/r2`: parede_alta e parede_alta_porta.
- A ficha de cor continua: palha predominante, cal de subordinada.

**Ainda acima da meta:** os agitados (46–52%, alvo ≤ 40) vêm do canal de pedra listrado e dos props, que não entram nesta rodada (item 5 do lote seguinte). A parede alta tem ΔL vizinho de 2,81.

## 2. Moinho: grão contra o piso (I8)
`2_moinho_piso_e_grao.png`
- No jogo, na Casa da Roda, o grão (L* p90) contra a mediana do piso em volta foi de **ΔL* 21 para 38** ✔ (alvo ≥ 30).
- Duas coisas somam: o piso ficou 15 L* mais escuro, e o grão ganhou topo claro e lado escuro (contorno de valor).

## 3. Torre: céu de estrelas (I9)
`3_torre_ceu.png`. O arquivo é `game/assets/modelos/torre/ceu_estrelas.png`: panorama equirretangular de 1024×512 em pixel art (Forja e Moinho usam 512×256; dobrei para o dither não virar tabuleiro de perto).
- **O que tem:** rampa `ceu_lua` do zênite ao horizonte, nebulosa em índigo-azul (o violeta é da runa, R-003), lua, estrelas em 3 brilhos e mar de névoa abaixo do horizonte.
- **Na imagem, por cor:** 18 cores; a maior cobre 23% da metade de cima.
- **No lineup do terraço com o céu ligado:** a maior cor cai de **59,7%** (captura do jogo, céu de cor única) para **32,4%** ✔ (alvo ≤ 35).
- **O jogo ainda não usa o céu:** isso depende do programador (abaixo). Para ver o céu no lineup sem mexer no jogo, use `tools/godot-lab/lineup` com `--lab-ceu=<png>`.

## 4. Forja: portas do armário (foco)
`4_forja_armario.png`
- As portas saíam em laranja chapado, a madeira de objeto do A3, e roubavam o foco da fornalha. Agora são madeira escura da Forja (tons 1–2), com cintas e cravos de ferro.
- **No lineup de noite:** quente passou de 2,2% para 0%, e a maior cor de 46,8% para 38,8%.
- **Na captura principal da Forja:** o armário não aparece no quadro e os números ficam iguais dentro do ruído (massas/textura 1,49 → 1,30; matiz, quente e calmos iguais).

## Depende do programador (valores sugeridos)
1. **Luz com direção no Moinho** (`sala.gd`):
   - ambiente de 0,55 para **0,35**, mais frio: cor do ambiente ~`(0,78, 0,84, 1,0)`;
   - manter o sol em feixes pela veneziana, com energia 1,1–1,3.
   - É o que leva os agitados abaixo de 40% e cria as poças de sol (I4, I5).
2. **Água mais viva no canal:**
   - albedo `#3a7e88` e brilho `#68b4b8`;
   - 2–3 reflexos de sol animados na parede ao lado (quad emissivo fraco, energia ~0,4).
   - É a contratemperatura que falta (frio de 4% para ≥ 8%).
3. **Ligar o céu da Torre:**
   - `Environment.background_mode = BG_SKY` com `PanoramaSkyMaterial` (`panorama = res://assets/modelos/torre/ceu_estrelas.png`, `filter = false`);
   - energia do céu **~0,6** (sem isso a nebulosa clareia demais com o tonemap);
   - **não** usar o céu como luz ambiente: manter a fonte de ambiente em cor;
   - vale para o terraço, o pátio e as janelas.
4. **Reimportar no editor:** o `--import` que rodei já atualizou o cache. Se o editor estiver aberto com os GLB antigos, ele reimporta sozinho.

## DEVLOG
- **Moinho, tábua calma (D054):** a paleta `A3m_calmo` comprime as rampas de madeira, e o veio por tábua virou massas largas. Massas/textura da Casa da Roda passou de 0,83 para 1,42; a faixa de L* da parede, de 66 para 37.
- **Moinho, piso e grão (D054):** o piso ficou mais escuro e menos amarelo que a parede (L* 50 → 37), sem farinha decorativa. O grão ganhou topo claro e lado escuro: ΔL* contra o piso passou de 21 para 38.
- **Torre, céu de estrelas (D054):** panorama em pixel art com lua, nebulosa índigo e mar de névoa (`torre/ceu_estrelas.png`). A maior cor do terraço caiu de 60% para 32% no lineup; falta ligar no jogo.
- **Forja, armário (D054):** as portas em laranja chapado viraram madeira escura com cintas de ferro, e não roubam mais o foco da fornalha.
