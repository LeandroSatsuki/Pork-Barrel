# Dicas de look do dono (27/11/2026), texto como ele mandou

Estilo Artístico e Técnica: Renderização de jogo 3D de alta resolução, no estilo low-poly com texturas pixel art (estética indie de alta fidelidade, como jogos retrô modernos/estilo PSX polido). O modelo 3D e a geometria devem ser renderizados com anti-aliasing (MSAA) forte, garantindo que todas as bordas dos objetos, silhuetas, telhados, vigas e montanhas ao fundo fiquem completamente lisas, limpas e sem serrilhados (stair-stepping/aliasing).

Filtragem e Texturas:
- Preservar as texturas originais em pixel art (nas paredes, telhado e chão), mas aplicar filtragem mipmap suave (Mipmapping Anisotrópico) para que as texturas em ângulos inclinados e distantes fiquem naturais, coesas e sem ruído visual agressivo ou "gritante".
- Manter as texturas nítidas de perto, mas suavizadas à distância de forma limpa.

Iluminação e Atmosfera (Estilo Entardecer/Crepúsculo):
- Iluminação natural, contida e sutil, sem qualquer tipo de bloom estourado, fumaça excessiva ou brilhos gritantes. A lareira no interior deve ter um brilho quente, suave e focado (laranja/vermelho), projetando uma iluminação sutil e natural no chão de terra e no batente da porta, sem clarear exageradamente a cena externa.
- O ambiente externo deve ser banhado pela luz suave e fria do entardecer (tons de azul e púrpura nas sombras), com o céu apresentando um degradê crepuscular suave e natural ao fundo.
- Adicionar névoa de distância (distance fog) bem suave, que desbota levemente o horizonte e as montanhas ao fundo para dar profundidade de forma natural.

Sombras e Shaders Estilizados:
- Aplicar oclusão de ambiente (AO) para criar sombras de contato escuras e naturais onde os objetos se encontram (debaixo do beiral do telhado, na base das paredes, ao redor da pilha de lenha e na vegetação).
- Utilizar a técnica de sombreamento pontilhado/pontilhismo (Bayer Dithering) de forma sutil e artística apenas nas áreas de transição de sombra (penumbra) e nos cantos da madeira e do telhado, evitando que a cena pareça lisa demais e reforçando o estilo retrô.
- Evitar qualquer pós-processamento exagerado, mantendo a imagem limpa, nítida e artisticamente integrada.
