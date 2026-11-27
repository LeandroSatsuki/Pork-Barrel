# Pork Barrel · Proposta de menu principal

Estado **proposta**, 26/11/2026. Abrir [a prévia local](http://127.0.0.1:8156/) ou [o arquivo HTML](index.html). É um estudo navegável do título, independente da campanha. A referência com aceite é a pintura original do Barão.

## A primeira impressão

O Barão ocupa a tela antes de o jogador entrar na firma. O olho de monóculo olha de cima. O casco prende a moeda no fim da mesma diagonal. O segundo gesto dá sentido ao primeiro: esse chefe tem algo a perder com um sinistro pago. O título cabe numa linha e entra pela sombra do paletó. A área livre à esquerda pertence às escolhas do jogador. [Título em 1440 × 810](verificacao/titulo.png)

## O que aparece

| Ação | Na proposta | Destino previsto no jogo |
|---|---|---|
| Jogar | É a seleção inicial. Mostra uma captura real em primeira pessoa para comparar título e gameplay. Voltar retorna à proposta | Entrega o controle à rota de início já programada |
| Configurações | Substitui o título na mesma tela. Geral reúne idioma, volume com amostra audível e dicas. Câmera reúne campo de visão, sensibilidade e balanço ao caminhar | Mesmas preferências existentes no Godot, acessíveis antes de jogar |
| Créditos | Uma ficha curta identifica o motor e as fontes com seus créditos | Reunir os créditos da versão entregue |

O título apresenta essas três escolhas. Jogar ocupa a primeira posição porque o usuário veio iniciar a partida. Configurações fica na segunda para a pessoa que precisa resolver idioma, volume ou conforto antes da primeira cena. Créditos fica no fim. O nome da empresa, moeda, objetivos, elenco e departamentos pertencem a outros momentos da experiência.

## Forma e comportamento

- **Composição.** O fundo vem de uma captura da Forja P feita nesta rodada no Godot, com o forno aceso no centro e a bigorna em primeiro plano. O Barão aparece à direita com as sombras agrupadas na escala da fase. A área esquerda recebe uma sombra fria para que a luz do fogo permaneça visível ao lado dos comandos.
- **Tipografia.** Anton dá origem à marca de 292 × 61 pixels. O filete claro e o relevo em ocre seguem o tratamento das arestas dos materiais pintados do cenário. Barlow Condensed mantém comandos e acentos legíveis. Nos ajustes, a fonte de sistema é desenhada na resolução do dispositivo. As fontes incorporadas têm licenças SIL OFL em `arte/`.
- **Seleção.** Uma seta ferrugem, o tom marfim e um traço curto identificam uma única ação. Mouse e teclado movem o mesmo foco. Esc e Voltar retornam ao comando de origem. Nas abas de Configurações, esquerda e direita mudam de grupo; Tab percorre os controles.
- **Ajustes.** PT/EN alternam o texto da prévia. O volume controla a amostra. Campo de visão, sensibilidade, dicas e balanço podem ser alterados e ficam guardados no armazenamento próprio do estudo. O efeito de câmera em primeira pessoa pertence ao jogo. [Configurações](verificacao/ajustes.png)
- **Som e movimento.** A tela espera em silêncio e o foco muda imediatamente. Confirmar Jogar usa um toque seco e abre a saída. A preferência do sistema por movimento reduzido desativa o breve corte animado.
- **Redimensionamento.** Em tela estreita, o rosto ganha a metade superior, o nome e as ações passam para baixo e o rodapé de teclas cede espaço. [Captura estreita](verificacao/estreito.png)

## Crítica e verificação

Na primeira composição, o aumento do rosto escondeu o que havia sob o casco. O crítico observou que o Barão podia passar por um chefe de jogo de luta. A correção recuperou a moeda e abriu espaço entre as duas palavras do nome. Configurações também ganhou o mesmo tratamento tipográfico e a mesma composição do título.

O estudo foi executado em Chrome por arquivo e em HTTP local. Foram exercitados seleção, mouse seguido de Enter, retorno com Esc, troca PT/EN e persistência de idioma, volume e campo de visão. O layout foi conferido em 1280 × 720, 1440 × 810, 2560 × 1440, 844 × 390, 390 × 844 e 320 × 568. O crítico reviu a captura final e o foco. O julgamento artístico deste menu continua com o dono.

## Relação com o jogo executado

Piso, bigorna, parede e fornalha foram capturados na engine em 640 × 360, com o HUD oculto e a câmera a 1,57 m. A luz quente do forno recorta a pedra fria, a bigorna lê por facetas e os riscos das superfícies formam grupos de pixels. No título, a figura autoral usa o mesmo princípio para separar focinho, lapela e metal do monóculo. O Canvas monta a arte em resolução lógica próxima à da fase e amplia com vizinho mais próximo. A interface interativa mantém o tamanho dos alvos e a nitidez das palavras.

A única referência de personagem aprovada é a gravura. Sua adaptação em pixel art é uma proposta. A primeira tiragem ficou mais rosada na pele e deixou o reflexo do monóculo mais largo. Conferir esses pontos com o dono olhando o conjunto. [Forja desta rodada](arte/forja-godot.png) · [Comparação com o gameplay e seu HUD](arte/forja-em-primeira-pessoa.png) · [Inspeção do retrato](verificacao/pixel/)
