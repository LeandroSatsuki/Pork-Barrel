# Crítica de arte isolada: protótipo de UI 2D (pixel art)

Crítico isolado (`critico-de-arte`, com o aprendizado). Vi as capturas de 1280×720, a folha de ícones (renderizada de `folha-icones.html`) e o `00_teste_fontes.png`. Comparei com `05_materiais-pixel.jpg`, com `estilo-r01.md` e com `10_r05_*`. Nada disto foi jogado: o veredito final é do dono.

## Notas por tela
| Tela | Nota | Em uma linha |
|---|---|---|
| Contrato A (pergaminho) | 80 | Hierarquia clara em uma coluna. O fundo de tábuas destoa do jogo |
| Contrato B (ficha) | 75 | Os números leem rápido, mas a leitura salta em três zonas. **Falta o ícone queimar** |
| Laudo (pago parcial / negado) | 82 | É o melhor casamento com o 3D, com o carimbo bom. O negado tem um vazio no meio |
| Árvore | 68 | Os nós liberados são bons. Os travados ficam ilegíveis e o laranja de tela cheia brilha demais |
| HUD | 83 | Enxuto, com 4 elementos. O vermelho dos 30 s funciona. O papel creme é a coisa mais clara da tela |
| Folha de ícones | 81 | Limpa e sem ruído, mas 5 ícones são ambíguos a 1× |
| Fontes | 88 | Jersey 10 e Pixelify são OFL, nítidas e acentuam bem (Ç, Ã, Õ) |

Média ≈ 80. **Reprovado no corte de 85**, mas por defeitos localizados que se corrigem em uma rodada.

## "Cara de IA", pixel poligonado ou ruído?
**Não.** Os ícones são pixel posto à mão: contorno escuro de 1 px, rampa de 3 a 4 tons e brilho em aglomerado. Isso bate com a ref 05. Não há antisserrilhado, degradê liso nem pixel torto. O retrato do Ulrich e o selo são as melhores peças.

O ruído que existe está nos **fundos**: pontinhos soltos de 1 px no pergaminho, na árvore e nos campos de papel. É justamente o "ruído solto" que a ref 05 proíbe.

## Os 3 defeitos que mais importam
1. **Árvore: os nós travados não têm arte, e o fundo briga com o jogo.**
   - Cerca de 15 dos 20 nós são silhuetas marrom-escuras sobre um cartão marrom, com contraste de uns 1,3:1. O dono pediu árvore "com artes", e hoje ela é feita de sombras.
   - O fundo de cortiça laranja tem valor médio de 0,79 e saturação de 0,50. A cena 3D fica em 0,19 de valor. A tela inteira acende.
   - **Correção:**
     - mostrar a arte real do travado, dessaturada e a ~45% de valor sobre um cartão creme apagado, com o cadeado no canto e contraste de pelo menos 3:1;
     - trocar a cortiça por uma placa escura de madeira e ameixa (V ~0,30), no tom do escritório;
     - manter o creme só nos nós comprados e compráveis.
2. **Ícones ambíguos a 1×** (no contrato, os ícones aparecem a 16 a 24 px):
   - **esfregar × levar:** os dois são uma barra laranja com rodinhas embaixo e se confundem no contrato. A escova deve ir na diagonal, com bolhas e sem forma de roda. O carrinho deve levar a caixa da prova;
   - **esfregao3** lê como lustre. Pede 3 esfregões em leque, com as cabeças para baixo;
   - **tapete** lê como trena ou motosserra. Pede rolo com franja na ponta e a parte aberta com padrão;
   - **vassoura:** o vento vira o número "3". Pede 2 traços curvos;
   - **carimbo:** "COTC" é pseudotexto. Pede uma marca gráfica, um ✕ ou um selo, sem letras.
3. **O fundo do contrato não é o mundo do jogo.**
   - O piso de tábuas tem saturação de 0,63, tons chapados por tábua e assentamento regular de tijolo. A X-006 reprova isso (padrão em grade, sem degradê).
   - O jogo, por sua vez, é ameixa, ardósia e luz quente pontual.
   - **Correção:** usar o 3D do escritório escurecido e desfocado por trás, como no laudo, que é a tela que melhor casa. Se não, usar a mesa em ameixa escura, com rampa de 3 tons.
   - No papel, trocar os pontinhos de 1 px por 3 a 5 aglomerados de 2 a 3 px por painel (manchas, dobra, borda gasta).

## Menores (P1)
- **Laudo negado:** o painel tem altura fixa e sobra um buraco no meio. A altura deve seguir o conteúdo.
- **Pernas de dado sem rótulo:** "P" (tamanho da sala) e "A Forja P" são enigmáticos. Use o ícone de casa com tamanho visível (casinha pequena/média/grande).
- **HUD:** reduzir o creme dos painéis em um passo de valor, ou usar uma borda escura mais grossa. A prova (gosma) precisa ser a coisa mais saturada da tela, e o papel não pode competir em valor.

## A ou B?
**A, o pergaminho, lê melhor.**
- A ordem é única, de cima para baixo: crime, segurado, valor, tempo e sala, ações, selo. É o "contrato breve" do BRIEF.
- O selo no fim é o botão natural.
- O B espalha a informação em três zonas: o retrato à esquerda, as ações no meio e os números à direita. O olho faz zigue-zague, e o B ainda perdeu o ícone queimar.

**Levar do B para o A:**
- o selo com fita, que tem cara de "assine aqui";
- a linha de assinatura com ×;
- o retrato preso com tacha.

## Casa com o 3D?
- **Laudo e HUD:** sim. O papel creme e a tinta ameixa conversam com a madeira e o fogo do Pintado Quente.
- **Árvore e fundo do contrato:** ainda não. São saturados e claros demais para um mundo de V 0,19. Corrija os 3 defeitos e espero a média ≥ 85.
