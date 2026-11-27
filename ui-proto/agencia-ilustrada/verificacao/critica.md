# Parecer independente da agência ilustrada

27/11/2026. Avaliação da proposta executada no Chrome em 1360 × 768, com contraprovas em janela curta e estreita. O material de referência foi a capa de UI11 aprovada pelo dono, a gravura do Barão e uma captura da Forja no Godot. O aceite de direção pertence ao dono.

## O que se lê ao entrar

Na mesa de sinistros se veem a máquina de escrever com o papel em uso, balcão, escaninhos e tubo de despacho assinalado com um porco. O escritório continua identificável ocultando a navegação. A pasta aberta à direita reúne cinco solicitações. Quando se abre uma, a lista sai de cena e surge o instrumento da companhia em folha vertical, enquanto as fotos da diligência ficam à esquerda. Hachuras e degraus permanecem nas superfícies. A sala iluminada pelo sol tem mais tons de mel do que a Forja que aparece no anexo. As ilustrações da agência são mais finas e detalhadas do que as texturas de parede e piso da fase. [Entrada](q-entrada.jpg) · [Forja em consulta](timbre-1360.jpg)

Cobri o título do mandato, os nomes das cláusulas, o nome do setor e o botão de assinar. Ainda se leem a nomeação do perito pela seguradora, o pedido de Ulrich, o slime que entrou pela janela, o prazo e as diligências autorizadas. As linhas da companhia e do mandatário têm funções distintas. A folha vertical com cabeçalho, cláusulas e rodapé afastou a aparência de bilhete observada na rodada anterior. [Teste de cobertura](q-sem-titulos.jpg)

## Outras mesas

- O novo carrinho é reconhecível por caçamba, roda, apoios e cabos na prancha. Há contexto de escala no exemplar ilustrado da sala. A prancha responde a cinco ferramentas e três níveis. A bolsa e os níveis opcionais continuam compreensíveis ao trocar o idioma. [Catálogo de Edna](q-supply.jpg)
- O plano de carreira se lê como um documento afixado. Os três ramos mudam o curso, o custo e a condição anterior. Metas usa um cartão semanal com cinco ofertas e limite de três escolhas. O arquivo combina vitrine e registro de inventário. Os cinco ambientes carregam fundos únicos sem mosaico espelhado. [Carreira](q-personnel.jpg) · [Metas](q-goals.jpg) · [Arquivo](q-relics.jpg)
- Cada setor tem uma foto identificada no canto; a expressão e a silhueta variam. Atribuições provisórias são identificadas por cargo. A interface permite chegar ao quinto contrato e trocar o anexo sem recarregar a página.

## Falhas encontradas e retestadas

1. A moldura impressa do selo superior cobria o início do nome da firma. Com a faixa de cabeçalho recuada o selo e o nome ficaram separados nos quatro tamanhos testados. [Janela de 390 px](timbre-390.jpg) · [Janela de 320 px](timbre-320.jpg)
2. A 1024 × 576 a fotografia do responsável começava em y=578, inteiramente abaixo da janela. Depois do ajuste, ocupa y=470–537. A assinatura do documento fica abaixo da dobra nessa resolução e permanece alcançável por rolagem. [Janela curta](timbre-1024.jpg)

## Funcionamento exercitado

O roteiro em [prova.cjs](prova.cjs) abriu as cinco solicitações, decodificou os dez anexos em 480 × 270, marcou a assinatura da Forja e conferiu sua conservação ao voltar. Também percorreu cinco setores, consultou o nível II do carrinho, o curso Contrato Duplo, o limite de metas e o registro da cartola. A volta por Escape devolveu o foco à solicitação. A troca PT→EN manteve o contexto. No estreito, todas as abas permaneceram dentro da janela. O console não acusou falha de JavaScript nem de carregamento dos recursos exercitados. Esses testes dizem respeito ao protótipo local.

## Capa e transferência de tinta

Na UI11, a placa apresentava perto de 30–34 px de profundidade e a impressão se estendia por aproximadamente 79 px naquela direção na matriz de 480 × 270. Em uma primeira correção de UI12, a impressão cabia mas o focinho e o PB ficavam esmagados. Na capa final, a placa é fisicamente mais profunda e se vê espaço entre a sua aresta e a sombra no papel. Na captura reduzida a 820 px de largura, a placa mede aproximadamente 267 px de frente e 97 px de profundidade projetada. O motivo impresso ocupa cerca de 212 × 82 px. A marca comporta uma margem de borracha em ambos os eixos. As duas orelhas, o focinho e as letras são distinguíveis. A pose mostra a peça suspensa atrás da impressão; chegar novamente à mesma marca requer deslocar a peça para a frente e baixá-la. A face de borracha permanece voltada para a mesa. A sombra única e difusa é compatível com a folga. [Capa final executada](q-capa.jpg)

No título, o envelope lacrado, a chave e o livro têm contornos próprios e textos visíveis. O envelope retoma o objeto que se abre logo em seguida na correspondência. A chave identifica os ajustes mesmo fora de foco; o livro de créditos continua mais dependente de sua legenda.

| Critério | Capa | Agência |
|---|---:|---:|
| Silhueta e leitura, 20% | 9 | 9 |
| Harmonia com o mundo, 20% | 9 | 8 |
| Resolução e escala de texel, 15% | 8,5 | 8 |
| Detalhe e acabamento, 15% | 8,5 | 8,5 |
| Época e material, 10% | 9 | 9 |
| Função, 10% | 9 | 9 |
| Fidelidade à referência, 10% | 9 | 8,5 |
| **Parecer técnico na proposta, em 100** | **88,5** | **85,25** |

A anatomia do elenco é provisória. A luz diurna do escritório e o contraste com os pixels mais largos da fase são as escolhas mais importantes para avaliar lado a lado com o dono. A verificação visual da implementação dentro do Godot depende de integração.
