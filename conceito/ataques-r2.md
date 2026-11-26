# Ataques r2: cada ataque dá uma escolha de gesto (D055)

Proposta do `game-designer`, 25/11/2026. Refaz o §2 e o §4 do `ataques-r1.md` depois da `critica-ataques-r1.md`.
Estado: **proposta, ainda não criticada por revisor isolado, nada executado.** Todo número é inicial e vem de conta sobre os tempos de gesto do r1 §1.2, não de partida medida. Nada aqui muda GDD, FEEL nem dados; o que o dono aprovar vira o CR-06.
Lido: `ataques-r1.md`, `critica-ataques-r1.md`, D055–D062, `FEEL.md`, `gerador.gd`, `feel.gd`, `jogo.gd` (maleta), `pacing-r26.md`. Não lido: `reserva/`, `frame-and-deny-proto`.

## 0. Duas hipóteses de coordenação (o dono ainda não respondeu)
| | Hipótese | Se o dono disser o contrário |
|---|---|---|
| **H1** | O ataque deixa o contrato **diferente, não mais difícil no total**: pesa num verbo e alivia outro. A dificuldade vem do tamanho P/M/G | As frações de alívio do §1 voltam a 1,0 e a regra passa a ser custo puro |
| **H2** | O Roubo ganha uma **ferramenta de guardar** na loja, que ocupa vaga da maleta (§5) | O Roubo fica com carga e linha, sem regra (a regra do §4 perde o par) |

## Resumo
1. As três regras têm agora a mesma forma: **um objeto do ataque com duas respostas, e cada resposta tem um custo que se vê**. Nenhuma é "faça X antes".
2. **Slime, Grudado:** esfregar a poça (lento, limpo) ou **arrancar** (rápido, espirra 2 pedaços de gosma para jogar fora).
3. **Dragão, Ainda Quente:** a brasa assa a fuligem em volta, mas **é fogo**: queima a escama ali mesmo. Apagar passa a custar 1,5 s. Afogar a brasa ou conviver com ela.
4. **Roubo, Gaveta Fechada** (o Trocado saiu): cada objeto vai ao lugar certo (longe, sem prego) ou é **enfiado na gaveta arrombada** (perto, +1 prego para fechar; só conta depois de pregada).
5. Contagens em **fração** do que sobra depois da densidade do cenário, com mínimo 1.
6. Par de build: Dragão ↔ Esfregão, Slime ↔ Balde, Roubo ↔ ferramenta de guardar. Com 3 opcionais para 2 vagas, a maleta vira escolha pela primeira vez (hoje são 2 para 2).
7. Vai ao próximo build **só o Grudado**: ~1,5 dia. Os três juntos, com a ferramenta nova e a medição: 8 a 9 dias dos 23.

---

## 1. Carga em fração (crítica F4)
Ordem da conta no gerador: kit de hoje → `_dens` do cenário → **fração do ataque** → arredonda, mínimo 1 (0 continua 0). A regra do ataque se aplica sobre esse resultado. Provas que o cenário soma (cartas, lentes, livro-selo, grãos) nunca entram na regra.

| Verbo | Dragão | Slime | Roubo |
|---|---|---|---|
| Esfregar | fuligem **×1,3** · brasa: **0,4 por fuligem** | manchas grandes **×0,6** | pegadas ×1 (leves, como hoje) |
| Jogar fora | **×0,6** | **×2,0** | 0 |
| Guardar | **×0,6** | **×0,6**, todos grudados | **×1,25** (base 8) |
| Queimar | ×1 | 0 | ×1 |
| Consertar | ×1 | ×1 | ×1 (gaveta e cofre) |
| **Pesa / alivia** | esfregar / guardar e jogar fora | jogar fora / esfregar e guardar | guardar / esfregar e jogar fora |

Exemplos da conta (objetos da regra): Forja P = 3 brasas, 3 potes grudados, 10 objetos com 5 vagas de gaveta. Torre G (guardar ×0,2) = 1 brasa, 1 pote grudado, 2 objetos com 1 vaga de gaveta. Nenhuma célula fica com regra maior que a base.

