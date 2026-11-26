# Identidade visual, rodada 2 (D054/D062): Moinho lote 2 e Torre lote A (frente de arte, 25/11)

**O que vale como antes e depois:**
- **Antes:** as capturas do r26 (`evidencias/greybox/r26_moinho_*.png`). O celeiro vem da captura do estudo.
- **Depois:** `capturar.ps1`, nas mesmas posições, depois de `godot --headless --import`. Os PNG do estudo foram restaurados.
- **Medidas:** `../rodada1/medir_rodada1.py`.
- **Escopo:** só textura e GLB. Nenhum script do jogo foi editado.

## Moinho no jogo
`1_moinho_casa_da_roda.png`, `2_moinho_meio.png`, `3_moinho_celeiro.png`

| Captura | blocos agitados % (alvo ≤ 40) | frio % (alvo ≥ 8) | calmos % | massas/textura | arco 90 % | L* p50 |
|---|---|---|---|---|---|---|
| Casa da Roda, r26 | 45,4 | 4,5 | 20,3 | 1,45 | 94,8 | 45,4 |
| **Casa da Roda, depois** | **29,9** ✔ | **19,1** ✔ | 33,2 | 2,37 | **80,2** ✔ (era ✘ > 90) | 39,9 |
| Meio, r26 | 52,6 | 3,5 | 17,6 | 1,64 | 94,6 | 45,7 |
| **Meio, depois** | **40,5** (no limite) | **15,0** ✔ | 24,4 | 2,04 | 83,1 ✔ | 37,3 |
| Celeiro, estudo | 75,9 | 0,7 | 6,7 | 1,69 | 98,2 | 50,8 |
| **Celeiro, depois** | 43,9 | 6,5 | 22,6 | 2,64 | 90,9 | 39,1 |

O que mudou, em ordem:
1. **Caibros e vigas (D062):**
   - nova rampa `madeira_velha`, quase carvão, para as vigas do teto, a viga de cima das paredes, o pilar e a coluna alta;
   - as tábuas do teto ficam claras entre eles.
   - A estrutura lê como estrutura, e a sala deixou de ser uma caixa de madeira.
2. **Travessas em X:**
   - o X ficou só na variante `c` da parede do kit (antes, todas as variantes tinham X);
   - no enxaimel que sobrou, o vermelho saiu: agora é um tom abaixo do enchimento.
3. **Canal:**
   - pedra fria nova (`pedra_fria`, L* ≤ 35), com blocos 2× mais compridos e junta rasa;
   - sem os pingos de farinha no meio-fio.
   - É a maior fonte de frio (I2) e de calma.
4. **Base de pedra:** o rodapé das paredes, a base do pilar e da coluna e o peitoril usam a mesma `pedra_fria`, que fica a mais de 15 L* da madeira (I7).
5. **Mezanino, travessia, guarda-corpo e escada:** o veio por tábua virou massas largas.
6. **Ferragens:**
   - o cubo da engrenagem grande virou ferro;
   - o eixo horizontal ganhou cintas de ferro;
   - a polia nova está na lista abaixo.

**Ainda pendente:**
- o Meio está em 40,5% (o alvo é ≤ 40);
- o celeiro está em 44% de agitados e 6,5% de frio. Lá dominam os sacos, o feno e o carrinho do lote 6, que não é meu; o pano azul (abaixo) é o que vai puxar o frio quando for montado.

## Peças novas: onde entram (o programador monta)
Lineups: `moinho_pecas_novas_lineup.png` (dia) e `torre_loteA_lineup_noite.png`. Medidas em `medidas.json`.

