# Auditoria do crítico de arte · Pork Barrel

27/11/2026. **O parecer artístico de UI10 falhou.** A verificação de teclado e idiomas continua válida para a navegação. O parecer não demonstrou a orientação pelo movimento da peça, a resolução dos materiais ou a função do documento pela redação. A rubrica existente já citava escala de texel e função, mas permitia dar nota sem uma contraprova. [Parecer e imagens da rodada](../menu-setores/proposta.md)

| Verificação repetida | Evidência observada | Decisão |
|---|---|---|
| Carimbo levantado | Na capa UI10 as orelhas aparecem acima das iniciais tanto na impressão quanto na borracha. O crítico aceitou o espelhamento lateral das letras. Para a face trazida à vista basculando o cabo pelo eixo transversal da mesa, esse espelho mantém a ordem vertical indevida. O parecer não documentava giro lateral do punho que explicasse aquela leitura. [Capa anterior](../menu-setores/verificacao/capa.jpg) | Falha de direção apontada pelo dono. Na nova pose de translação vertical, a câmera alta deve ver o cabo, o dorso e a borda inferior da peça. A face impressora permanece voltada para o papel. |
| Textura na resolução da fase | O Godot usa viewport de 640 × 360, ampliação inteira e filtragem de textura 2D mais próxima. A arte do carimbo de UI10 mede 1672 × 941. Reduzidos ao viewport lógico, dois recortes de madeira de 64 × 48 deram 66,3% de pares horizontais vizinhos semelhantes na madeira da Forja e 21,6% no cabo anterior. A hachura do cabo se desmancha em grão, enquanto veio e luz da madeira da fase formam massas com degraus. [Forja executada](../menu-principal-r2/arte/forja-godot.png) | Reprovado por continuidade. Percentuais comparam essas regiões específicas; a iluminação e a compressão também influenciam a medição. Não são um corte universal. |
| Função da apólice | Abri a Forja no Chrome e cobri os títulos, abas e botão de assinatura. Restaram Slime, 4.510 coroas, 1:40, risco, nome do segurado e linha da assinatura. A companhia e o sinistro eram identificáveis. Não havia fato narrado, obrigação do perito ou condição que a assinatura autorizasse. [Captura do teste](ui10-sem-rotulo.jpg) | Reprovado como contrato. O documento novo precisa comunicar as partes, o que ocorreu, o serviço autorizado e a aceitação. |

## Contraprovas

O [teste de regressão](verificar-critico.py) usa a máscara assimétrica de UI10. Para a pose de referência com giro pelo eixo horizontal, desfazer o giro reproduziu a impressão bit a bit. A matriz positiva, o espelho lateral e a meia-volta falharam, como previsto. O teste também reproduz a comparação de superfícies; pixels vizinhos são considerados semelhantes quando a maior diferença entre canais RGB é de até quatro níveis. Executar na pasta do projeto com `python ui-proto/agencia-pixel/verificar-critico.py`.

Os quatro casos da máscara são controles de transformação. Eles não permitem deduzir o ângulo de um objeto pintado à mão. Para uma face oculta, a inspeção usa a posição do cabo, as arestas da base, o plano do papel e a matriz efetivamente aplicada ao documento.

## Mudança na ferramenta

A skill [critico-de-arte](../../../../.agents/skills/critico-de-arte/SKILL.md) ganhou contraprovas condicionais para objetos que transferem marcas, UIs ligadas à textura da fase e documentos interativos. A regra R-011 do [aprendizado](../../../../.agents/skills/critico-de-arte/aprendizado.md) registra os três sintomas do dono com escopo restrito a Pork Barrel. A cópia gerada em `.claude/skills` foi sincronizada.

O lint analisou 32 skills antes e depois da alteração. Resultado em ambas as execuções: zero erros e dois avisos anteriores, referentes a cópias ausentes de `composicao-de-cenario` e `narrativa-humor-acido`. O lint cobre estrutura e caminhos; o teste visual e as contraprovas acima cobrem o caso de regressão.

## Aplicação à UI11 no Chrome

Na [capa](verificacao/capa.jpg), o cabo está acima da placa. A câmera vê o dorso; o lábio inferior, o intervalo de papel e a sombra deslocada comunicam que a placa está levantada. A boca e as orelhas do porco estão acima do monograma, que se lê PB na impressão. Na arte em 480 × 270, as larguras aparentes são aproximadamente 164 px para o bloco e 155 px para a marca. Isso é compatível com uma margem de borracha ao redor do desenho. Uma imagem estática permite julgar a pose e a escala aparente.

Na ampliação da capa, quinas de madeira, metal e papel conservam degraus. Na comparação de recortes em 640 × 360, a madeira do cabo UI11 tem 82,9% de pares semelhantes, contra 21,6% no cabo de UI10. O recorte do papel tem 96,1%, contra 29,6% antes. A Forja mede 66,3% no ponto de referência. O agrupamento ficou visível; a capa tem regiões maiores e mais planas do que a fase.

Na [nova captura sem rótulo](verificacao/ui11-sem-rotulo.jpg), ainda se lê quem pede a vistoria, a companhia que designa o perito, a entrada do slime pela janela, a retirada do lodo, o reparo das avarias e o prazo antes da inspeção. O brasão aparece na fachada e no instrumento. A foto do local e a correspondência ficam separadas da folha assinável. O contrato passa a contraprova que UI10 falhou.

| Critério e peso | Capa (0–10) | Contrato desktop (0–10) |
|---|---:|---:|
| Silhueta e leitura, 20 | 9 | 9 |
| Harmonia com o mundo, 20 | 9 | 8 |
| Escala de texel, 15 | 9 | 9 |
| Detalhe e acabamento, 15 | 9 | 8 |
| Coerência de época e material, 10 | 9 | 8 |
| Função no jogo, 10 | 9 | 9 |
| Fidelidade à referência, 10 | 8 | 9 |
| **Resultado do crítico para o protótipo** | **89/100** | **85,5/100** |

O papel ornamentado é mais quente que a madeira da fase. Esse contraste e o tamanho da folha continuam sendo decisões de direção para o dono avaliar. O parecer trata da proposta em Chrome. A avaliação artística na engine depende de integração e captura nativa.

Em 390 × 844, a primeira versão trocava o contrato pela Torre do Mago ao pressionar End, mas o botão selecionado ficava fora da faixa de correspondência. Repeti o teste na versão corrigida do Chrome. A faixa ocupa x=30–360. End e seta esquerda a partir da Forja mostram a quinta opção inteira em x=219–360, com deslocamento de 286 px. Home e seta direita a partir da Torre retornam à Forja em x=30–132, com deslocamento zero. O foco acompanha a seleção nas quatro mudanças.
