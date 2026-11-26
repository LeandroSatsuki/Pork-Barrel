# Handoff: greybox jogável do protótipo
Data: 2026-11-22 18:00 · Agente: game-programmer (subagente, Claude) · Fase do ciclo: 2 (greybox)

## Resultado prático
O loop inteiro do GDD §2–§10 roda no Godot 4.6.2 (GL Compatibility, 640x360 esticado): título → escritório → forja em 1ª pessoa → laudo com carimbo → cláusula → próximo dia; depois do 3º contrato, fim da semana (promovido/demitido) → quadro da árvore. Provas e objetos interativos são primitivas com cor semântica; o cenário é o kit da sala. **Ainda não jogado por uma pessoa.**

## Estado dos entregáveis
| ID | Entregável | Estado | Evidência |
|---|---|---|---|
| G01 | Greybox jogável | verificado-agente | `evidencias/greybox/*.png`, `contrato_p_seed{7,8,9,10}.log` |
| G02 | Cenário que joga um contrato | verificado-agente | `game/lab/scenarios/contrato_p.json`, `contrato_p_run.log` |
| G03 | Export Web de teste | implementado (não aberto em navegador) | `game/build/web` (37 MB) |

## O que falta (em ordem)
1. Portão "divertido sem arte?": o dono joga 2–5 min (`processes/rodada-com-o-dono.md`).
2. Change Requests ao game-designer (abaixo): bônus de pressa, pedido do P abaixo da faixa, regra do demitido, sino em qualquer lugar.
3. Abrir o export Web num navegador (servidor local) e conferir o primeiro quadro, a captura do mouse e o áudio.
4. Medir esfregar com mão humana (o robô do cenário fecha uma mancha de 0,3–0,4 m² em 1,1–2,6 s; o FEEL pede 1,2–1,8 s para 0,6 m²).

## Arquivos
- Novos: `game/scripts/{feel,txt,som,jogo,gerador,ui,main}.gd`, `game/scripts/telas/*.gd`, `game/scripts/local/*.gd`, `game/cenas/main.tscn`, `game/lab/` (probe, tune_panel, cenários), `game/export_presets.cfg`, `game/.gitignore`.
- Alterados: `game/project.godot` (cena principal e autoloads), `tools/godot-lab/lab_probe.gd` e README (passos de mouse), `knowledge/licoes.md`, `PROJETO.md`.
- Tuning único: `game/scripts/feel.gd` (F1 no jogo abre o painel).
- Não mexido: `game/scripts/teste_atmosfera.gd` (a montagem da sala e da luz foi copiada para `scripts/local/sala.gd`).

## Como verificar
- Jogar: abrir `game/` no Godot e rodar (F5). WASD, mouse, Shift, clique esquerdo (esfregar/pegar/martelar; com o resto na mão, arremessa para a mira), direito (larga), segurar E (sino), T (Hora do Chá, se comprada), ESC pausa, R reinicia o contrato, F3 debug, F1 tuning.
- Cenário: `Godot --headless --path game -- --lab-sem-save --lab-jump=local --lab-seed=7 --lab-scenario=res://lab/scenarios/contrato_p.json`.

## O que quebrou e como foi consertado
- Telas com tudo colado no canto → `set_anchors_and_offsets_preset` (lição em `knowledge/licoes.md`).
- Fuligem invisível/branca: a textura de emissão não se aplicava → emissão pela cor e fuligem azul-tinta.
- Robô de entrada: botões soltos pela perda de foco no Movie Maker, clique antes da mira, telas que não liam `action_press` → corrigido no `lab_probe.gd` e no jogador.

## Decisões tomadas e questões em aberto
- (r2) 1º clique pega o resto, 2º clique arremessa para a mira, clique direito larga.
- Bolsa = pedido inicial − pedido atual + extras. Prova que cresce aumenta o pedido e a bolsa encolhe na hora.
- Demitido: 50% das comissões da semana viram economias (o GDD diz "guarda 50% das economias"; interpretação a confirmar).
- Sino: segurar E em qualquer lugar (GDD diz "no sino").
- M e G usam a mesma sala com mais provas e mais tempo (o GDD fala em depósito e quintal).
- Bônus de pressa: resolvido no CR-01 (`pressa_min_limpo` 0,8) e no r2 (0,5 coroa/s).

## Passe de correção r2 (crítica de jogabilidade r1, pedido do orquestrador)
- Tempo P 100 s, M 140 s, G 180 s; pressa 0,5 coroa/s (só com 80% limpo, CR-01); comissão mínima 0.
- Cota da semana = `cota_frac` 0,65 × soma dos 3 pedidos da semana (sem cláusulas), × (1 + `cota_sobe`)^(semana−1) com teto de 95%. Semana 1 da seed 7: soma 1.149 → cota 747, mostrada no escritório. **Atenção:** com o +40% do GDD, a semana 2 pede 91% da soma; o dono deve afinar `cota_sobe`.
- Custos dos nós ×2,5 (300/500/375/625/375/750 = 2.925 no total).
- Pegar: 1º clique pega, 2º clique arremessa para a mira (força pela velocidade do mouse, mínimo 9 m/s), clique direito larga. Peso lateral do flick 0,15 (`arremesso_lado`).
- Onboarding no 1º contrato da run: "Clique e esfregue", "Pegue e jogue na fornalha" (com seta pulsando na boca) e "Martele no ritmo", cada dica some ao fazer a ação. Rótulos "Claim/Pedido" e "Your cut/Sua parte"; as moedas saem do número do pedido. A dica do sino só aparece com 50% limpo ou nos últimos 30 s.
- Pedido e sua parte nunca mostram número negativo.
- Cartão "Clique para começar" ao entrar no local: o clique captura o mouse e só então o relógio anda (`--lab-cartao` mostra o cartão em modo lab).
- Cenários convertidos para os controles novos; novo `primeiro_minuto.json`. Logs em `evidencias/greybox/r2-logs/`; capturas `09*_minuto1_*.png` e `09e_cartao_clique_para_comecar.png`.

## Skills que o próximo deve ler
- `.agents/skills/greybox-gate/SKILL.md`, `.agents/skills/game-feel/SKILL.md`, `processes/rodada-com-o-dono.md`

## Passe r05 (arte integrada, 22/11 noite)
- Sala: pilar `kit/canto.glb` na quina (3,75 cm para fora do canto); `rodape_2m` e `piso_sujeira_borda` filhos de cada parede, em local (0; 0; 0,2875) e (0; 0; 0,3475). Na parede da porta só os trechos fora do vão, escalados em x. O decal não projeta sombra.
- Slime: os restos usam `gosma_pedaco.glb` (achatado, colisão em caixa 0,247 x 0,0375 x 0,197). As manchas usam a textura de `gosma_poca` (chão) ou `gosma_parede` (parede) recortada pelas UVs do atlas; a máscara de esfregar recorta o alpha por cima. O tamanho segue a arte: poça 1,2 x 0,9 e escorrido 0,8 x 1,2, × 0,75–1,0.
- Marca `BUILD r05` no `jogo.gd`; export Web carimbado (`index.pck?v=a46cd6f0c6`).
- Capturas: `evidencias/greybox/10_r05_*.png`, `10b_r05_*`, `10c_r05_*`.

## Passe r05b: a "travadinha" no fim da gosma
- **Medida:** `--lab-quadros` mede o tempo real dos 20 quadros depois de cada prova fechada (`Jogo.medir_quadros`). Usar o `Godot_v4.6.2-stable_win64.exe` com `--log-file`: o console do `_console.exe` custa 10–30 ms por `print` e falseia a medida.
- **Causa principal:** quando a mancha fechava a 96% com o botão ainda apertado, o resto do gesto de esfregar virava giro de câmera no mesmo instante. A câmera dava um tranco e desenhava pela 1ª vez materiais ainda não vistos, compilando shader. Pior quadro: 28–30 ms (40–63 ms com o console).
- **Correções:**
  - novo estado `travado`: a câmera segue travada até soltar o botão (FEEL §2);
  - aquecimento no carregamento: câmera girando 8 quadros pela sala, clarão e partículas desenhados uma vez;
  - pool de partículas com material único; clarão com material único;
  - estilos das moedas em cache e glifos dos números aquecidos;
  - o quad da mancha fechada é escondido em vez de reenviar a textura;
  - os logs `LAB` só imprimem em modo lab (e são guardados com `--lab-quadros`);
  - o chiado pausa em vez de `play`/`stop`.
- **Depois:** pior quadro ao fechar a mancha 18,0–18,8 ms (vsync 16,7); resto 18,0–18,7; dano 21,2–21,9 (com hitstop). No Web não foi medido.
- `BUILD r05b`; export Web carimbado `index.pck?v=88facd4ea4`.

## r3 (D019): as 5 ações e os acontecimentos slime, dragão e roubo
- **Sorteio:** slime, dragão e roubo (`Gerador.SORTEIO`); o código do gigante fica.
- **Kits:**
  - roubo: pegadas de bota em trilha até o barril (×2 no laudo enquanto o tesouro está lá), gaveta e cofre, 8 de guardar, pé de cabra, tesouro em cima do barril;
  - dragão: escama grande no fole e escamas pequenas como resto.
- **Consertar** (`dano.gd`): anel por prego, de 3 a 5 pregos (goteira 2), fecha em 0,8 s, perfeito ±0,06 s, bom ±0,15 s. Errar entorta o prego (+1 clique para endireitar). O clique é avaliado na hora; o impacto vem 3 quadros depois.
- **Guardar:**
  - estante na parede leste e painel de ferramentas na parede norte (`Sala.SLOTS`), com contornos translúcidos que brilham ao segurar um objeto da classe (até 8 m);
  - encaixe magnético a 0,5 m, só no contorno certo, com "clac".
- **Queimar:**
  - a prova chega à boca e fica no fogo; **clique repetido perto da fornalha** (até 3 m) bombeia;
  - 8 bombadas; parado mais de 0,45 s, a barra cai 10%/s;
  - afastar-se mais de 3 m derruba a prova no chão com a barra guardada.
- **Levar ao carro:**
  - segurar o botão o caminho todo; soltar = cai (de 0,6 m não quebra); 2,7 m/s;
  - bater acima de 3,5 m/s quebra em 3 cacos que valem a metade (levar os cacos à carroça);
  - a mola é mais lenta e há carência de 0,5 s ao pegar; a câmera não oscila.
- **Laudo:** seção "O que deu errado" com a causa de cada erro.
- **Escritório:** uma linha com o acontecimento e os ícones das ações (`UI.linha_acoes`/`UI.icone_acao`, fáceis de trocar).
- **Dicas na 1ª vez de cada ação:** anel, contorno, fogo, fole, carroça.
- **Robô** (`lab/gerar_cenarios_r3.py`, `lab/resumo_r3.py`): limpa tudo no P em 32 s (slime), 35 s (dragão) e 78 s (roubo). **Folga grande no slime e no dragão.**
- `BUILD r3`; export carimbado `index.pck?v=2f44275a29`.

## UI r1 (D020): o protótipo HTML aprovado no jogo
- **Tema único:** `res://ui/theme.tres`, gerado por `res://ui/gerar_tema.gd`. Tem os tokens do `base.css` (tipo "Tokens", lidos por `UI.cor()`), variações de texto (Texto10/12, Display14–40, Claro, Voa), papel 9-slice (cantos de 3 px), Dica, Dia, Qtd, Preco e Button. Configurado em `gui/theme/custom`; `window/stretch/scale_mode="integer"`.
- **Sprites:** 143 PNGs em `res://ui/sprites/`, exportados 1:1 do `pixel.js` por `ui-proto/exportar_png.mjs` (node, canvas em memória, sem redesenho): normal, `_apagado`, `_silhueta`, papéis, rolo, fita, moldura, quadro mini, placa da árvore e cartões.
- **Telas:**
  - **Escritório (`telas/escritorio.gd`):** contrato A, com retrato por tacha, valor/tempo/sala, 5 ações (a ausente em silhueta, contagem ×n, descrição só no hover via `ui/dica_hover.gd`), assinatura ×, selo que respira, brilha e racha com lascas e "A Forja...", calendário, cota, economias e quadro.
  - **Laudo (`local/laudo.gd`):** "LAUDO DO FISCAL"; provas com ícone · o quê · onde · valor (gato e coberto riscados), erros com causa, queixa, totais, comissão contando e carimbo PAGO PARCIAL/NEGADO em escala 3→2→1 com hitstop, tremor de 2 px e respingos. O HUD some no laudo.
  - **Árvore (`telas/arvore.gd`):** placa ameixa, 3 ramos × 6 nós (os 6 do GDD compram, 12 com cadeado), barbante pixel a pixel, preço, borda piscando e compra animada (moedas, percevejo, poeira, barbante com balanço, revela o próximo).
  - **HUD (`local/hud.gd`):** relógio, Pedido e Sua parte em papel, mira de cantoneiras com ícone do verbo, dica com ícone do mouse e "E tocar o sino".
- **Fontes PENDENTES:** Jersey 10 e Pixelify Sans não foram baixadas (o download precisa da autorização do dono). O tema cai na fonte padrão; ver `ui/CREDITS.md`.
- **Capturas:** `evidencias/greybox/ui_*.png` e `lado_a_lado_ui_*.png` (jogo à esquerda, protótipo r2 à direita).
- `BUILD ui1`; export carimbado `index.pck?v=6fe8b3c3e9`.

