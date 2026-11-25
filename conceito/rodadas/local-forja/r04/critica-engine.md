# Crítica isolada: sala da forja no Godot (kit r04 com objetos r03)

Crítico isolado, 2026-11-22. Vi as capturas cam0, cam1 e cam2 (640×360, luz de jogo) ao lado das refs do dono (01, 03, 05, 06, 07) e de `estilo-r01.md`. Julguei o conjunto, não a nitidez de cada peça (D-ART-8).

## Nota do conjunto: 74/100 (reprovado no corte de 85, mas perto do tolerável)

| Critério | Nota | Observação |
|---|---|---|
| Silhueta e leitura | 8 | Forja, bigorna, barril e mesa leem de longe |
| Harmonia com o mundo | 7 | A sombra está certa: violeta-azulada (matiz 287–300°, C* 18). As paredes laterais saem quentes e claras demais |
| Resolução e texel | 7 | O pixel grande está consistente. A junta preta do piso serrilha em cam2 |
| Detalhe e acabamento | 7 | Não vi peça faltando nem solta (R-006 ok) |
| Época e material | 8 | Ferro, tijolo, madeira e pedra dizem o que são |
| Função no jogo | 7 | A prova grita pela cor, mas no plano aberto não é a primeira coisa que o olho pega |
| Fidelidade à ref | 7 | O material está perto das refs 05 e 06. A atmosfera ainda é mais clara e plana que a cripta (01) |

Medidas: C* médio da cena ~20. Massas escuras (blocos de 48 px com L* < 20) cobrem 51 a 65% da imagem. A gosma tem C* 65 e L* 60–66 contra C* ~20 do cenário.

## A hierarquia funciona?
- **Na cam2 (perto da mesa), sim.** A gosma é a primeira leitura, a mesa vem em segundo e o piso em terceiro.
- **Nas cam0 e cam1, só em parte.** O olho pega nesta ordem: (1) o fogo da fornalha, (2) as paredes laterais, com as manchas de tijolo laranja e o rodapé claro, (3) a gosma, (4) a bigorna e o barril. O cenário passa à frente dos objetos. As paredes laterais têm L* 24–26 e C* 24–28, mais claras e mais saturadas que o piso (L* 10) e o fundo (L* 13). O fogo ser a primeira leitura está certo: ele é a fonte de luz e o tema da sala.

## Os 3 problemas que mais importam

1. **As paredes laterais competem com os objetos.** (Forge + Godot)
   - **Rodapé.** Está invertido: a faixa de pedra de baixo é a mais clara da parede, ao contrário da regra aprovada (X-008/X-009: base suja e escura que clareia ao subir). **Forge:** escurecer o rodapé de 2 a 3 tons e sujar a base com fuligem fria.
   - **Manchas de tijolo.** Têm contorno escuro forte, se repetem no mesmo recorte a cada módulo (X-007: "parece bug") e são densas demais. **Forge:** baixar o contraste do contorno, fazer 3 ou 4 motivos diferentes, deixar no máximo 1 mancha grande por módulo e dessaturar o reboco um passo.
   - **Godot:** baixar a energia do ambiente nas laterais.

2. **A luz é plana e falta poça e luz fria.** (Godot)
   - As paredes recebem quase a mesma luz de ponta a ponta. Na cripta, a luz entra em feixe e o resto cai no escuro.
   - Encurtar o alcance da OmniLight do fogo, para os cantos afundarem.
   - Reduzir o ambiente em ~40%.
   - Pôr uma SpotLight fria (azul-petróleo) saindo da janela, com a névoa volumétrica mais densa no feixe e uma mancha fria no piso. Hoje a janela não ilumina nada e a névoa quase não aparece.

3. **Os objetos de apoio não se separam do fundo.** (Godot + Forge)
   - **Barril.** Some no canto escuro da cam0. **Godot:** trazê-lo para a borda da poça do fogo ou dar a ele um contorno de luz fraco. Ele não deve ficar no canto morto.
   - **Mesa da gosma.** A madeira é a mesma do tablado no chão, com o mesmo matiz (X-005). **Forge:** tablado mais escuro e acinzentado (madeira velha pisada) e tampo da mesa um tom mais claro.
   - **Haste/pinça atrás da gosma.** Não lê o que é. Dar uma forma clara ou tirar.

Backlog (não é P0): a junta preta do piso tem 2 a 3 px e serrilha na cam2. Afinar para 1 a 2 px ou baixar o contraste na Forge.

## O que já está bom (não mexer)
- **Forja:** silhueta da coifa, tijolo em volta da boca, fogo laranja-amarelo. É o coração da sala.
- **Gosma:** verde-limão saturado, borda escura e brilho em aglomerado. Já cumpre "a prova grita".
- **Sombra:** fria e violeta-azulada no piso e na parede do fundo, sem marrom levantado (R-002 ok).
- **Parede do fundo:** azul-ardósia fria, a parte mais "cripta" da sala.
- **Bigorna:** metal cinza-azulado com filete claro na aresta de cima, igual à ref 06.
- **Vigas do teto e pilares de canto:** fecham a caixa sem chamar atenção.
- **Pixel grande consistente e escala cartoon dos objetos.**

Trajetória: o conjunto nasceu perto de 75. Pelo D-ART-8, vale uma rodada de luz no Godot e outra de parede na Forge. Depois dessas duas rodadas, quem decide se segue é o dono.
