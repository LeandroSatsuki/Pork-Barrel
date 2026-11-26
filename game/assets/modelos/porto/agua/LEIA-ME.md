# Água do Porto (D065): nota para o programador

Tudo em pixel art, 32 px/m, filtro nearest. Gerado por `porto_agua.py` na Forge. A folha de conferência ampliada está em `conceito/rodadas/porto/r1/folha_agua_porto_x4.png`.

| Arquivo | Tamanho | O que é |
|---|---|---|
| `agua_mar_0..3.png` | 64 × 64 (2 m × 2 m) | canal fundo e mar ao largo, 4 quadros |
| `agua_raso_0..3.png` | 64 × 64 | água sobre o baixio na cheia, 4 quadros |
| `agua_mar_folha.png`, `agua_raso_folha.png` | 256 × 64 | os mesmos 4 quadros lado a lado (quadro 0 à esquerda) |
| `agua_mar.png`, `agua_raso.png` | 64 × 64 | o quadro 0, para quem não anima |
| `espuma_batida_0..3.png` | 64 × 16 (2 m × 0,5 m), RGBA | espuma de batida: 0 chega, 1 estoura, 2 espalha, 3 some |
| `espuma_batida_folha.png` | 64 × 64, RGBA | os 4 quadros empilhados (quadro 0 em cima) |
| `espuma_faixa.png` | 128 × 16 (4 m × 0,5 m), RGBA | faixa de espuma que anda sobre a água até a borda |

## Água
- **Ordem:** 0 → 1 → 2 → 3 → 0. O loop fecha sozinho: cada marola nasce, cresce, faz crista e some em 4 quadros, e as 16 marolas estão em fases diferentes.
- **Tempo:** 0,30 s por quadro (1,2 s o ciclo). Entre 0,25 e 0,35 s continua leve.
- **Direção:** as marolas andam 2 px por quadro para **+V da textura**. Com UV no mundo (`u = x / 2`, `v = z / 2`), +V é +Z, que é o lado do cais. Não role a UV: a massa de cor fica parada, só as cristas andam.
- **Emenda:** todos os quadros repetem nos dois eixos.
- **Material:** opaco, `roughness` 1, `metallic` 0, especular 0. Use `texture_filter = NEAREST_WITH_MIPMAPS`: no lineup, sem mipmap, o mar longe chia.
- **Onde:** `agua_raso` sobre o patamar do baixio (só aparece na cheia), `agua_mar` no canal, na vala e ao largo. São dois planos na mesma altura, lado a lado, sem sobreposição.
- **Maré:** o y do plano continua sendo o movimento principal (−1,9 ↔ −0,3).

## Espuma de batida
- **Onde:** quads em pé de 2 m × 0,5 m (ou 1 m × 0,25 m nos pilares), colados na face do cais, das estacas, da carreira e do talude, com a **linha de baixo da textura na linha d'água**. A espuma sobe a partir dela.
- **Ordem e tempo:** 0 chega, 1 estoura, 2 espalha, 3 some; 0,30 s por quadro, depois um descanso de 0,6 a 1,5 s sorteado por trecho, para o cais não bater todo junto. Fica melhor disparada ~0,3 s depois do quadro 2 da água (a crista).
- **Material:** `alpha scissor` (o alpha é 0 ou 255), sem luz ou com luz, sem sombra, nearest. Repete em U.
- **Cor:** branco quebrado da paleta (`#f0ecdc`, sombra `#dcd6c6`). Não há branco puro.
- **Na carreira e no talude** (superfície inclinada) o quad pode deitar junto com a rampa.
- O quad acompanha o y da água.

## Verão (D066): o que mudou
- **Cor (r2):** branco quebrado da paleta (`#f0ecdc`). Mar fundo azul profundo `#144876`–`#1c5e92`; mar raso verde-claro `#40ac8c`. Não há branco puro.
- **Brilhos de sol:** cada quadro tem 14 pontos de luz; cada ponto acende 2 dos 4 quadros (1 px, depois um tracinho de 3 px) e apaga. Estão em fases diferentes, então o mar pisca sem pulsar todo junto. Não precisa de código: vem nos quadros.
- **Luz do cenário (sugestão):** sol alto, a ~65° de altura, branco levemente quente (`#fff8e6`), energia forte (1,0 a 1,2), sombra ligada e curta. Ambiente claro e levemente azulado (`#ccdfff`, energia ~0,6), para a sombra sair azulada e não preta. Sem névoa, ou névoa muito leve na cor do horizonte do céu (`#b8d8ea`).
- **Cuidado com o estouro:** no lineup, com sol 1,15 e ambiente 0,7, o piso do cais chegou perto do branco. Baixei a tábua um passo e medi com sol 1,0 e ambiente 0,6. Se o piso estourar no jogo, baixe o sol antes de mexer na textura.
- **Céu:** `fundo/ceu_porto.png` agora é meio-dia de verão. O mar continua nas bordas do PNG (cai em −Z sem girar).