## r4 (D021): o que o dono pediu depois de jogar a r3 + UI (sem mexer em mecânica nem nos pins)
1. **Limpar:** o "quadrado" do fim da mancha era o clarão retangular do fechamento. Saiu. A mancha agora se dissolve pela própria máscara, de fora para dentro, em `dissolve_t` 0,25 s (`mancha.gd`, `_dissolver`).
2. **Laudo:**
   - o texto cabe em PT e EN: "o quê · onde" em Labels com reticências e frases de erro curtas;
   - o laudo surge como um contrato que sobe do pé da tela (`laudo_entra_t` 0,4 s, em 8 passos);
   - cabeçalho com o nome e o selo da empresa.
3. **Guardar:**
   - dica "Leve até o lugar dele" / "Put it back where it belongs";
   - seta para o lugar livre da classe: sobre o lugar, quicando com o ícone; fora da tela, na borda, com o ícone num papel;
   - contorno com brilho forte.
4. **Modo ajuda** (`Jogo.modo_ajuda`, salvo, ligado por padrão): ligado, as dicas aparecem sempre; desligado, só no 1º contrato e na 1ª vez de cada ação. O botão fica no título e na pausa.
5. **Árvore:** teia de investigação. Os fios principais ganharam mais caimento; há fios cruzados entre ramos e 12 post-its e recortes com rabiscos e alfinetes, cada um ligado ao nó mais perto. Os 3 ramos continuam presos ao ESCRITÓRIO.
6. **Menu inicial:**
   - fundo da mesa de madeira (textura pixel do protótipo, `ui/sprites/mesa.png`);
   - opções dentro de um contrato que se fecha (os rolos se encontram) e reabre;
   - páginas: principal (Jogar, Opções, Idioma, Modo ajuda, Créditos), jogar, opções e créditos.
7. **Escritório:**
   - 2 contratos na mesa (`Jogo.contratos_da_mesa`); o 2º é ARRISCADO (+35% de valor, `arriscado_valor`, mesmo relógio);
   - clicar abre o pergaminho; o selo é "Assinar"; "◂ Mesa" volta;
   - empresa provisória: chaves `empresa` e `empresa_sigla` + `UI.selo_empresa`, no contrato, no laudo, no menu e nos cartões da mesa.
8. **Capítulo:** `res://dados/capitulos.json` (um por semana; repete o último) e `Jogo.capitulo_txt()`, mostrados no cartão "Clique para começar", no escritório e no menu Jogar.

- **Capturas:** `evidencias/greybox/r4_*.png` (13).
- **Cenários r3:** 0 erros.
- `BUILD r4`.

## r5 (D022–D025): Pork Barrel ganha narrativa (narrativa-r1 §3; falas em `game/dados/narrativa.json`, texto intocado)
- **Diálogo** (`game/ui/dialogo.gd`, reutilizável):
  - modo "cena": tela escurecida, retrato 2x à esquerda ou à direita (o Barão fica à direita), balão de papel, texto a `dialogo_cps` 70 letras/s, clique completa e depois avança, botão Pular;
  - modo "balão": pequeno, passivo;
  - tremidinha no retrato nas expressões "grita" e "furioso";
  - `{kw}` vira ouro sublinhado (`Narrativa.bbcode`).
- **Retratos PROVISÓRIOS** em pixel por código (`ui-proto/retratos_placeholder.mjs`): `res://ui/retratos/<quem>_<expr>.png`, 4 expressões para hogsworth, bart, ulrich, gertrude e bodo (20 PNGs). Para trocar pela arte final, basta substituir os PNGs.
- **Abertura** (`telas/abertura.gd`): toca no 1º "Ir ao escritório" da run (`Jogo.abertura_vista`, que volta a false quando o jogador é demitido).
- **Contrato:**
  - `Gerador` sorteia a fala de `aberturas_contrato` do acontecimento; ela define o segurado e a pista do contrato;
  - ao abrir o pergaminho, o segurado fala num balão à esquerda;
  - o retrato do pergaminho passa a ser o do segurado.
- **Pista secreta** (`local.gd`, `LUGAR_PISTA`; o recibo fica em cima do cofre):
  - é um objeto pequeno cor de creme, com verbo "guardar no bolso (E)"; pegar e apertar E guarda;
  - se for jogada na fornalha, se perde;
  - fica em `Jogo.pistas`, salva no save, com o contador "Pistas N" no HUD.
- **Quadro:** a foto do Barão no canto direito e as pistas como post-its novos (borda de cera), com o texto "quadro" no hover e barbante até a foto.
- **Laudo:** depois do carimbo, o segurado reage: feliz (≥60% pago), desconfiado (20–60%) ou furioso (<20%). Com "foi o gato", o furioso usa a linha do gato.
- **Fim da semana:** o Barão fala "promovido" (a 2ª linha só com 2 ou mais pistas) ou "demitido".
- **Capítulo:** vem de `narrativa.json` ("Capítulo 1: Fogo, Ferro e Furo"). O `capitulos.json` não é mais lido.
- **Cenários:** `game/lab/scenarios/r5_pista.json` e `r5_abertura.json`. Logs em `evidencias/greybox/r5-logs/`; capturas em `evidencias/greybox/r5_*.png`.
- `BUILD r5`.

## r6 (D026, D027): a história sai da fase; o contrato vira contrato de verdade
1. **Pista fora da fase (D026):**
   - flag `"pistas_na_fase": false` em `feel.gd`; o código continua lá;
   - desligados: o objeto da pista e o "guardar no bolso" (`local.gd` `_criar_pista`), o contador Pistas do HUD (`hud.gd`) e os post-its de pista e o barbante deles no quadro (`arvore.gd` `_n_pistas_quadro`); a foto do Barão fica;
   - `{kw}` não é mais destacado (`Narrativa.bbcode` limpa as marcas quando a flag está desligada) e as marcas saíram das falas de `narrativa.json` (o texto não mudou; o arquivo foi regravado com indentação de 2 espaços).
2. **Episódios:** `narrativa.json` aceita um bloco opcional `"episodios": { gatilho: [falas] }`. Cada fala é `{quem, expr, fala:[EN,PT], efeito?}`, e `efeito` pode ter `tremor: true`, `zoom: 1.5` (escala inteira do retrato), `pausa_ms: 600` (espera antes do texto) e `som: "carimbo"`.
   - Gatilhos lidos: `abertura`, `fim_semana_<N>_promovido` / `fim_semana_<N>_demitido` (sem o N, `fim_semana_promovido` / `fim_semana_demitido`), e `novo_capitulo_<N>` (toca no escritório depois da promoção, via `Jogo.episodio_pendente`).
   - Sem o gatilho, cai no formato atual (`abertura`, `fim_semana`); `se_pistas_min` continua valendo. Funções: `Narrativa.episodio`, `Narrativa.para_dialogo`; `Dialogo.fala(quem, expr, par, efeito)`.
3. **Contrato de verdade (D027):**
   - brasão PROVISÓRIO `ui/sprites/brasao.png` (32×36, escudo com porco, faixa de ouro e barril; gerado por `ui-proto/brasao_placeholder.mjs`) no topo dos 2 cartões da mesa e do pergaminho;
   - cláusulas em linhas finas e o campo "Assinatura / Signature";
   - "Assinar": o rabisco do Bart é desenhado em `assinatura_t` 0,5 s, o carimbo da empresa bate (logo PB + PORK BARREL ASSURANCE + slogan na língua do jogo, escala 3→1, −7°, tremor de 2 px) e só então o selo racha e o jogo vai ao local;
   - o carimbo é compartilhado (`UI.carimbo` + `UI.ajustar_carimbo`): o laudo (PAGO PARCIAL / NEGADO) também leva o logo PB.
- **Cenários:** 0 erros em r3_anel, r3_guardar, r3_limpa_tudo_seed7, r3_fole_seed9, r3_levar, r5_pista_seed7 (a pista não aparece), r5_abertura, ui_selo e o novo `r6_assinar.json` (escritório → assinar → local). Logs em `evidencias/greybox/r6-logs/`.
- **Capturas:** `evidencias/greybox/r6_mesa_brasao.png`, `r6_contrato_brasao.png`, `r6_assinatura.png`, `r6_carimbo_empresa.png`, `r6_local_sem_pista.png`, `r6_laudo_carimbo_pb.png`.
- `BUILD r6`; export carimbado `index.pck?v=fe12fe1538`, servido na porta 8124 (servidor do dono).
- **Notado e não mexido:** nos cartões da mesa, a frase do segurado sai numa linha só e é cortada (vem da r5).

## r7 (D029, D030): narrativa nova (narrativa-r3 §5): elenco do escritório, dicas, artefatos com dono
- **`narrativa.json`** foi reescrito pelo coordenador. O jogo agora lê:
  - `episodios`: abertura, fim_semana_1/2_promovido, fim_semana_promovido, fim_semana_demitido, novo_capitulo_2;
  - `escritorio.dicas` e `bonus_texto`;
  - `artefatos_dono` e `interrogatorios`.
  - `abertura` e `fim_semana` antigos vazios não quebram o jogo: o episódio vem antes.
  - Nada na UI aponta o estagiário.
1. **Elenco (retratos PROVISÓRIOS, `ui-proto/retratos_placeholder.mjs`):**
   - rosana (rabugenta, irritada, desconfiada, sorriso_forcado);
   - juninho (sorriso, preocupado, animado, inocente);
   - gato (tedio, desdem, dormindo, olhar).
   - Nomes: `n_rosana`, `n_juninho`, `n_gato` (txt.gd).
   - Rosana e o Gato falam do lado direito; o Juninho, do esquerdo.
   - Os efeitos (tremor, zoom em escala inteira, pausa_ms, som) foram testados na abertura real e aparecem no log `LAB dialogo ... efeito=...`.
2. **Gato no escritório** (`escritorio.gd`, `_gato`), sem texto:
   - anda de um lado para o outro no pé da tela e deita na almofada do "cantinho do chefe";
   - em ~1 de 4 visitas está deitado sobre o crachá e a caneca da mesa do Juninho;
   - sprites PROVISÓRIOS em `ui-proto/escritorio_placeholder.mjs`.
3. **Dicas com bônus:**
   - ao abrir o pergaminho, com `dica_chance` 0,6, alguém entra pela direita e fala a dica do acontecimento (ou "*");
   - o bônus entra no contrato (`c["bonus"]`, um só por contrato) e aparece num post-it preso na borda do contrato;
   - quem assina antes da dica chegar não perde nada.
   - Bônus no local:
     - `prego_inicial`: `Dano.pre_pregar`;
     - `artefato_20`;
     - `fole_rapido`: −`bonus_fole` bombadas;
     - `pressa_50`: no laudo;
     - `luva_1`: a 1ª batida forte não quebra o artefato.
4. **Artefato com dono:**
   - em ~1 de 3 contratos (`dono_chance`), entre os do capítulo, sem repetir até esgotar (`Jogo.donos_vistos`, salvo), o artefato vira cartola, chinelo ou copinho;
   - tem forma e cor próprias e a etiqueta 3D "Pertence a: ?";
   - entregue na carroça, entra em `Jogo.fotos` (salvo): vira foto no quadro da árvore, ligada por barbante ao retrato pequeno do dono (o Barão usa a foto dele);
   - na volta ao escritório toca o `interrogatorios` dele;
   - o laudo usa o nome do objeto com dono.
   - Copinho de café de cenário: ~1 em 3 fases (`copinho_chance`), num canto, sem colisão nem verbo.
5. **Cartões da mesa:** o relato quebra em 2 linhas com reticências (autowrap antes do tamanho). No pergaminho, o relato inteiro aparece no balão.
- **Flags de lab novas:** `--lab-dica=0|1`, `--lab-dono=<id>`, `--lab-bonus=<id>`, `--lab-entregar`, `--lab-copinho`, `--lab-gato=juninho|almofada|anda`, `--lab-fotos=a,b`, `--lab-interrog=a,b`, `--lab-episodio=<gatilho>`, `--lab-semana=N`.
- **Cenários novos** (0 erros): `r7_abertura`, `r7_dica`, `r7_dono` (entrega → laudo → cláusula → escritório com interrogatório), `r7_fim_semana` (Rosana + novo_capitulo_2) e `r7_interrog`. Os de regressão também deram 0 erros. Logs em `evidencias/greybox/r7-logs/`.
- **Medidas dos bônus:**
  - prego_inicial: dano fechado em 2,72 s contra 3,55 s;
  - fole_rapido: 6,12 s contra 6,97 s;
  - luva e artefato_20 aparecem no log;
  - o efeito do pressa_50 no número não foi medido: o cenário não gera pressa.
- **Capturas:** `evidencias/greybox/r7_*.png` (13).
- `BUILD r7`; export carimbado `index.pck?v=2761bfebfd`.
- **Ainda não feito:**
  - a cartola é só um cilindro (sem aba);
  - o copinho de cenário fica em cantos escuros e quase não aparece nas capturas.

## r8 (D033): salas M e G da Forja (depósito e quintal), cenário como dados
- **Plano:** `niveis/forja.md` (função, camadas, checklist medido contra o FEEL; tempos 100/140/180 intocados).
- **Cenário = dados:** `game/dados/cenarios/forja.json`, lido por `scripts/cenario.gd` (`Cenario.de(id, tam)`, `salas_provas`, `sala_de`, `rota`). O arquivo define:
  - as salas: retângulo, teto, obstáculos, paredes onde cabem manchas, marcos do laudo e a "montagem";
  - as portas;
  - a mobília: onde ficam a estante e o painel;
  - por tamanho: salas, carroça, trilha de pegadas do roubo e luz;
  - `pecas`: arte por nome.
  - Moinho, Torre, Porto e Mansão entram com outro JSON e as montagens novas em `sala.gd`.
