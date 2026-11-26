# Handoff r33: os outros quatro cenários (26/11)

**Estado: BUILD r33 na 8124 (`index.pck?v=9888804d80`, conferido com curl e `--main-pack`). Ainda não jogado por uma pessoa.**

## Feito (programador)
- **r32c (Porto):**
  - praça com a calçada da rua, sem emenda;
  - quina sudeste do P com janela e parede de maresia;
  - limo dessaturado;
  - fumaça meia-transparente que deriva;
  - miolo da chama mais baixo.
- **Mansão:**
  - **M1:** o mundo continua além do portão (calçamento e casario de noite).
  - **M5:** o andar de cima tem teto.
  - O parquet novo cobre a `laje_cima`.
  - A divisória da galeria tem papel de parede.
- **Moinho:** os lintéis dos arcos do canal são o módulo de parede alta.
- **Forja:**
  - a causa do "conserto do armário que falha" estava no roteiro do robô, não no jogo; ganhou um bloco de folga;
  - M de volta a 70–85%.

## Robô (0 erros nos 5)
| | Dragão | Roubo | Slime |
|---|---|---|---|
| Porto P | 79,7 | 76,8 | 74,4 |
| Porto M | 83,8 | 81,7 | 71,1 |
| Mansão P | 75,2 | 80,4 | 79,4 |
| Mansão M | 84,7 | 77,1 | 74,3 |
| Forja P | 69,7 | 79,0 | 76,2 |
| Forja M | 76,6 | 76,3 | 78,0 |
| Forja G | 66,7 (7 abertas) | 61,3 | 83,1 (3 abertas) |
| Moinho P | 66,6 | 73,4 | 63,1 |
| Moinho M | 56,4 | 60,4 | 59,6 |
| Moinho G | 100 (relógio, 0 abertas) | 85,5 | 88,9 |
| Torre P | 69,5 (4) | 77,5 (4) | 54,4 (3) |
| Torre M | 83,6 (4) | 74,6 (2) | 70,3 |
| Torre G | 100 (5) | 61,3 (5) | 78,6 (2) |

Os números entre parênteses são provas abertas. Logs em `evidencias/greybox/r33-*`.

## Aberto
- **Para a arte, já encaminhado pelo coordenador:**
  - Mansão: M2 (ala da cozinha por fora: falta o módulo de fachada), M4 (água da pia), M7 (danos trocados);
  - Moinho: O2 (mezanino e tremonha), O5 (falta o telhado da casa);
  - Forja: F1 e F2;
  - Torre: T1, T2 e T3.
- **Não conferi:**
  - Mansão M3 (painel bege na cozinha) e M6 (teto da cozinha): o código já monta `porta_onda_100` e `teto_2x2`, mas não capturei esses ângulos.
  - Moinho O4: o "painel marrom junto ao canal" não identifiquei.
  - Forja F3: o cubo cinza perto da carroça não investiguei.
- **Moinho O3:** os painéis claros do salão são a parede caiada do lote 2 (`parede_alta_cal`), uma escolha de arte. Não mexi.
- **Robô:**
  - a Forja dragão G ainda deixa 7 abertas (brasas e manchas; o armário agora é consertado);
  - a Torre deixa abertas como no r31.
- Próximo: montar os relatórios `conceito/rodadas/<cenario>/r-placeholder/RELATORIO-ARTE.md` quando chegarem.
