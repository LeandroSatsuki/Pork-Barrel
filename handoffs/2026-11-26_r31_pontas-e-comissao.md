# Handoff r31 (26/11): pontas fechadas e a comissão do Plano de Carreira (D067)
Antes: `handoffs/2026-11-22_1800_greybox-jogavel.md` (r1–r30). Depois deste, a linha para até o dono jogar.

## Build
`BUILD r31`, `index.pck?v=7acd713482` (8124 conferida com curl; `--main-pack` imprime `BUILD r31`). Ainda não jogado por uma pessoa.

## O que mudou
1. **Forja P (dragão 59,5%):** o número antigo (66,8%) é que estava inflado.
   - No r29, o robô gastava ~9,6 s numa mancha de parede de 1,1 m (1ª passada de 6 s sem fechar e mais uma). Com o ponto de pé novo, fecha em 1,5 s.
   - Carga nova só no P da Forja: `densidade` resto ×1,5 e guardar ×1,3 (M e G ficam em 1,0).
   - Resultado: dragão 73,5%, roubo 75,9%, slime 82,4%, com 0 abertas.
   - A primeira tentativa (mancha ×1,3) quebrava os consertos no dragão (`lab_anel_pronto` não ficava pronto). Não achei a causa e tirei a mancha da conta.
2. **Pote 4 da estante (slime M):** o lugar da ponta (z 0,57) não encaixava com o robô a 1,25 m (o pote batia no lado da estante).
   - O robô agora tenta de novo a 0,85 m (`slot_perto`, `lab_tem("segurando_guardar")`).
   - Forja M com arrancar: 4 de 4 guardados, 0 abertas.
   - Uma pessoa encaixa: chega a 0,85 m pela frente, onde há chão livre.
3. **Porto slime P (1 aberta):** era a 2ª prova de queimar.
   - A estopa, arremessada na caldeira na cheia, foi ao mar e voltou molhada. O robô gastou o 2º passo de queimar com ela, e a outra prova ficou sem passo.
   - Achei duas causas no robô:
     - ele clicava no mesmo quadro em que mirava a fornalha, e a mira rápida virava "arremesso com o mouse" (o resto saía de lado);
     - não tinha uma volta a mais para o que volta do mar.
   - Correções: espera 0,12 s antes de arremessar, e +1 bloco de queimar e +1 de guardar que só rodam se ainda houver prova.
   - Porto slime P agora: 75,2%, 0 abertas.
4. **D067 (CR-09 no GDD §8, `economia.json`):** ramo "Folha" (PAYROLL) no Plano de Carreira, pago em horas.
   - Degraus: 10 → 11% (25 h) → 12% (45 h).
   - Simulador: `tools/gerar_pacing_r31.py` → `evidencias/pacing-r31/`. O `pacing_r27.mjs` passou a medir as coroas paradas nos contratos 11 e 30.

   | Caso | Árvore acaba (rápido / mediano) | Coroas no contrato 11 | Coroas no contrato 30 | Cota (semanas seguidas, mediano) |
   |---|---|---|---|---|
   | hoje | 12,3 / 26,9 | 6.695 / 491 | 34.825 / 14.239 | 2,85 |
   | 10→12→15% | 14,2 / 30,9 | 7.445 / 491 | 48.290 / 16.130 | 2,98 |
   | **10→11→12% (implementado)** | 14,1 / 30,6 | 7.226 / 499 | 40.522 / 15.332 | 3,02 |
   | 12/15% com cota 0,70 | — | — | — | 1,00 |

   - 15% quebra: as coroas paradas sobem 39% sem ter destino.
   - 11 e 12% ainda pioram a sobra: +16% no rápido e +8% no mediano. É o menor passo que muda a comissão; com os Achados e Perdidos, rever.
   - A cota de 0,64 continua.
   - Laudo: "COMMISSION 12%" e 657 → 788 coroas, conferido.
   - Menu provisório (D056); ícone provisório (cofrinho com +).
   - Textos EN e PT sem acentos (D050): "Commission 11%" / "Comissao 11%".
5. **Mansão, lote 2:** `conceito/rodadas/mansao/r2/RELATORIO-ARTE.md` **não existia** na hora do export (a pasta só tem `raso_antes/`). **Não montei.**
   - Na pasta de modelos há peças novas sem relatório: `candelabro_parede`, `carruagem`, `cortina_veludo`, `piso_patio_2x2`, `placa_funcionario`, `taca`, `bengala`, `busto_barao`, `guardanapo_queimado`, `pano_chamuscado`, `trofeu`.
6. **Contorno:**
   - os pregos (os criados e os nós `prego_N` da arte) ficam sem casca;
   - em prova rasa (até 8 cm), a casca sobe 5 cm e a borda clara aparece acima do chão.
   - O banco greybox do Porto (caixa) não ganhou contorno.

## Robô, % do relógio (0 erros nos 5 cenários; abertas = provas que ficaram)
| | Dragão | Roubo | Slime |
|---|---|---|---|
| Mansão P / M | 70,8 / 70,4 | 80,0 / 77,2 | 74,3 / 74,2 |
| Porto P / M | 76,2 / 75,8 | 73,1 / 71,9 | 75,2 / 81,1 |
| Forja P | 73,5 | 75,9 | 82,4 |

