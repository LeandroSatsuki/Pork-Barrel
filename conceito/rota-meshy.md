# Rota Meshy (D040, 24/11)

O dono liberou o Meshy para modelos difíceis. O Meshy faz a forma; a textura é sempre a nossa.

## Quando usar
Use o Meshy se a peça cumprir pelo menos uma destas condições:
- é **orgânica ou cheia de curvas**: plantas mágicas, telescópio, alambique, caldeirão, criaturas, retratos 3D;
- já levou **2 voltas com o crítico** sem passar;
- feita na mão, custaria **mais de ~1 h** de agente.

Fica na Forge (procedural) o que é modular e repetido: paredes, pisos, espiral, estantes, sebes, canteiros e provas simples. Essas peças precisam de medida exata e de nós com nome (`boca`, `lugar_livro_N`).

## Como (provar uma peça antes do lote)
1. **Pedido:** imagem de referência (crop do conceito ou da captura da Forge) e image-to-3D, com o alvo de polígonos baixo (low-poly, ~1–3 mil triângulos para prop). O modelo e a versão ficam fixos no pedido.
2. **Baixar na hora.** O Meshy apaga o resultado em 3 dias. Nunca guardar o link.
3. **Retexturizar (o nosso passo):**
   - jogar fora a textura do Meshy;
   - refazer o UV em ilhas grandes;
   - pintar com a paleta do cenário (A3 / A3t) em textura pequena (64–128 px, filtro nearest), com pixels grandes iguais aos da Forge;
   - aplicar o mesmo sombreado de borda.
4. **Medir** com o `asset-kit check`: escala real, origem no chão e nós com nome acrescentados no Blender.
5. **Pôr no jogo, com luz de jogo, ao lado de uma peça da Forge.** Se não parecer do mesmo jogo, a rota para e o motivo fica escrito aqui.
6. **Só então** pedir o lote.

## Custo
- Toda chamada entra no `custo.md` **antes** de rodar, com o ID do job (créditos da promoção).
- Referência: ~30 créditos por image-to-3D com textura e ~5 por remesh.
- Teto: o que o dono definir para a promoção. Até ele dizer, uma peça de prova e depois o pedido de lote ao dono com o custo.
- Job que dá timeout é consultado pelo ID, nunca reenviado.

## Situação
- 24/11: o Meshy está aberto no navegador interno, logado, com ~1.300 créditos. **O dono liberou gerar sem pedir.**
- Na interface, o caminho é: Imagem → Nano Banana Pro (prompt "low-poly stylized game prop... plain white background"), depois "Imagem para 3D" com Topologia inteligente (Meshy T2.5), 2.000 polígonos e Textura desligada. Baixe em **glb**. O arquivo cai em `~/Downloads`.
- **Prova 1, o telescópio:** a malha está em `game/assets/modelos/torre/meshy/fonte/telescopio_meshy.glb` (1.990 triângulos, sem UV, sem material). A retexturização A3t está com a frente de arte. Falta o veredito no jogo.
- **fal:** fora por enquanto. O Meshy já faz as imagens de referência. Volta a ser útil nos retratos e painéis de mangá (D028) e no trailer.
- **Prova 1, veredito (24/11, frente de arte): parece do mesmo jogo.** Ao lado do telescópio da Forge, da estante curva e do sino, com luz de noite no lineup, a densidade de pixel, as rampas e o filete batem. `game/assets/modelos/torre/meshy/telescopio.glb` (2,55 × 2,48 × 1,08 m). Capturas em `conceito/rodadas/torre/meshy/`. Falta o dono ver.
- **Como a forma do Meshy entra na Forge** (sem Blender): `scripts/meshy_glb.py` lê o GLB (só posições e triângulos), `scripts/meshy_geo.py` escala para a altura da peça da Forge, põe a base no chão, separa as partes conexas com nome e pinta com `torre_pinta.py` (receita `tm_telescopio`). A malha do Meshy se cruza e tem vértices em leque; o importador divide essas faces em elementos extras (`tubo_x1`...) sem mudar a forma. Peça nova: uma função de nomes em `meshy_geo.py` + uma linha `tm_*` no `torre_gen.py`.
- Cuidado visto na prova: latão em massa grande grita; o corpo do tubo foi um tom abaixo e só os aros ficam no tom claro. A UV sai em muitas ilhas (446), mas os pixels continuam do tamanho da Forge.
- **Lote Meshy 2 (24/11, frente de arte)**, retexturizado e posto em `game/assets/modelos/torre/meshy/`. Lineups de noite Forge × Meshy em `conceito/rodadas/torre/meshy/lineup_noite_forge_x_meshy_{plantas,props,lab}.png`. O dono ainda não viu.
  - **Fica o Meshy:** planta_a, planta_c, planta_d, alambique, caldeirao, erva_daninha.
  - **Volta para a Forge** (o GLB do Meshy fica na pasta, sem uso):
    - **planta_b:** as frondes finas viram uma pilha listrada à noite. Ficou com 1,8 m de largura, contra 1,15 m na Forge. A da Forge lê melhor.
    - **planta_e:** a malha Alto Detalhe, reduzida, ainda tem 2,7 mil triângulos e 80 retalhos. Vira uma bola escura com ruído, sem forma de novelo.
    - **muda_fora:** o torrão do Meshy parece um vaso. A prova precisa ler "fora do vaso".
    - **folhas_abertas:** saiu como uma folha só, em arco vazio, que não encaixa no canteiro de 90° (7 folhas em volta).
  - **Malhas "Alto Detalhe":** passam antes por `scripts/meshy_reduz.py` no Blender 5.2, com colapso repetido até ~1.200–1.800 triângulos (ficam em `fonte/reduzido/`). O importador `meshy_geo.py` divide arestas não-variedade e faces com a volta trocada em retalhos, sem mudar a forma. Para a próxima, prefira "Topologia inteligente".