**Trava de H1:** com kit padrão, o tempo do robô nos 3 ataques, no mesmo cenário e tamanho, fica em **±10%**. Se um sair, mexe-se na fração do verbo aliviado, não na regra.
No contrato de slime a camada `sob` fica desligada (funde com o Grudado, como no r1). **Uma trava por objeto:** um objeto nunca tem duas regras; por isso as regras não se cruzam no contrato duplo.

---

## 2. Slime: Grudado
"Derrubou e grudou." Todo pote que o slime derrubou está preso numa poça de grude.

| Caminho | Gesto | Tempo | Custo |
|---|---|---|---|
| **Esfregar** | esfregar a poça até fechar, depois pegar | 2,0–2,4 s | tempo. A poça é grossa e estreita: esfregão mais largo não ajuda |
| **Arrancar** | **segurar** o clique no objeto por 0,6 s | 0,6 s | a poça rasga em **2 pedaços de gosma** (restos), a 0,4–0,8 m. Sem balde, são 2 idas ao ralo |

| Parte | Especificação |
|---|---|
| **Ordem** | Vê o pote afundado, com fios → clique curto: estica e volta (ensina) → escolhe: esfrega a poça, ou segura e arranca → "pop" → guarda o pote; se arrancou, sobram 2 pedaços no chão |
| **O outro lado** | Poça de grude **0,35 m** (cabe no pincel base de 0,36 m), vale **8 coroas** e já está no pedido. Arrancada, vira 2 pedaços de **4 coroas** cada: o pedido não muda. Soltar o clique antes de 0,6 s: o objeto volta em 0,2 s, sem custo |
| **Feel inicial** | `grude_poca` 0,35 m · `grude_forca_mult` 0,35 (alvo: 2,0–2,4 s) · `arrancar_t` 0,6 s · `arrancar_pedacos` 2 · `grude_estica` 0,25 m em 0,3 s · resposta no 1º quadro: o objeto já estica ao segurar |
| **Sinal (2 s, sem texto)** | Objeto inclinado, afundado 1/4, com 3–4 fios verdes até o chão. No contorno, **dois ícones lado a lado: esfregão e mão puxando**. Segurando, os fios afinam e o som de chiclete sobe de tom até o estalo |
| **O que dá errado** | (a) Arrancou longe do ralo sem balde: 2 viagens; o custo estava à vista. (b) Pedaço cai atrás de móvel: vale a regra de entalar (1,5 s, "puf"). (c) Poça meio esfregada e depois arrancada: saem 2 pedaços do mesmo jeito. (d) Goteira pinga em objeto solto: não gruda |

| Cenário | Interação |
|---|---|
| **Forja** | Um ralo só. Sem balde, esfregar ganha; com balde, arrancar tudo e despejar de uma vez. É onde a escolha se aprende |
| **Moinho** | O **canal** engole na margem: perto da água, arrancar é quase de graça; no fundo do salão, esfregar. A escolha vira posição. O pedaço (0,25 m) cabe na tremonha |
| **Torre** | O **poço** aceita de qualquer andar: na galeria, arranca e joga por cima do guarda-corpo. **Relógio de flores:** no máximo 1 grudado por canteiro; canteiro dormindo não deixa esfregar nem arrancar, e o progresso da poça fica. O **livro-selo** nunca nasce grudado |

**Robô e sonda**
| Teste | Passa se |
|---|---|
| Robô, 3 políticas (`só esfregar`, `só arrancar`, `auto`), mesma semente, 3 rodadas, Forja P e M | diferença entre a pior e a melhor política **≥ 5%** e maior que a variação entre rodadas |
| Nenhum caminho domina | sem balde, esfregar ganha; com Balde nível 2, arrancar ganha. Cada um vence em ≥ 25% das células (semente × kit) |
| Sonda (`events`, entrada real) | arrancar 0,6 ± 0,05 s · poça 2,0–2,4 s · estica-e-volta 0,3 s · pedaços entalados < 5% |
| Nada trava | 0 objeto grudado sem acesso; 0 rota falhada |

---

## 3. Dragão: Ainda Quente
"Queimou tudo, e ainda está quente." A brasa deixa de ser a prova mais barata do jogo.

| Caminho | Gesto | Tempo | Custo |
|---|---|---|---|
| **Afogar a brasa** | esfregar a brasa | **1,5 s** (era 0,4) | perde o fogo: a escama grande vai à fornalha, à estufa ou ao atanor |
| **Conviver** | deixar acesa e usar | 0 | a fuligem a até 1,5 m sai na metade da velocidade; aos 30 s ela cospe 1 mancha |
| **Usar** | levar a escama grande à brasa e bombear o fole | as 8 bombadas de sempre | a brasa continua acesa depois |