- Todas com 0 abertas.
- Forja M e G, Moinho e Torre: 0 erros. A Torre ficou mais lenta com as voltas extras: dragão G e slime G chegam ao relógio, com provas de canteiro abertas, como antes.
- **O robô não é 100% repetível com carga:** o dragão M da Forja deu 0 abertas numa rodada e 7 em outra, com o mesmo cenário.
- Logs: `evidencias/greybox/r31-*` (`resumo.txt`).

## Capturas
- `r31_plano_comissao.png` (o ramo Folha, com 11% comprado);
- `r31_porto_contorno_{jogar,consertar}.png` e `r31_porto_contorno_zoom.png`.

## Pendente (não é para agora; a linha para até o dono jogar)
- Web fps.
- O ícone de arrancar e o da comissão são placeholders meus.
- A causa do anel com mancha ×1,3 na Forja.
- Contorno do banco greybox.
- O lote 2 da Mansão, quando o relatório existir.
- A repetibilidade do robô com carga.

## r31b: montagem do lote 2 da Mansão (`conceito/rodadas/mansao/r2/RELATORIO-ARTE.md`) e o raso do Porto
**Build:** `BUILD r31b`, `index.pck?v=c0a1eba989` (8124 conferida com curl; `--main-pack` imprime `BUILD r31b`). Sem mecânica nova.

- **Peças montadas:**
  - 3 `parede_janela_alta_2x55`: salão leste (z 1..3,5) e sul, dos dois lados da porta. Entram no lugar do módulo de 3 m + a faixa de cima;
  - `cortina_veludo` em cada uma;
  - 6 `candelabro_parede` a 1,6 m, em pares: lareira, porta da frente e parede oeste. Emissivo nas `chama_*`, sem omni nova;
  - 4 `placa_funcionario` na parede sul da cozinha;
  - `carruagem` no pátio, junto do portão (com colisão e obst);
  - `piso_patio_2x2` no pátio inteiro.
- **Arte regravada que entrou:** parquet escuro, escadaria e escada de serviço em painel, espelho menor da lareira, fachada em blocos grandes. O export reimportou as texturas às 02:00; as capturas finais são depois disso.
  - **A `laje_cima` não foi regravada:** o piso do andar de cima continua com o parquet vermelho antigo.
- **Provas próprias (11, com modelo, `mansao.json`):**

  | Tamanho | Provas |
  |---|---|
  | P | taça quebrada, pano chamuscado, prato, bengala |
  | M | pano chamuscado, papelada, prato, castiçal, pasta de apólices, bengala |
  | G | taça, talher, bandeja, guardanapo queimado, taça quebrada |

  - Destinos:
    - prato, taça e bandeja: estante (classe pote);
    - castiçal e talher: aparador consertado (classe prata);
    - pasta: estante de pastas do escritório (classe nova `pasta`);
    - bengala: bengaleiro (classe nova `bengala`).
  - Os lugares saem dos nós `lugar_*` da arte, e o slot guarda a frente da peça.
  - Aparador: depois de consertado, a caixa dele não barra mais o objeto na mão (antes a prata não entrava).
- **Artefatos (`artefatos` no `mansao.json`):** busto no slime, troféu no dragão, apólice no roubo. A plaquinha do dono vai no nó `etiqueta`.
- **Consertos vivos da Mansão** (aparador, relógio, retrato): agora olham para fora da parede.
  - O relógio estava de costas para a sala.
  - Os lugares da prata ficavam dentro da parede.
- **Densidade da Mansão** (o lote 2 pesava demais: 89–94% do relógio):
  - mancha .2/.2, resto .3/.2, guardar .15/.1, queimar .6/.5.
  - `mansao_onda_fechavel` OK (a pasta conta com destino no escritório).
- **Robô, % do relógio, 0 erros e 0 abertas** (`evidencias/greybox/r31b-mansao/`):

  | | Dragão | Roubo | Slime |
  |---|---|---|---|
  | Mansão P | 81,0 | 79,3 | 76,1 |
  | Mansão M | 78,7 | 71,5 | 80,8 |
  | Porto P | 76,3 | 73,1 | 75,2 |
  | Porto M | 75,8 | 71,9 | 80,9 |

  - Forja P: dragão 80,7 (1 aberta), roubo 75,9, slime 82,4.
- **Porto, raso novo:**
  - os PNG são carregados em tempo de execução (`porto_sala._carregar`), não estão assados em GLB;
  - **o `porto_montagem.py` não precisa rodar.**
  - `porto_agua_x_moinho` **passa:** raso 151° / L* 72 contra o canal do Moinho 188° / 56 (ΔH 37, ΔL* 16).
  - Fundo: 208° (ΔH 20).
  - Captura: `r31b_porto_agua_x_moinho.png`.
- **Capturas da Mansão:**
  - `r31b_mansao_{m_salao,m_cozinha,m_escada,m_cima,m_patio,p_salao}.png` (as câmeras da folha r30) e `r31b_mansao_folha.png`;
  - extras: `r31b_mansao_sul.png` (janelas e cortinas), `r31b_mansao_leste.png`, `r31b_mansao_bengala.png`.
- **Provas escuras no parquet escuro:**
  - a mancha de vinho e o slime leem;
  - a bengala no chão da cozinha (ardósia) lê, com o contorno;
  - **o busto (cartola escura) não ficou bem enquadrado na captura.** Não conferido.
- A linha para aqui até o dono jogar.
