# Mapa da interface da Pork Barrel Assurance

Rodada de 26/11/2026. Este mapa descreve as ações ligadas ao runtime Godot. A arte do Barão é a referência aprovada pelo dono. A organização proposta para o escritório e os tratamentos de cada departamento aguardam a leitura dele.

## Por que manter o escritório

Ao regressar da Forja, o perito deixa de controlar uma escova e passa a decidir o que fazer com coroas, horas e informação. Na mesa ele compara pedidos em aberto, confere a cota semanal e encontra os três interlocutores que mudam o próximo turno. Gastar coroas na venda melhora uma ferramenta. Gastar horas no RH compra uma condição de trabalho. O líder de equipe impõe metas que pagam em horas. Um arquivo registra quem estava ligado aos objetos que chegaram à carroça. São quatro motivos concretos para retornar ao mesmo lugar.

O escritório é uma mesa de trabalho que cabe numa tela. O jogador entra com o foco no primeiro chamado, pode comparar o valor, a duração, o tamanho, o ataque e a foto do local de cada oferta antes de abri-la. A ficha expõe a dificuldade do ataque, o relato e o campo de assinatura. Examinar e devolver a folha mantém o candidato a artefato disponível. A assinatura confirma a escolha. No canto da mesa ficam o saldo, o banco de horas e o andamento da cota. Durante o trabalho em primeira pessoa, esses assuntos ficam no escritório.

## Percurso e comandos

| Onde o jogador está | O que decide e quais dados vê | Destino e volta |
|---|---|---|
| Título | Jogar ou abrir Configurações | Jogar vai à admissão na primeira entrada, depois ao escritório. Configurações fecha sobre o título. |
| Admissão e episódios | Avançar ou pular a conversa | Abertura leva ao escritório. Um episódio já iniciado devolve o controle para a tela que o chamou. |
| Escritório | Comparar três chamados, ou quatro com Contrato Duplo. Conferir cota, saldo e horas. Os capítulos liberam cenários pela progressão existente | Uma ficha por oferta. Venda, metas, carreira, Arquivo e menu inicial têm entrada visível. O foco retorna ao departamento visitado. |
| Ficha do sinistro | Conferir valor do segurado, tempo, tamanho, ataque, ações e depoimento. Uma visita opcional pode trazer uma dica de trabalho | Assinar leva ao local. Voltar aos chamados ou Esc fecha a prévia e devolve o foco à mesma ficha. |
| Venda da Edna | Escolher ferramenta, conferir o efeito atual e o do próximo nível, pagar em coroas e arrumar os opcionais na maleta | Comprar e equipar atualizam o mesmo item. Voltar ou Esc devolve à mesa. |
| Coach Max | Consultar cinco metas reais, aceitar até três, ver o progresso e a fatia em horas. O registro da equipe reúne os retornos disponíveis | O registro volta às metas. Voltar ou Esc retorna à mesa. |
| Carreira no RH | Selecionar um curso entre os ramos Lábia, Folha e Escritório. A ficha informa efeito, custo em horas e o pré-requisito | Fazer curso atualiza o plano e mantém a seleção. Há acesso ao Arquivo. Voltar ou Esc retorna à mesa. |
| Arquivo de investigação | Consultar objetos já levados à carroça e pessoas associadas. Os registros vazios e a progressão do mistério são respeitados | Entrada direta na mesa ou pelo RH. Esc retorna pelo caminho de entrada. |
| Local / HUD | Ver o prazo, o pedido, a comissão e a ação sob a mira. O sino encerra o contrato | Esc ou P abre a pausa. A inspeção do fim do contrato leva ao laudo. |
| Pausa | Retomar, configurar, reiniciar o contrato ou voltar ao título | Configurações volta à pausa com o relógio congelado. Sair ou reiniciar exige confirmar a perda do trabalho de campo. Cancelar mantém a fase. |
| Laudo do fiscal | Comparar cada prova remanescente com os valores da seguradora. As provas e erros cabem em uma lista rolável. Os totais, as horas e a comissão têm área própria | Protocolar laudo paga uma vez. Primeiro e segundo dias levam às cláusulas. O terceiro leva ao fechamento. |
| Cláusulas | Ler as ofertas sorteadas, escolher uma vantagem para o restante da semana | Aplicar devolve ao escritório. Uma cláusula vale até o fechamento semanal. |
| Fechamento | Conferir total, cota, promoção ou demissão e o valor transferido para o saldo | Ação principal de volta ao escritório. O RH é opcional. A conversa da semana termina antes que os botões de destino recebam foco. |

## Identidade e legibilidade

- **Diretório da agência, revisão D101.** Os setores mantêm posição estável no topo. O balcão, o retrato de plantão e o objeto que se pode manipular identificam o destino. A cor acompanha os materiais da sala. A marca de risco traz a palavra no documento.
- **Fotografia do imóvel.** As cinco miniaturas mostram os locais do próprio Godot. A reprodução azul e marfim unifica luzes muito diferentes. Os originais em `evidencias/auditoria-placeholder/` são `r36_forjaP_dentro_1.png`, `r36_moinhoM_mezanino_olho_1.png`, `r34_torre_B_1.png`, `r34_mansao_A_0.png` e `r37b_porto06_barco_2.png`. As cópias para o jogo estão em `game/assets/identidade/locais/`. São fotos documentais do estado das fases nessas capturas.
- **Pessoal da agência.** Max entra por uma vinheta de transmissão junto da fala. Rosana aparece ao lado da autorização do curso e do custo em horas. A gata tem uma aparição discreta na margem inferior do escritório, com identificação somente ao passar o cursor. O Arquivo revela os retratos quando já existe um objeto associado àquela pessoa.
- **Fonte da informação.** A UI lê ofertas e progressão em `Jogo`, ações em `Gerador`, diálogos e segurados em `Narrativa`, duração em `Feel` e tradução em `Txt`. O laudo usa os valores reais do local. O valor da seguradora é expresso na escala `EMPRESA_X`; a comissão exibida usa a taxa atual do perito, inclusive os cursos que a alteram.

## Verificação reproduzível

Executar `res://lab/qa_mesa.tscn` com `--lab-sem-save --lab-seed=21` para usar dinheiro e horas descartáveis. A sonda percorre venda, metas, RH, Arquivo, seleção e cancelamento de ficha, assinatura, pausa/configurações, laudo, cláusula e fechamento. Para salvar as telas no navegador de evidências, acrescentar `--lab-quadros-ui=res://../evidencias/ui-agencia` à execução nativa com renderização.

O percurso de 26/11 concluiu no Godot e gerou as capturas em `evidencias/ui-agencia/`. A leitura crítica encontrou texto extrapolando o papel, imagens fora das molduras e uma classificação imprecisa da liquidação. Na captura final, um pedido de 4.510 coroas com todas as provas presentes rende 4.510 ao segurado e zero de comissão ao perito. O carimbo identifica o pagamento integral. No encerramento, o driver GL registrou os mesmos dois avisos de textura de 349.524 bytes já presentes na evidência nativa da Forja r36.