Quem joga bem paga **≥ 1,5 s por brasa** de qualquer jeito (afogando ou esfregando assada). A conta por brasa se faz no olho: 0–1 mancha em brasa em volta, deixa acesa; 2 ou mais, afoga.

| Parte | Especificação |
|---|---|
| **Ordem** | Entra → vê as brasas e o anel de calor → conta as manchas rachadas em volta de cada uma → afoga, ou busca a escama e queima ali → esfrega o resto |
| **O outro lado** | Brasas: **0,4 por fuligem** (Forja P: 3). O gerador põe **metade da fuligem dentro do raio** de alguma brasa (cada brasa com ≥ 1) e o resto a ≥ 2 m: sempre existe mancha fria e mancha quente. Raio **1,5 m**, no mesmo andar, não atravessa água. Aos **30 s** a brasa cospe 1 mancha (1,1 m) e **continua acesa** (hoje some); teto de 1 mancha por brasa. Afogada, esfria tudo em 1 s |
| **Feel inicial** | `brasa_frac` 0,4 · `quente_raio` 1,5 m · `quente_ninho` 0,5 · `quente_mult` 0,5 · `brasa_apagar_t` 1,5 s · `quente_esfria_t` 1,0 s · `brasa_prazo` 30 s · `brasa_max_manchas` 1 · queimar na brasa: escama a ≤ 0,6 m (`fogo_extra_raio`, já existe) |
| **Sinal (2 s, sem texto)** | Brasa com língua de fogo, visível a 8 m. **Anel de calor** no chão (disco chamuscado e ar tremendo). Mancha assada: **rachaduras incandescentes e fagulhas subindo** (movimento, não só cor: a Forja já é vermelha). Com a escama na mão, a brasa mostra o ícone do fole, como a fornalha. Afogada: coluna de vapor, as rachaduras apagam em 1 s. A 5 s de cuspir, pisca a 3 Hz |
| **O que dá errado** | (a) Esfregou assada sem notar: funciona, devagar; as rachaduras dizem por quê. (b) Deixou acesa e esqueceu: 1 mancha a mais sem pagamento e a brasa (10 coroas) fica no laudo. (c) Afogou e depois achou a escama: viagem ao fogo do cenário, como hoje |
| **Change Request** | Mancha assada passa de 2,5 s (teto da "prova pequena" do FEEL). É a "sujeira mais dura" pedida na D055; entra no FEEL pelo CR-06 |

| Cenário | Interação |
|---|---|
| **Forja** | Fornalha a poucos metros: a brasa poupa ~4 s por escama. Empate apertado entre afogar e usar; é a versão que ensina |
| **Moinho** | A estufa fica no fundo: queimar na brasa poupa ~10 s. O **canal corta o calor** (a brasa de uma margem não assa a outra). Brasa não nasce a menos de 1 m da água |
| **Torre** | O calor não atravessa a laje. Queimar na brasa poupa a subida ao atanor: é o alívio do andar. Brasa **nunca nasce em canteiro** (sem caso especial no relógio de flores). Poço e livro-selo: sem interação |

O Fole nível 2 já queima em tocha e lampião. No dragão a brasa dá isso a todos, de propósito: o Fole é de quem **não** escolhe dragão (o pé de cabra do roubo).

**Robô e sonda**
| Teste | Passa se |
|---|---|
| Robô, políticas `afoga tudo`, `usa e convive`, `auto`, 3 rodadas, Forja P e M | pior contra melhor **≥ 5%** e maior que a variação |
| Custa a quem joga bem | regra ligada contra desligada, melhor política: **+4% a +8%** de tempo de esfregar, compensado pelo alívio de guardar (trava de H1) |
| Esfregão decide o gesto | com Esfregão nível 2, `usa e convive` vence; com kit padrão, `afoga` vence onde há 2+ manchas no raio |
| Sonda | brasa 1,5 ± 0,2 s · mancha assada 2× a fria · esfria em 1 s |
| Cor | captura na Forja com a luz do jogo: mancha assada distinguível a 4 m. Se falhar, o sinal fica só em fagulha e fumaça |

