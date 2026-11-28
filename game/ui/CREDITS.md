# Créditos da UI (D020)

## Fontes (Google Fonts, SIL Open Font License 1.1)
| Uso | Fonte | Autor | Arquivo esperado |
|---|---|---|---|
| Anotações de campo do perito | Patrick Hand | Patrick Wagesreiter | `res://ui/fontes/PatrickHand-Regular.ttf` e `OFL-patrickhand.txt` |
| Ficha de vistoria, títulos e categorias | Barlow Condensed Bold | Jeremy Tribby | `res://ui/fontes/BarlowCondensed-Bold.ttf` e `OFL-barlowcondensed.txt` |
| Ficha de vistoria, porcentagens e cifras | Courier Prime Regular | The Courier Prime Project Authors | `res://ui/fontes/CourierPrime-Regular.ttf` e `OFL-courierprime.txt` |
| Display: títulos, números, carimbo, relógio | Jersey 10 | Sarah Cadigan-Fried | `res://ui/fontes/Jersey10-Regular.ttf` + `OFL_Jersey10.txt` (baixado de github.com/google/fonts em 22/11, autorizado pelo dono) |
| Texto: rótulos, linhas do laudo, dicas | Pixelify Sans | Stefie Justprince | `res://ui/fontes/PixelifySans-Variable.ttf` + `OFL_PixelifySans.txt` (idem) |

**Pendente:** os `.ttf` ainda não estão aqui (o download precisa da autorização do dono). Fonte oficial: repositório `google/fonts` no GitHub (`ofl/jersey10/` e `ofl/pixelifysans/`). Depois de colocá-los, rode
`Godot --headless --path game --script res://ui/gerar_tema.gd` para o tema passar a usá-los (sem antialias, sem hinting).

## Arte
Sprites, papéis, rolo, selo, fita, retrato, percevejos, quadro e placa: exportados 1:1 do protótipo (`ui-proto/pixel.js` e páginas) por `ui-proto/exportar_png.mjs`. Feitos por código para este projeto, sem custo de geração.
Fundo do escritório: captura real do greybox (`ui-proto/fundo/local_forja_sem_hud.png`).
