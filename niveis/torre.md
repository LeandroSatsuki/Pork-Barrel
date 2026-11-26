# Nível: A Torre do Mago (P / M / G), r21

Estado: **greybox jogável do contrato `conceito/torre-r2.md`**, com as 8 mudanças obrigatórias da crítica.
- Ninguém jogou ainda.
- A arte dos lotes 1 e 2 (`assets/modelos/torre/`, `torre/jardim/`) ainda não chegou: tudo é caixa (`PLACEHOLDER`).
- Os textos (segurados, falas, capítulo 3) são provisórios, no tom do jogo.

Onde está:
- dados: `game/dados/cenarios/torre.json`;
- montagem: `game/scripts/local/sala.gd` (`_torre`, `_terraco`, `_espiral`, `_laje`);
- regras: `game/scripts/local/local.gd` (`_ao_poco`, `_restos_torre`, `_torre_process`);
- testes: `--lab-teste=<nome>`.

## 0. Função
- **Para que existe:** a torre de um mago. A biblioteca fica embaixo, o laboratório de poções em cima e o observatório no topo. O poço é a chaminé mágica do meio: o que cai nele sobe e some no céu.
- **Caminho da coisa principal:**
  - o lixo vai a qualquer parapeito do poço, em qualquer andar;
  - cada objeto de fogo é uma viagem até o atanor (4 m);
  - o artefato desce a espiral até a carroça, lá fora.
- **Forma:** uma coluna. Andares redondos em volta do poço, ligados pela espiral encostada na parede.

## O que muda contra a Forja e o Moinho
| | Forja | Moinho | Torre |
|---|---|---|---|
| Formato | sala quadrada | salão comprido | andares redondos em volta de um poço |
| Ralo | um ponto (a fornalha) | uma linha (o canal) | um anel por andar (o parapeito do poço); só leva restos |
| Queima | a fornalha (o mesmo ralo) | estufa no fundo | atanor no laboratório, a 4 m; uma viagem por objeto |
| Volta | em volta da sala | escolher a margem e cruzar nas tábuas | subir pela espiral ou pelo atalho da galeria; descer pela calha (G) |
| Atmosfera | fogo, ferro, interior | madeira, farinha, manhã | noite, lua fria, índigo e violeta, latão |

## Base (FEEL.md, pins intocados)
| Medida | Valor |
|---|---|
| Andar / carregando o artefato | 4,5 / 2,7 m/s |
| Cápsula | r 0,3 m, altura 1,75 m |
| Tempo P / M / G | 100 / 140 / 180 s |
| Novos (feel.gd, fora dos pins) | `relogio_ciclo` 15 s, `relogio_aviso` 3 s; a quebra do artefato usa a componente normal do impacto (limite de 3,5 m/s) |

## Espiral (r21, D041: o trecho galeria → laboratório dá a volta pelo leste)
θ conta a partir de +x, crescendo para +z. A porta fica em θ 90°.

| Trecho | θ | Subida | Rampa (r 4,0) | Inclinação r 4,45 / r 3,55 |
|---|---|---|---|---|
| Térreo → galeria (oeste) | 120° → 174° | 0 → 2,4 m | 3,8 m | 30° / 36° |
| Patamar oeste da galeria | 174° → 184° | plano a 2,4 m | 0,7 m | 0° |
| Galeria (leste) → laboratório | 354° → 244°, pelo leste e pelo norte | 2,4 → 4,0 m | 7,7 m (+0,6 m de patamar em −6°..10°) | 11° / 13° |
| Patamar do laboratório | 235° → 245° | plano a 4,0 m | — | 0° |
| Laboratório → terraço (G) | 236° → 146° | 4,0 → 8,0 m | 6,3 m | 30° / 36° |

- **Limites do contrato** (no máximo 37° na borda interna, rampa de 0,9 m): os três trechos cumprem.
  - O 1º trecho começava em 125° e tinha 38° na borda interna. Agora começa em 120°.
  - A espiral do G passou a começar no patamar do laboratório e a chegar ao terraço em 146°. Por isso o jardim foi espelhado: o corredor de chegada fica em 146°, as sebes em 56°/236°/326° e os canteiros seguem em ordem horária a partir do corredor.
