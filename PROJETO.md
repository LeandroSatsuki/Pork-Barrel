# Pork Barrel (jam) — antes "Frame & Deny"

Fase atual: **2 Greybox** (aguardando o dono jogar) · Estado geral: em andamento · Iniciado em: 2026-11-22

## Briefing (fase 0)
| Campo | Valor |
|---|---|
| Ideia / tema da jam | Perito de uma seguradora do Reino Mágico nega sinistros cômicos apagando provas; roguelite de limpeza com árvore incremental. Tema da jam: livre |
| Prazo (entrega) | 18/12/2026 23:59 PT (19/12 04:59 BRT) |
| Engine e linguagem | Godot 4.6 (tools/godot) · GDScript · export Web single-thread, sem PWA |
| Pasta de assets | projetos/frame-and-deny-jam/game/assets |
| Unidade (1 un = ?) | 1 un = 1 m (a confirmar no FEEL.md) |
| Escopo | prototype / vertical_slice / small_complete |
| Estilo de arte / referências | 3D facetado com texturas de pixel grande e sombreado pintado (referencias/dono/01–07), Delver; capa pixelada, direção dos setores em revisão com D101; gravura do Barão como referência aprovada (D091, design.md). Estilo NOVO na Noct AssetForge (nada reaproveitado) |
| Plataforma de entrega | OpenGame (navegador desktop, mouse + teclado, responde a redimensionar) |
| Time | solo (regra da jam) |
| Orçamento de geração paga | R$ 100 |
| O que pode ser gerado por IA | Noct AssetForge 3D primeiro (sem custo); Rodin (Hyper3D) quando a Forge não der conta; Blender MCP para ajustes; ElevenLabs para voz/som |
| Orçamento de performance | ex.: 60 fps em <máquina>, build < 200 MB |
| Inspirações (só mecânica e números) | Goblin Cleanup, Quest Cleaners (MagmaDev), R.E.P.O., PowerWash, Lethal Company (cota), Balatro (cláusulas) |

## Portões
| Fase | Portão | Status | Data | Observação |
|---|---|---|---|---|
| 0 | Briefing completo + originalidade | | | |
| 1 | GDD + crítica + FEEL.md | passou | 2026-11-22 | conceito assinado (D017); crítica r1; CR-01 e CR-02 |
| 2 | Divertido sem arte? | AJUSTA (o dono jogou) | 2026-11-22 | verbo e entendimento: sim; decisão e tensão: não ("está muito fácil"); volta ao designer com ações próprias por tipo de prova (BRIEF, Depois de jogar) |
| 3 | Briefing de assets ≥ verificado-agente | | | |
| 4 | Zero placeholders, tudo verificado-no-jogo | | | |
| 5 | QA APPROVED + Definição de Pronto | | | |
| 6 | Aceito pelo dono + post-mortem | | | |

## Entregáveis
Estados: proposta → implementado → verificado-agente → verificado-no-jogo → aceito (ver `processes/estados-de-aceite.md`).

