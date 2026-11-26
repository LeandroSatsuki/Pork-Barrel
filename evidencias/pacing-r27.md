# Pacing r27: comissão, Banco de Horas e Plano de Carreira (antes × depois)

Ferramenta: `tools/pacing_r27.mjs` (cópia do pacing-sim com duas moedas e a cota da semana) e `tools/gerar_pacing_r27.py`, que gera as configs e roda. Saída em `evidencias/pacing-r27/{antes,depois}.{json,md}`. São 40 sementes por perfil, com escolha de cenário proporcional (r26).

**Calibração (robô r26):**
- comissão média de 700 coroas por contrato;
- pressa média de 15 coroas;
- laudo limpo em 17 dos 27 contratos, com sobra de ~30 s.

O mediano (habilidade 0,55, como o robô no `economia.json`) ganha 55% da comissão do robô, fecha o laudo limpo em 30% dos contratos, sobra 15 s e cumpre ~6 h de metas por contrato. O rápido faz ~11 h de metas.

## Valores escolhidos (`feel.gd`)
- **Banco de Horas:** 0,5 h por segundo que sobra, só com laudo limpo (≥ 80%), com teto de **15 h por turno**.
- **Árvore em horas:** 0,045 h por coroa do preço antigo, 303 h no total.
  - Lábia: Lupa 9, Gato 14, Relógio 20, Letra 27, Carimbo 36, Duplo 50.
  - Escritório: Café 7, Rato 14, Juninho 20, Corvo 27, Primo 34, Lareira 45.
- **Metas do Coach** (alvo, prêmio em h):
  - manchas 500/200, restos 300/240, pregos 1000/200, guardados 300/180;
  - queimados 100/200, salvados 50/200, consertos 60/120.
  - Cada unidade paga prêmio ÷ alvo, e triplicar o alvo não muda essa taxa.
- **Cota:** de 0,65 para **0,64** da soma dos pedidos. A pressa saiu da comissão, e o mediano voltaria a perder a semana 2.

## Resultado
| | Mediano | Rápido |
|---|---|---|
| **Antes (r26):** tudo em coroas; fim de tudo | contrato 20,9 (semana 7) | contrato 12,0 |
| **Depois:** Plano de Carreira (horas) acaba em | contrato **26,9** (semana 9) ✔ meta 24–30 | contrato 12,3 |
| **Depois:** Venda da Edna (coroas) acaba em | contrato **10,7** | contrato 6,2 |
| **Cota:** semanas seguidas fechadas desde a 1ª | antes 2,48 → depois **2,85** ✔ | 9,95 → 9,90 |

**Respostas às perguntas do r27:**
1. **A cota ainda fecha para o mediano?** Sim, com a cota em 0,64: ele fecha em média 2,85 semanas seguidas (antes, 2,48). Com 0,65, cairia para 2,42.
2. **As coroas sobram ou faltam na Edna?** **Sobram, e muito.** Com os preços de hoje (5.150 coroas no total), o mediano compra tudo da Edna no contrato 10,7 e depois só acumula: são ~14 mil coroas paradas no contrato 30. Antes, a árvore também comia coroas (6.700). O jogo precisa de outro sumidouro de coroas, ou de preços maiores na Edna. Exemplos: o Achados e Perdidos da D051 (guardar o salvado custa cota), reformas ou o caderninho.
3. **As horas sobram antes da semana 8?** **Para o mediano, não:** a árvore acaba no contrato ~27 (semana 9). **Para o rápido, sim:** acaba no contrato ~12 (semana 4). É a mesma distância de habilidade das coroas: o rápido faz mais sobra e mais metas.
4. **O ritmo de 24–30 contratos para o mediano** continua: 26,9.

O modelo continua sendo hipótese: os efeitos dos nós e das ferramentas sobre a comissão e o comportamento do mediano não foram medidos com pessoas.
