# Estilo do Frame & Deny — r01 (proposta para o dono escolher)

Este estilo é novo. Não deriva de nenhum projeto que já exista na Noct AssetForge (dimensional-janitor, frame-and-deny antigo, pixelart). Sai só das 7 imagens do dono em `referencias/dono/` e da lição do vídeo do Magma (prova legível de longe).

## O que as referências do dono têm em comum
| Ref | O que ensina |
|---|---|
| 01 cripta | Ambiente escuro e frio (azul-petróleo e ardósia) contra a luz quente que entra pelo chão. Paleta curta (a faixa embaixo tem ~16 cores). Pixel grande e nada borrado |
| 02 diabinho | Rosto de poucas facetas, com feições **pintadas em pixel** (olhos, dentes, coração). O carisma vem da pintura, não da geometria |
| 03 cogumelo | Chapéu de 8 facetas, cor chapada com poucos aglomerados de luz. **Sombra puxada para o roxo** dentro do vermelho |
| 04 ilha de musgo | Verde saturado com borda limão. Folhas em cartão 2D. Contorno escuro em volta da peça |
| 05 materiais | A regra do sombreado: **3 a 5 tons por material**, aglomerados de pixel (sem ruído solto), brilho em aglomerado, sombra fria |
| 06 elmo | Metal em aglomerados de cinza e roxo, filete branco na aresta de cima, octógono de poucas facetas |
| 07 escudos | Veio de madeira em faixas, aro de metal, flechas de geometria fina. Leitura forte |

## Regras do estilo (as mesmas nas 3 variantes)
- **Geometria facetada:** cilindros de 6 a 12 lados, silhueta exagerada e grossa, poucas faces. Nunca só cubos.
- **Pixel grande e consistente:**
  - ~64 px/m nos objetos;
  - ~32 px/m na arquitetura;
  - filtro *nearest*, sem mipmap borrado.
- **Sombreado pintado na textura**, com rampas de 3 a 5 tons por material e *hue shift* (a sombra vai para o roxo ou o azul, a luz para o amarelo). Filete claro de 1 px nas arestas de cima e oclusão pintada nas frestas.
- **Prova sempre mais saturada que o cenário:** gosma verde-limão, lama ocre, fuligem preto-azulada com brasa laranja. O cenário fica um passo abaixo em saturação para a prova "gritar" de longe.
- **A luz da engine ajuda e não apaga a pintura:** chave quente vinda do fogo da forja e ambiente frio; a sombra dinâmica é suave.

## As 3 variantes da rodada r01 (mesmas 3 peças: bigorna, barril, martelo)
- **A "Pintado Quente":** madeira laranja, ferro em cinza-roxo, luz amarelada. Lembra o cogumelo, os escudos e o elmo (refs 03, 06, 07). Leitura máxima, aconchegante.
- **B "Saturado Vivo":** cores mais vivas, borda limão e contorno escuro (ref 04). O mais "jogo" e o mais cômico.
- **C "Forja Fria":** base fria e escura de azul-petróleo, com o calor só no metal quente e na brasa (refs 01 e 05). O mais atmosférico.

O dono escolhe uma, ou partes de cada ("o ferro da C com a madeira da A"). A r02 sai dessa escolha.
