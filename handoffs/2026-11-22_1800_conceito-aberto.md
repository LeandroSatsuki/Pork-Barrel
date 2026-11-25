# Handoff: recomeço do zero e conceito aberto na Mesa
Data: 2026-11-22 · Agente/modelo: Claude Opus 5.5 · Fase do ciclo: 1 Conceito

## Resultado prático
O Frame & Deny recomeça do zero em `projetos/frame-and-deny-jam/`. Do jogo antigo, só o nome. Já existem:
- o resumo das regras da jam;
- a pesquisa de roguelites;
- as lições do vídeo do MagmaDev;
- a crítica isolada r1;
- o rascunho do conceito na Mesa do Conceito: pitch, 4 pilares, elenco de 7 peças, 7 mecânicas e 8 perguntas para o dono.

## Estado dos entregáveis
| ID | Entregável | Estado | Evidência |
|---|---|---|---|
| C-01 | Rascunho do conceito (pitch, pilares, elenco, 7 mecânicas) | proposta | `conceito/pitch.json`, `conceito/mecanicas/` |
| C-02 | Crítica r1 (game-design-critic + coerencia) | implementado | `conceito/critica-r1.md` |
| P-01 | Regras da jam | implementado | `pesquisa/regras-da-jam.md` |
| P-02 | Pesquisa de roguelites, limpeza, árvore, atmosfera e UI | implementado | `pesquisa/referencias-roguelite.md` |
| P-03 | Lições do vídeo do Magma + prints | implementado | `pesquisa/licoes-do-video-magma.md`, `referencias/quest-cleaners/` |

## O que falta (em ordem)
1. O dono reescreve o pitch com as palavras dele e responde às 8 perguntas na Mesa (`mesa.mjs status frame-and-deny-jam`).
2. O agente aplica as respostas às mecânicas, incluindo as contradições apontadas na crítica r1 §3.
3. Arte: rodadas de conceito por peça do elenco. O estilo é **novo** na Noct AssetForge 3D (`E:\Pixel Art\noct-asset-forge-3d-bb-v2`), feito a partir de `referencias/dono/01–07`. Nada se reaproveita de estilos que já existem lá. O Rodin entra só quando a Forge não der conta. O Blender MCP serve para ajustes.
4. Com o portão assinado: GDD, FEEL.md e o greybox da forja com 3 sinistros, para o portão "divertido sem arte?".

## Arquivos
- Projetos antigos: `reserva/frame-and-deny-v1` (movido com git mv). `projetos/frame-and-deny-proto` não pôde ser movido porque havia um arquivo aberto; ficou com `RESERVA-NAO-USAR.md`. Mover quando o programa que o segura for fechado.
- O rascunho antigo "Frame & Deny" na OpenGame (publicId 9xfgubrbrt) foi apagado em 22/11 com o sim do dono. A conta não tem nenhum jogo.

## Decisões tomadas e questões em aberto
- Decisões do dono: Godot 4 Web, teto de R$ 100, Noct com estilo novo, Rodin disponível, protótipo pequeno, completo e divertido de primeira.
- Perguntas abertas na Mesa:
  - idioma do jogo;
  - trilha da jam;
  - primeiro local;
  - centro do jogo (reenquadrar);
  - ferramenta automática;
  - ameaça no local;
  - artefatos;
  - tamanho da árvore.

## Skills que o próximo deve ler
- `.agents/skills/game-designer/SKILL.md`, `game-feel`, `greybox-gate`, `game-art-director`, `critico-de-arte`, `opengame-jam`

## Processos ainda rodando
- A Mesa do Conceito está servindo em http://localhost:4777.

## Atualização 22/11 (respostas do dono)
- O dono responde no chat e o agente grava na Mesa com as palavras dele (`respondida_por: dono (no chat...)`). As decisões D001–D014 estão em `DECISOES-DO-DONO.md`.
- Leitura corrida do conceito: `conceito/conceito-r2.md`. Tem:
  - a resposta sobre a testemunha e o roguelite;
  - os 3 cenários em escala;
  - os kits de prova coerentes com o sinistro;
  - os verbos;
  - o relógio numérico;
  - a árvore do escritório com 3 ramos de 6 nós.
- Esperando o dono:
  - o "ok" no pitch r2;
  - a fusão do reenquadrar em Esconder + Desculpa boba;
  - a leitura da árvore;
  - os cenários 2 e 3 (moinho e torre são só opções).
- Depois disso: as mecânicas ficam redondas e começam as rodadas de arte na Noct (estilo novo).

