# Handoff · Repartição ilustrada

27/11/2026 · Codex · direção de arte e UI · **UI12 em proposta**.

A rodada D101 preserva a pintura de capa de UI11 e refaz as cinco telas de trabalho. O título usa envelope, chave e livro como comandos. A placa do carimbo ganhou profundidade e uma sombra com afastamento visível. A marca positiva final usa a matriz da firma e ocupa 124 × 49 px. Salas, pasta, papel timbrado, equipamento e funcionários foram ilustrados nesta rodada. Os nove jobs de imagem foram registrados em `custo.md`.

## O que abrir

O primeiro passo do cartão Pork Barrel no Mr. Mak é **Repartição · salas e contratos ilustrados**. O endereço local é `http://127.0.0.1:8157/agencia-ilustrada/`. [Prévia das quatro composições](../ui-proto/agencia-ilustrada/verificacao/composicoes.jpg) · [Crítica independente](../ui-proto/agencia-ilustrada/verificacao/critica.md).

Em Jogar, abra o caso da Forja. Confira as duas fotografias, a nomeação do perito, o relato, o mandato e a assinatura. Escape devolve o foco ao mesmo processo. Em Equipamentos, escolha o carrinho e alterne os níveis. Examine as três trilhas do RH, o cartão de metas e a ficha da cartola. A engrenagem do menu anterior foi substituída por uma chave de regulagem; a troca de idioma preserva o contexto.

## Teste e continuidade

O script `ui-proto/agencia-ilustrada/verificar.cjs` percorreu HTTP e HTML offline no Chrome em PT e EN, cinco larguras, cinco retratos, cinco dossiês e dez fotografias, com assinatura e navegação por teclado. A crítica independente também usou 1024 × 576 e conferiu as correções na reserva do timbre, na posição da foto do funcionário e na relação entre matriz e sombra. A imagem da capa embutida no HTML foi comparada com o bitmap final no disco. Para reempacotar após alterações, executar `ui-proto/agencia-ilustrada/empacotar.py`.

São decisões provisórias os cinco retratos e a direção de cada interior. Contratos e Acervo identificam o atendente por cargo. Equipamentos e carreira permitem consultar a progressão. As metas e a assinatura vivem na sessão do protótipo. Os cinco exemplos de sinistro representam mais de uma rodada. A campanha Godot continua com suas regras e sua interface atuais. O próximo passo depende do julgamento do dono sobre os setores, a leitura do contrato e a proximidade visual da fase.

Direção corrente e histórico em `design.md` (CR-ARTE-08), `DECISOES-DO-DONO.md` (D101), `BRIEF.md`, `PROJETO.md` e `conceito/mapa-ui-agencia.md`. Skills pertinentes: pork-barrel-ui, game-ui, pixel-art-2d, imagegen e critico-de-arte.
