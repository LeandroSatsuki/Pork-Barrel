# Reauditoria curta do Porto — r32b

Crítico de arte isolado, 26/11/2026. Não editei o jogo. Antes: r31b 52/100, r32 72/100.

## Como foi feito

- **Alvo:** `game/build/web/index.pck` de 07:05, nativo com `--main-pack`; o log imprime `BUILD r32b`.
- **Capturas minhas:** prefixo `b_*` em `evidencias/auditoria-placeholder/`. Folhas: `_s_danos.png`, `_s_fogo.png`, `_s_borda.png`, `_s_resto.png`, `_s_zoom.png`.
- Contratos: M dragão (seed 2) e P slime (seed 1); cheia e baixa (`--lab-mare-t0=24`); `--lab-vitrine-danos` com e sem `--lab-consertar-tudo`.
- Fogo: 6 quadros seguidos de 0,1 s (`b_fogo_0_s0..s5`, `b_fogo_b_0_s0..s5`, `b_fogo_longe_0_s0..s5`).
- **Limites:** 0,5 s de sequência mostra que a chama muda de forma, não o ritmo dela. A grade da varanda não conferi de novo. Só o Porto.

## 1. As 5 parciais e os 4 novos

| nº | Item | r32b | Captura | O que sobra |
|---|---|---|---|---|
| P04 | Parede leste por fora | **Parcial** | `b_leste_0`, `b_leste_1`, `b_lesteP_0`, `b_lesteP_2` | No M ganhou óculo com cruz, limo e rodapé: passa. **No P continua um pano cinza-pardo liso de 6 m**, só com rodapé e um tufo de limo na quina. Grav. 2 |
| P18 / N1 | Coca | **Fechada** | `b_K_1`, `b_K_3`, `b_Kb_1`, `b_Kb_3` | Casco, proa e mastros com cabos: lê como barco. Na baixa fica encalhada na areia, e convence |
| P23 | Danos com peça da Forja | **Fechada** | `b_vd1_0..4`, `b_vd2_0..2`, `b_vc1_0..4`, `b_vc2_0..2` | Os 7 têm peça do Porto (`dano_banca`, `_barril`, `_arca`, `_cofre_alfandega`, `_tabua`, `_portinhola`, `_estrado`). Consertar troca o estado (conferi pela comissão 0 → 240 e pela portinhola aprumada); nas peças de chão a diferença é discreta |
| P24 | Lampião estragado "torto" | **Fechada** | `b_vd3_0` × `b_vc3_0` | Estragado: reto no suporte, apagado e escuro. Consertado: aceso, amarelo. Lê "apagado/aceso", não "mal pendurado" |
| P29 | Vala e degrau do baixio retos | **Fechada** | `b_carr_b_1`, `b_carr_b_2`, `b_Kb_2` | Pedras quebram a borda da vala e a ponta leste. O retângulo ainda existe por baixo, mas não lê |
| N2 | Fila de bolas brancas | **Fechada** | `b_borda_0`, `b_borda_b_0`, `b_carr_1`, `b_var_b_3` | Ver §2 |
| N3 | Pontilhado amarelo na carreira | **Fechada** | `b_fogo_0_s0`, `b_carr_0` | Sumiu; ficou a mancha de maresia verde-escura |
| N5 | Praça e casario | **Parcial** | `b_rua_1` (cheio em `_s_zoom`), `b_rua_0`, `b_rua_2`, `b_rua_3` | Casario em duas profundidades e alturas, com toldo, banco, carroça e caixotes: **lê como cidade**. O moiré saiu. Mas o chão entre a rua e as casas virou **um plano creme liso, com uma emenda reta de dois tons** no meio. Grav. 2 |

## 2. Borda (D070)

- **Não lê mais "Minecraft" nem "fila de bolas".** Nas duas marés as pedras são escuras, com musgo, de tamanhos diferentes, soltas ou em grupos de 2–4, com vãos entre elas (`b_borda_0`, `b_borda_b_0`, `b_borda_b_1`, `b_carr_1`, `b_carr_b_3`, `b_var_1`, `b_var_b_1`).
- **A fileira cerrada de pedras claras de `_f_r32b_n_fogo_3quadros.png` não está no pck.** Refiz o mesmo ângulo, na baixa, atrás da caldeira (`b_fogo_b_0_s0`, cheio em `_s_zoom`): pedras escuras e espaçadas. Aquela folha do programador é de um build anterior à troca das pedras; não é peça antiga sobrando nem as novas enfileiradas.
- A espuma em "engrenagem" do r32 não apareceu.

## 3. Fogo e fumaça

- **Lê como fogo.** Na baixa as duas folhas mudam de forma a cada quadro e lambem o tacho (`b_fogo_b_0_s0..s5`); de longe é uma labareda laranja pequena e viva (`b_fogo_longe_0_s0..s5`). Na cheia a chama fica baixa dentro do braseiro, como pedido (`b_fogo_0_s0..s5`).
- Ressalva, grav. 3: de muito perto e de cima o miolo estoura para amarelo-branco e as folhas mostram que são planas (`b_carr_b_0`, `b_carr_b_4`).
- **Fumaça:** a branca da cheia lê como vapor. **A escura da baixa, de longe, lê como uma coluna de cruzes empilhadas, quase um mastro** (`b_fogo_longe_0_s0`). Grav. 2: está opaca e recortada demais.

## 4. Limo verde

- Nas pedras: não grita; escurece junto com a pedra.
- Na parede leste e no rodapé: é o verde mais saturado da cena e chama o olho na quina do cais (`b_leste_0`, `b_rua_5`). Pouca área; grav. 3. Baixar a saturação um degrau resolve.

## 5. Regressões novas

- Só o chão liso da praça com a emenda (N5).
- Na vitrine o estrado nasce atravessado no vão do portão (`b_vd2_1`). É da flag de laboratório; em contrato normal não vi.
- Nada do que estava fechado no r32 reabriu nos ângulos que repeti (`b_geral_0..4`, `b_cais_0..3`).

## 6. Nota e veredito

| Critério | Peso | r32 | r32b |
|---|---|---|---|
| Silhueta e leitura | 20 | 8 | 8,5 |
| Harmonia com o mundo | 20 | 7 | 8 |
| Resolução e texel | 15 | 7 | 7,5 |
| Detalhe e acabamento | 15 | 6,5 | 8 |
| Época e material | 10 | 7 | 8,5 |
| Função no jogo | 10 | 7,5 | 8,5 |
| Fidelidade à referência | 10 | 7 | 8 |
| **Total** | | **72** | **81** |

Pelo corte de 85 ainda é reprovado, por 4 pontos.

**Dá para o dono avaliar o Porto agora? Sim.** Não sobrou nada que leia como placeholder na primeira volta. O que ele pode notar, em ordem:

1. Chão da praça liso com emenda reta (PROG: estender a calçada ou textura de terra; ARTE se faltar peça).
2. Fumaça escura da baixa como coluna de cruzes (ARTE: quadros; PROG: alpha e tamanho).
3. Parede leste do P lisa (PROG: mesma vestimenta do M).
4. Limo da parede saturado e miolo da chama estourado (ajuste de valor).

Os itens 1 a 3 valem os 4 pontos que faltam.