- **Módulo da arte** (`escada_espiral`, 1 m a cada 22,5°, r 4):
  - o térreo → galeria encaixa (2,4 m em 54°);
  - o laboratório → terraço encaixa (4 m em 90°);
  - ⚠ o trecho novo não encaixa: 1,6 m em 110°, ou 0,33 m a cada 22,5°. Ele precisa de uma peça mais suave, por exemplo um módulo de 22,5° que sobe 0,33 m (5 módulos dão 112,5°).
- **A colisão** é uma rampa em 18 segmentos, na camada 32. Há um guarda-corpo só para o jogador do lado de dentro.
- **Medido:**
  - térreo ↔ laboratório, 10 vezes: 20 de 20 trechos (`r21-logs/torre_espiral10.log`, ~6,5 s por subida);
  - laboratório ↔ terraço, 5 vezes: 10 de 10 (`r21-logs/torre_espiral_g.log`).
- **A escada não guarda provas:** o resto parado nela volta ao pé, com "puf". Os patamares contam como andar.
- **Outras mudanças desta rodada:**
  - o atanor foi para θ 335° (r 2,35), com a boca virada ao longo do anel (antes ficava no patamar da chegada);
  - o laboratório não recebe dano de chão (o anel é estreito) e não tem dano de parede (a rampa passa embaixo);
  - a estante da galeria foi para θ 60°, virada para o poço. Na ponta leste, ela fechava a junta com a espiral.
## Camadas
| Camada | P | M | G |
|---|---|---|---|
| Andares | biblioteca (r 4,5) + galeria a 2,4 m (r 1,7..3,3, θ −6..182) + laboratório a 4 m (metade norte); o laboratório fica sem provas | + o laboratório com provas | + terraço a 8 m com o jardim |
| Ralo | poço r 1,05 no centro, parapeito de 0,9 m em cada andar; poeira de estrela sobe | idem | idem |
| Queima | atanor no laboratório (θ 335°, r 2,35); o brilho aparece do térreo pelo poço | idem | + a erva daninha mágica nasce num canteiro |
| Guardar | estante na galeria (livros); painel na parede norte do térreo (ferramentas) | + livro-selo violeta: guardado na estante da galeria, faz a estante-selo girar à vista e abre a escadinha galeria → laboratório | idem |
| Passagens | porta sul; espiral | + escadinha (atalho, opcional) | + calha do terraço (só desce; barra quem carrega o artefato) |
| Carroça | fora da porta sul (0; 7) | idem | idem (o artefato nasce no terraço e desce a espiral) |

## Relógio de Flores (G; mudanças 4 e 5)
- **Canteiros:** 4, em volta do anel de dentro (r 1,45..2,45). As passagens de 1 m ficam na sebe de dentro (r 2,6), e as sebes medem 1,15 m. A espiral chega num corredor reto em θ 146° (r21: o jardim foi espelhado).
- **Ciclo:** a cada 15 s um canteiro dorme, em ordem horária, e sempre 3 ficam acordados.
- **Dormindo:** as folhas cobrem o canteiro e as provas dele somem para a mira. O progresso fica guardado.
- **A sebe espera:** ela sobe só quando o jogador sai da passagem.
- **Aviso, 3 s antes:** as flores fecham, o sino toca na própria passagem (`AudioStreamPlayer3D`) e o ponteiro do chão brilha apontando o canteiro.
- **Provas:** as do terraço se dividem entre os canteiros em rodízio, com diferença de no máximo 1 entre eles.
- **Objeto largado numa passagem:** vai com "puf" para o anel de dentro.
- **Erva daninha:** nasce num canteiro. Ida e volta terraço → atanor → terraço:
  - pela calha, a volta é a espiral inteira;
  - pela espiral, ~3 s de rampa e ~5–6 s de rota;
  - ⚠ não medi ainda com o robô carregando a erva: falta o cenário de laboratório que mede isso.