---

## 4. Roubo: Gaveta Fechada (substitui o Trocado)
"Levaram tudo, juro." Reviraram a sala e arrombaram gaveta e cofre. A lógica de empresa (D059): **o que está pregado não entra no laudo.**

As vagas sobram (10 para 4 livros), então a regra não força vaga nenhuma. Ela põe um **segundo destino** para guardar, perto e com custo no martelo.

| Caminho | Gesto | Tempo | Custo |
|---|---|---|---|
| **No lugar certo** | levar ao contorno e encaixar, como hoje | ~4 s por objeto | a caminhada (estante e painel ficam longe, ou em outro andar) |
| **Enfiar na gaveta** | **arremessar** na boca da gaveta ou do cofre arrombado | ~1,5 s | **+1 prego** por objeto para fechar · **só conta depois de pregada** · começou a pregar, não entra mais nada · cabe metade |

| Parte | Especificação |
|---|---|
| **Ordem** | Vê a gaveta escancarada e torta → com um objeto na mão, a boca dela brilha junto com os contornos → arremessa (a mesma ajuda de mira do ralo) → o objeto aparece lá dentro → decide quando fechar → martela: 4 pregos + 1 por objeto → no último, a gaveta bate e os objetos pagam em sequência (combo de moedas) |
| **O outro lado** | Capacidade somada de gaveta e cofre: **0,5 dos objetos de guardar** depois da densidade (mín. 1). Antes do 1º prego, dá para tirar de volta com um clique. Depois do 1º prego, a boca fecha. Paga o valor cheio |
| **Feel inicial** | `gaveta_cap_frac` 0,5 · `gaveta_prego_por_obj` 1 · mira: `ralo_cone` 12° e `ralo_raio` 0,6 m · sucção 0,15 s · objeto visível dentro em ≤ 1 quadro |
| **Sinal (2 s, sem texto)** | Gaveta pendurada para fora, **vazia e com o fundo à mostra**; cofre de porta aberta. Os objetos ficam visíveis dentro e se amontoam. Cheia: estufada, com ponta de objeto para fora; o próximo bate e volta ("clonc"). A lotação se lê pelo volume, sem número |
| **O que dá errado** | (a) Relógio acaba com a gaveta aberta e cheia: nada dela conta; o laudo diz "gaveta aberta, 3 objetos". (b) Fechou cedo: o que sobrou vai ao lugar certo. (c) Errou o arremesso: objeto no chão, regra de entalar. (d) **Livro-selo** não cabe: bate e volta, e a vaga dele continua brilhando. (e) Tesouro e pé de cabra não entram (a boca só brilha com objeto de guardar na mão). (f) Gaveta e cofre sem âncora no cenário: o gerador re-sorteia; roubo sem nenhum dos dois não nasce |

As pegadas em dobro com o tesouro no barril ficam como estão.

| Cenário | Interação |
|---|---|
| **Forja** | No P, tudo na mesma sala: enfiar poupa pouco (ensina). No M e no G a mobília vai ao depósito: enfiar poupa a porta |
| **Moinho** | Estante e painel nas pontas do salão: a gaveta no meio corta a ida e volta. Objeto de guardar que cai no **canal**: vale a regra de hoje (confirmar com o programador) |
| **Torre** | Estante na galeria, gaveta no térreo: enfiar **poupa a subida**. É o ataque que mais conversa com "subir é caro". O **livro-selo** vai sempre à vaga dele (abre o atalho). Cartas e lentes do cenário cabem e contam na lotação. Gaveta e cofre nunca ancoram em canteiro; objeto no **poço**: regra de hoje |

**Robô e sonda**
| Teste | Passa se |
|---|---|
| Robô, políticas `tudo no lugar`, `enfia o máximo`, `auto` (enfia o que está mais longe da vaga), 3 rodadas | pior contra melhor **≥ 5%** e maior que a variação |
| Nenhum caminho domina | kit padrão: `enfia o máximo` ganha na Torre; com a ferramenta de guardar nível 2, `tudo no lugar` ganha |
| Sonda | arremesso na boca: acerto ≥ 95% a 2 m · pregos = base + objetos · objeto visível no quadro seguinte |
| Nada trava | 0 gaveta fechada com livro-selo; 0 objeto perdido |