- **Tamanhos:**
  - **P:** oficina, carroça fora da porta. Igual à r7, mas o sorteio das posições mudou e o mesmo seed dá outro layout.
  - **M:** + depósito 4×4 m pelo vão da parede leste (0,975 m). Tem prateleira alta, caixotes, sacos e um lampião fraco. A estante e o painel de guardar vão para lá.
  - **G:** + quintal 8×6 m de terra com cerca de 1,2 m, lenha, poste com tocha quente e céu nublado de fim de tarde (frio). A carroça fica no quintal (2,6; 8,0).
- **Gerador:**
  - as provas são sorteadas pela área das salas do tamanho (goteira só em sala com teto);
  - gosma e fuligem também nas paredes do depósito;
  - as pegadas do roubo seguem a trilha do cenário (quintal → oficina → depósito → barril);
  - o artefato fica o mais longe da carroça entre 7 sorteios;
  - o laudo diz "no depósito" / "no quintal".
- **Entrega na carroça:** solto a menos de 1,3 m dela, onde quer que ela esteja (`sala.carroca`).
- **Arte da Noct NÃO integrada:**
  - `pecas` em `forja.json` (carroca, estante, painel) só troca o greybox com `arte_noct: true` em feel.gd;
  - `Sala._glb(caminho)` continua carregando qualquer GLB por caminho.
- **Robô (LabProbe, cópia em `game/lab/lab_probe.gd`):**
  - o goto segue a rota `lab_rota`: portas do cenário e contorno dos obstáculos e das mesas, cofres e gavetas no chão;
  - `"olhar": true` vira a câmera aos poucos para onde anda: carregando, o artefato vai na frente e não bate;
  - o "perto:" de alvo no chão procura um lado livre;
  - log `ROTA`/`GOTO ok ... (rota N pontos)`.
  - A cópia em `tools/godot-lab/` não foi atualizada.
- **`r3_levar` consertado:** pega, leva pela rota e entrega de verdade no P, no M e no G (no G, no quintal).
- **Cenários `r8_limpa_<sin>_<tam>`**, gerados por `game/lab/gerar_cenarios_r8.py` (conta as provas rodando o jogo; `--rodar` roda os 9). 0 erros. Tempo do robô contra o relógio:

| | P (100 s) | M (140 s) | G (180 s) |
|---|---|---|---|
| slime | 77 s, 0 restantes | 69 s, 0 | 115 s, 6 |
| dragão | 42 s, 3 | 73 s, 4 | 101 s, 4 |
| roubo | 50 s, 2 | 72 s, 2 | 95 s, 0 |

  - O artefato foi entregue em 8 dos 9; no dragão P quebrou.
  - As provas que sobram são falhas do robô, não da sala:
    - a brasa não pega a mira (`clique alvo=nada`);
    - algumas pegadas e manchas de parede se repetem até o tempo do passo acabar no headless; com captura a 30 fps a mesma mancha limpa.
  - Os logs e o resumo estão em `evidencias/greybox/r8-logs/` (`resumo_robo.txt`).
- **Regressão:** r3_anel, r3_guardar, r3_fole, r7_dono, r6_assinar, r7_abertura e r7_fim_semana deram 0 erros.
- **Capturas:** `evidencias/greybox/r8_*.png`: porta do depósito, estante e painel no depósito, prateleiras, quintal com carroça, oficina vista do quintal, levar pela oficina e entrega na carroça do quintal.
- `BUILD r8`; export carimbado `index.pck?v=e424cb35ff`; `dados/cenarios/forja.json` vai no pck.
- **Em aberto (para o dono):**
  - ainda não jogado;
  - a escala e a luz do quintal ainda não foram julgadas: o chão de terra fica alaranjado sob o céu;
  - o depósito ainda não tem janela;
  - no P/M, o lado de fora da porta continua no escuro, como antes.

## r9: lote 2 da Noct integrado (guardar: estante, painel, objetos; carroça)
- `arte_noct: true` em feel.gd. A arte de guardar entra quando `Sala.arte_guardar()` é verdadeiro: a flag ligada e os GLB presentes. Sem eles, o greybox volta sozinho.
- **Estante** (`guardar/estante.glb`):
  - encostada na parede leste da sala da mobília (oficina no P, depósito no M/G), girada −90°;
  - os lugares saem dos 19 nós `lugar_<classe>_N` (metadado `extras`: classe, forma, n);
  - o objeto encaixado fica no transform global do nó (centro da base);
  - colisão por peças (fundo, laterais, 4 prateleiras e tampo), para os objetos entrarem entre as prateleiras.
- **Painel** (`painel_ferramentas.glb`), base a 0,90 m na parede norte:
  - 6 lugares girados +90° em X;
  - a ferramenta só encaixa no desenho da mesma forma (tenaz, serrote ou lima; 2 de cada);
  - o gerador distribui as formas.
- **Contorno translúcido:** saiu. O lugar pintado basta. Ao segurar um objeto da classe, um brilho suave pulsa por cima do lugar, e a seta de destino (D021) continua.
- **Objetos de guardar:**
  - livro azul, vermelho ou verde; tenaz, serrote ou lima; panela ou caldeirão; pote de barro ou vidrado;
  - substituem as primitivas (`Gerador.MODELOS_GUARDAR`);
  - colisão por caixa do tamanho real, todos ≤ 0,35 m.
  - Lugares: 10 livros, 3 panelas, 6 potes, 6 ferramentas (`Sala.n_lugares`).
- **Carroça** (`guardar/carroca.glb`):
  - girada 180° (o brasão olha a porta);
  - colisão com base maciça, leito e 4 tábuas;
  - grupo `carroca`: encostar o artefato nela não o quebra;
  - entrega ao soltar a até 1,3 m dela (P fora da porta, G no quintal).
- **Lab:** `--lab-encaixar-tudo` põe todos os objetos de guardar no lugar (para capturas). Cenários `r9_guardar_tudo` e `r9_vitrine`.
- **Testes (0 erros):**
  - guardar com o robô: roubo P 8/8, M 7/8, G 8/8; dragão M 6/6 (painel); slime G 7/8;
  - `r3_levar` entrega em 5 de 6 seeds × tamanhos. No P da seed 2 o robô bate o artefato na bigorna (a oficina P é apertada).
  - regressão: r3_anel, r3_fole, r6_assinar, r7_dono.
- **LabProbe do laboratório atualizado:** `E:\Laboratory Game\tools\godot-lab\lab_probe.gd` (rotas `lab_rota`, `olhar`) e o README de lá.
- **Capturas:** `evidencias/greybox/r9_*.png`: estante com objetos, painel, carroça fora da porta, estante com potes no depósito (M), painel no depósito (G), carroça no quintal (G).
- `BUILD r9`; export carimbado `index.pck?v=963754a128`.

## r10: lote 1 da Noct integrado (provas, danos, queimar, artefatos)
- **Tabela por nome:** `Gerador.ARTE_PROVA` liga cada nome do gerador ao GLB (variações sorteadas) e ao tamanho medido da LISTA. Trocar a arte = mudar o nome ali. `Gerador.arte_de(nome, rng)` só devolve a arte com `arte_noct` ligado e o arquivo presente.
- **Manchas** (lama de bota e de casco, fuligem a/b, óleo, vinho):
  - decal = a textura do quad do GLB vira a base da máscara de esfregar, como a gosma (`local._base_decal`);
  - a fuligem fica quadrada (0,8–1,05 m);
  - as pegadas do roubo usam a bota.
- **Restos** (escamas a/b/c, telha, tábua, cacos) e **queimar** (pé de cabra, escama grande, carta): `Resto` com `forma: "modelo"` e colisão por caixa do tamanho medido.
- **Danos:**
  - o GLB fica dentro da peça, que entorta e endireita como antes;
  - pivô na base; na goteira, no topo, encostada no teto;
  - os pregos são os nós `prego_N` (a cabeça do modelo vira o prego do anel e afunda ao bater);
  - a quantidade continua a do Feel (pins P4/M5/G5): faltando nós, os extras vão entre dois nós; o cofre tem 3 nós, então no P ganha 1 extra;
  - a mesa achatada, a gaveta, o cofre e a cadeira ficam com a base no chão.
- **Artefatos:** ovo de slime, dente de ouro derretido, saco do tesouro (em cima do barril).
  - Os com dono do r7 usam `cartola_ggg`, `chinelo_casco` e `copinho_cafe_pb`; o `carimbo_rh` continua greybox.
  - O copinho de cenário é o copinho PB.
- **Sorteio novo:**
  - poça de óleo (50%, qualquer acontecimento);
  - cacos de cerâmica (50%, qualquer);
  - cadeira quebrada como dano extra (50%, M e G);
  - carta lacrada como 2ª prova a queimar no G do roubo.
  - O vinho fica fora (é do assassinato); o gigante continua fora do sorteio.
- **Bug corrigido:** artefato quebrado enquanto mirado deixava `jog.alvo` apontando para um nó liberado (centenas de `previously freed` por quadro). Agora `jogador._mirar`, `_trocar_alvo`, `local._onboarding` e `hud._desenhar_mira` checam `is_instance_valid`.
- **Robô limpa tudo** (`LOGS_RODADA=r10-logs python lab/gerar_cenarios_r8.py --rodar`):
  - headless deu 0 erros depois da correção;
  - o headless não limpa algumas manchas de parede; com janela, a mesma cena limpa. Ex.: slime M headless 0/9 manchas, com janela 9/9, 0 restantes em 101 s de 140.
  - Tempo com janela: slime M 101 s (0 restantes), slime G 108 s (2), dragão M 64 s (7), dragão G 71 s (18).
  - No dragão o robô não acerta a fornalha ao arremessar as escamas pequenas e não esfrega as brasas: é a mira do robô, não a sala.
  - O `r3_fole` às vezes fecha e às vezes não (o cenário para o fole de propósito).
  - Logs em `evidencias/greybox/r10-logs/` (`*_janela.log` = com janela).
- **Regressão:** r3_anel, r7_dono (cartola entregue, FOTO), r9_guardar P 8/8, r6_assinar, r3_levar G (entregue), r7_fim_semana e r3_fole deram 0 erros.
- **Capturas no jogo, com a luz da sala** (`evidencias/greybox/r10_*.png`, 15):
  - P: ovo, prateleira derretida, restos e poça, porta chamuscada, escama grande, escamas, fuligem, saco no barril;
  - M: gaveta e cofre, pé de cabra, cacos, pegadas de lama, dente de ouro, mesa achatada, escamas e brasas.
  - Cenário `r10_vitrine` (olha cada grupo).
- `BUILD r10`; export carimbado `index.pck?v=da7caecc17`.
- **Em aberto:**
  - a fuligem escura some no chão escuro da oficina: o dono precisa julgar a leitura;
  - o brilho de destaque nos modelos de dano é laranja suave;
  - a goteira no teto quase não se vê de baixo.

## r11: lote 3 da Noct (depósito e quintal) integrado pelo cenário
- **Mobília como dados:** `dados/cenarios/forja.json` → `salas.<id>.props`: lista de `{glb, pos, rot, col {caixa|cil, centro}, luz {cor, energia, alcance}}`. A Sala monta isso com `_props_sala` quando `arte_noct` está ligado e o 1º GLB existe; sem isso, volta o greybox. O quintal tem ainda:
  - `chao` (módulos 2×2 de terra e grama, 40% grama, sorteio fixo, 1 cm de sobreposição na emenda; nenhuma linha apareceu nas capturas);
  - `mato` (18 cartões, sem colisão, perto das bordas, longe da carroça e dos obstáculos).
- **Depósito (M/G):**
  - prateleira alta na parede sul; caixote grande PB com o pequeno em cima (canto noroeste); caixote grande perto da porta;
  - sacos de carvão e farinha na parede oeste; tonel; escada encostada a −15° em X ao lado do painel (colisão só na base, para não prender); barras de ferro sob o painel;
  - lampião na parede oeste a 1,7 m, com OmniLight quente no nó `luz`.
- **Quintal (G):**
  - cerca de 2 m (oeste e sul), com poste na ponta e portão no meio do lado sul;
  - muro baixo de pedra a leste;
  - poço, lenha, bigorna velha, poste com tocha (luz no nó `luz`) e a carroça.
- **Luz:**
  - as luzes ficam na raiz da cena, na posição global do nó `luz`, e o modelo do lampião ou da tocha não faz sombra: sem isso a chama ficava presa dentro da própria peça e a sala ficava escura;
  - céu frio mais fraco (direcional 0,3);
  - tocha 1,5/4,5 m: perto dela o chão ainda puxa para o laranja, é a luz quente.
- **Gerador:** os obstáculos do depósito e do quintal batem com a mobília nova. A trilha de pegadas do G desvia do poço. As pegadas pulam os pontos cobertos por gaveta, cofre ou mesa, onde ficariam escondidas e o robô travava.
- **Testes (0 erros):** robô limpa tudo do roubo P/M/G = 0 restantes (97, 87 e 93 s de 100/140/180), artefato entregue nos três; também r3_levar G, r6_assinar e r7_abertura.
- **Capturas:** `evidencias/greybox/r11_*.png`: depósito montado (G e M), prateleira alta, escada e estante, quintal com carroça e tocha, poço e lenha, carroça e muro, vista da oficina a partir do quintal.
- `BUILD r11`; export carimbado `index.pck?v=de084052ed`. O servidor do dono não foi mexido.