## Testes (`evidencias/greybox/r21-logs/`, repetidos no r21: todos OK)
| Teste | Resultado |
|---|---|
| `torre_poco_filtra` | OK: a erva e o livro voltaram ao parapeito (r 1,9–2,0); a escama sumiu; o artefato jogado no poço quebrou |
| `torre_sebe_jogador_parado` | OK: com o jogador na passagem, a sebe esperou; ele saiu e ela fechou |
| `torre_canteiro_pregos_meio` | OK: 1 de 4 pregos batido; o canteiro dormiu e acordou; continuou 1 de 4 |
| `torre_artefato_parede` | OK: raspando a parede curva a 3,4 m/s (0,6 m/s na normal), não quebrou |
| `torre_artefato_frente` | OK: de frente na parede a 4,5 m/s, quebrou |
| Espiral 10× | OK: 20 de 20 trechos (térreo ↔ laboratório); laboratório ↔ terraço 5×: 10 de 10 |

## Checklist medido
- [x] Rota vertical do robô por andares e ligações (espiral, patamar da galeria, escadinha que só existe depois de aberta, calha de mão única).
- [x] Emendas rentes: rampa e piso no mesmo nível nas chegadas. O corpo não sobe degrau, e 5–10 cm já travavam.
- [x] Galeria larga o bastante para passar ao lado da estante-selo (~0,9 m livres).
- [~] Tempo do robô contra o relógio: 4 de 9 casos entre 70% e 85% (tabela abaixo).
- [x] Glow e partículas no mesmo renderer do Web: o projeto inteiro roda em Compatibility (`gl_compatibility`), e as capturas r20 saíram nele, com o brilho do atanor, as velas e a poeira de estrela (`CPUParticles3D`). Não abri a Torre no navegador.
- [ ] Gosto, luz e escala: ainda não julgados pelo dono.

## Atalho do M: medida (mudança 3)
`lab/scenarios/r21_atalho_mede.json`, log em `r21-logs/torre_atalho_mede.log`. O robô sobe ao laboratório pela espiral, guarda o livro-selo e repete a subida, agora pela escadinha.

| Subida | Pela espiral | Pela escadinha | Economia |
|---|---|---|---|
| Galeria (−2,2; 1,8) → laboratório (−1,2; −2,0) | 3,83 s | 1,28 s | **2,55 s** |
| Térreo (2; 2) → laboratório (1,0; −2,6) | 7,17 s | 6,24 s | 0,93 s |
| Custo de guardar o selo (pegar → a estante girar) | | | 3,9 s (2 × = 7,8 s) |

- **Subidas típicas de um contrato M** (logs do robô, 2 rodadas): 4 no dragão, 4 no roubo e 1 no slime. A escadinha abre entre 41 e 78 s.
- **A conta:**
  - subindo da galeria: 4 × 2,55 = **10,2 s ≥ 7,8 s. Cumpre** no dragão e no roubo;
  - no slime, com 1 subida, não cumpre;
  - subindo do térreo, a economia medida foi 0,93 s por subida: 4 × 0,93 = 3,7 s, que não cumpre.
- **Leitura honesta:** o atalho paga quando o jogador já está na galeria ou passa por ela (as estantes de livros ficam lá). Do térreo, o ganho é pequeno, porque a rota pela escadinha ainda atravessa a galeria. Medi uma vez só cada trecho.
- **Mudanças para a escadinha funcionar:**
  - ela só passa a existir para o corpo quando a estante-selo gira (camada 0 → 32). Antes, dava para subir pelo lado, sem o selo, e o robô fazia isso;
  - ela foi para r 2,0, com 0,7 m de largura, e o guarda-corpo de dentro da galeria termina em 144°;
  - a altura da rampa cresce pelo comprimento andado.
## Robô r20 (fim / relógio)
Logs em `evidencias/greybox/r20-logs/r20_limpa_*.log`. Rodada final do r20, já com a escadinha corrigida. 0 erros de script nos 9 casos.

| Acontecimento | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | 63,7 s (64%), entregue | relógio, 8 restantes (2 rotas falharam) | relógio, 10 restantes (5 rotas falharam no terraço) |
| roubo | 84,7 s (85%), o artefato quebrou | 101,7 s (73%), quebrou | relógio, 5 restantes, entregue (1 rota falhou) |
| slime | 90,1 s (90%), entregue | 104,6 s (75%), quebrou | 155,5 s (86%) |