## Atualização: rodada de estilo r01 (Noct)
- `conceito/rodadas/local-forja/r01/`: 9 takes (A Pintado Quente, B Saturado Vivo, C Forja Fria × bigorna, barril, martelo), `comparativo_r01.png` e `rodada.json`. Ficou visível na aba Arte da Mesa.
- Projeto na Forge: `E:\Pixel Art\noct-asset-forge-3d-bb-v2\projects\frame-and-deny-jam\`, criado do zero. As regras do estilo estão em `scripts\estilo_fd.py`. Para regenerar: `bash projects/frame-and-deny-jam/constroi_r01.sh`.
- Autoavaliação do modelador: A 70, B 62, C 66. Falta passar pelo `critico-de-arte`; ele roda na r02, na direção que o dono escolher.
- Pendências técnicas:
  - a luz do Godot vai somar sombra à sombra pintada (calibrar na engine);
  - o contorno de silhueta pede um shader;
  - o martelo é fraco a 64 px/m;
  - o ferro está manchado demais.
- Custo: zero (procedural local).

## Atualização: r02, r03 e o teste na engine
- O dono aprovou a r02 com "Sim, corrija e siga". A r03 corrigiu os 3 defeitos do crítico (`r02/critica.md`): ferro como material único, madeira em C* ~20 com sombra ameixa, fornalha menos regular e com fuligem.
- Os GLB finais estão em `game/assets/modelos/` (6 peças, nearest, 1 un = 1 m).
- Projeto Godot em `game/` (4.6, GL Compatibility, viewport 640×360 esticado). Por enquanto só tem `cenas/teste_atmosfera.tscn`, que carrega os GLB em tempo de execução num cômodo greybox com a luz da fornalha, ambiente frio e névoa. Capturas em `evidencias/atmosfera/`.
- Para capturar: `Godot_console --path game --write-movie <saida>.png --fixed-fps 30 --quit-after 8 -- --lab-cam=0|1|2`.
- Visto na engine:
  - as peças aguentam a luz do jogo;
  - a gosma é o primeiro foco;
  - as paredes e o piso cinza lisos são o que mais pesa, e o próximo pedido de arte é o kit de parede e piso da forja;
  - a fornalha ficou pequena para a sala vista em 1ª pessoa;
  - o martelo ainda está mal posicionado na cena.

## Atualização: kit de ambiente (r04, r04b) e luz
- Kit com 11 GLB em `game/assets/modelos/kit/`: paredes 2×3 (variantes a, b e c, porta, janela), porta, pisos de lajota e de tábua, teto, viga e pilar. Pivô no canto, 32 px/m.
- `teste_atmosfera.gd` monta uma sala de 6×6 m com o kit e alterna as variantes de parede. A fornalha entra com escala 1,3, e o martelo saiu da cena de teste.
- Passe de luz no Godot, a partir da `r04/critica-engine.md` (nota 74):
  - ambiente 0,32;
  - névoa 0,06;
  - fogo com alcance 5 e energia 3,4;
  - spot frio vindo da janela.
- O r04b recuou o cenário: rodapé escuro, manchas variadas, reboco frio e tablado cinza. Capturas em `evidencias/atmosfera/2026-11-22_r04b_cam*.png`: o fogo e a gosma lideram, e as paredes apoiam.
- Backlog de arte:
  - junta preta grossa das lajotas;
  - linha de 1 px nas juntas dos vãos de porta e janela (malha);
  - martelo (72).
- GL Compatibility não tem névoa volumétrica. O feixe da janela, se for desejado, tem que ser um cartão aditivo.

## Atualização: pausa em laço, r05 e build Web carimbado
- O dono não conseguiu jogar por causa de uma pausa em laço no Chrome. Foi corrigida em `local/hud.gd`: só pausa se o mouse ficou capturado por mais de 1 s e depois se soltou.
- A causa de fundo era o build velho no cache. Agora:
  - `tools/serve-web/carimbar_build.py` roda depois de cada export;
  - `tools/serve-web/serve_nocache.py` serve o build na porta 8124 (launch `fd-jam-web`);
  - a marca `BUILD r05` sai no console.
- O dono olhou e gostou do ambiente. Keep e Avoid estão no `BRIEF.md`.
- A r05 (pilar de madeira, rodapé, decal de sujeira e gosma plana) está integrada ao jogo. Capturas em `evidencias/greybox/10_r05_*`.
- O dono ainda não jogou o loop. Próximo passo: a rodada com ele (melhor e pior momento) e o portão do greybox.

## Atualização: r3, UI no jogo e fontes
- O dono aprovou a r3 (D019) e a UI r2 (D020).
- O jogo tem as 5 ações (anel, guardar, fole, levar segurando) e o roubo, com `pregos_P` 4 e `guardar_P` 5, e a UI do protótipo portada (`res://ui/`).
- Com o ok do dono, as fontes Jersey 10 e Pixelify Sans (OFL) foram baixadas de github.com/google/fonts para `game/ui/fontes/`, com as licenças. O tema foi regerado.
- Build `ui2` carimbado (`index.pck?v=24284d446e`). O contrato aparece no navegador com a fonte pixel.
- O dono ainda não jogou a r3 nem a UI nova. Próximo passo: a rodada 2 com ele (`evidencias/greybox/cartao-rodada-2.md`).
- Observação: com a escala inteira, uma janela de 800×600 mostra o jogo a 1× com bordas; em 1366×768 sai a 2× e em 1920×1080 a 3×.