---

## 5. Build: a ferramenta de guardar e a tabela ataque × ferramenta

### 5.1 Ferramenta nova (H2) · nome provisório **Malote** (EN *Interoffice Pouch*)
| | |
|---|---|
| O que faz | Leva objetos de **guardar**. Clicar num objeto com outro na mão põe o da mão no malote. Na estante ou na gaveta, cada entrega puxa o próximo |
| Vaga | Opcional, ocupa 1 das 2 vagas da maleta. Opcionais passam a ser 3: Balde, Carrinho, Malote |
| Níveis | comprar: **2 objetos** · melhoria 1: **3** · melhoria 2: **4** (o da mão conta, como no balde) |
| Preço | **200 / 350 / 550** coroas (balde 150 / 300 / 500; carrinho 350 / 450 / 650) |
| Não leva | resto (é do balde), prova de queimar, artefato |
| Sinal | silhuetas dos objetos no canto, como a contagem do balde; os contornos das classes que estão no malote brilham mais fraco |

### 5.2 Ganho esperado de tempo do robô, Forja P (conta, **não medido**)
Ferramenta no nível 2 contra o nível base; opcional no nível 2 contra não levar.
| Ferramenta | Dragão | Slime | Roubo | Papel |
|---|---|---|---|---|
| **Esfregão** (vai sempre) | **12–14%** | 3–4% | ~1% | do Dragão |
| **Balde** (maleta) | ~3% | **12–14%** | 0% | do Slime |
| **Malote** (maleta) | ~4% | ~4% | **13–15%** | do Roubo |
| Carrinho (maleta) | ~3% | ~3% | ~3% | do **cenário** (Torre: escada) |
| Fole (vai sempre) | 3–5% | 0% | ~6% | do cenário (fogo longe) |
| Martelo (vai sempre) | ~8% | ~9% | ~12% | **geral** (ver alerta) |

Meta do robô: a ferramenta do ataque **≥ 12%**; nos outros dois **≤ 5%**.

**A escolha da maleta:** Slime pede Balde, Roubo pede Malote, e a segunda vaga disputa com o Carrinho (cenário) ou com a ferramenta do outro ataque (contrato duplo). No Dragão a maleta fica livre para o cenário.

### 5.3 Por que a melhoria do Esfregão não é a compra óbvia
1. **Geometria.** Ele alarga o pincel. Fora do dragão, os alvos já cabem no pincel base (0,36 m): pegada 0,34 m, poça de grude 0,35 m. As manchas grandes do slime caem para ×0,6.
2. **O slime tem saída sem esfregão:** arrancar.
3. **Só o dragão tem sujeira dura** (assada, 2× o tempo) e é onde o pincel largo muda o gesto (conviver com a brasa).
4. **Teste da crítica:** Esfregão nível 2 nos 3 ataques; o ganho no dragão tem de ser ≥ 2× o do slime e o do roubo.

### 5.4 Alertas honestos
| Alerta | Alavanca |
|---|---|
| **O Martelo é o candidato real a compra óbvia:** a Forja soma 3 danos a todo contrato | Não é ferramenta de ataque; medir. Se passar de 10% nos 3, sobe o preço ou caem os danos do cenário |
| **O Balde só chega a 12% na Forja.** No Moinho (canal) e na Torre (poço) a conta dá 4–6% | Medir primeiro. Segunda alavanca, só se falhar: "gosma não voa" (o pedaço de gosma tem arremesso curto e pede ir até a boca) |
| Os percentuais caem no Moinho e na Torre, onde o cenário soma muitas provas | A meta vale na Forja; nos outros, medir a ordem (a ferramenta do ataque continua a primeira) |
| O fim do pacing-sim é "tudo no máximo": aí a build é só a maleta | É o papel dela: 3 opcionais, 2 vagas |

---

## 6. Ordem de entrega e custo (23 dias até 18/12)
**Vai ao próximo build do dono: só o Grudado (slime).**
- Tem o sinal mais forte (a crítica já disse) e o menor custo.
- O par dele, o Balde, **já está na loja**: testa a tese "a build decide o gesto" sem ferramenta nova.
- Não depende de H2 nem de cor sob a luz da Forja.
- O programador reusa a camada `sob` (invertida) e o resto de gosma que já existe.