- **Dentro de 70–85%:** 4 casos (roubo P e M, slime M e G).
- **Abaixo:** dragão P, a 64%.
- **Acima:** slime P, a 90%.
- **Estouram o relógio:** dragão M, dragão G e roubo G.
- **Na rodada anterior do r20** (antes de corrigir a escadinha), o dragão M terminou em 109,7 s (78%). A diferença agora são 2 rotas que falharam: um alvo dentro do parapeito do poço, no térreo, e um no laboratório (θ 234°). O robô varia de uma rodada para outra.
- **O que pesa no G:** o robô se prende no terraço, entre as sebes dos canteiros (ele para em (2,8; 1,1), perto da passagem do canteiro 0). Isso é limite do robô com o Relógio de Flores, e as falhas se acumulam lá. ⚠ Não corrigi: a carga do G fica acima do alvo enquanto a rota do terraço não for resolvida.
- **Não mexi na densidade.** O pedido mandava pôr carga em camada só se ficasse abaixo de 70%, e o problema aqui é o oposto.


## Robô r21 (fim / relógio, 2 rodadas)
Logs em `evidencias/greybox/r21-logs/` e `r21b-logs/`. 0 erros de script nos 18 casos.

| Acontecimento | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | 74,1 / 74,2 s (74%), entregue | 134,3 / 134,3 s (96%), entregue | relógio, 8 / 9 restantes |
| roubo | 93,4 / 93,3 s (93%), quebrou | 125,6 / 125,8 s (90%), quebrou | relógio, 4 / 6 restantes, entregue |
| slime | 96,9 / 97,0 s (97%), entregue | 101,6 / 104,2 s (73% / 74%), quebrou | relógio, 10 / 10 restantes |

- **Na faixa de 70–85%:** dragão P e slime M.
- **Acima de 85%, mas terminando:** roubo P, slime P, dragão M e roubo M.
- **Estouram o relógio:** os 3 G.
- **O robô lê o Relógio de Flores:** não entra num canteiro que dorme, nem num que vai dormir antes de ele chegar e terminar (aviso de 3 s + viagem + ~2 s de trabalho). Em vez disso, faz outra tarefa. O que ficou num canteiro volta em duas repassadas no fim.
  - Nos G, ele desviou de 3 a 4 tarefas por rodada.
  - Rotas presas no terraço: 0 a 1 por rodada (no r20 eram até 5).
  - Mesmo assim, o G não cabe: no slime G, o robô nem termina a primeira passada.
- **Comparação com o r20:** o M e o P ficaram mais lentos. A espiral nova custa ~3 s a mais por subida da galeria ao laboratório, até a escadinha abrir.
- **Não mexi na densidade** (pedido do coordenador). Os números do G vão para ele decidir.
- **Robô:**
  - escolhe o caminho de andares mais curto no total;
  - a grade dos andares de cima exige chão embaixo;
  - a grade vê dano baixo no chão (degrau rachado);
  - na galeria, aceita passagem de 0,26 m de raio.
- **Forja e Moinho conferidos** (`r21-logs/forja_roubo_G.log`, `moinho_slime_P.log`): 0 erros; Forja roubo G pelo sino em 93,1 s, Moinho slime P em 56,5 s.
## r21b: o dono decidiu "Aliviar o G"
Só o G mudou. P, M, tempos e espiral ficaram iguais, e as contagens do P e do M conferem com o r21.

| G | Antes (r21) | Depois (r21b) |
|---|---|---|
| dragão | 25 provas (mancha 6, resto 5, dano 3, guardar 5, queimar 4, brasa 2) | 17 (mancha 4, resto 3, dano 3, guardar 4, queimar 2, brasa 1) |
| roubo | 24 (mancha 9, resto 1, dano 3, guardar 5, queimar 4) | 17 (mancha 6, resto 2, dano 3, guardar 4, queimar 2) |
| slime | 23 (mancha 9, resto 4, dano 3, guardar 5, queimar 2) | 17 (mancha 6, resto 3, dano 3, guardar 4, queimar 1) |

- **Cortes:**
  - fogo: o 2º objeto do acontecimento e o pergaminho saíram; a erva daninha ficou;
  - guardar: densidade 0,35;
  - manchas: 0,3;
  - restos: 0,4.