## r12a (prioridade do dono): esfregar com o mouse capturado e travadinha no fim
- **Esfregão 3D** (`jogador.gd`, `_esfregao_*`):
  - o mouse continua capturado; ao esfregar, a câmera trava como antes e o movimento move o ALVO do esfregão na mancha;
  - uma cabeça de esfregão 3D (base de madeira e 7 franjas), com cabo até a mão no canto de baixo da câmera, segue o alvo com mola (`esfregao_mola` 22/s);
  - a cabeça inclina na direção do movimento (`esfregao_incl` 18°) e solta espuma;
  - o ponto de limpeza é a própria cabeça: limpa o caminho que ela fez, com o mesmo pincel, a mesma taxa por movimento e o fechamento a 96%;
  - o cursor 2D do HUD saiu.
- **Fim sem travadinha:**
  - a mancha tem shader próprio (`scripts/local/mancha.gdshader`);
  - o dissolve virou um uniform (`corte` de 1 a 0) sobre a máscara já enviada. Antes, cada quadro do dissolve recalculava e reenviava a máscara inteira (CPU + upload de textura no WebGL);
  - o `sumir()` não calcula mais o limiar por pixel;
  - o aquecimento do local pré-desenha os números que voam (as duas fontes, todos os dígitos) e uma moeda.
- **Medida** (nativo, mesmo renderer GL Compatibility, vsync 60, `--lab-quadros`, robô `r8_limpa_slime_P`):

| | Pior quadro, 1º fechamento de mancha | Pior quadro, demais fechamentos |
|---|---|---|
| Antes | 33,1 ms | 18–22,5 ms |
| Depois | 18,2 ms | 17,6–18,5 ms (meta ~20 ms) |

  - Logs em `evidencias/greybox/r12a-logs/antes_quadros.log` e `depois_quadros.log`.
- **Web:** não deu para medir no Chrome do dono. O painel de navegador do app está oculto e roda o WebGL em software (cada iteração ~50 ms, inválido como medida). Para medir no Chrome:
  - abrir `http://localhost:8124/lab/quadros.html` (build de medição em `build/web/lab/`, gerado por `game/lab/exportar_lab_web.sh "<args>"`);
  - o console mostra as linhas `QUADROS fechou_mancha pior=...`;
  - `window.__it` guarda o tempo de cada iteração do laço (performance.now em volta do requestAnimationFrame).
- **Ambiente:** o `Godot_v4.6.2-stable_win64_console.exe` passou a falhar ("CreateProcess failed, error 193"). Os comandos agora usam o `Godot_v4.6.2-stable_win64.exe` com `--log-file`.
- `BUILD r12a`; export carimbado `index.pck?v=8c208fc7bb`.

## r12 (D034, CR-05): árvore r2 construída; D035: danos consertados
- **Árvore:** 18 nós em 3 ramos (Almoxarifado, Lábia, Escritório), custos do `conceito/arvore-r2.md` em `feel.gd` (`custo_*`); cada nó destrava o seguinte (`Jogo.NOS` em ordem).
  - Visual mantido: placa, teia, post-its, foto do Barão, travados apagados com cadeado.
  - A plaquinha da raiz agora diz PORK BARREL, porque o 3º ramo se chama Escritório.
  - Ícones novos PROVISÓRIOS por `ui-proto/icones_arvore_r2.py` (balde, balde sem fundo, carrinho, fole, lupa, relógio, café, Juninho, lareira; com `_apagado` e `_silhueta`).
- **Migração do save:** saves sem `"arvore": 2` devolvem em economias o valor de cada nó antigo (`Jogo.NOS_ANTIGOS`) e zeram a árvore. Teste: `--lab-nos-antigos=tapete,goblin,culpar_gato` → +1875.
- **Efeitos** (números em feel.gd):
  - **Balde:**
    - mirando outro resto com um na mão, o da mão vai para o balde (até 3 no total);
    - HUD "Balde n/3"; ao soltar ou arremessar, o próximo do balde vem para a mão;
    - olhando para a boca da fornalha a até 2,6 m, o clique despeja tudo: "ARROTO TRIPLO", +4 moedas por resto.
  - **Esfregão 3 cabeças:** pincel 2x e as 2 cabeças extras no esfregão 3D.
  - **Carrinho:** artefato na velocidade de andar; quebra só acima de 2x o limite.
  - **Martelo pesado:** o perfeito prega o próximo prego também.
  - **Fole de bolso:** metade das bombadas; dá para queimar jogando a prova no lampião do depósito ou na tocha do quintal (as posições vêm dos nós `luz`; o fole passa a usar essa boca).
  - **Balde sem fundo:** o resto clicado some na hora (vale como jogado na fornalha).
  - **Lupa (F):** destaca as provas restantes por 3 s; recarga de 20 s.
  - **Culpar o gato:** o de antes.
  - **Relógio de bolso (T):** a antiga Hora do Chá, 10 s, 1x por contrato.
  - **Letra miúda:** o gerador marca 1 prova dourada que vale 3x, com brilho dourado e "x3" sobre ela; o pedido sobe junto.
  - **Carimbo de ouro:** 0 restantes = comissão x2 e carimbo dourado (teste: comissão 1144 no roubo M limpo).
  - **Contrato duplo:**
    - 3º contrato na mesa (cartões em 3 colunas) com "DUPLO +<acontecimento>";
    - `Gerador.gerar_duplo` soma os kits de 2 acontecimentos, e cada prova guarda o seu (`sin`).
  - **Café:** corrida +40% nos primeiros 20 s; cafeteira no escritório.
  - **Rato:** greybox claro que passeia e come restos ≤ 0,4 m num raio de 2,5 m; a barriga cresce.
  - **Juninho ajudante:** o "goblin" antigo, agora com o greybox do estagiário (camisa, gravata, cabeça), cantarola.
  - **Corvo:** o de antes, nos últimos 30 s.
  - **Primo:** 1 dano consertado logo no começo ("Seu primo consertou").
  - **Lareira:** 4 cláusulas por semana; lareira no escritório.
- **D035:** ao fechar o último prego, o modelo quebrado vira o `*_ok.glb` (prateleira, porta, gaveta, cofre, mesa, cadeira, goteira), com puf e estalo, colisão pela caixa do modelo inteiro e a peça endireitada. Vale também para o conserto do primo.
- **Flags de lab novas:** `--lab-tempo=N`, `--lab-duplo`, `--lab-nos-antigos=...`. Cenários `r12_*` (balde, lupa, relógio, esperar, sem_fundo, juninho, fole_tocha, mesa, corvo_rato, rato_ver).
- **Testes (0 erros):**
  - cada nó por cenário ou flag (logs em `evidencias/greybox/r12-logs/`);
  - robô com 16 nós no roubo M: 0 restantes em 86 s de 140;
  - regressão: abertura, fim de semana, limpa roubo P.
- **Economia** (`economia.json` + `tools/pacing-sim`; relatório `evidencias/pacing_arvore_r2.md`; compras em `evidencias/compras_arvore_r2.csv`):
  - modelo: 1 run = 1 contrato, ganho base 490 (média do robô P/M/G);
  - mediano (0,55): fecha a árvore em 25 contratos ≈ 8,4 semanas (meta 8–10: OK);
  - robô (1,0): 14 contratos ≈ 4,8 semanas;
  - na semana 1 o mediano junta ~800 e dá para comprar 4 nós baratos (café, balde, lupa, esfregão), acima da meta de 2–3;
  - sugestão, sem aplicar: balde 150, lupa 200, café 150 → 2–3 na semana 1.
  - Os efeitos dos nós no ganho são hipóteses de +2% a +10%.
- **Limites:**
  - ícones provisórios;
  - no contrato duplo podem sobrar objetos de guardar sem lugar na estante (14 objetos para 25 lugares de 4 classes);
  - o `pacing-sim` ganhou um conserto (`E.fim?.upgrade`, sem `fim` dava erro).
- `BUILD r12`; export carimbado `index.pck?v=bce17463ad`.

## r13: passe de UI do escritório (o dono: "texto embaçado nos cards, caprichar o escritório")
- **Causas do texto borrado e o que foi feito:**
  - **Cartões girados (−3°/2°):** a fonte pixel girada no viewport 640x360 vira serrilhado. Agora nada com texto gira: cartões da mesa, "ARRISCADO" e "DUPLO", o post-it do bônus e o carimbo da empresa na assinatura.
  - **Tamanhos fora da grade da fonte:**
    - a Jersey 10 só é nítida em 10/20/30/40, e o tema usava 14, 16 e 24. Agora Display14 = 10, Display16 = 20, Display24 = 20, Claro16 = 20, Voa16 = 20, botões 20; há `Display10` novo;
    - a Pixelify fica com traço de 1 px em 12 (16 e 20 também). `UI.label` agora arredonda o tamanho para 12/16/20 (30 vira Jersey);
    - balões do diálogo e post-it passaram de 10 para 12.
  - Ícone do balde no HUD sem escala.
- **Cartões da mesa:**
  - maiores e retos: 196x176 com 2 contratos, 180x176 com 3, centralizados, com um degrau de 3 px de "bagunça";
  - acontecimento em Jersey 30 (o til do DRAGÃO cabe no papel), motivo em 2 linhas de Pixelify 12;
  - valor, tempo e tamanho, carimbo ARRISCADO reto, "DUPLO + X" em ouro, e as 5 ações em ícones 32 px a 1x.
- **Cabeçalho:**
  - calendário de parede de papel (argolas, faixa vermelha, SEMANA, Seg/Qua/Sex com o tamanho; o dia de hoje em ouro e os feitos riscados com X vermelho);
  - capítulo abaixo dele;
  - bilhete do Barão "META 0/718" com o brasão PB (some quando o contrato está aberto, para não ficar por baixo);
  - cofrinho de porco com as economias (sprite em `ui-proto/icones_arvore_r2.py`);
  - o quadro da parede com a plaquinha QUADRO/BOARD, clicável e com hover;
  - a lareira do nó virou o ícone de 32 px (a grande cobria um cartão).
- **Outras telas:**
  - árvore: plaquinhas de ramo, raiz e voltar mais largas para a fonte de 20;
  - cláusulas, fim de semana, laudo e HUD conferidos nas capturas.
- **Capturas** (o jogo desenha em 640x360 e escala inteiro; as capturas são a imagem do jogo ampliada sem filtro, que é o que a janela mostra):
  - `evidencias/greybox/r13_escritorio_1280x720.png`, `r13_escritorio_3contratos_1920x1080.png`, `r13_escritorio_en_1920x1080.png`, `r13_contrato_aberto_1280x720.png`, `r13_arvore_1280x720.png`;
  - zooms: `r13_zoom_cartao_x4.png`, `r13_zoom_cabecalho_x4.png`, `r13_zoom_cofrinho_x6.png`.
- **Testes (0 erros):** r6_assinar, r7_dica, r7_fim_semana, r3_anel, além das capturas.
- `BUILD r13`; export carimbado `index.pck?v=a15c5507f2`.
- **Nota:** o `jogo.gd` estava com `BUILD r12b` (passe de outra sessão); subi para r13.

## r14: lote 4 da Noct (mãos e figuras) e o til do DRAGÃO
- **Esfregão** (`mao/esfregao.glb`):
  - o nó `cabeca` vai deitado na mancha: é ele que esfrega e segue o mouse com a mola;
  - o nó `cabo` vai num suporte que aponta para a mão e estica até ela;
  - a mão do Bart (`mao_bart.glb`) fecha no cabo a 8 cm da ponta, com o braço saindo para o jogador;
  - com o Esfregão de Três Cabeças, a cabeça é duplicada dos lados.
- **Martelo:** o viewmodel `_vm` é o `martelo_corretor.glb` (cabeça para a frente, vista de 3/4) com a mão do Bart na `pegada`.
- **Balde e fole:**
  - `mao/balde.glb` aparece na mão esquerda quando há restos no balde;
  - `mao/fole_bolso.glb` aparece enquanto você queima com o Fole de Bolso.
- **Figuras** (`figuras/`; `local._figura`):
  - rato, que troca para `rato_cheio` com a barriga a 1,5;
  - Juninho Ajudante, que olha para onde anda e dá passinhos;
  - corvo pousado, com giro aleatório;
  - `carimbo_rh` como artefato com dono do capítulo 2 (`Gerador.ARTE_PROVA`).
  - O gato deitado no escritório é o `gato.glb` num SubViewport pequeno: o escritório é 2D, e não há mesa do Barão em 3D ainda; andando, continua o sprite.
- **Til e acentos:**
  - na Jersey 10 os acentos das maiúsculas (Ã Õ Á É Í Ó Ú Â Ê Ô) ficavam soltos 2–4 px acima;
  - `UI.txt`, nas variações Display/Claro30, tira o acento da letra e desenha o acento em pixel, na grade da fonte (1 unidade = tamanho/10), a 1 unidade do topo da maiúscula;
  - o Ç continua da fonte (fica embaixo e está certo).
