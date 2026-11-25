# Rodada 1 com o dono: greybox jogável (22/11)

Como jogar: WASD anda, Shift corre, o mouse olha. Clique esquerdo: esfregar (segure e mexa o mouse sobre a mancha), pegar (1º clique) e arremessar (2º clique), martelar (clique no ritmo). Clique direito larga. Segurar E = sino (encerrar). ESC pausa.
Abrir: no Chrome, http://127.0.0.1:8124 (servidor local do build Web; a porta 8123 está ocupada por outro python que devolve 404). Se o servidor não estiver de pé: rodar `python -m http.server 8124 --bind 127.0.0.1 --directory "E:/Laboratory Game/projetos/frame-and-deny-jam/game/build/web"`. Ou abrir `projetos/frame-and-deny-jam/game` no Godot e apertar F5.
Ajustar: aperte F1 no jogo (versão do Godot) para os sliders; "Copiar" e cole aqui.
Checagem:
- Passou: log sem erros em 4 seeds e nos 3 sinistros; movimento dentro do FEEL; 1ª moeda em 2,3–4,3 s; Web abre e chega ao local.
- Falhou: nada conhecido.
- Não avaliado: captura do mouse no Web (o painel do agente não permite pointer lock; teste no Chrome); som (ninguém ouviu); 5 cláusulas sem cenário.
Brief: protótipo do GDD inteiro (semana, 3 sinistros, 3 verbos, laudo, cláusulas, 6 nós)
  falta: salas M e G maiores (usam a mesma sala com mais provas e mais tempo); arte das provas (são formas de cor, de propósito)
Mais parecido com: Quest Cleaners e PowerWash; este difere em negar o seguro (cada prova é dinheiro), sinistros que mudam as provas e semana com cota
Adivinhado: tempos 1:40, 2:20 e 3:00; cota de 65% dos pedidos; custos da árvore; o robô limpa o P em ~1 min, uma pessoa deve ser mais lenta
Ainda quebrado: nada conhecido
Feito em ~4 h (greybox + 2 passes de crítica)
Ainda não jogado por uma pessoa.
