# Mesa do perito

**Proposta navegável UI08 · 27/11/2026.** [Abrir o estudo](index.html) · [Capa](verificacao/capa.jpg) · [Carreira](verificacao/carreira.jpg)

## O que o perito decide

Na mesa, o perito escolhe um dos sinistros abertos. Na vistoria ele esfrega, conserta, guarda e queima provas, e leva salvados à carroça. Quando o sino toca ou o prazo termina, o fiscal apura o pagamento. A comissão depende de quanto a companhia economizou. Duas vistorias dão passagem à escolha de cláusulas. A terceira fecha a semana contra a cota.

Esse ciclo dá forma à capa. O carimbo prestes a cobrir o dragão transforma o poder de negar um sinistro em uma imagem. O desfoque fica na Forja, atrás do impresso. A tipografia Anton, em duas linhas, se lê antes da figura do dragão. Vermelho identifica o comando de abrir a mesa de chamados. Os comandos de preparação têm ícones e saldos próprios. Os anexos abrem informação consultada com menos frequência.

| Destino | Decisão que se pode experimentar | Origem no Godot |
|---|---|---|
| Quadro de chamados | Escolher Forja, Porto ou Mansão. Conferir pedido, prazo, risco e comissão. Da ficha, preparar a maleta e retornar ao mesmo chamado. Ver um laudo ilustrativo | `scripts/telas/escritorio.gd`, `scripts/local/laudo.gd`, `evidencias/ui-agencia/qa-mesa.log` |
| Equipamentos | Na Venda da Edna, gastar coroas para comprar ou aprimorar uma ferramenta e equipar opcionais nas duas vagas | `scripts/telas/armario.gd`, `Jogo.comprar_ferr` e `alternar_maleta` |
| Plano de carreira | Gastar horas, abrir o próximo curso da trilha ou inspecionar um pré-requisito. Na trilha Folha, aumentar a comissão altera a conta no laudo ilustrativo | `scripts/telas/arvore.gd`, `Jogo.NOS`, `scripts/feel.gd` |
| Metas do Max | Assumir até três metas dentre cinco ofertas semanais e dispensar uma na semana. Na partida, o progresso rende horas | `scripts/telas/coach.gd`, `Jogo.calcular_metas` |
| Investigação | Consultar uma descoberta e identificar seu dono. A ficha demonstrativa usa a cartola do Barão | `scripts/telas/arquivo.gd`, `arvore.gd`, `dados/narrativa.json` |
| Configurações e Créditos | Testar volume, dicas de teclas e inspeção dos ajustes de câmera. Consultar autoria tipográfica | `scripts/telas/configuracoes.gd`, `scripts/telas/titulo.gd` |

## Primeira visita e retorno

O estado visível é uma mesa entre contratos. A amostra oferece 1.000 coroas e 48 horas para exercitar as duas progressões. A escolha de abrir nesse ponto é da direção da proposta. Na integração nativa, o primeiro expediente passa pelo prólogo conforme a rota de `titulo.gd`; depois, a mesa recebe os saldos e chamados da campanha. A assinatura conduz à vistoria. A prévia em português simula a navegação, compras e cálculo ilustrativo de comissão em memória. Recarregar repõe a ficha. Preferências da prévia são armazenadas separadamente no navegador.

## Arte e verificação

Somente o fundo da fase e a tipografia vêm do estudo anterior. O retrato fica guardado para um momento da narrativa em que o chefe realmente intervenha. A estampa em [carimbo.png](arte/carimbo.png) foi feita com ImageGen integrado. O pedido de arte foi um carimbo de cancelamento industrial com cabo vermelho sobre a ilustração de um dragão numa apólice, impresso em tintas chapadas, contornos de pixel e sombra diagonal azul. O jogo e o HUD não usam essa estampa na fase.

O crítico abriu as sete rotas com teclado. Conferimos a maleta de volta à mesma ficha, débito de horas e coroas e retorno do foco. A prévia por HTTP e o cartão offline abriram em Chrome. Conferimos proporções de 320 × 568 a 2560 × 1440. A avaliação de gosto permanece com o dono.