- **Testes (0 erros):** anel (prateleira consertada vira `_ok`), balde, rato, Juninho, corvo, esfregar com robô (slime P: 0 restantes), gato, carimbo RH (FOTO) e assinar.
- **Capturas:** `evidencias/greybox/r14_*.png`: martelo na mão no anel, esfregão na mão (2), balde na mão, rato, Juninho, corvo, gato no escritório (+ zoom), zoom do til em DRAGÃO.
- `BUILD r14`; export carimbado `index.pck?v=3c75895f09`.
- **Não testado:** escala e enquadramento das mãos (128 px/m) julgados só em captura; vale o dono olhar se o martelo e a luva estão grandes ou pequenos.

## r14b: viewmodel em 1ª pessoa refeito (crítica das capturas r14)
- **Camada própria:**
  - as ferramentas na mão ficam na camada visual 2; a câmera do jogo não as desenha;
  - uma câmera de viewmodel (`vm_fov` 50, `cull_mask` = 2) num SubViewport transparente (CanvasLayer 5, abaixo do HUD) desenha só elas por cima do mundo: não atravessam parede;
  - ambiente próprio, sem névoa;
  - escala `vm_escala` 0,62 → a ferramenta ocupa ~20–25% da altura, no canto inferior direito.
- **Ferramenta do verbo da mira:**
  - mancha → esfregão (a mão no cabo; a cabeça desce para o centro da tela);
  - dano → martelo (mão + cabo, cabeça para a frente);
  - nada → mão relaxada;
  - segurando algo ou esfregando → nada na mão do viewmodel (o martelo some).
- **Esfregando:** o esfregão do mundo (cabeça na mancha) liga o cabo até a mão no canto inferior direito (`(0,42; −0,36; −0,75)` da câmera); a mão segura a ponta do cabo.
- **Animações:**
  - martelada: o braço sobe na antecipação (−38°) e desce no impacto (+30°), com o hitstop, e volta;
  - esfregar: a cabeça segue o mouse com mola, e a mão e o cabo acompanham;
  - pegar: a mão aperta e volta;
  - balanço ao andar e respiração leve;
  - balde na mão esquerda e fole, na mesma camada.
- **Capturas** (antes à esquerda, depois à direita, mesmo quadro): `evidencias/greybox/r14b_antes_depois_martelo.png`, `r14b_antes_depois_esfregando.png`, mais `r14b_esfregao_na_mao_mirando.png`, `r14b_martelo_anel.png`, `r14b_mao_relaxada.png`.
- **Testes (0 erros):** limpa slime P, balde, assinar.
- `BUILD r14b`; export carimbado `index.pck?v=6dc548517e`.
- **Não verificado:** a "mão abre/fecha" é aperto de escala (o modelo não tem rig).

## r15: lote 5 da Noct (fundo: vila, morro do moinho, céu, vista das janelas)
- **Dados:** `dados/cenarios/forja.json` → `tamanhos.G.fundo`:
  - as 18 peças do anel da LISTA, com conversão z = 9,3 − z_anel (a cerca sul do quintal é o z=0 do anel e a rua fica para +Z aqui) e rot Y = 180 − rot_anel (as casas olham o quintal);
  - névoa 18 → 160 m; céu `ceu_fim_de_tarde.png`.
  - Sem colisão.
- **Céu e névoa (G):**
  - `PanoramaSkyMaterial` com `filter = false` (nearest);
  - névoa por distância (`FOG_MODE_DEPTH`, 18→160 m) com densidade máxima 0,55: com 1,0 o morro do moinho sumia na cor do céu;
  - `--lab-sem-nevoa` desliga, para comparar.
- **Moinho:** aparece pequeno no vão entre as casas (as pás em X atrás dos telhados), a ~100 m; o morro em si é baixo e quase some no horizonte.
- **Janelas:**
  - `salas.<id>.janelas`: cartão `janela_vista` 2 m atrás de cada janela, centrado, base 0,4 m, sem luz (a pintura já é a luz da tarde);
  - na oficina, a parede oeste;
  - no depósito, a parede leste ganhou uma `parede_janela_2x3` no trecho z 1–3 (`janela_parede`), e as manchas não caem ali;
  - vale em P, M e G.
- **Costura do chão do quintal (r11), resolvida:**
  - causa: o topo dos módulos de terra e grama tem uma fileira de borda escura no atlas, e a borda do UV pegava a lateral;
  - agora o topo de cada GLB vira uma textura própria (recorte do atlas sem a fileira de borda) num plano 2x2 por módulo, lado a lado;
  - antes e depois na mesma vista: sem linha.
- **Peso no Web:** o pck tem 2,84 MB no total; o atlas do morro e do campo (1024x512, compressão sem perda) não pesou, então não reduzi.
- **Lab:** `--lab-pos=x,y,z` (teletransporte; fora do quintal não há chão com colisão) e `--lab-sem-nevoa`. Cenários `r15_vila`, `r15_moinho`, `r15_janelas`.
- **Testes (0 erros):** limpa roubo G (0 restantes, 91 s de 180), limpa roubo M (0 restantes), levar G (entregue no quintal), assinar.
- **Capturas** (`evidencias/greybox/r15_*.png`): quintal com a vila e o moinho, zoom do moinho no vão, quintal com carroça e tocha, chão do quintal sem costura, janela da oficina com a vista (e zoom), janela do depósito.
- `BUILD r15`; export carimbado `index.pck?v=f6ced98c48`.

## r16: Cenário 2, o Moinho, em greybox (D037)
- **Dados:** `dados/cenarios/moinho.json` (mesmo formato da Forja). P = moenda (6×6, a mó no meio como obstáculo r 1,0, a oeste do eixo porta → forno; eixo e engrenagem na parede), M = + celeiro (pilhas de sacos em `"greybox"`, dois corredores ligados a leste), G = + exterior com riacho, ponte e roda d'água (o r17 refaz o exterior com a arte do lote 6). Plano em `niveis/moinho.md`.
- **Provas do cenário** (`"ambiente"`, somam ao kit do acontecimento, com cor própria): pegadas na farinha, grãos, saco rasgado, engrenagem com dente quebrado, pá quebrada (P +3, M +5, G +7; com 7/11/14 o G do dragão ia a 48 provas). Celeiro sem dano de chão (`"danos_chao": false`): a peça consertada fica e fechava o corredor.
- **Capítulos (D037):** `Narrativa.capitulo_n(semana)` = 2 semanas por capítulo; `Cenario.da_semana`: cap. 1 Forja, cap. 2 Moinho, depois sorteia entre os prontos. Ao virar o capítulo toca `novo_capitulo_2` e o escritório mostra "Capítulo 2: Farinha pra Todo Lado". Lab: `--lab-capitulo=2`, `--lab-cenario=moinho`, `--lab-listar-provas`.
- **Narrativa do moinho:** segurados mafalda/grao/pipo (`segurado_id`, retratos provisórios em `ui/retratos/`), `aberturas_por_cenario.moinho` e `laudo_reacoes.por_cenario.moinho`, com volta para os gerais. O laudo diz "O Moinho".
- **Robô:** `lab_rota` agora faz A* numa grade de 0,25 m testada contra a colisão real (esfera r 0,38) e cai no desvio antigo se não achar; Forja roubo G conferida (90 s, 0 restantes, entregue). `gerar_cenarios_r8.py` aceita `R8_EXTRA`/`R8_PREFIXO`, usa o executável GUI com `--log-file` e fecha cada rodada pouco depois do relógio.
- **Resultado do robô (0 erros):** ver a tabela em `niveis/moinho.md`.
- **Capturas:** `evidencias/greybox/r16_*.png` (moenda com a mó, engrenagem, celeiro, terreiro/ponte/roda, margem/carroça, escritório capítulo 2, segurado Mafalda, retratos do moinho).
- **Não verificado:** jogado por pessoa; o rótulo do capítulo fica parcialmente coberto pelo cartão do contrato aberto.
- `BUILD r16`; export carimbado `index.pck?v=515ee50536`.

## r17: Moinho com a arte (kit + moenda, lote 6: celeiro, exterior, fundo)
- **Kit do moinho:** `moinho.json` → `"kit"`; `_peca` cai no kit da Forja quando falta a peça (canto, viga, porta, sujeira). Luz da janela do cenário (`"luz_janela"`): sol quente da manhã com sombra (as frestas da veneziana).
- **Moenda:** `moenda.glb` no lugar da mó (colisão cilindro r 0,88), `engrenagem_grande` na parede sul no eixo da roda (x −1,0; y 1,9) girando junto com ela, `eixo_horizontal` atravessando a parede, balança no canto NO, `farinha_borda` junto das paredes.
- **Porta na parede sul em x = 2** (`porta_dx`), com spawn, colisões, "fora" e goblin acompanhando (`sala.spawn`, `sala.porta`).
- **Exterior (G):** riacho rente à parede (módulos `margem_riacho_4m` a −0,08 m, água em plano de 2 m com `agua_quadros.png`, UV 1/3 × comp/3, quadro a cada 0,2 s, nearest), ponte girada 90°, roda com origem no eixo a 1,9 m girando em Z (0,35 rad/s), cerca do quintal, caminho de terra, carroça do moleiro. Fundo: campo do lote 5 a −0,68, trigal maduro/verde em faixas, morro com a vila, céu de manhã, bruma #a4acb8 22-170 m.
- **Provas:** sem a mancha de farinha (decisão do coordenador). Arte por nome em `Gerador.ARTE_PROVA` (pegada bota/casco, grãos, saco rasgado, engrenagem e pá quebradas com `_ok`).
- **Gerador:** dano de parede que não cabe na parede pedida tenta as outras (o moinho ocupa a parede sul com a engrenagem); antes caía num lugar fixo diante do vão do celeiro.
- **Conferir quando o dono olhar:** a altura do eixo (1,9 m) bate com a roda; a roda passa do canto do prédio a oeste (diâmetro 4,2 m numa parede de 6 m com a porta).
- **Capturas:** `evidencias/greybox/r17_*.png` (P com a luz da manhã e as pegadas, M celeiro, G moenda/porta/roda/ponte/terreiro/fundo).
- **Robô r17 (0 erros):** tabela em `niveis/moinho.md`; 8 de 9 terminam pelo sino; o G do dragão estoura o relógio (bolsão do robô junto do barril). Gerador: no moinho, dano de chão deixa 0,65 m de passagem até obstáculos, paredes e outros danos (cai na regra antiga se não couber); corredor porta → forno reservado. `lab_rota` tenta a grade com folga (r 0,38) e depois justa (r 0,31) antes do desvio antigo.
- `BUILD r17`; export carimbado `index.pck?v=51b23c9cc5` (pck 4,2 MB).
- **Não verificado:** jogado por pessoa; o servidor da porta 8124 não respondeu ao curl nesta sessão (não mexi nele).

## r18: Moinho r2, a Casa da Roda (D038, conceito/moinho-r2.md)
- **Planta nova:** a planta quadrada e a fornalha saíram do moinho. Ficou um salão de 6 × 12 m, com o canal (1,2 m de água) no comprimento. Ele só se cruza pela tábua do meio (z −3) e pela tábua do fundo (z −7,4). A porta fica no sul (x 2).
  - No fundo oeste fica a estufa (queimar).
  - No leste fica o mezanino (1,8 m) com escada; a mó e a tremonha ficam em cima dele.
  - O celeiro (M) fica do lado da porta.
  - No G, uma porta dos fundos leva ao terreiro. O canal sai sob a roda e vira o riacho, que é ralo inteiro. A ponte leva à margem com a carroça.
  - Plano e tabela "o que muda contra a Forja" em `niveis/moinho.md`.
- **Código:**
  - `sala.boca` (onde se queima) e `sala.canais` (ralo em linha). O resto que cai na água, ou para na borda de pedra, desce a 1,5 m/s até a roda, que cospe as moedas com o arroto. O que não é lixo (queimar, guardar, artefato) a roda devolve para a margem.
  - Ajuda de mira ao longo da margem.
  - A tremonha só aceita restos pequenos (maior lado ≤ 0,35 m). O grande entala: a tremonha trava 4 s e devolve o resto. O Balde despeja na água. O Fole de Bolso continua valendo.
  - Barreira só do jogador (camada 16) nas bordas e nas tábuas; rampa da escada na camada 32.
  - Na Forja, `Sala.BOCA` virou `sala.boca`, sem mudar o comportamento. Forja roubo G conferida: 0 erros.
- **Correções que o moinho expôs:**
  - `Resto.lugar_valido()` só aceitava a oficina da Forja (z −3..7,2), e o "puf" jogava o resto no meio da sala, que agora é o canal. No moinho, qualquer sala vale.
  - Na Forja isso continua igual. Pelo código, os restos parados no depósito e no fundo do quintal levam "puf"; não verifiquei rodando.
  - Gerador: `sem_provas` (faixas sem prova de chão); dano de parede usa o comprimento real da parede; goteira só onde há teto baixo.
