# Handoff do menu principal em pixel art

26/11/2026, 22h40 · Codex · Estudo de interface

## Resultado

O cartão Pork Barrel do Mr. Mak abre o menu de título UI07. O estudo navegável está em `ui-proto/menu-principal-r2/index.html`, com prévia local na porta 8156 e cópia autônoma no cartão. A integração desta proposta ao Godot depende da avaliação do dono.

| Entregável | Estado | Evidência |
|---|---|---|
| Referência original do Barão | Aceito pelo dono | `ui-proto/capas-da-seguradora/arte/barao.webp` |
| UI07, incluindo adaptação do Barão | Proposta | `ui-proto/menu-principal-r2/verificacao/titulo.png` e `proposta.md` |
| UI06 | Recusado pelo dono | D093 |

## Verificação

Abrir o menu, selecionar Jogar e comparar o título com a captura da Forja com HUD. Voltar, entrar em Configurações e alternar o idioma. O Chrome executou essas ações por HTTP local, e a cópia do cartão abriu sem servidor. Créditos, teclado, mouse e retorno ao foco foram verificados. Capturas de título, ajustes e tela estreita estão na pasta de verificação.

## Correções e decisões

O retrato tinha um corte reto no ombro. O contorno foi ampliado em 28 pixels, o papel passou a terminar em diagonal e a moeda recebeu aro de metal simples. O crítico conferiu a curva no Chrome a 900 × 512. O olho sem monóculo ficou mais fechado que na pintura e a pele mais rosada. A expressão desta versão aguarda julgamento do dono.

A Forja foi capturada no Godot a 640 × 360. A captura com HUD vem da auditoria r36. As preferências alteradas no estudo ficam no próprio protótipo. A solicitação de mangá segue suspensa. O brasão definitivo e a cunhagem aguardam trabalho próprio. Ler D093 e D094, a CR de arte no design, a proposta UI07 e as skills game-ui e pixel-art-2d antes de retomar.

## Próxima decisão

O dono avalia o menu diante da fase e da pintura original. Servidor de prévia em http://127.0.0.1:8156/.