| GLB | Medida (m) | Pivô | Onde entra |
|---|---|---|---|
| `moinho/r2/parede_alta_cal.glb` | 2,00×4,20×0,30 | igual ao da `parede_alta` (canto inferior, frente +Z) | Troca a `parede_alta` **na parede comprida do lado leste**, onde bate o sol (de 3 a 5 módulos seguidos). Cal suja embaixo que clareia subindo, só os postes verticais, sem X |
| `moinho/r2/sacos_pilha.glb` | 2,35×0,78×0,44 | centro da base, frente +Z | Contra a parede escura do fundo da Casa da Roda, ao lado da moenda (massa clara de descanso, I4). Creme com carimbo azul, nunca branco (o branco é da prova) |
| `moinho/r2/cortina_azul.glb` | 1,30×1,90 (de y 0,30 a 2,20)×0,07 | centro da base do vão, frente +Z | No vão da porta do celeiro (1,0×2,1), a 5 cm para dentro. É o acento azul (I1) |
| `moinho/r2/bandeirolas.glb` | 3,00×0,29×0,01 | meio da corda (o topo das bandeiras) | Embaixo de uma viga do teto, ao longo da viga, a ~0,3 m da face de baixo. 1 ou 2 fileiras |
| `moinho/r2/polia_corrente.glb` | 0,40×1,64×0,15 | o ponto de prender (topo), a peça desce 1,64 m | Pendurada numa viga, acima da tremonha ou da moenda |
| `torre/vela_parede.glb` | 0,56×0,48×0,24 | centro da base da placa, na parede, frente +Z | De 4 a 6 entre as janelas do térreo, a 1,5 m, e na espiral. Gire a frente +Z para o eixo da torre. Nós `chama_0_no` (−0,225; 0,40; 0,19), `chama_1_no` (0; 0,45; 0,19) e `chama_2_no` (0,225; 0,40; 0,19). Ponha emissivo nas malhas `chama_0..2` |
| `torre/estandarte.glb` | 1,26×3,04×0,07 (desce 3 m do varão) | meio do varão | No vão do poço, visível de todos os andares: varão a ~7,8 m, entre o laboratório e o terraço, fora da coluna da poeira. Se atrapalhar a queda no poço, vai para a parede, em θ 270, r 4,4, com a frente para o eixo |
| `torre/tapete_poco.glb` | 4,80×0,02×4,80 (anel de r 1,4 a 2,4) | eixo do poço, no chão | Térreo, em (0; 0; 0), em volta do poço (o poço tem r 1,33). Não cobre área de prova além do anel |
| `torre/anfora.glb` | 0,47×0,70×0,45 | centro da base | No lugar do caixote da Forja no térreo. O barril vira o `bau_ferro.glb` (r3, já entregue) |

## Depende do programador
1. **Montar as peças da tabela acima.**
2. **Velas da Torre:**
   - emissivo nas malhas `chama_*` (cor `#ffb83a`, energia ~2), sem omni nova;
   - se quiser a poça âmbar, **uma** OmniLight3D por andar (energia 0,6, alcance 2,5 m, sem sombra) no candelabro mais central, e não uma por vela.
3. **Da rodada 1, ainda vale:**
   - ambiente do Moinho de 0,55 para ~0,35, mais frio;
   - água do canal `#3a7e88` com brilho `#68b4b8`;
   - ligar o céu da Torre (`ceu_estrelas.png`, energia ~0,6).
   - O ambiente mais frio é o que deve levar o Meio abaixo de 40% e o celeiro acima de 8% de frio.

## Crítica (1 volta, lineup)
- **Tapete:** saía com raios de emenda entre os setores. Corrigi: ele passou a usar a pintura de arquitetura, sem contorno nas emendas.
- **Parede caiada:** as massas aparecem como manchas redondas grandes. Leem como cal manchada; se o dono achar que é "mancha de água", troco por faixas horizontais.
- **Polia e ferragens:** saem lilás, o ferro do A3. São escuras o bastante para ancorar o valor, mas não são preto.
- **Velas:** de noite, a cera sai azulada. A chama acesa depende do emissivo.

## DEVLOG
- **Moinho, caibros (D062):** vigas, caibros, pilares e a viga das paredes em madeira velha quase carvão, com o teto claro entre eles. A estrutura lê como estrutura.
- **Moinho, paredes e canal (D054):** X só na variante c, enxaimel um tom abaixo do enchimento, canal e base em pedra fria de blocos longos. Agitados da Casa da Roda: 45% → 30%; frio: 4,5% → 19%.
- **Moinho, peças novas (D054):** parede caiada (leste), pilha de sacos creme com carimbo azul, cortina azul no celeiro, bandeirolas e polia de ferro com corrente; cintas de ferro no eixo e na engrenagem.
- **Torre, lote A (D054):** candelabro de parede de latão com 3 velas, estandarte índigo com a lua dourada, tapete bordô com borda de latão em volta do poço e ânfora no lugar do caixote. Enfeite quente; ciano e magenta ficam com a magia.
