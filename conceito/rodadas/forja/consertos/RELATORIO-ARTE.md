# Consertos vivos da Forja (D049): arte para o programador (25/11)

Os GLB estão em `game/assets/modelos/consertos/`, no traço A3 da Forja, em madeira e ferro.
- **Estados:** cada GLB traz os 2 estados como nós irmãos, `estado_estragado` e `estado_consertado`. Alterne `visible` entre os dois.
- **Partes comuns:** o que vale nos 2 estados (placa da tocha, caixa do armário, prateleiras retas) fica fora deles, direto na raiz.
- **Unidades:** os nós estão em metros, no espaço da peça.

Capturas de noite com os 2 estados lado a lado (estragado à esquerda, consertado à direita):
- `lineup_noite_estragado_x_consertado.png`;
- `lineup_noite_tocha_perto.png`.

| GLB | Medida (os 2 estados juntos) | Pivô |
|---|---|---|
| `tocha_parede` | 0,20×1,09×0,51 | centro da base da placa, na parede, frente +Z. Vai com a base da placa a ~1,4 m do chão |
| `armario_ferramentas` | 1,21×1,66×1,91 (a porta caída e as portas abertas aumentam a profundidade; a caixa tem 1,0×1,66×0,4) | centro da base, na face de trás, frente +Z |
| `quadro` | 0,60×0,47×0,05 | no prego (centro de cima da moldura), na parede, frente +Z. O quadro fica para baixo do prego |

## Nós
- **tocha_parede:**
  - `prego_0` (0; 0,05; 0,03) e `prego_1` (0; 0,25; 0,03), na placa: o ponto do conserto.
  - `chama` (0; 0,875; 0,21), dentro do `estado_consertado`: o centro do fogo.
- **armario_ferramentas:**
  - `lugar_ferramenta_1..3` (−0,31 / 0 / 0,31; 0,50; 0,21) e `lugar_ferramenta_4..6` (−0,31 / 0 / 0,31; 0,90; 0,21). São as prateleiras de baixo e do meio, e valem só no consertado.
  - `prego_0` e `prego_1` (−0,55; 0,375 e 1,25; 0,40): as dobradiças da esquerda.
  - `prego_2` (0; 0,90; 0,375): a prateleira do meio.
- **quadro:** `prego_0` (0; 0; 0,02).

## Os estados
- **Tocha:**
  - estragada: torta 25° no copo, apagada, com a cabeça carbonizada e um ou dois pixels de brasa;
  - consertada: em pé, com a chama em 3 camadas (miolo claro, laranja em cima). **Ponha material emissivo nas malhas `chama_0..2`** (D049: sem luz omni nova).
- **Armário:**
  - quebrado: a porta esquerda caída no chão à frente, a direita torta e a prateleira do meio caída em diagonal. Não guarda nada (sem lugares);
  - consertado: as 2 portas abertas nas dobradiças, a prateleira do meio no lugar e os 6 lugares de ferramenta.
- **Quadro:**
  - torto: 14° no prego;
  - reto: alinhado.
  - A tela é a forja à noite: boca acesa e bigorna em silhueta.

## Pontos fracos (1 volta de crítica, lineup de noite)
- A chama acesa é um bloco de 3 cilindros. Lê como fogo pela cor, mas é dura. Se o dono pedir mais vida, a saída é animar a escala ou trocar por partícula pequena.
- A placa de ferro da tocha é lilás claro, como o ferro da Forja. Está coerente com a bigorna, mas chama a atenção na parede escura.
- O desenho da tela do quadro é simples. De longe, só se lê "quadro com luz laranja".