- **Robô (0 erros nos 9):** tabela em `niveis/moinho.md`. A grade do robô vê a barreira do canal; a escada ele não sobe.
- **Capturas** em `evidencias/greybox/r18_*.png`: salão com o canal, tábua, mezanino de baixo e de cima, estufa, roda cuspindo (as moedas sobem), celeiro, terreiro com a roda e a ponte.
- `BUILD r18`; export carimbado `index.pck?v=52b9222911` (servido na 8124).
- **Não verificado:** ninguém jogou. Ficam para o dono julgar: a velocidade da correnteza, o 0,35 m da tremonha e a escada de 50° com a rampa de 37°.
- **r18b (Forja: o "puf" para o meio da oficina):**
  - **Antes:** provado com `lab/scenarios/r18b_puf_{deposito,quintal}.json`. Logs em `evidencias/greybox/r18b-logs/antes_*`: no início, os potes do depósito eram teleportados para a oficina (t 1,72), e o resto largado no depósito (M) e no fundo do quintal (G) também.
  - **Correção:** o teste de lugar válido do resto (`Resto.lugar_valido()`) agora aceita qualquer sala do contrato. Os logs `depois_*` mostram 0 puf. O log do puf agora diz de onde e para onde.
  - **Robô na Forja:** os 9 casos com 0 erros (`evidencias/greybox/r18b-forja-logs/`). `BUILD r18b`; export carimbado `index.pck?v=11c841c4bc`, servido na 8124.

## r19: robô vertical e Moinho menos denso (D039)
- **`lab_rota` por andares:** `andares` e `ligacoes` vêm do cenário; a sonda passa a altura da meta. Também copiado em `tools/godot-lab/lab_probe.gd`. Prova: o robô sobe ao mezanino, usa a tremonha e desce (`evidencias/greybox/r19-logs/tremonha_seed*.log`). Pronto para a Torre: espiral, galeria, escorregador de mão única e atalho que só existe depois de aberto (`requer`).
- **Densidade do Moinho:** `"densidade"` por cenário (14–17 / 17–22 / 25–32 provas). Dano de chão encosta na parede da margem.
- **Gargalos do robô corrigidos:** o alvo "brasa" (a brasa é uma Mancha) e o dano de chão que caía no celeiro pelo fallback.
- **Robô:** 0 erros nos 9; tabela com tempo/relógio em `niveis/moinho.md`.
- `BUILD r19`; export carimbado `index.pck?v=a836c83f46` (8124 confere).

## r20: Torre do Mago, greybox do contrato final (`conceito/torre-r2.md`)
- **Dados e montagem:** cenário em `game/dados/cenarios/torre.json`; montagem em `sala.gd` (`_torre`, `_terraco`, `_espiral`, `_laje`, `_fora_torre`, luz "noite"); regras em `local.gd` (`_ao_poco`, `_restos_torre`, `_torre_process`). Plano completo, camadas e tabelas em `niveis/torre.md`.
- **Mecânicas:**
  - o poço filtra: só leva restos; o resto volta ao parapeito; o artefato quebra;
  - o atanor fica no laboratório;
  - o livro-selo gira a estante e abre a escadinha (M);
  - a calha de mão única barra quem carrega o artefato (G);
  - Relógio de Flores no G: 15 s por canteiro, aviso de 3 s, a sebe espera o jogador sair, o progresso fica guardado;
  - a quebra do artefato usa a componente normal do impacto no jogo todo. Forja (roubo G) e Moinho (slime P) conferidos: 0 erros.
- **Narrativa (provisória):** capítulo 3 (semanas 5–6) com `novo_capitulo_3`; segurados ambrosio, selene e gaspar com retratos placeholder; falas da Torre com volta para as gerais.
- **Testes OK (`evidencias/greybox/r20-logs/`):** `torre_poco_filtra`, `torre_sebe_jogador_parado`, `torre_canteiro_pregos_meio`, `torre_artefato_parede`, `torre_artefato_frente`; espiral 10× com 20 de 20 trechos, conferida de novo depois da última mudança na laje.
- **Atalho do M ⚠:** funciona (o robô sobe pela escadinha), mas economiza só 0,63 s por subida (1,32 s contra 1,95 s pela espiral), e guardar o selo custa ~3,9 s. **Não cumpre a medida do contrato** (economizar ≥ 2× o custo).
  - Causa: a planta. A escadinha sai da galeria, e a galeria já está no caminho da espiral.
  - Proposta em `niveis/torre.md`, para o dono decidir: o trecho galeria → laboratório dá a volta pelo leste.
  - Correções desta rodada: a rampa sobe pelo comprimento andado (antes, o último trecho virava um degrau de 65°); o vão da laje ficou mais largo; a borda reta tem uma abertura sobre a escadinha.
- **Robô (0 erros):** 4 de 9 casos em 70–85% do relógio. Dragão M, dragão G e roubo G estouram o relógio; no G, o robô se prende entre as sebes do terraço. Tabela em `niveis/torre.md`. Não mexi na densidade.
- **Capturas:** `evidencias/greybox/r20_*.png`: térreo, poço de baixo, galeria e estante, laboratório e atanor, poço visto do laboratório e do terraço, jardim com canteiro dormindo, calha (boca, descida, chegada), selo entrando e estante girada.
  - ⚠ O giro da estante acontece enquanto a câmera vira, e nenhum quadro mostra a estante no meio do giro.
- **Glow e partículas:** o projeto inteiro é `gl_compatibility`, o mesmo renderer do Web, e as capturas saíram nele. Não abri a Torre no navegador.
- **Build:** `BUILD r20`; export carimbado `index.pck?v=4ea4da501a`; a 8124 serve o mesmo carimbo.
- **Fica para depois:** arte dos lotes 1 e 2 (`torre/`, `torre/jardim/`); falas finais; a rota do robô no terraço; a decisão sobre o atalho. Ninguém jogou.
- **Debug que ficou no código:** a sonda `--lab-teste=sonda` e o `--lab-grade-debug`, os dois só com flag de laboratório.

## r21: espiral nova da Torre (D041), robô que lê o Relógio de Flores
- **Espiral:**
  - térreo → galeria: 120° → 174°; a partida recuou de 125° para 120° para ficar em ≤ 37° na borda interna;
  - galeria (ponta leste, 354°) → laboratório (244°): 7,7 m de rampa, a 11–13°;
  - laboratório (236°) → terraço (146°) no G. O jardim foi espelhado: o corredor de chegada fica em 146°.
  - Números em `niveis/torre.md`.
  - ⚠ O módulo da arte (1 m a cada 22,5°) não encaixa no trecho novo (0,33 m a cada 22,5°). É preciso pedir uma peça mais suave.
- **Planta:**
  - o atanor foi para θ 335° (r 2,35), com a boca ao longo do anel;
  - o laboratório não recebe dano de chão nem de parede;
  - a estante da galeria foi para θ 60°, virada para o poço;
  - a escadinha fica em r 2,0 e só ganha colisão quando a estante-selo gira.
- **Robô:**
  - `lab_tem` e o passo `se_tem` (LabProbe; copiado em `tools/godot-lab/lab_probe.gd`);
  - lê o relógio (`_lab_canteiro_evitar`) e faz duas repassadas só para o que ficou nos canteiros;
  - caminho de andares pelo menor custo total;
  - a grade de cima exige chão embaixo e vê dano baixo;
  - raio de 0,26 m na galeria;
  - a borda do laboratório e o atanor contam no "perto";
  - debug: `--lab-teste=grade --lab-andar=N --lab-pontos=x:z;...`.
- **Medidas:**
  - atalho: da galeria economiza 2,55 s por subida; do térreo, 0,93 s. O selo custa 3,9 s. Com 4 subidas no M, a galeria cumpre a meta (10,2 s ≥ 7,8 s); o térreo não (3,7 s);
  - testes da Torre: 5 OK;
  - espiral 10×: 20 de 20; terraço 5×: 10 de 10;
  - Forja roubo G e Moinho slime P: 0 erros.
- **Robô na Torre** (2 rodadas, 0 erros, tabela em `niveis/torre.md`):
  - P e M terminam pelo sino, entre 73% e 97% do relógio;
  - os 3 G estouram o relógio. A decisão sobre a carga do G é do coordenador; não mexi na densidade.
- **Capturas:** `evidencias/greybox/r21_espiral_do_pe.png`, `_meio`, `_de_cima` e `r21_laboratorio_atanor_novo.png`.
- **Build:** `BUILD r21`; export carimbado `index.pck?v=d3b7ce24ea`, servido na 8124.
- **Não verificado:** ninguém jogou.
- **Próximo:** r22, a arte da Torre, pedida pelo coordenador para depois do r21. Ainda não comecei.

## r21b: o dono decidiu "Aliviar o G" (só o G da Torre)
- **Provas:** de 23–25 para 17. Saíram o fogo extra, parte do guardar, das manchas e dos restos (densidade do G e pergaminho com n=0 no G). A erva daninha ficou.
- **Canteiros:** 1 a 2 provas cada, diferença ≤ 1.
- **Robô:** 0 erros nas 2 rodadas, mas os 3 G ainda terminam no relógio.
  - A passada principal acaba em 52–87%.
  - Sobram 2 a 5 provas: o artefato que desce do terraço (quebra em 4 de 6) e as repassadas no jardim.
  - Tabela em `niveis/torre.md`.
- **Robô ajustado:** calha proibida com o artefato; relógio conferido na janela de chegada; ponto de parada no terraço por teste físico; grade com a cabeça; limite de 45 s na rota longa (LabProbe, também em `tools/godot-lab`).
- **Forja e Moinho:** 0 erros.
- **Build:** `BUILD r21b`, `index.pck?v=3544b8a248`, servido na 8124.

## r21c: artefato do G no laboratório (D043)
- **Gerador:** na Torre G, o artefato vai para o laboratório (θ 222°, r 2,85).
- **Robô:** `vel_max` 0,6 ao carregar o artefato na Torre (LabProbe, também em `tools/godot-lab`); uma repassada só.
- **Resultado (2 rodadas, 0 erros):**
  - o slime G fecha pelo sino em 74% nas 2;
  - o dragão G fecha pelo sino em 98% numa rodada e pelo relógio na outra;
  - o roubo G fecha pelo relógio nas 2.
  - Tabela em `niveis/torre.md`; logs em `evidencias/greybox/r21c-g-logs/`.
- **Forja e Moinho:** 0 erros.
- **Build:** `BUILD r21c`, `index.pck?v=37cdfcd58f`, servido na 8124.

## r21d + r22: regra nova da quebra, encaixe da espiral, arte da Torre
- **Quebra do artefato** (no jogo todo; `resto.gd`):
  - segurado, conta a velocidade do jogador na direção do contato, e a mola não empurra para dentro;
  - solto ou jogado, vale a regra do r20;
  - testes novos: `artefato_parado_na_parede` e `artefato_jogado`. Os demais testes OK. FEEL.md com changelog.
- **Espiral:**
  - térreo → galeria: 106,5° → 174° (3 × `escada_espiral_08`);
  - galeria → laboratório: 354° → 241,5° (5 × `escada_espiral_suave`);
  - medidas: 10× com 20 de 20; terraço 10 de 10; atalho da galeria economiza 2,48 s.
- **Arte:**
  - entrou por `_torre_arte()` em `sala.gd` (chave `modulo` nas espirais do `torre.json`);
  - ficaram em greybox as lajes de cima, sebes, calha, estante-selo e escadinha;
  - capturas em `evidencias/greybox/r22_*.png`.
- **Robô:** G 76% / 87% / 75%, todos pelo sino; 0 erros nas 2 rodadas. Tabela em `niveis/torre.md`.
- **Build:** `BUILD r22`, `index.pck?v=247123aa64` (7,5 MB), servido na 8124.
- **Pendências:**
  - brilho de interação nos livros e na muda (as peças ainda não são usadas);
  - escadinha e estante-selo com arte que caiba no traçado;
  - lajes e jardim com arte;
  - ninguém jogou.

## r23 (D045–D048 e crítica r22)
- **Pulo:** `jogador.gd` e `feel.gd` (FEEL.md com changelog). Testes `pulo_altura` e `pulo_caixote` OK.
- **Danos ancorados:** `ancoras` e `trocar_danos` em `dados/cenarios/*.json`; `Gerador._dano_chao`. Teste `danos_ancorados` OK.
- **Jardim no pátio:** sala `patio`, `_patio_torre`, `_mover_jardim` (pivô); Observatório em `_observatorio`.
- **Arte r3 montada:** em `_torre_arte`, o pátio em `_mover_jardim`, as lajes escondendo o greybox. Ficaram de fora a escadinha (forma) e as estantes de pedra (classes).
- **Auditoria de z-fighting:** `--lab-teste=zfight` mais `node .agents/skills/godot-z-fighting/scripts/audit.mjs`: 776 → 130 pares.
- **Capturas:**
  - `evidencias/greybox/r23_c01..c10.png`: as posições da crítica não estavam registradas; refiz pelos nomes, com `--lab-pos`;
  - `r23_pulo_*`, `r23_dano_{forja,moinho,torre}`, `r23_patio_jardim`, `r23_porta_para_o_patio`, `r23_observatorio`.
- **Robô:** 0 erros em Torre, Forja e Moinho. Torre G: dragão no relógio; roubo 76–80%; slime 73–85%.
- **Build:** `BUILD r23`, export pelo Start-Process do PowerShell, carimbo `index.pck?v=eb7402e1fb` (8,3 MB).
  - ⚠ A 8124 não respondeu (curl 000) e a aba c3 não tem shell. Não subi outro servidor.
- **Aberto:** `artefato_jogado` falha no M/G; a escadinha precisa de peça nova.
- **Próximo:** r23b (fonte Press Start 2P, D050), depois r24.

## r23b: fonte Press Start 2P (D050) e quebra do artefato jogado
- **Fonte:**
  - `ui/theme.tres` passa a usar só `PressStart2P-Regular.ttf`, com os tamanhos na grade de 8/16/24/32. Import sem antialias, sem hinting e sem subpixel.
  - `Ui.tam_grade()` cuida dos tamanhos pedidos no código.
