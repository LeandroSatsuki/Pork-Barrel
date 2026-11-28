# Contratação do perito e canhoto em campo

28/11/2026 · Codex · Fase 2. N01 em `proposta` e UI19 em `verificado-no-jogo`.

O roteiro ganhou um prólogo de contratação em duas páginas e oito quadros. Depois de assinar para analisar sinistros, o perito recebe o balde e a ordem de limpar o local antes do Fiscal. Arthur devolve a segunda via. A conversa usa o registro calmo de uma avaliação de desempenho. O prólogo está no roteiro e no storyboard, com falas em português e amostras de letreiramento EN/PT.

A ficha de vistoria usa porcentagens manuscritas maiores e alinhadas. Tab abre só o extrato de indenização e comissão. Verificaram-se em Godot português e inglês em 1280 × 720, mais português em 640 × 360. Os testes cobriram estados parciais, 0% com visto, reabertura e pausa. Na mesma captura parcial, o corpo de `50%` de 37 × 16 passa a 48 × 23 pixels. O parecer visual independente marcou 92,45. Os avisos conhecidos de texturas GL apareceram ao sair em 1280 × 720.

## Rodada

[Jogar na Forja](http://127.0.0.1:8168/vistoria.html?r=4). Clique para iniciar. Use WASD e mouse e aperte Tab para comparar a ficha com o extrato aberto. O endereço usa semente 1 e modo sem salvar. [Captura nativa](../evidencias/hud-vistoria-r4/pt-parcial-detalhes.png) · [Parecer e resultados](../evidencias/hud-vistoria-r4/critica.md)

Ainda não jogado por uma pessoa.

## Arquivos

- [A vaga de perito](../conceito/abertura-contratacao.md) e [O expediente da Pork Barrel](../conceito/narrativa-r6-expediente.md). O ponto de entrada para a futura integração é a abertura atual, antes do Escritório. O roteiro mantém em aberto a espécie do perito.
- [HUD](../game/scripts/local/hud.gd), [canhoto](../game/scripts/local/folha_vistoria.gd), [sonda](../tools/qa_hud_vistoria.gd) e [protótipo](../docs/ui_prototype/caderno-de-campo/index.html). O rótulo de percentual passou de 13 para 17 e o papel é inclinado no desenho, sem inclinar os glifos.
- [Decisões](../DECISOES-DO-DONO.md) e [GDD](../GDD.md). D110 registra a contratação. D111 e CR-15 registram a leitura por percentual. O cartão Pork Barrel do Mr. Mak tem um passo com os dois itens.

## Recuperação da prévia

O primeiro exportador empacotou o jogo, mas saiu com erro de acesso à configuração do Godot. A exportação com acesso ao diretório do aplicativo concluiu e recriou `vistoria.html`. O servidor local atende só em 127.0.0.1:8168.
