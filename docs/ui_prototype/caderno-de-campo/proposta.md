# Via do perito

Proposta de HUD, pausa e telas de encerramento de Pork Barrel. [Abrir os cinco quadros](index.html) · [Arte de campo e pausa](campo-e-pausa.png) · [Arte do laudo](laudo-conceito.png)

## O que veio da cena 3D

A referência de interface é [menu_3d_cena1.html](../menu_3d_cena1.html), executado no Chrome com Three.js r160. As capturas abaixo foram feitas nesta rodada. A fotografia da Forja usada no fundo do HTML vem do jogo.

| Tela observada | O que conta sobre a firma | Aplicação na partida |
|---|---|---|
| [Mesa do título](fonte-mesa.jpg) | A base de ferro do carimbo domina a mesa. A madeira escura e o forro azul-marinho costurado dão peso à firma antes que alguém fale. | Usar o azul no pequeno indicador de prazo. Reservar a superfície clara para valores que o perito consulta. |
| [Despacho de Arthur](fonte-balcao.jpg) | O funcionário segura uma pasta. Na folha principal há destinatário, abas laterais, um croqui preso com clipe e uma caneta junto ao carimbo. O objeto sugere o gesto de assinar. | O perito leva a via desse mesmo sinistro. A aba **A Forja** continua visível na pausa e no laudo. A caneta e o carimbo reaparecem quando há algo a protocolar. |
| [RH](fonte-rh.jpg) | O quadro conta uma piada trabalhista com o próprio cartão de ponto. A empresa registra até a hora que deve ao funcionário. | Na demissão, deixar a perda aparecer na conta. A frase sobre recontratação na segunda-feira já faz parte do jogo. |
| [Livro do Barão](fonte-livro.jpg) | A régua acompanha a cota e o lacre identifica a cláusula escolhida. | No aditivo, um lacre marca a escolha. Na sexta, o livro compara a comissão total com a cota e fornece ao perito um canhoto com o valor guardado. |

## O que o jogador vê

| Momento | Primeiro olhar | Decisão e retorno |
|---|---|---|
| [Vistoria](index.html#campo) | A ficha manuscrita mostra o trabalho feito por categoria. A hachura enche de 0% a 100% e recebe um visto ao completar. O total ainda em aberto está no rodapé. O prazo aparece ampliado, no centro do topo. | Tab abre o extrato na partida. Na maquete, clique em Detalhes. Esc ou P suspende a vistoria. |
| Pausa | A pasta aberta identifica o caso e **Retomar vistoria** recebe foco. O tempo permanece congelado. | Ajustes volta à mesma folha. Reiniciar e sair pedem confirmação, com foco em continuar na pausa. |
| Laudo | Primeiro o veredito, depois quem recebe quanto. No exemplo, o pedido inicial é 2.800 coroas. Ficaram 400 de indenização. Sem extras, a comissão de 10% sobre 2.400 dá 240 coroas para a cota semanal. | **Conferir provas** revela a composição do valor. **Protocolar laudo** segue para o aditivo nos dois primeiros contratos e para o fechamento no terceiro. Negado, parcial e integral têm redações próprias. |
| Cláusula | Três efeitos legíveis na mesma página. O lacre muda de lugar enquanto o perito compara. | **Aplicar cláusula** confirma uma escolha e devolve ao escritório. |
| Fechamento | **Promovido** ou **Demitido**. O canhoto evidencia o destino do dinheiro. | Com 510 de comissão e cota de 450, guarda 510. Com 380, guarda 190. Depois, escritório ou carreira no RH. |

Em campo a mira é a única informação no centro da ação. O detalhe entra quando o jogador decide parar. É aí que a história funciona: a persiana quebrada aparece no croqui como dano real e, duas linhas abaixo, já foi convertida em custo para a firma.

## Reprodução procedural após aprovação

- **Papel e pasta.** Três planos bastam para a base manila, a folha e a aba do local. Usar margens de nove fatias, dois tons na dobra e uma sombra de contato deslocada. As linhas impressas permanecem retas. O clipe do croqui é uma curva de aço, com um único reflexo.
- **Tipografia e tinta.** Títulos e ações em Barlow Condensed. Texto corrido serifado e identificação do sinistro monoespaçada, como no balcão. Papel creme, tinta escura, vermelho de impressão e latão nos pontos de contato. Valor, duração, moeda e estado são texto vivo, ajustável em PT/EN.
- **Peças já reutilizadas.** O timbre e o conjunto caneta/carimbo do HTML são as geometrias do próprio balcão. O croqui da persiana usa um contorno e lâminas repetidas, com uma lâmina deslocada. O lacre usa discos sobrepostos e relevo curto. A régua do livro usa um preenchimento hachurado com marca da cota. O canhoto tem uma linha perfurada. O estudo dispensa retratos novos.
- **Ligação com a engine.** A cena real fornece o fundo. HUD e pausa leem o prazo, o pedido restante, a comissão prevista e o verbo em `game/scripts/local/hud.gd`. O laudo recebe provas, erros, extras, horas e veredito de `game/scripts/local/laudo.gd`. Cláusulas disponíveis e fechamento vêm de `game/scripts/jogo.gd`. A UI apresenta esses valores e protege o protocolo contra dupla confirmação.

## Como revisar

Abra o HTML offline. A faixa superior troca o quadro do estudo. No rodapé, experimente área livre ou mancha, troque o veredito do laudo e alterne os dois resultados semanais. As simulações usam dados de exemplo independentes. O ajuste de volume demonstra o retorno da pausa. Os destinos de escritório, carreira e título encerram a prévia.

A arte gerada é um estudo de composição. O HTML demonstra a redação revisada, a matriz do timbre, a escala do papel e os estados de foco. Ambas as artes estão em português. O texto em inglês, as demais opções de ajustes e os casos com bônus e horas ficam para a integração aprovada.

**Estado: proposta.** As capturas do HTML incluem [campo](previa-campo.jpg), [pausa](previa-pausa.jpg), [laudo](previa-laudo.jpg), [cláusula](previa-clausula.jpg), [promoção](previa-semana.jpg) e [demissão](previa-demissao.jpg). A segunda crítica visual deu 88,5/100. A régua ganhou legenda e o canhoto da demissão passou a explicitar a retenção de metade das comissões. O dono decide a direção.