- **Português sem acento:** `game/tools/sem_acento.py` trocou 195 textos PT (pares [EN, PT] em `txt.gd`, `narrativa.json` e `capitulos.json`). Créditos atualizados.
- **Caixas apertadas (não consertei, a pedido):** o nome DRAGAO e o selo ARRISCADO se sobrepõem na ficha; o relógio do HUD sai cortado ("16:"). Capturas `evidencias/greybox/r23b_{hud,dica_anel,ficha_contrato}.png`.
- **Artefato jogado (M/G):**
  - Causa: o contato chega ao `_integrate_forces` um passo depois da batida, com a velocidade já freada pelo solver (2,7 m/s); além disso, o `_vn` velho ficava guardado.
  - Correção: usar a velocidade de dois passos atrás e zerar o `_vn` sem contato. Não era o "segurado", nem a velocidade do jogador.
  - Os testes `artefato_jogado`, `torre_artefato_parede`, `torre_artefato_frente` e `artefato_parado_na_parede` passam nos 3 tamanhos.
- **Build:** `BUILD r23b`, `index.pck?v=0697e6a2a5`, servido na 8124 (conferido com curl).
- **Robô:** a rodada de conferência (Torre, Forja, Moinho) ainda estava rodando na entrega. Logs em `evidencias/greybox/r23b-*-logs/`.

## r23c: regressão da fonte
- `UI.caber_tudo` roda a cada 0,25 s: o texto que passa da caixa (o pai) desce um degrau na grade (32→24→16→8). O texto que quebra linha se mede pela palavra mais longa.
- `UI.caber_em` e `UI.encolher` tratam os casos em que a caixa não é o pai: título da ficha até o brasão, carimbo ARRISCADO e título do laudo.
- O relógio do HUD fica centrado no papel.
- Não mexi em layout, tamanho de caixa nem posição.
- **Capturas:** `evidencias/greybox/r23c-telas/` (título, abertura, escritório, cláusula, fim de semana, árvore, HUD, laudo e dica do anel, em PT e EN).
- **Fica para a revisão de UI:** o selo PB sobre o "PORK BARREL" do título; "Pago ao segurado" sob o número no laudo; o botão Pular cortado no alto; as abas da árvore em 8 px ainda justas.
- **Robô do r23b** (Torre, Forja e Moinho): 0 erros. Quebras do artefato: 1 na Torre (slime M, como antes), 0 na Forja e no Moinho. A correção do arremesso não aumentou as quebras.
- **Build:** `BUILD r23c`, `index.pck?v=684fecd7b9` (8124 conferida).
- **Torre:** `pecas.estante` e `pecas.painel` apontam para `estante_torre` e `painel_torre`; a `escadinha_atalho_arco` vai em (0; 2,4; 0) e esconde a rampa de greybox.

## r24: consertos vivos da Forja (D049)
- **Danos de cenário em `forja.json → ambiente`:** `p_dano_tocha` (parede), `p_dano_quadro` (parede) e `p_dano_armario` (âncora no lugar do painel, por tamanho). No máximo 1 destravador por contrato: só o armário.
- **Arte:** `assets/modelos/consertos/*.glb` com `estado_estragado`/`estado_consertado` (`local._conserto_vivo`/`_consertou`). A chama da tocha usa material emissivo em `chama_0..2`, sem omni. A caixa de greybox some, e os pregos ficam.
- **Armário:**
  - os 6 `lugar_ferramenta` dele viram os lugares de guarda de ferramenta, e o painel some;
  - quebrado, a ferramenta na mão é recusada com "Conserte antes" e o armário treme;
  - consertado, as portas abrem (sem colisão) e a guarda passa.
- **Testes OK nos 3 tamanhos:** `conserto_tocha_acende` e `conserto_destrava_guardar`.
- **Robô na Forja 3×3:** 0 erros, todos pelo sino (P 62–71%, M 65–77%, G 71–76%). O robô conserta antes de guardar (a ordem dos blocos garante). Torre e Moinho também com 0 erros.
- **Capturas:** `evidencias/greybox/r24_{tocha,armario,quadro}_{antes,depois}.png` (teste `consertos_vitrine`).
- **Build:** `BUILD r24`, `index.pck?v=a75e6913a3` (8124 conferida).

## r25: meta entre contratos (M1, D057, D058)
- **Quadro de Chamados:**
  - `Jogo.contratos_da_mesa()` monta 3 chamados: o do capítulo, um de outro cenário aberto e um arriscado de qualquer aberto;
  - com o Contrato Duplo, há um 4º, duplo;
  - a lista `abertos` fica no save, e o cenário do capítulo entra nela ao abrir a mesa;
  - `Cenario.da_semana` sorteia entre os abertos quando o capítulo não tem cenário;
  - a ficha mostra o lugar e tem uma linha própria para o carimbo de arriscado.
- **Dificuldade:** `"dificuldade"` no JSON do cenário multiplica o `mult_valor` no gerador (Forja 1,0 · Moinho 1,45 · Torre 1,9).
- **Loja (`telas/armario.gd`, botão ARMARIO no escritório):**
  - `Jogo.FERR`, `nivel()`, `leva()`, `preco_ferr()`, `comprar_ferr()` e `alternar_maleta()`, com as tabelas `loja_*` e `*_nv` em `feel.gd`;
  - `local.tem_no()` traduz os ids antigos (`balde`, `carrinho`, `esfregao3`, `martelo_pesado`, `fole_bolso`), e `local.nv()` lê o valor do nível;
  - o balde fora da maleta não cria nem o viewmodel.
  - Lab: `--lab-ferr=balde:0,martelo:2`, `--lab-maleta=carrinho`, `--lab-loja-comprar=balde`, `--lab-abertos=forja,moinho`.
- **Árvore:** o ramo Maleta e os fios dele saíram. Nada mais mudou (o papel da árvore ainda está em decisão). O lado esquerdo da placa ficou vazio.
- **Save:** `arvore: 3`, com `ferr`, `maleta`, `vale` e `abertos`. O save r2 é migrado e regravado.
- **Testes OK:**
  - `--lab-teste=chamados`, com 3 e com 4 chamados (Contrato Duplo);
  - `--lab-teste=migracao`;
  - `--lab-teste=maleta`, com a maleta só com o carrinho (balde comprado e deixado: não existe no local) e só com o balde.
- **Robô 3×3, 0 erros nos 27:**
  - Forja: P 70 / 66 / 77%, M 65–77%, G 71–75%;
  - Moinho e Torre: iguais ao r24 em tempo;
  - logs em `evidencias/greybox/r25-{forja,moinho,torre}-logs/` (resumo.txt). O teste com 2 manchas por baixo está em `r25-forja-sob2-logs`.
- **Capturas:**
  - `evidencias/greybox/r25_chamados_3_{pt,en}.png` e `r25_chamados_4_{pt,en}.png`;
  - `r25_armario_{pt,en}.png`;
  - `r25_relogio_5_caracteres.png`.
- **Build:** `BUILD r25`, `index.pck?v=0b9fed994a`, com a 8124 conferida.
- **Pendente:**
  - roubo P em 66%, abaixo da meta;
  - meta do rápido no pacing-sim (decisão do dono);
  - fator da Torre a medir com uma pessoa;
  - nome da moeda dos desafios.

## r26: rodada 1 de arte, ficha do ataque, pacing proporcional
- **Arte (`sala.gd`):**
  - Moinho: em `_ambiente()`, para o id moinho, ambiente 0,35 e cor (0,78; 0,84; 1,0);
  - `_casa_da_roda()` ganhou o `sol_feixes` (DirectionalLight 1,2, rotação (−32, −90)). O sol do terreiro só nasce se ele não existir;
  - água: `_agua_viva()` recolore `agua_quadros.png` pela ordem de valor;
  - reflexos: `_reflexos_agua()`, 3 quads em x 3,12 que tremulam no passo da água;
  - Torre: `PanoramaSkyMaterial(torre/ceu_estrelas.png)`, `background_energy_multiplier` 0,6 e `fog_sky_affect` 0. Com `--lab-ceu-cor`, volta o céu procedural.
- **Medidas:** `pesquisa/identidade-visual/rodada1/jogo_r26/` (12 capturas, `metricas.md`, paletas). Os PNG do estudo não foram tocados (`capturar.ps1 -Saida`, `medir.py --dir`).
- **Ficha:**
  - `exige_<ataque>` em `txt.gd`, no lugar do motivo do cartão;
  - os números do cartão desceram 4 px;
  - o 2º chamado tem ataque diferente do 1º, e o teste `chamados` checa ≥ 2 ataques em 13 mesas.
- **Texto:** META em 150 px (`caber_em` até o brasão); ARRISCADO a 16 px; com 4 chamados, cartões de 154 px.
- **pacing-sim:** `"escolha": "proporcional"` é o padrão (`ruido`, `foco`), e os exemplos usam `"melhor"`.
- **Robô 3×3:** 0 erros nos 27, com os mesmos tempos do r25. Logs em `evidencias/greybox/r26-{forja,moinho,torre}-logs/`.
- **Capturas:**
  - `evidencias/greybox/r26_chamados_{3,4}_{pt,en}.png`;
  - `r26_moinho_1_principal.png`, `r26_moinho_4_meio.png`;
  - `r26_torre_4_terraco_ceu.png`, `r26_torre_3_fora_patio.png`.
- **Build:** `BUILD r26`, `index.pck?v=d78c461b24` (8124 conferida).
- **Pendente:**
  - tempo de quadro do céu no Web, com o painel à vista;
  - Moinho: frio e agitados ainda fora do alvo (o canal listrado e os props são do próximo lote de arte);
  - maior cor do terraço em 43%.

## r27: comissão, Venda da Edna, Banco de Horas, Plano de Carreira e metas do Coach
- **`jogo.gd`:**
  - `horas`, `metas_*`, `troca_usada`, `coach_relato` e `EMPRESA_X = 10`;
  - `comprar()` (a árvore) agora gasta horas;
  - `metas_oferta`, `pegar_meta`, `largar_meta` e `calcular_metas(verbos, aplicar)`;
  - `fim_contrato` credita as horas do turno e a fatia das metas.
  - O save ganhou `horas` e `metas_*`. As economias continuam como saldo, e os nós comprados continuam.
- **`laudo.gd`:**
  - `horas_do_turno()` (estática) e `emp()` (×10);
  - a comissão não leva mais pressa;
  - a linha "Banco de horas: +Xh turno, +Yh metas" fica sob a comissão.
- **`local.gd`:** `verbos()` conta o turno por verbo; `fechadas` guarda `pregos` e `vivo`.
- **Telas:**
  - `telas/coach.gd`: painel liso das metas;
  - `armario.gd`: Venda da Edna, com as falas;
  - `arvore.gd`: Plano de Carreira (preço em horas, ícone de relógio, fala da Rosana);
  - escritório: botões COACH e VENDA DA EDNA, papel do banco de horas e relato do Coach.
- **`feel.gd`:**
  - `horas_por_s` 0,5 e `horas_teto` 15;
  - `metas` como `{id: [alvo, prêmio]}`;
  - `custo_*` em horas;
  - `pressa_por_s` 0;
  - `cota_frac` 0,64.
- **Lab:** `--lab-horas`, `--lab-metas`, `--lab-coach-pegar`, `--lab-coach-relato`, `--lab-laudo-horas=t,m` e `--lab-teste=horas|metas|carreira`, todos OK. `migracao` e `chamados` também OK.
- **Robô 3×3:** 0 erros nos 27, com os tempos iguais aos do r26. Logs em `evidencias/greybox/r27-{forja,moinho,torre}-logs/`.
- **Capturas:** `evidencias/greybox/r27_{laudo,coach,edna,carreira,esc}_{pt,en}.png`.
- **Build:** `BUILD r27`, `index.pck?v=e7d5903bcb` (8124 conferida).
- **Pendente:**
  - um sumidouro de coroas depois da Edna;
  - o rápido acaba a árvore na semana 4;
  - na mesa de 4 chamados, o título do ataque cai para 8 px.

## r28: o Porto P/M (CR-07)
- **Dados:** `game/dados/cenarios/porto.json`:
  - salas armazém, varanda, carreira, cais (M) e rua;
  - `mare`, `devolucao`, `rampas`;
  - densidade em fração: mancha .4/.25, resto .7/.4, guardar .4/.25, queimar 1/1;
  - estopa 2/1/1;
  - `dificuldade` 1,3 (provisória).
  - Medidas e testes em `niveis/porto.md`.
- **Código:**
  - `scripts/local/porto_sala.gd` (montagem e arte), `porto_mare.gd` (maré e devolução);
  - no `local.gd`: `_restos_porto`, o mar no `lab_point`, `PORTO_VIVOS`, `lab_tem("fogo_aceso")` e os testes `porto_*`;
  - `gerador.gd` (rampa, `face` da grade, mancha em lugar fixo) e `cenario.gd` (`chao_y`, `tem_tamanho`);
  - o Porto entra aberto no quadro (`Jogo.ABERTOS_GREYBOX`) e nunca no dia G.
  - `?cenario=porto` funciona.
- **Robô:**
  - Porto, 2 rodadas: P dragão 75%, roubo 70%, slime 75%; M dragão 92–93% (passa de 85), roubo 68%, slime 82%. 0 erros, 0 rota.
  - Forja, Moinho e Torre: 0 erros.
  - Logs em `evidencias/greybox/r28-*-logs/` (resumo.txt).