- **Por canteiro:** 1 a 2 provas, com diferença de no máximo 1 (log "LAB canteiros"). As regras do relógio não mudaram.
- **Robô (2 rodadas, 0 erros; `r21b-g-logs/`):**

| G | Quando termina a passada principal (rodada 1 / 2) | Fim | Restantes |
|---|---|---|---|
| dragão | 93 s (52%) / 144 s (80%) | relógio | 2 / 2 (o artefato quebrou descendo) |
| roubo | 153 s (85%) / 156 s (87%) | relógio | 3 / 4 (o artefato foi entregue) |
| slime | 123 s (68%) / 123 s (68%) | relógio | 5 / 5 (o artefato quebrou descendo) |

- ⚠ **Ainda não fecha em 70–85%:** o robô não toca o sino em nenhum dos 6.
- **O que pesa agora não é a quantidade de provas:**
  - **o artefato do G nasce no terraço**, e a descida com ele pela espiral nova (terraço → laboratório → leste → galeria → térreo) leva de 14 a 70 s. O robô o quebra contra as rampas em 4 de 6 rodadas (4,1–4,4 m/s, acima do limite de 3,5);
  - **as repassadas para os canteiros** que estavam dormindo levam o robô de volta ao terraço, e lá ele ainda erra o ponto de parada entre as sebes.
- **Robô ajustado nesta rodada:**
  - não usa a calha com o artefato na mão;
  - confere o relógio para toda a janela de chegada;
  - no terraço, procura o ponto de parada pelo teste físico;
  - a grade vê a rampa acima da cabeça;
  - a rota longa desiste em no máximo 45 s, em vez de 2 min.
- **Forja roubo G e Moinho slime P:** 0 erros.

## r21c: o artefato do G nasce no laboratório (D043)
- **Onde:** θ 222°, r 2,85, junto da borda oeste do laboratório. Fica fora do caminho do atanor (335°) e da escadinha (214°, r 2,0).
  - O terraço fica só com o jardim e o telescópio. A calha continua barrando o artefato.
  - No roubo, o tesouro continua em cima do barril, no térreo.
- **Mantido:** as mesmas 17 provas do r21b, P/M, tempos e espiral.
- **Robô:**
  - carrega o artefato a 60% da velocidade na Torre (`vel_max` 0,6 no passo de levar; o limite de 3,5 m/s não mudou);
  - faz uma repassada, não duas.

| G (r21c) | Rodada 1 | Rodada 2 |
|---|---|---|
| dragão | sino em 176,9 s (98%), 4 restantes, entregue | relógio, 2 restantes, entregue |
| roubo | relógio, 4 restantes (quebrou ao pegar do barril, 3,52 m/s) | relógio, 4 restantes (idem) |
| slime | **sino em 133,2 s (74%)**, 4 restantes (quebrou descendo, 4,6 m/s) | **sino em 133,3 s (74%)** (quebrou, 4,5 m/s) |

- **Descida com o artefato:**
  - no dragão, de 33 a 35 s do laboratório à carroça, e o artefato chegou inteiro nas 2 rodadas;
  - no slime, quebrou nas 2, mesmo a 60%.
- ⚠ **O que ainda falta para 70–85%:**
  - **dragão:** a passada principal termina em 104–132 s (58–73%). A repassada no terraço gasta o resto: a mira não acha a prova do canteiro ("mira=nada") e o robô volta ao térreo sem nada na mão;
  - **roubo:** a passada principal só termina em 152–158 s, e o robô quebra o tesouro ao tirá-lo do barril. Isso já acontecia antes do r21.
- **Forja roubo G e Moinho slime P:** 0 erros.

## r21d: regra nova da quebra do artefato (no jogo todo)
- **Bug encontrado:** o jogador ficava parado (0,17 m/s) segurando o artefato, mas a mola da mão (12/s, teto de 6 m/s) empurrava o artefato contra o guarda-corpo ou a parede a 3,5–5,0 m/s, e ele quebrava. Isso contrariava o contrato ("só quebra batendo de frente").
- **Regra:**
  - **segurado:** conta só a velocidade do jogador na direção do contato, e a mola não empurra o artefato para dentro do que ele toca;
  - **solto ou jogado:** vale a regra do r20, a componente normal do impacto.
  - O limite de 3,5 m/s não mudou.
