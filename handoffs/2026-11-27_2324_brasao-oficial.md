# Brasão oficial da Pork Barrel Assurance

27/11/2026 · Codex · UI15 · matriz aceita pelo dono em D105.

“aprovado esse será o brasão da empresa para carimbos e outros”. A fonte é [barao-pb.svg](../docs/ui_prototype/brasoes-da-firma/barao-pb.svg). O registro está em PROJETO.md, DECISOES-DO-DONO.md e design.md (CR-ARTE-10).

O menu de referência menu_3d_cena1.html usa a matriz no cabeçalho do mandato, no selo de autorização, na placa do escritório, nos botões de carimbo e na borracha e impressão da mesa. A face inferior e a marca no papel têm a mesma escala e orientação no espaço da mesa. Conferidos no Chrome com a versão 160 de Three.js: entrada na agência, assinatura de Arthur e leitura do PB na impressão. O selo assinado ficou acima da assinatura após verificação na tela de 1360 × 765. [Mesa](../evidencias/brasao-oficial/mesa.jpg) · [Mandato](../evidencias/brasao-oficial/mandato.jpg).

A Via do perito carrega a mesma matriz. O cartão Pork Barrel do Mr. Mak identifica o brasão como oficial e a cópia empacotada da Via do perito exibe o novo timbre. A textura de identidade do Godot e o sprite do brasão foram rasterizados a partir do SVG nos tamanhos já consumidos pelo jogo. A revisão do dono refere-se ao desenho que viu.

QA isolado no Godot 4.6.2. O cenário qa_mesa.tscn percorreu a ficha e o laudo com saída 0. A matriz foi observada no contrato e no cabeçalho e carimbo do laudo em 1280 × 720. [Ficha de contrato](../evidencias/brasao-oficial/contrato.png) · [Laudo](../evidencias/brasao-oficial/laudo.png). O log também registrou uma referência de lambda liberada na transição e duas texturas GL pendentes ao fechar.
