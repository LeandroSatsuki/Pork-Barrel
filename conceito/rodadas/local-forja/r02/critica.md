# Crítica r02 · local-forja · estilo "A Pintado Quente"

Crítico isolado (não fez as peças). Vi os 6 takes e o comparativo em tamanho cheio, as refs 03/05/06/07 e o `estilo-r01.md`. Medi em CIELAB, com a peça separada do fundo.

**Limite desta leitura:** os renders são de bancada (fundo preto, luz de estúdio, sem névoa nem a luz da forja). Pela calibragem do dono, as notas são **provisórias**. A nota que vale sai com a luz e a atmosfera do jogo. Nenhuma peça tem defeito eliminatório (R-006).

## Notas por peça
Critérios na ordem: Silhueta 20 · Harmonia 20 · Texel 15 · Detalhe 15 · Época/material 10 · Função 10 · Referência 10.

| Peça | Sil | Har | Tex | Det | Mat | Fun | Ref | **Nota** | O que pesou |
|---|---|---|---|---|---|---|---|---|---|
| take01 bigorna | 9 | 8 | 8 | 7 | 9 | 8 | 8 | **82** | O ferro limpo melhorou muito em relação à r01: aglomerados no topo, filete claro e chifre lido. Mas a face lateral grande do corpo é chapada, sem rampa (X-006) |
| take02 bigorna quente | 9 | 8 | 8 | 7 | 9 | 9 | 8 | **83** | A brasa lê "quente" na hora. Mas parece adesivo: o ferro em volta não muda de tom (falta o halo vermelho-escuro) |
| take03 barril | 9 | 6 | 8 | 7 | 9 | 7 | 8 | **77** | Boa silhueta. Mas é a madeira mais laranja e saturada do conjunto (C\* 30, o resto fica em 16–17). Lê "coisa nova" (X-005) e disputa com a prova. Os rebites dos aros ficam alinhados numa coluna perfeita (X-006) |
| take04 martelo | 8 | 7 | 5 | 5 | 8 | 8 | 6 | **67** | A cabeça grande e cartoon funciona. Mas o ferro é quase liso: planos cinza sem aglomerado e sem rampa, a face de bater é um retângulo chapado. Destoa da bigorna. A pegada de couro em faixas lê bem. A ponteira amarelo-laranja parece um anel de latão solto, sem motivo |
| take05 fornalha | 9 | 8 | 7 | 7 | 8 | 6 | 8 | **77** | Ótima silhueta, com a boca de fogo como ponto focal. Problemas: o tijolo está em grade regular, todos do mesmo tamanho e sem lasca nem fuligem visível acima da boca. A mancha clara isolada no chapéu de ferro parece um decalque. A "sobrancelha" lê como corda torcida, não como cenho. Os carvões parecem bolinhos. O ralo que "engole e arrota moedas" não se lê: são só 2 moedas pequenas |
| take06 prova de slime | 8 | 7 | 8 | 7 | 8 | 10 | 8 | **79** | Leitura de função máxima. Mas a gosma (L\* 78, C\* 89) parece emitir luz e puxa para o "radioativo". Os furos de prego seguem uma grade regular e as tábuas são todas iguais |

**Média do conjunto: 77.** A r01-A não foi pontuada por mim. Comparando lado a lado, a r02 ganhou no ferro e no martelo, que está maior. Nenhuma peça passa de 85, mas cinco ficam na faixa de 77–83, que a calibragem do dono tolera.

## Os 3 defeitos que mais importam
1. **O ferro não é um material só.** A bigorna tem aglomerados e filete. O martelo e o chapéu da fornalha são planos lisos com uma mancha clara solta.
   Correção: aplicar a mesma receita de ferro da take01 nos três. São 3 a 4 tons cinza-roxo em rampa por face (escuro embaixo), 2 a 3 aglomerados de brilho por face grande, filete de 1 px nas arestas de cima e escurecimento na base. Na face de bater do martelo, um anel de desgaste claro. No chapéu, trocar a mancha isolada por uma rampa e um aglomerado de fuligem perto da chaminé.
2. **A madeira laranja está saturada demais e compete com a prova.** O barril tem C\* 30 e a gosma deveria ser a única coisa que grita.
   Correção: descer a madeira de prop um passo, para C\* em torno de 20. Levar o tom para o vermelho-terra da ref 05 (wood) e jogar a sombra para o ameixa. Hoje a sombra fica a 0–9°, ainda marrom-avermelhada (R-002 limítrofe). Quebrar a coluna de rebites: deslocar 1 ou 2 e tirar um.
3. **Regularidade de regra na fornalha e no piso.** São tijolos e furos de prego em grade perfeita (X-006 e X-007).
   Correção: na fornalha, misturar 3 larguras de tijolo, 2 ou 3 tijolos lascados ou mais escuros e uma mancha de fuligem em leque acima da boca, que hoje não aparece. Na sobrancelha, trocar a trança por uma chapa dobrada com rebites, para ganhar expressão. Nos carvões, usar peças facetadas preto-azuladas com borda laranja, como manda a regra da fuligem. No piso, variar a largura das tábuas e espalhar os pregos fora de grade.

## Coerência do estilo
- **Entre as peças:** coerência parcial. Geometria facetada, pixel grande e paleta quente com ferro cinza-roxo formam uma família só. Os desvios são o martelo, com ferro de outra receita, e o barril, que é a madeira de outra saturação.
- **Com as refs:** a bigorna é a que mais se aproxima do elmo (06) e dos materiais (05). O barril está mais perto dos escudos (07) na cor, mas sem o aro de metal com brilho. A sombra roxa do cogumelo (03) só aparece no ferro e falta na madeira e no tijolo.

## Teste de legibilidade da prova
**Passa.** Reduzi a imagem para 100 px, perto da distância de jogo. A poça continua sendo a primeira coisa que o olho acha:
- matiz oposto ao das tábuas;
- croma 89 contra 26;
- contraste de luminância de 3,2:1, abaixo da meta de 4:1 da R-009, mas compensado pelo contraste de matiz.

Ressalva: o verde está no limite de "brilha sozinho". Na luz noturna do jogo, ele pode virar fonte de luz falsa ou tom tóxico. Sugestões:
- borda escura mais grossa (2 px de verde-oliva escuro);
- sombra da poça no chão mais visível;
- miolo um pouco abaixo de L\* 78.

Assim fica "gosma", não "neon". Confirmar na cena com atmosfera antes de fechar.