- **Desempenho (nativo, GL Compatibility, sem vsync):**
  - Porto M: 16,3 ms (p95 23); sem sombra, 10,7 ms; sem a animação da água, −1,6 ms;
  - Forja M (referência): 17,5 ms; Torre P/G: 5,7 / 8,7 ms.
  - A sombra do sol passou a ir só até 40 m.
  - **Web: não medido.** O painel do navegador interno não fica à vista nesta sessão (a página roda a 0,3 qps).
- **Capturas:**
  - `evidencias/greybox/r28_porto_{p,m}_{cheia,baixa}.png`, `r28_porto_p_carreira.png`, `r28_porto_m_cais.png`;
  - onda em 3 quadros: `r28_porto_onda_{0,9,18}.png`;
  - `r28_porto_agua_x_moinho.png`.
  - Identidade visual do lote 2: `pesquisa/identidade-visual/rodada2/jogo_r28/`.
- **Build:** `BUILD r28`, `index.pck?v=fe74193bc0` (8124 conferida).
- **Pendente:**
  - dragão M acima de 85%;
  - teste com 2 robôs (joga tudo no mar × carrega);
  - contraste do contorno na luz forte (não conferido);
  - Web sem número;
  - G (prancha de 3,29 m não cabe no vão de 0,4 m).

## r29: a Mansão P/M (CR-08) e as sobras do Porto (lote 3)
- **Mansão** (`game/dados/cenarios/mansao.json`, `scripts/local/mansao_sala.gd`, `mansao_onda.gd`; medidas, desvios e arte em `niveis/mansao.md`):
  - salão com escadaria, cozinha (pia corrida, fogão fechado, monta-pratos), galeria e escritório no andar de cima (M), pátio;
  - portas de onda: o andar de cima abre quando o térreo esvazia; a porta não é prova e não tem verbo;
  - ralos: lareira, pia e monta-pratos; o que não é resto volta à beira de quem jogou;
  - densidade final: mancha .3/.35, resto .4/.55, guardar .35/.35, queimar .85/.9;
  - `?cenario=mansao` abre o quadro com os 3 contratos na Mansão (conferido no Web);
  - G e narrativa do Barão: não construídos. Contrato com texto neutro.
  - Testes OK: `mansao_onda_fechavel` (72 contratos), `mansao_porta_sem_interacao`, `mansao_onda`, `mansao_ralos`.
- **Robô (relógio usado, meta 70–85%), 0 erros em tudo:**

  | | Dragão | Roubo | Slime |
  |---|---|---|---|
  | Mansão P | 69,5% | 75,4% | 79,0% |
  | Mansão M | 74,6% | 80,3% | 82,5% (1 aberta) |
  | Porto P | 75,5% | 70,9% | 72,5% |
  | Porto M | 75,1% | 71,2% | 75,8% (1 aberta) |

  - O dragão P da Mansão fica em 69,5%: nenhuma densidade mexe nele sem tirar outro da faixa (o robô é determinístico; as contagens não mudam com mancha, guardar ou queimar).
  - **Mudança no robô:** uma 2ª passada de esfregar, mais alta, só quando a 1ª não fecha (manchas de parede de 1,1 m paravam em 82%). Moinho slime M saiu do relógio (7 abertas) para 72% com 1 aberta. Na Forja, o slime P agora chega ao relógio: as mesmas 6 provas que o robô não alcança já ficavam abertas antes, e ele gasta mais tempo nelas.
  - Forja, Moinho e Torre: 0 erros. Logs e `resumo.txt` em `evidencias/greybox/r29-final-*/`.
- **Porto, sobras:**
  1. **Dragão M:** 75%. O número do r28 (76%) escondia uma prova que nunca fechava: a banca do cais nascia atrás da caixa da banca de peixe. Mesa e gaveta do cais mudaram de lugar; a banca de peixe tem obst nos 3 m. Para voltar à faixa, roubo M precisou de guardar M .25 → .32.
  2. **`porto_agua_x_moinho`:** não passa. Canal do Moinho 188° / L* 56. Raso do Porto 166° / 70 (ΔH 22, ΔL* 14); fundo 208° / 55 (ΔH 20). Falta 3–5° de matiz em um deles. `evidencias/greybox/r29_porto_agua_x_moinho.png`.
  3. **`porto_mar_nao_e_correio` (2 robôs, comissão carregando × tudo no mar):** dragão P 634 × 465, M 774 × 647; roubo P 641 × 464, M 762 × 620; slime P 665 × 536, M 771 × 699. Tudo no mar perde sempre e deixa 4–6 provas abertas. Passa. Logs em `r29-final-porto-tudo-mar/`.
  4. **Piso estourado:** era o piso chapado. Com o lote 3 e sem mexer na luz, p95 de L* do piso de dentro do armazém olhando o cais caiu de 99 para 95 (pixels acima de 95: 11,5% → 4,2%); no cais, 95 → 94. O bloco cinza era a caixa do guindaste do greybox (1,6 × 4,5 m em 15,6; −1,9); o guindaste do lote 3 a trocou. `r29_porto_m_{cais,cheia,baixa}.png` (de dentro do armazém) e `*_antes_depois.png`; `--lab-sem-lote3` faz o "antes".
  5. **Contraste na luz forte** (`r29_porto_verbo_*.png`, folha `r29_porto_verbos.png`):
     - a mira (colchetes pretos) lê em todo fundo;
     - lêem bem: o resto azul na tábua, a escama no armazém e a brasa;
     - **fraco:**
       - a ferramenta de guardar é clara na tábua clara;
       - o ícone do martelo, cinza-roxo, some no banco azul-claro;
       - o contorno de destaque quase não aparece no sol;
     - **falha:** a maresia da carreira não se vê na cheia (fica debaixo d'água) nem na baixa (clara na madeira clara).
- **Lote 3 do Porto:**
  - **montado:** piso de tábua, calçada (rua e cais), guindaste, cabeços, barris, placas e mastros de sinal. A bola sobe na cheia e desce na baixa; na varanda o curso é de 0,9 a 1,9 m, e a bola aparece no vão nas duas marés (`r29_porto_sinal_mare_cheia_baixa.png`);
  - **barris do armazém:** ficaram onde o greybox já estava. O canto norte sugerido é o das âncoras da mesa e da gaveta;
  - **fora:** `banca_peixe`.
- **Capturas da Mansão:** `r29_mansao_{m_salao,m_cozinha,m_escada,m_cima,m_patio,p_salao}.png`.
- **Build:** `BUILD r29`, `index.pck?v=10109ff8ab` (8124 conferida com curl). As GLBs da Mansão foram regravadas por outra sessão às 22:13–22:19 e entraram no export.
- **Pendente:**
  - Web fps (com o coordenador);
  - dragão P da Mansão em 69,5%;
  - água × Moinho (3–5°);
  - maresia e guardar no sol;
  - kit de paredes e fachada da Mansão;
  - banca de peixe.
- **Próximo:** r30, o Grudado (`ataques-r2.md` e a seção r2 da crítica).

## r30: Grudado (CR-06), Mansão vestida, contraste do Porto no sol
- **Grudado (só o slime):** CR-06 no GDD (§4.3) e no FEEL (Grudado), antes do código.
  - **Código e regra:**
    - `gerador.gd`: `_frac`, `_frac_ataque`, `_pedacos`; a poça `p_mancha_grude` vale 8; a camada "sob" é desligada no slime.
    - `resto.gd`: `grudar`, `esticar`, `voltar_grude`, `soltar_grude`; os fios.
    - `jogador.gd`: estado `arrancando` (segurar parado 0,6 s; a borda da poça conta como "parado").
    - `local.gd`: `arrancar` (2 pedaços em chão livre, o pedido não muda) e a poça esfregada solta o objeto.
    - Força da poça: `grude_forca_mult` 0,27 (o 0,35 do conceito dava 1,65 s); medido 2,03 s. Arrancar: 0,60 s.
  - **Ficha e interface:**
    - linha `Stuck in goo. Scrub or rip.`;
    - ícones esfregão + `puxar16` na ficha e na mira; `puxar16` é **placeholder meu**, a arte é do dono;
    - a mesa já nunca saía com 3 ataques iguais (o 2º chamado tem outro ataque).
  - Teste `grudado` OK na Forja e no Moinho: o pedido não muda; os pedaços ficam a 0,4–0,8 m, no chão; soltar cedo devolve o pote; a poça esfregada solta.
  - Ainda Quente, Gaveta Fechada e Malote: não construídos.
- **Políticas do robô no slime (Forja; % do relógio; o robô é determinístico, a variação entre rodadas é 0):**

  | | esfregar | arrancar | auto |
  |---|---|---|---|
  | P sem balde | **67,4** | 72,2 | 71,9 |
  | P com balde nv 2 | 65,4 | **62,1** | — |
  | M sem balde | **94,1 s** (1 aberta) | 103,3 s (1 aberta) | 98,2 s |
  | M com balde nv 2 | 85,2 s (1 aberta) | **85,3 s** (0 abertas) | — |

  - Sem balde, esfregar ganha por 4,8 s no P (4,8%: no limite do critério de 5%) e por 9,2 s no M.
  - Com balde, arrancar ganha por 3,2 s no P (≥ 2 s); no M empatam, e o esfregar deixa 1 pote para trás.
  - A política `auto` (arranca perto do ralo) é pior que esfregar no P: só serve de robô padrão.
  - A prova que fica aberta no M é um pote que o robô não encaixa no lugar 4 da estante (ele o derruba). No `auto` os 4 entram.
  - H1 (slime ±10% do slime de hoje): Forja P 71,9% com 0 abertas, contra o r29 que ia ao relógio com 6 abertas; não comparável.
- **Robô, 0 erros nos 5 cenários (logs em `evidencias/greybox/r30-*`, com `resumo.txt`):**

  | | Dragão | Roubo | Slime |
  |---|---|---|---|
  | Mansão P | 70,1% | 78,5% | 74,0% |
  | Mansão M | 77,9% | 82,3% | 74,3% |
  | Porto P | 75,5% | 71,5% | 72,2% (1 aberta) |
  | Porto M | 75,2% | 71,5% | 80,3% |

  - **Item 4 (dragão P da Mansão):** foi a 70,05% sem mexer em prova. Quem levou foram as mudanças do r30 (0,1 s a mais por guardar, para a mira assentar, e o novo ponto de pé na parede). Fica no fio.
  - **Densidade da Mansão:**
    - M: mancha .25, resto .3, guardar .4, queimar 1,0, com o aparador;
    - no slime da Mansão, os restos não dobram (`frac_ataque`), senão a onda 1 cruzava 21%;
    - `mansao_onda_fechavel` OK (72 contratos). A poça de grude conta com o objeto dela.
  - **Forja, Moinho e Torre:**
    - 0 erros;
    - Forja: slime P 71,9% com 0 abertas, dragão P 59,5% (caiu de 66,8%);
    - Moinho: slime P 66,3%, M 75,6%;
    - a Torre continua com provas de canteiro abertas, como antes.
- **Item 5 (Forja slime P no relógio):** as 6 abertas do r29 eram:
  - a mancha de slime da parede norte em x −1,46, atrás do barril (o ponto de pé do robô caía dentro do barril; ele perdia 2 × 20 s);
  - e, por isso, os 4 restos e mais 1 prova que não deram tempo.
  - Uma pessoa alcança a mancha (de pé ao lado do barril, a ~1 m; ela fica acima da tampa). Defeito do robô, não da geração. Corrigido: o robô anda ao longo da parede até achar chão livre.
- **Mansão (lote 1, `niveis/mansao.md`):**
  - montado tudo o que a pasta tem;
  - fora, com motivo: a balaustrada (a galeria não tem borda aberta no greybox, e a escadaria já traz a dela), a escada de serviço (não existe no greybox), a parede de janela e as portas de onda de 160 e 200;
  - nenhuma omni nova (4 na casa);
  - capturas `r30_mansao_*` nas câmeras do r29 e a folha `r30_mansao_folha.png`.
  - Peças novas apareceram na pasta durante o export (`candelabro_parede`, `carruagem`, `cortina_veludo`, `piso_patio_2x2`, `placa_funcionario`, `taca`): **não montadas**.
- **Contraste do Porto:**
  - contorno em borda dupla (escura 2,2 cm e clara 4,5 cm) como casca invertida no mirado;
  - borda escura fina sempre na ferramenta de guardar;
  - 1 px de borda escura nos ícones de verbo;
  - maresia em alga escura, deitada na rampa: lê na baixa; na cheia continua debaixo d'água (de propósito).
  - Folha: `r30_porto_verbos.png`, `r30_porto_verbos_zoom.png`, `r30_porto_verbo_*.png`.
  - Ainda fraco: no resto achatado, a casca fica meio no chão. Também aparece nos pregos do dano mirado.
- **Água × Moinho:** não mexi (fica com a arte).
- **Build:** `BUILD r30`, `index.pck?v=8e8c7f943a` (8124 conferida com curl; `--main-pack` imprime `BUILD r30`).
- **Pendente:**
  - Web fps;
  - arte do ícone de arrancar;
  - critério de 5% no P sem balde (4,8%);
  - pote 4 da estante no M (robô);
  - peças novas da Mansão;
  - Forja dragão P em 59,5%.