| ID | Entregável | Tipo | Estado | Evidência | Atualizado |
|---|---|---|---|---|---|
| G01 | Greybox jogável (GDD §2–§10: título → escritório → local → laudo → cláusula → fim da semana → árvore) | código | verificado-agente | `evidencias/greybox/` (capturas, logs `contrato_p_seed*.log`, feel_*.md) | 2026-11-22 |
| G02 | Cenário de entrada que joga um contrato (`game/lab/scenarios/contrato_p.json`, cópia em `tools/godot-lab/scenarios/frame_and_deny_contrato_p.json`) | ferramenta | verificado-agente | `evidencias/greybox/contrato_p_run.log` | 2026-11-22 |
| G03 | Export Web de teste (single-thread, sem PWA, sem extensões) em `game/build/web` (37 MB, wasm 36 MB, pck 0,4 MB) | build | implementado (não aberto em navegador) | `game/export_presets.cfg` | 2026-11-22 |
| UI04 | Duas composições de menu do estudo inicial; a pintura retida está registrada em UI05 | conceito de UI | rejeitado | D091, `ui-proto/capas-da-seguradora/index.html` | 2026-11-26 |
| UI05 | Pintura do Barão como referência de estilo para a agência | direção de arte | aceito | D091, `design.md` | 2026-11-26 |
| UI06 | Menu, configurações, mesa de sinistros e departamentos; abertura da parede em quatro quadros, brasão e cunhagem | UI de jogo | rejeitado | D093; execução anterior em `evidencias/ui-agencia/` | 2026-11-26 |
| UI07 | Menu de título com retrato e três comandos. O dono gostou da figura e da fonte, pediu outra capa e recusou os botões | proposta navegável | rejeitado | `ui-proto/menu-principal-r2/proposta.md` | 2026-11-27 |
| UI08 | Capa e Mesa do perito. O dono aprovou a paleta e a estética do carimbo. Recusou o menu, a emenda azul e o tom de investigação criminal | proposta navegável | rejeitado | `ui-proto/menu-expediente/proposta.md`, D097 | 2026-11-27 |
| UI09 | Carimbo da seguradora com matriz em silhueta de porco e PB vazado. Quatro telas de outros jogos para discussão | arte e referências | proposta | `ui-proto/referencias-de-menu/index.html`, D098 | 2026-11-27 |
| UI10 | Capa com carimbo levantado e rosto PB, setores do escritório e aba de contratos assináveis, em PT/EN | proposta navegável | rejeitado | `ui-proto/menu-setores/proposta.md`, D099 | 2026-11-27 |
| UI11 | Capa apreciada; botões, sombra, proporção da estampa e direção interna devolvidos pelo dono | proposta navegável | rejeitado | ui-proto/agencia-pixel/index.html, ui-proto/agencia-pixel/auditoria.md, D100 | 2026-11-27 |
| UI12 | Repartição ilustrada, cinco responsáveis, instrumento de mandato e catálogo de oficina | proposta navegável | proposta | ui-proto/agencia-ilustrada/index.html, D101 | 2026-11-27 |
| UI13 | Via do perito, HUD, pausa, laudo, cláusula e fechamento a partir de menu_3d_cena1.html | proposta navegável e arte de conceito | proposta | docs/ui_prototype/caderno-de-campo/index.html, proposta.md e capturas | 2026-11-27 |
| UI14 | Brasões da seguradora e variantes do Monóculo do Barão | identidade visual | proposta | docs/ui_prototype/brasoes-da-firma/variantes.html e index.html | 2026-11-27 |
| UI15 | Brasão oficial da Pork Barrel Assurance, Monóculo do Barão em uma tinta com PB na base | matriz de brasão | aceito | D105, docs/ui_prototype/brasoes-da-firma/barao-pb.svg, evidencias/brasao-oficial/ | 2026-11-27 |
| UI16 | HUD de campo com contador de provas pendentes e lista por ação em Tab | interface de partida | rejeitado | D106–D107, evidencias/hud-vistoria/ | 2026-11-28 |
| UI17 | Canhoto “Falta resolver”, barras por categoria e fontes do menu | interface de partida | verificado-no-jogo | D107, game/scripts/local/hud.gd, evidencias/hud-vistoria-r2/ | 2026-11-28 |
| UI18 | Lembrete manuscrito do perito, percentuais a lápis e visto nas categorias resolvidas | interface de partida | verificado-no-jogo | D109, game/scripts/local/folha_vistoria.gd, evidencias/hud-vistoria-r3/ | 2026-11-28 |
| UI19 | Canhoto com percentuais manuscritos maiores e extrato no Tab | interface de partida | verificado-no-jogo | D111, [capturas e parecer](evidencias/hud-vistoria-r4/critica.md) | 2026-11-28 |
| N01 | O expediente da Pork Barrel. Contratação em mangá, cinco acontecimentos, conversas de elenco e epílogo | narrativa | proposta | D108 e D110, [roteiro r6](conceito/narrativa-r6-expediente.md), [storyboard da abertura](conceito/abertura-contratacao.md) | 2026-11-28 |

## Decisões
| Data | Decisão | Motivo | Quem |
|---|---|---|---|
| 2026-11-22 | Recomeço do zero; do jogo antigo só o nome. Antigos em reserva/ (frame-and-deny-v1; frame-and-deny-proto marcado RESERVA-NAO-USAR) | pedido do dono | dono |
| 2026-11-22 | Godot Web, teto R$ 100, Noct com estilo novo, Rodin conectado | intake | dono |

## Arquivos do projeto
- `GDD.md`: design (game-designer)
- `FEEL.md`: contrato numérico de movimento, câmera e combate
- `design.md`: direção de arte e briefing de assets (game-art-director)
- `custo.md`: registro de custo
- `handoffs/`: um arquivo por sessão
- `qa_report.md`: relatório de QA
- `POST-MORTEM.md`: ao final
