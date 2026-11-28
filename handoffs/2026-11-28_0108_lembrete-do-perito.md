# Lembrete do perito em campo

28/11/2026 · UI18 · D109 · Fase 2. O dono gostou do marcador de UI17 e pediu que o perito parecesse ter feito as anotações.

O título, as categorias e os percentuais usam Patrick Hand, da papelaria manuscrita do menu de referência. Cada barra é uma sequência de traços procedurais com espessura e posição estáveis. Um visto aparece ao zerar a categoria e sai se ela reabrir. O canhoto tem pauta, sublinhado e um pedaço de fita. O timbre PB, o prazo e os valores do contrato identificam a via da empresa.

## Rodada

[Jogar a vistoria](http://127.0.0.1:8168/vistoria.html?r=3). Clique para iniciar. A largura da hachura indica a parcela por resolver. Tab abre a quantidade e o extrato. [Captura no Chrome](../evidencias/hud-vistoria-r3/web-campo.png). Aguardando o dono experimentar o novo acabamento.

As marcas se encontram em `game/scripts/local/folha_vistoria.gd`, e os valores em `game/scripts/local/hud.gd`. A fonte e a licença estão em `game/ui/fontes/`. O protótipo está em `docs/ui_prototype/caderno-de-campo/index.html#campo`. Para reproduzir a exportação, rode `tools/exportar-hud-vistoria.ps1` e sirva `game/build/web-hud-vistoria` na porta 8168 da interface local.

Na [partida parcial](../evidencias/hud-vistoria-r3/pt-parcial.png), o QA conferiu 50%, 100%, 67% e 0%. O quadrinho de Guardar recebeu o visto. Um teste de reabertura voltou a hachurar Manchas em 9%. O contrato do dragão permitiu conferir “Incineração” e revelou um corte no rótulo inglês, ajustado para “To burn”. O cartão no Mr. Mak recebeu a captura desta revisão.
