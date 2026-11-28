# Canhoto da vistoria em resolução de jogo

28/11/2026 · Godot 4.6.2 · Forja, semente 1, sem gravar o perfil.

Com o extrato aberto, a revisão anterior exibia `5 / 10`, `5 / 5`, `6 / 9` e `0 / 4` debaixo das barras. Na revisão atual, as quatro linhas mostram somente `50%`, `100%`, `67%` e `0%`, além dos nomes e das barras. Os percentuais ficam horizontais sobre o papel inclinado. Na mesma vista parcial a 1280 × 720, o corpo escuro de `50%` ocupa 48 × 23 pixels, comparado aos 37 × 16 anteriores. Medi a caixa dos pixels escuros do glifo com a mesma faixa de cor nas duas capturas. [Antes](../hud-vistoria-r3/pt-parcial-detalhes.png) · [Depois](pt-parcial-detalhes.png)

Tab abre os valores a indenizar e a comissão. O estado parcial tem 16 provas. A conferência fica marcada com cada `0%` e some quando uma prova reabre, deixando Manchas em `9%`. O ensaio em português e inglês a 1280 × 720 e a execução em português a 640 × 360 terminaram com código 0 e listas de erros vazias. Os avisos conhecidos de duas duplas de texturas GL apareceram na saída dos testes a 1280 × 720. [Português](pt-resultado.json) · [Inglês](en-resultado.json) · [640 × 360](pt-parcial-detalhes-640.png) · [Reabertura](pt-reabertura.png)

O executável de console devolveu `CreateProcess 193`. O executável gráfico concluiu a captura da sonda com a renderização da partida. O ensaio cobre o HUD nativo e os seus estados em imagem parada.

## Avaliação visual independente

| Critério | Peso | Nota de 0 a 10 | Observação |
| --- | ---: | ---: | --- |
| Silhueta e leitura | 20 | 9,5 | `100%` cabe por inteiro à direita. A coluna se lê à primeira olhada em 640 × 360. |
| Harmonia com o mundo | 20 | 9,0 | Lápis vinho e papel claro combinam com a massa escura da Forja. |
| Resolução e escala de texel | 15 | 9,3 | Os números ganharam corpo e mantêm contorno limpo à escala real. |
| Detalhe e acabamento | 15 | 9,0 | O extrato respira melhor com menos linhas. A quinta categoria deixa a parte inferior do painel mais densa. |
| Coerência de época e material | 10 | 9,2 | Letra, hachura, fita e dobra ainda leem como anotação de campo. |
| Função no jogo | 10 | 9,7 | O título dá o sentido dos percentuais. Visto, barra e valor mudam juntos. |
| Fidelidade à referência | 10 | 9,1 | A alteração acompanha o canhoto da revisão anterior e dá hierarquia ao percentual. |

**92,45 de 100.** A nota do crítico passa o corte de 85. Conferi também o contrato do dragão com cinco categorias e o rótulo inglês de incineração. [Inglês na Forja](en-incineracao.png)
