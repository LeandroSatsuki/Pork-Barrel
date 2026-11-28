# Barras de pendências na partida

28/11/2026 · UI17 · D107 · verificado-no-jogo. Aguardando a leitura do dono.

O dono devolveu UI16 pela tipografia e pela interpretação do contador. A referência de estilo é `docs/ui_prototype/menu_3d_cena1.html`. O novo canhoto usa as fontes Barlow Condensed Bold e Courier Prime instaladas em `game/ui/fontes/`, papel procedural com dobra em `game/scripts/local/folha_vistoria.gd` e o brasão aprovado em D105.

[Jogar na Forja](http://127.0.0.1:8168/vistoria.html?r=2). Clique para começar, use WASD e mouse para trabalhar. A ficha mostra as barras antes de qualquer comando. Tab desdobra a quantidade ainda aberta sobre o total de cada categoria e os valores do contrato. O teste direto desativa a gravação. Para reiniciar o servidor local, execute `python -m http.server 8168 --bind 127.0.0.1 --directory game/build/web-hud-vistoria` na pasta do projeto.

A unidade é uma prova. O denominador soma provas abertas e já concluídas da categoria. Uma limpeza levou Manchas de 100% a 89% (8/9) e a goteira a 90% (9/10). No estado parcial, a sonda verificou Manchas 50%, Consertos 100%, Restos 67% e Guardar 0%, com 16 tarefas em aberto. As categorias concluídas permanecem visíveis. O QA nativo incluiu PT/EN, pausa, expansão, conclusão e reabertura. Os avisos de textura GLES3 ao sair já existiam no projeto.

[Partida parcial](../evidencias/hud-vistoria-r2/pt-parcial.png) · [Ficha desdobrada](../evidencias/hud-vistoria-r2/pt-parcial-detalhes.png) · [Relatório PT](../evidencias/hud-vistoria-r2/pt-resultado.json) · [Relatório EN](../evidencias/hud-vistoria-r2/en-resultado.json). O revisor apontou que “100%” poderia parecer trabalho concluído. O título final explicita “Falta resolver”. Ainda não jogado por uma pessoa.