| # | Entrega | Dias | Depende de |
|---|---|---|---|
| 0 | Régua: base do robô na Forja P e M, 3 rodadas, variação anotada. (Escolha proporcional do pacing-sim: feita no r26. Mesa de 3 no sim: não vi evidência; fica pendente) | 0,5 | — |
| 1 | Carga em fração (§1) | 0,5 | 0 |
| 2 | **Grudado:** código, fios, 2 ícones, som, robô com 3 políticas, medição | **1,5** | 1 |
| — | **Rodada do dono** (cartão; "ainda não jogado por uma pessoa") | — | 2 |
| 3 | Ainda Quente: ninho no gerador, brasa de 1,5 s, queima na brasa, anel e rachaduras, teste de cor | 1,5–2 | veredito do dono |
| 4 | Malote: loja, maleta com 3 opcionais, contagem na tela, 2 melhorias, textos EN/PT, ícone | 1–1,5 | H2 |
| 5 | Gaveta Fechada: boca, lotação, pregos extras, pagamento ao fechar, robô | 2 | 4 |
| 6 | Tabela do §5.2 medida (6 ferramentas × 3 ataques) e trava de H1 | 2 | 3, 5 |

Total: **8 a 9 dias**. Se o prazo apertar, o corte é de baixo para cima: o Roubo fica com carga e linha. Fator de preço por ataque continua adiado. Ícones, sons e o modelo do malote passam pelo dono (arte não entra em produção contínua).

**Linhas de ficha** (sem acento, como as de hoje; todas ≤ 40 caracteres)
| Ataque | EN | PT |
|---|---|---|
| Slime | `Stuck in goo. Scrub or rip.` | `Grudou. Esfrega ou arranca.` |
| Dragão | `Live embers bake soot. Or burn scales.` | `Brasa assa fuligem, mas queima escama.` |
| Roubo | `Stuff it in the drawer. Nail it shut.` | `Enfia na gaveta e prega.` |

## 7. O que o dono testa no primeiro build (Forja, P e M, slime)
| Teste | Passa se |
|---|---|
| A regra se lê | joga 1 contrato sem ler a linha e diz, com as palavras dele, o que o slime tem de diferente |
| A escolha existe | em algum momento ele arranca e em outro esfrega, e sabe dizer por quê |
| A build conversa | com o Balde na maleta, ele muda o jeito de jogar o slime |

## 8. Perguntas ao dono (a recomendada primeiro)
| # | Pergunta | Opções |
|---|---|---|
| P1 | Arrancar o objeto grudado custa o quê? | **Custo certo: espirra 2 pedaços de gosma** / Risco: o pote pode quebrar e virar caco |
| P2 | A brasa do dragão | **Leva 1,5 s para apagar e queima a escama no lugar** / Fica como hoje (0,4 s; some aos 30 s) |
| P3 | Regra do Roubo | **Gaveta Fechada (enfiar e pregar)** / Só carga e linha na ficha até depois da jam |
| P4 | Nome da ferramenta de guardar | **Malote (Interoffice Pouch)** / Cinto (Tool Belt) / Sacola (Tote Bag) |

## Anexo: como cada exigência da crítica foi atendida
| Exigência | Onde |
|---|---|
| Duas respostas com custo, não "faça X antes" | §2, §3, §4 (tabela "Caminho") |
| Ainda Quente custa a quem joga bem | §3: 1,5 s por brasa, raio 1,5 m, metade da fuligem fria |
| Trocado refeito, sem marcador-clique | §4: arremesso e martelo; a sobra de vagas vira o segundo destino |
| Frações | §1 |
| Par de build e Esfregão | §5 |
| Sinal em 2 s | linha "Sinal" de cada regra |
| Uma regra no próximo build | §6 |
| Cortado do r1 | brasa pausada em canteiro; calor que atravessa o canal; corrente de trocas; fator de preço (adiado); "2 cacos grudados" (contradição 3 contra 5) |

## Changelog
| Data | Mudança | Motivo |
|---|---|---|
| 2026-11-25 | r2: regras com dois caminhos, carga em fração, Gaveta Fechada no lugar do Trocado, ferramenta de guardar, tabela ataque × ferramenta, entrega de 1 regra | `critica-ataques-r1.md` (5 mudanças obrigatórias) e hipóteses H1 e H2 da coordenação |