- **Consequência:** carregando o artefato, o jogador anda a 2,7 m/s e não corre. Então, segurado, ele só quebra com o Carrinho de Mão (4,5 m/s), batendo de frente.
- **Testes OK:** `artefato_parado_na_parede` (3 s olhando a parede, não quebra), `artefato_jogado` (jogado a 6 m/s contra a parede, quebra), `torre_artefato_parede` e `torre_artefato_frente`.

## r21d: encaixe da espiral na arte
| Trecho | Antes | Agora | Peça |
|---|---|---|---|
| Térreo → galeria | 120° → 174° (54°) | **106,5° → 174°** (67,5°), 2,4 m | 3 × `escada_espiral_08` (0,8 m cada); borda interna a 30°, borda externa a 25° |
| Galeria → laboratório | 354° → 244° (110°) | **354° → 241,5°** (112,5°), 1,6 m | 5 × `escada_espiral_suave` (0,32 m cada) |
| Laboratório → terraço | 236° → 146° | igual | 4 × `escada_espiral` (1 m cada) |

- **Medido** (`r22-logs/`):
  - espiral térreo ↔ laboratório 10×: 20 de 20, ~6,7 s por subida;
  - laboratório ↔ terraço 5×: 10 de 10.
- **Atalho** (`r22-logs/torre_atalho_mede.log`):
  - da galeria: 3,81 → 1,33 s, economia de **2,48 s**;
  - do térreo: 7,10 → 6,21 s, economia de 0,89 s;
  - guardar o selo custa 3,9 s;
  - a conta não muda: 4 subidas × 2,48 = 9,9 s ≥ 7,8 s subindo da galeria; do térreo não paga.
- O pé da escada (aonde volta o resto parado nela) foi para θ 100°, r 3,0.

## r22: a arte da Torre no jogo
- **Entrou** (a colisão continua a do greybox; as malhas de greybox ficam escondidas):
  - paredes `parede_curva`, `_porta` (75–105°) e `_janela`, em 12 setores × 2 alturas;
  - `piso_setor` no térreo; `poco`; `atanor`, com a boca ao longo do anel;
  - escadas em módulos: 3 × `escada_espiral_08`, 5 × `escada_espiral_suave` (espelhadas, porque sobem com θ caindo) e 4 × `escada_espiral` no G;
  - no terraço, o telescópio do Meshy e as plantas (Meshy a, c e d; Forge b e e) nos canteiros;
  - provas com arte: frasco quebrado, pergaminho chamuscado, erva daninha (Meshy) e poção derramada.
- **Ainda em greybox:**
  - lajes da galeria, do laboratório e do terraço;
  - sebes, canteiros, calha, estante-selo e escadinha. A peça `escadinha_atalho` é curta e íngreme (sobe 1,6 m em 1 m) e não cobre a rampa de 56°; a `estante_selo` foi feita para a parede (dobradiça em r 4,5), e a nossa fica no meio da galeria;
  - livros e muda: os livros da Torre ainda usam os modelos da Forja, e não há prova de muda. Por isso **o brilho de interação nos livros e no torrão não foi feito**.
- **Correções:**
  - vazamento de 36 malhas na saída (rampa de greybox criada e não usada);
  - `meshy/fonte/` (70 MB de originais) ganhou `.gdignore`, e o pck caiu de 78 MB para 7,5 MB.
- **Robô:** não começa outra viagem ao jardim com menos de 50 s no relógio (um jogador tocaria o sino).

### Robô r22 (2 rodadas, 0 erros, nenhum artefato quebrado no G)
| Acontecimento | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | 71,7 / 72,7 s (72%) | 122,4 s (87%) / relógio, 8 restantes | **136,2 / 136,4 s (76%)** |
| roubo | 94,4 / 94,4 s (94%) | 127,6 / 127,6 s (91%) | **156,1 / 155,7 s (87%)** |
| slime | 96,8 / 96,8 s (97%) | 105,0 / 104,8 s (75%) | **134,3 / 134,8 s (75%)** |

