# Crítica de jogabilidade r1: greybox do Frame & Deny (22/11)

Crítico isolado. Rodei 5 cenários novos (`game/lab/scenarios/critico_*.json`), com logs em `critica-r1-logs/`. **Ainda não jogado por uma pessoa.**

## Veredito previsto por pergunta do portão
| Pergunta | Previsão | Motivo |
|---|---|---|
| Verbo gostoso sozinho? | **Sim** para esfregar e martelar; **não** para pegar no primeiro contato | O feedback cumpre o FEEL; o clique curto larga o resto (F3) |
| Objetivo claro em 30 s? | **Parcial** | Nada diz "o que você some vira seu"; a única dica é o sino (F4) |
| Decisão a cada poucos segundos? | **Não** | Dá tempo de limpar tudo; não há o que priorizar (F1) |
| Vontade de jogar de novo? | **Risco alto** | A cota não ameaça e a árvore inteira se compra na 1ª semana (F2) |
| Frustração não intencional? | **Sim** | Clique que larga, flick que desvia, bolsa negativa (F3, F4) |

**Resumo:** os verbos e a recompensa imediata estão prontos. Falta a pressão, e sem ela a dopamina acaba no 2º contrato. Quase tudo se conserta no `feel.gd` e numa regra de entrada. Recomendo F1 a F3 **antes** de o dono jogar (o playtest de 20/11 reprovou por "chato").

## Os 5 problemas, por impacto

### F1. O relógio não ameaça (CONFIRMADO)
**Evidência:** o robô `critico_limpa_tudo` limpou o P muito antes do fim de um contrato de **150 s**:
- seed 7: 12 de 13 provas em 24 s;
- seed 8: tudo em 50 s;
- seed 9: tudo em 56 s, mesmo preso na bigorna.

No G dragão, foram 22 provas em 48 s, com 270 s disponíveis. Uma pessoa 2–3× mais lenta ainda folga.

**Consequências:**
- A meta "deixar 10–25% no laudo" (GDD §9) fica impossível.
- A goteira é fechada aos 11 s e nunca pinga.
- Os últimos 30 s não acontecem.
- O bônus de pressa leva a comissão acima do pedido: 378 contra 276.

**Correção:** `tempo_P` 70, `tempo_M` 100, `tempo_G` 130 e `pressa_por_s` 0,5. O dono afina no F1 até sobrar de 1 a 3 provas no P.

### F2. A semana e a árvore não seguram (CONFIRMADO, aritmética)
**Evidência:**
- Uma limpeza completa rende P ≈ 380, M ≈ 420 e G ≈ 440: **~1.250 contra a cota de 450**.
- Com 40% limpo, o jogador já é promovido, e "demitido" só ameaça na semana 4 ou 5.
- Os 6 nós custam **1.170** no total e saem todos na 1ª semana (meta: 4–6).

**Correção:**
- Cota = 65% da soma dos pedidos da semana (~800), recalibrada depois do F1.
- Promovido guarda só o que passou da cota mais 25%; ou os custos dos nós ×3.

### F3. Pegar exige segurar, e o flick desvia (CONFIRMADO)
**Evidência:**
- `critico_clique_curto` (seeds 7 e 9): o clique de 0,1 s pega e larga na hora (`jogador.gd`, `_soltar_botao`). O clique direito na fornalha não faz nada. O GDD §5 diz "clicar para pegar", e a mira mostra só "grab".
- `critico_flick`: na seed 7, só 2 de 6 arremessos entraram, contra 100% pelo clique direito. A direção soma `lado.normalized() * 0.6`, o que dá ~31° para o lado do giro, fora do cone de 12°.

**Correção:**
- Clique alterna: pega e, no próximo clique, arremessa para a mira.
- Peso lateral de 0,6 para 0,15.

### F4. O primeiro minuto ensina o sino, e não o objetivo (CONFIRMADO)
**Evidência:**
- A única dica fixa é "hold E: ring the bell" (`hud.gd:97`, capturas 03 e 03d). Tocar o sino no segundo 1 dá comissão 0 (`critico_sino_ja`); o CR-01 funciona.
- "Claim" aparece em fonte 9, sem ligação visível com a bolsa.
- Nada aponta a fornalha como o ralo.
- No `ocioso`, a bolsa mostra **−105** quando as provas crescem.
- O dano na parede fica escuro (03c).

**Correção:**
- No contrato: "Cada prova que some sai do pedido e vai pro seu bolso."
- Nos 20 s iniciais, a dica vira "esfregue o verde · restos na fornalha"; o sino só aparece com 60% limpo.
- Mira sobre um resto: "pegar → fornalha".
- Bolsa nunca abaixo de 0 e emissão leve no dano.

### F5. Cláusulas e nós sem peso (RISCO, decorre do F1)
**Evidência:** Seguro do Seguro, Gato, Corvo e Chá agem sobre provas que sobram ou tempo que falta, e hoje nada sobra nem falta (`restantes=0` nos laudos de limpeza total). A escolha da carta vira enfeite.

**Correção:** vem com o F1. A carta pode mostrar o efeito no último contrato ("teria salvo 37").

## O que NÃO mexer
- **Números dos verbos:**
  - mancha fecha em 0,7–2,2 s;
  - resto em 0,55–0,95 s;
  - dano em 0,70 s, com perfeito a 0,35 s;
  - primeira moeda em 2,3–2,9 s (meta: 10 s).
- Ding a 96%, moedas em arco, hitstop do martelo e do carimbo.
- Laudo com o lugar de cada prova esquecida: resolve a caça ao 1% do vídeo do Magma.
- Regras fixas da gota (20 s) e da brasa (30 s), confirmadas no `ocioso`.
- Contrato com 3 números, clique direito garantido, CR-01, seed determinístico e R para reiniciar.

## O que só uma pessoa jogando pode dizer
1. Em quantos segundos uma mão humana limpa o P? É o número que calibra F1 e F2.
2. Esfregar com a câmera travada é gostoso ou parece prisão?
3. O arroto da fornalha dá vontade de jogar mais uma coisa no fogo?
4. O motivo bobo faz rir?
5. Depois do laudo, ela quer o próximo contrato?
6. Ela explica sozinha de onde saiu a comissão?
