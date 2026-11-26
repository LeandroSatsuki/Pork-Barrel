# Handoff r32: acabamento do Porto (D068–D073) e lote r4 da arte montado (26/11)

**Estado: BUILD r32 na 8124 (`index.pck?v=b9cf34518c`, conferido com curl e `--main-pack`). Ainda não jogado por uma pessoa.** Jogabilidade do Porto não mudou (pins 100/140/180, maré, verbos). Só acabamento, D072 e densidade.

## O que entrou
- **Lote r4 da arte, montado pela seção 3 do `conceito/rodadas/porto/r4/RELATORIO-ARTE.md`:**
  - **Estrutura:** `pilar` ×2 (a caixa fica só de colisão), `viga_6m` em x −2, `tesoura` em x −10, −6, 2, `empena` em x −10 e 2, `verga_4m` (carreira), `verga_2m` (vão do cais, girada 90°), `parede_1x3` + uma de 0,7 m no trecho z −0,7..1,0, `parede_carroca_4x3` no lugar do portão e dos 2 enchimentos. `parede_janela_2x3` e `banca_peixe` regravadas entraram só com o reimport.
  - **Cerca da carreira:** `estacas_cabo_rampa` (2 por lado, girada 90°) e 4 `estacas_cabo_1m` no pé. A colisão das guardas não mudou.
  - **Danos:** os 7 `dano_*.glb` no `trocar_danos` do Porto. `dano.gd` lê os 2 estados (`estado_estragado` / `estado_consertado`): o estrago é da arte, a peça não entorta nem amassa, e consertada troca de estado em vez de procurar `*_ok.glb`. Os `prego_0..1` são os pregos; os extras do Feel saem entre eles.
  - **Provas:** a estopa do Porto virou variante sorteada entre estopa, rede podre, corda alcatroada e caixote quebrado (`variantes` no `ambiente`, rng à parte). As provas de fogo do ataque (escama, pé de cabra, carta) continuam as do kit. A espinha tem modelo. Vinho e maresia usam os decalques PNG (`decal` no `ambiente`; `_base_decal` lê PNG).
  - **Molhado:** objeto de fogo devolvido pelo mar troca para `<modelo>_molhada/_molhado.glb`. Sem versão molhada, ganha os pingos (`provas/pingos_0..3`), também na onda da Mansão (`Resto.molhar()`).
  - **Fogo:** `Chama` usa `fogo_caldeira_0..5` a 0,10 s, base no nó `brasa`. Tem leito de brasa (`brasa_0..1`, 0,4 s) e fumaça com `fumaca_0..3` a 0,25 s, saindo do nó `fumaca` e tingida: branca na cheia, cinza escuro na baixa. Na cheia a chama some e fica só a brasa. Nenhuma omni nova.
  - **Borda:** `espuma_borda_0..3` deitada (0,75 m, v = 0 na face) no passo da água (0,30 s). `espuma_anel_0..3` no pé das estacas de fita e das pedras. `borda_pedras_2m` alternando com `pedra_limo` no cais, nos lados da carreira, na varanda, no armazém e na beira do canal; no canal ficam 0,35 m mais fundas. `pedra_limo` também nos cantos.
  - **Mundo:** `rua_fundo.glb`, casario perto (z 24) e longe (z 40, mais as pontas x −40 e 48), morro (z 70), 2 navios e a ilha, todos em cartão sem luz. O anel de navios aprovado ficou.
- **D072 nos 5 cenários:** `deco_livre` dá OK com 154.592 provas e 0 falhas (antes: 19.612 falhas em 159.304).
  - Torre: as provas do canteiro do jardim são desenho do nível (ficam entre as plantas de propósito) e saíram da conta.
  - O ponto de pé agora vale em qualquer sala, inclusive "fora" da Torre P, onde ficam as pegadas do roubo.
- **P26:** as janelas do armazém (s: x −9 e −3; o: z 0) entraram no `excl` das paredes.
- **Carreira `sem_objetos`:** resto, guardar e queimar não nascem na rampa. A ferramenta fina escorregava até o bote e o robô não a pegava (roubo M ficava com 6 abertas).
- **Moinho:** saiu a âncora (−1,9; 3,0) junto da travessia do canal. Com o D072, o roubo punha dano ali e o robô caía na água (13 abertas no P). O `moinho.json` foi reformatado pelo `json.dumps`, sem mudar o conteúdo além disso.
- **Densidade por ataque:** `densidade_<ataque>` no JSON do cenário substitui a do cenário só para aquele ataque. No Porto, o roubo M tem mais manchas e mais guardar, e o dragão M tem menos restos.