- **G:** os 3 fecham pelo sino, sem quebrar. O dragão e o slime ficam na faixa; o roubo passa 2 pontos (87%). Sobram de 3 a 6 provas, a maioria em canteiros que dormiam.
- **Logs:** `r22-logs/` e `r22b-logs/`. Forja roubo G e Moinho slime P: 0 erros.

## r23: pulo, consertos no lugar, jardim no pátio, Observatório e arte r3
- **Pulo (D045):** espaço, 0,5 m (0,25 m com o artefato), coyote e buffer de 0,1 s, sem pulo duplo.
  - Medido: 0,54 m de altura e 0,43 s no ar; sobe num caixote de 0,45 m e sai do outro lado (`r23-logs/pulo.log`).
  - Change Request no FEEL.md.
- **Consertos no lugar (D046):**
  - Cada dano de chão nasce num ponto de ancoragem do cenário (`ancoras` no JSON): encostado na parede, ao lado da mesa (a cadeira), no pé da escada (degrau) ou no parapeito do poço (aro). Sem ponto livre, não nasce. O dano de parede sem vão também não nasce mais (antes caía solto num ponto fixo).
  - Na Torre, `trocar_danos` muda madeira por pedra, latão e ferro: aro de latão, grade, baú, cofre e dobradiça de ferro, suporte de latão, degrau de pedra.
  - Teste `danos_ancorados`: 3 cenários × P/M/G × 12 sementes, 284 danos, nenhum a mais de 0,3 m do suporte (o pior: 0,12 m, a pá do moinho).
- **Jardim no pátio (D048):**
  - pátio murado de 10,4 × 11,4 m ao pé da torre, pela porta;
  - o Relógio de Flores é o mesmo (as regras não mudaram), levado por um pivô para (0, 11) com giro de 124°;
  - a erva daninha nasce no jardim; a calha termina no pátio;
  - a carroça do G fica no pátio, em (3,8; 6,1).
- **Observatório (8 m):** telescópio, mesa de cartas, suporte de lentes e astrolábio. Provas: carta estelar e lente (guardar) e poeira de estrela (esfregar).
- **Crítica r22, os itens do programador:**
  - **z-fighting:** de 776 para 130 pares (a malha do `_arco` não passa da corda, e os segmentos alternados ficam 4 mm acima). O resto é pequeno, menos de 0,02 m². `r23-logs/zfight_depois.json`;
  - **paredes invisíveis:** mureta visível na espiral, nos patamares da galeria e na borda do laboratório; a régua de madeira saiu;
  - **telescópio duplicado:** corrigido;
  - **vaga-lumes e poeira:** somem perto da câmera.
- **Arte r3 montada:**
  - espiral com mureta e enchimento sob o 1º trecho;
  - `piso_terreo`, as 3 lajes, `bau_ferro` no lugar do barril, `relogio_sol`;
  - pátio: chão, canteiros, sebes e portões;
  - `mesa_cartas`, `suporte_lentes`, `astrolabio`, `lente`, `carta_estelar`.
  - Ficou de fora:
    - `escadinha_atalho`: a forma não cabe na rampa;
    - estantes de pedra: as classes dos lugares não batem com a guarda da Torre;
    - o enchimento sob os 2 trechos de cima, que fecharia o térreo e a galeria.

### Robô r23 (0 erros)
| | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| dragão | 72,0 s (72%) | 114,2 s (82%) | relógio, 8–9 restantes |
| roubo | 89,5 s (89%) | 116,0 s (83%) | 136,6 s (76%) / 143,7 s (80%) com a arte r3 |
| slime | 96,8 s (97%) | 93,9 s (67%), quebrou | 131,5 s (73%) / 153,6 s (85%) com a arte r3 |

- **Forja:** 0 erros nos 9 casos.
- **Moinho:** 0 erros nos 9. Corrigido: o robô ia para o mezanino para consertar a goteira do teto do celeiro.
- **Aberto:** no M e no G, o artefato jogado contra a parede a 6 m/s não quebrou no teste `artefato_jogado` (só bateu a 2,7 m/s). No P quebra. Fica para investigar.