## Números
- **Robô (0 erros em todos; tabela completa no DEVLOG r32):**
  - Porto P 79,7 / 76,8 / 74,8 e Porto M 81,0 / 81,6 / 85,0 (dragão / roubo / slime), com 0 abertas. Logs em `evidencias/greybox/r32d-porto` (P) e `r32g-porto` (M).
  - Abertas fora do Porto:
    - Forja dragão G: 15, porque o conserto do armário falha (`lab_anel_pronto`, o mesmo do r31b P) e trava o guardar;
    - Forja roubo M e G: 2 cada, porque o robô não chega ao lado de uma gaveta;
    - Torre: em todas, como no r31.
  - **Mansão dragão M em 97,5%** (78,7 no r31b): não investiguei.
- `dano_giro`: OK com 2.091 danos.
- `porto_agua_x_moinho`: mar contra canal do Moinho, ΔH 20 e ΔL* 1, **falha**. Não mudei a cor do oceano (pedido).

## O que ficou aberto
- **Coca:** sem casco nem mastro (a arte diz que falta); de longe lê como caixote flutuando.
- **Fumaça:** com a arte ela lê como coluna, branca na cheia e escura na baixa. A arte a julgou fraca (76).
- **`placa_parede`:** não há dano de placa no Porto. A "placa sem modelo" do D073 era o estrado de parede (o `trocar_danos` apagava o modelo), que agora usa `dano_estrado`. A peça ficou sem uso.
- **Pedras de borda:** no sol leem claras e redondas, como uma fila de bolas, mais ainda na beira do canal. É para a arte (ela já disse que estão "muito em pé").
- **Prancha** (P18): continua sem montar, porque não há lugar dela no desenho do nível.
- Não conferido: as provas molhadas no jogo (só em código) e a placa da carroça de perto.

## Próximo
- O dono joga o r32 pelo cartão (`processes/rodada-com-o-dono.md`). Nada escala antes disso.

## r32b (depois da reauditoria 72/100 e do lote r5)
**BUILD r32b na 8124 (`index.pck?v=c68ffa4fff`, conferido com curl e `--main-pack`). Ainda não jogado por uma pessoa.**

- **As duas divergências do crítico:**
  - Os `dano_*.glb` estão em uso; tábua e barril saem do degrau e da cadeira do kit, que são raros. Prova com `--lab-vitrine-danos` e `--lab-consertar-tudo`: `_f_r32b_d_danos.png`.
  - A chama da arte estava escondida dentro do tacho e agora lambe os lados dele: `_f_r32b_n_fogo_3quadros.png`.
- **Itens 1 a 8 e lote r5:** feitos; detalhes na entrada r32b do DEVLOG. Em resumo:
  - N3 era a maresia; a coca voltou como barco do r5 e é cenário sem acesso;
  - o trio de pedras é espaçado e também quebra a vala e o degrau;
  - a grade da varanda nasce de novo no dragão e no slime do M (folga pelo lado fino);
  - a praça ficou mais curta e com objetos, e o chão tem mipmap;
  - o toldo ganhou colisão só para o jogador;
  - o lampião consertado acende e fica reto;
  - Mansão dragão M em 84,7% (o relógio ganhou lugar fixo);
  - Forja roubo M em 62,9% (passagem entre móveis-dano).
- **Robô:** tabela no DEVLOG. Logs do Porto em `evidencias/greybox/r32i-porto` (P) e `r32k-porto` (M); Mansão em `r32i-mansao`; Forja e Moinho P/M em `r32h-*`.
- **Aberto:**
  - Forja dragão G com 15 provas abertas: o conserto do armário falha no robô, como no r31b P. Não investiguei.
  - Torre com provas abertas no robô, como no r31.
  - O limo da `parede_2x3_maresia` aparece como mancha verde no sol (`r32b_q_E_0.png`): avisar a arte.
  - A vala continua sendo um canal reto; as pedras só quebram a aresta.
  - O convés da coca não tem colisão andável. Não é preciso, porque não há acesso.

## r32c
**BUILD r32c na 8124 (`index.pck?v=fb854ec78c`, conferido com curl e `--main-pack`).** Os 5 itens do Porto estão feitos (entrada r32c do DEVLOG). Evidência saída do pck: `_f_r32c_b.png` e `_f_r32c_n_fogo_3quadros_pck.png`.
