# Crítica de arte: Torre do Mago, BUILD r22b

Crítico isolado. Sigo `critico-de-arte` e o `aprendizado.md` dele. Julgo o que aparece nas imagens. Brief e intenção de quem fez não contam.

**Material usado:**
- **Capturas antigas:** as 8 do `evidencias/greybox/r22_*.png`.
- **Capturas novas (c01–c12):** feitas nesta pasta com o jogo nativo e a luz do jogo, em 25/11. Usei o Godot 4.6.2 com Movie Maker a 640×360 e os parâmetros `--lab-jump=local --lab-cenario=torre --lab-dia=2 --lab-seed=7 --lab-pos=…`, mais uma mira do LabProbe. O log diz `BUILD r22b`. A árvore de trabalho tem mudanças sem commit (`torre.json` já cita o pátio), mas a montagem da arte em `sala.gd` é a do r22.
- **Auditoria de z-fighting:** rodei a skill `godot-z-fighting` numa cópia do jogo, no G, com 730 malhas e 45 mil triângulos. O resumo está em `zfight_resumo.json`.

**Nota geral da Torre: 39/100. Reprovada.** O térreo segura a nota, e os andares de cima são greybox com arte por cima.

| Critério | Nota | Observação |
|---|---|---|
| Silhueta e leitura | 5 | O térreo lê "torre de mago". Da galeria para cima, ninguém sabe o que é chão, parapeito ou buraco |
| Harmonia com o mundo | 4 | Nos andares de cima, o greybox liso (lavanda, terracota, teal) briga com a pedra azul pixelada |
| Resolução e texel | 4 | Paredes e poço estão coerentes. O chão comprime o texel na ponta da cunha. O greybox não tem texel |
| Detalhe e acabamento | 2 | Linhas no chão, z-fighting, paredes invisíveis, telescópio duplicado, régua flutuante |
| Coerência de material | 3 | Ainda há madeira para todo lado (D046) |
| Função no jogo | 5 | O poço e o atanor leem bem. A espiral não lê como caminho seguro |
| Fidelidade (A3t) | 4 | Noite fria e índigo acertados embaixo. O jardim neon chapado não é A3t |

---

## 1. Defeitos, do mais grave ao menos grave

### D1. A espiral não tem parede do lado de dentro, e a colisão é invisível (eliminatório, R-006)
- **Onde:**
  - espiral 1, do térreo à galeria (θ 106,5→184°);
  - espiral 2, da galeria ao laboratório (θ 10→−118,5°);
  - espiral 3, do laboratório ao terraço (só no G).
  - Módulos `torre/escada_espiral_08.glb` e `torre/escada_espiral_suave.glb`.
  - Capturas `c01`, `c02`, `c03`, `c04`, `c05` e `r22_espiral_parede`.
- **O que se vê:**
  - os degraus são lajes soltas que saem da parede, sem espelho, sem alma e sem nada do lado do poço; de baixo, é uma escada voadora (c03);
  - ao subir, o lado de dentro é vazio (c02);
  - na espiral 2, o lado de dentro vira uma parede preta lisa com linhas laranja verticais (c04, c05); é o verso dos arcos de greybox do laboratório, não uma parede.
- **Causa:**
  - os GLBs da escada têm só os degraus: 2 a 4 caixas por módulo, sem mureta nem fechamento;
  - em `sala.gd → _espiral()`, o guarda-corpo de dentro é só `caixa_colisao(...)` na camada 16, sem malha; o jogador bate numa parede que não existe;
  - a malha da rampa de greybox é apagada quando a arte liga, e a colisão continua.
  - É o "falta a parede" do dono.
- **Quem corrige:**
  - **Arte:** módulo de espiral com mureta de pedra do lado de dentro, de 1,0 m, no raio interno ~3,5 m, e com o vão entre degraus fechado até a laje de baixo (alma de pedra), ou com parede inteira onde o andar de baixo tem parede. O topo da mureta leva o mesmo aro claro do poço.
  - **Programador:** encaixar o módulo novo na colisão que já existe (r − largura/2 − 0,05) e nunca deixar colisão sem malha. Hoje sobram 3 paredes invisíveis fora da espiral (D6).

### D2. Z-fighting nos guarda-corpos e anéis de greybox
- **Onde:** é a auditoria que acha, com 776 pares de triângulos, 12 grupos e 1,77 m² visíveis, todos entre `BoxMesh` de greybox:
  - galeria: anel do poço r 1,65 e borda r 3,5 (y 2,4 e 3,4);
  - laboratório: anel do poço r 1,35, bordas r 1,47, 2,85 e 3,2 (y 4,0, 4,9 e 5,0);
  - terraço: anel do poço r 1,35 e parapeito r 4,5 (y 8,0, 8,9 e 9,0).
- **O que se vê:** o tampo e o fundo dos parapeitos piscam em cada junta, e há linhas verticais claras ou laranja a cada ~12° (c05, c07, c09).
- **Causa:** em `_arco()`, cada segmento tem `comp = corda + 0,05`. Os vizinhos se sobrepõem 5 cm, com tampo e fundo no mesmo plano. O fundo dos anéis do poço fica sobre o vão e aparece de baixo.
- **Quem corrige:** o **programador**, com segmentos sem sobreposição (corte em cunha). Melhor ainda: trocar os arcos por GLB de mureta curva de pedra (arte), o que resolve D2, D4 e parte de D1 de uma vez.
- **Achado menor nos GLBs:** há faces internas coincidentes, hoje escondidas:
  - tampas das pontas entre setores de `parede_curva`;
  - lados das cunhas de `piso_setor`;
  - fundo da parede de cima com o topo da de baixo em y 4,0.
  - Todos usam `doubleSided` e alpha MASK. Qualquer fresta mostra essas faces. A **arte** remove as tampas internas e exporta sem `doubleSided` nas peças fechadas.

### D3. Linhas no chão do térreo
- **Onde:** `torre/piso_setor.glb` (12 setores × 3 cunhas) e o atlas `piso_setor_0.png`. Capturas `c06`, `c06b` e `c11`.
- **O que se vê:**
  - uma linha radial clara a cada 10°;
  - as fileiras de pedra não continuam de uma cunha para a outra (anéis desencontrados);
  - perto do poço, as pedras encolhem até virar miudeza.
- **Causa** (é costura de UV, não mipmap):
  - cada cunha é uma ilha de UV com o próprio desenho de pedras e uma **quina pintada** clara de um lado e escura do outro (c11); a borda interna de cada cunha foi pintada como quina dura;
  - as ilhas encostam umas nas outras sobre um fundo transparente, com alpha MASK de corte 0,05 e filtro nearest; a borda pode descartar texel e mostrar a face lateral escura;
  - a ilha em triângulo afunila a densidade de texel na ponta.
- **Quem corrige:**
  - **Arte:** refazer o piso com UV planar no mundo (XZ), com uma textura de lajota que repete e continua por baixo de todas as cunhas. Ou fazer um disco em poucos pedaços com UV contínua. O anel de pedras em volta do poço sai desenhado de propósito, e não da emenda. Fundo opaco, alpha OPAQUE e 4 px de margem entre ilhas. Nenhuma quina pintada em emenda interna. O desgaste fica no caminho porta→poço→escada (X-006: acidentes, não grade).
  - **Programador:** nada, se a arte resolver. Se precisar de remendo rápido, um material com UV planar em `piso_setor`.

### D4. Greybox exposto da galeria para cima (os "placeholders bugados")
- **Onde:**
  - galeria: deck em faixas `_laje(2,4, MADEIRA_T)` com borda em escadinha de 0,2 m, mais os anéis (c07, r22_galeria);
  - laboratório: laje lisa lavanda `_laje(4,0)`, anel do poço e bordas (c08, c09);
  - terraço: laje, parapeitos, sebes em caixa teal, canteiros, calha, escadinha e estante-selo (c10, r22_jardim, r22_terraco_telescopio);
  - blocos soltos sem apoio vistos de dentro do poço (r22_poco_de_baixo, alto de c08).
- **O que se vê:** cor chapada sem textura ao lado da pedra pixelada. Lê como bug, que é o "confuso" do dono.
- **Causa:** `_torre_arte()` só monta paredes, `piso_setor`, `poco`, `atanor`, a espiral, o telescópio e as plantas. Os GLBs `galeria.glb`, `calha_*.glb`, `escadinha_atalho.glb` e `estante_selo.glb` existem e não são usados. Não existe GLB de laje dos andares de cima.
- **Quem corrige:**
  - **Arte:** setor de laje de pedra para 2,4, 4 e 8 m (mesma família do piso novo, com borda grossa visível de lado e de baixo), mais a mureta curva (D2). Escadinha e estante-selo saem refeitas em pedra e latão (seção 2).
  - **Programador:** montar e esconder toda a malha de greybox, como já se faz no térreo com `_esconder_malhas`, e identificar os blocos soltos do poço.

### D5. Telescópio duplicado
- **Onde:** terraço, em (1,6, 8,65, −0,95). Capturas `c10` e `r22_terraco_telescopio`.
- **O que se vê:** uma barra cinza reta atravessa o pé do telescópio Meshy.
- **Causa:** as 2 caixas `LATAO` de greybox em `_terraco()` continuam visíveis por baixo de `meshy/telescopio.glb`.
- **Quem corrige:** o **programador** (esconder).

### D6. Paredes invisíveis e régua flutuante
- **Onde:**
  - fim dos patamares da galeria (θ 10,5° e 184,5°) e a trava em −6°: só `caixa_colisao`;
  - borda reta do laboratório: colisão de 1 m e, por cima, uma régua `MADEIRA_T` de 8 cm flutuando em y 5,0, sem nada embaixo.
- **O que se vê:** o jogador para no ar. A régua parece solta (R-006).
- **Quem corrige:** **arte** (mureta de pedra) e **programador** (malha igual à colisão).

### D7. O jardim em cima: textura ruim e escala errada
- **Onde:** terraço. Capturas `r22_jardim` e `c10`.
- **O que se vê:**
  - sebes em caixas teal lisas;
  - flores em quadradinhos;
  - cristais roxos grandes;
  - vaga-lumes como quadrados verde-limão chapados, que perto da câmera viram um bloco de 60 px (c10).
- **Causa:** greybox, mais um `CPUParticles3D` de quad sem limite de tamanho perto da lente.
- **Quem corrige:** o jardim vai para o pátio e é refeito do zero (r3), sem aproveitar nada daqui.
  - **Arte:** sebe com folha legível em pixel grande, canteiro com borda de pedra e chão de terra e pedra. O ciano e o magenta ficam só em pontos.
  - **Programador/VFX:** vaga-lume pequeno, com fade perto da câmera.

### D8. Peças de outros cenários e madeira no térreo
- **O que é:** carroça, painel de ferramentas, barril, estante da Forja e batente de madeira (c01, c03, c07).
- **Detalhe:** seção 2.
- **Quem corrige:** **arte**, com textura nova.
- **Gravidade:** menor que D1–D7, mas é pedido direto do dono (D046).

### D9. Janelas (menor)
- **Onde:** `parede_curva_janela.glb` (c08, r22_espiral_parede).
- **O que se vê:** o vidro azul pontilhado lê como uma cápsula pendurada, não como janela com céu.
- **Quem corrige:** a **arte**, com caixilho de ferro e céu mais claro que a parede (a lua entra por ali).

---

## 2. Madeira que não deveria estar na Torre (D046)

| Peça | Onde / arquivo | Material sugerido |
|---|---|---|
| Deck da galeria | `_laje(2,4, MADEIRA_T)`; `galeria.glb` também tem treliça de madeira | lajes de pedra apoiadas em mãos-francesas de **ferro**, com friso de **latão** na borda |
| Guarda-corpos da galeria, do laboratório e do vão do terraço | `_arco(..., MADEIRA_T)` | mureta de **pedra** com aro claro igual ao do poço; onde precisa ver através, grade de **ferro** com pinhas de **latão** |
| Régua da borda do laboratório | `_caixa_visivel(..., MADEIRA_T)` em y 5,0 | mureta de **pedra** (D6) |
| Escadinha do atalho | greybox `MADEIRA_T` e `escadinha_atalho.glb` (treliça de madeira) | escada de **ferro** fundido, em caracol ou de marinheiro, com degraus vazados e corrimão de **latão** |
| Estante-selo | greybox `MADEIRA_T` e `estante_selo.glb` | nicho de **pedra** na parede que gira num eixo de **latão** (o "giro" à vista fica mais mágico) |
| Estantes curvas e altas | `estante_curva.glb`, `estante_alta.glb` | caixa de **pedra** ou **ferro** com prateleiras de ardósia e cantoneiras de **latão**. A lombada dos livros carrega a cor |
| Estante e painel de ferramentas vindos da Forja | `guardar/estante.glb`, `guardar/painel_ferramentas.glb` | trocar a textura: armário de **ferro** com rebite de **latão**, ou tirar da Torre |
| Bancada do laboratório | `bancada.glb` (tampo de madeira) | tampo de **pedra** (ardósia), pés de **ferro**, aros de **latão** |
| Batente e folha da porta | `parede_curva_porta.glb` (moldura amarela de madeira) | arco de **pedra** com cantaria; folha de **ferro** com cravos de **latão** |
| Aro do poço | `poco.glb`, faixa bege com manchas | hoje **lê como tábua**. Pedra clara (arenito) com borda chanfrada, ou cinta de **latão** |
| Barril do roubo | modelo `barril` da Forja, no térreo | **ânfora** de cerâmica ou **baú de ferro** de alquimista |
| Tripé do telescópio | `meshy/telescopio.glb` (marrom) | tripé de **ferro** com juntas de **latão** |
| Carroça na porta | `guardar/carroca.glb` | fica, porque é a entrega comum e está fora da torre. Se o dono quiser, ganha ferragem de **ferro** com textura nova |
| Degrau rachado (prova) | `degrau_rachado.glb` | já é pedra; conferir se o conserto usa **grampo de ferro**, não tábua |

---

## 3. Por que o térreo funciona (o que os outros andares devem copiar)

1. **Nada de greybox à vista.** Tudo o que o olho alcança é GLB texturizado: parede, chão e poço. Basta uma caixa lisa no quadro para a cena virar "bug". Os outros andares precisam da mesma regra: **zero malha sem textura visível**.
2. **Uma família de material só.** Pedra azul fria em pixel grande, com tijolos de tamanhos diferentes e degradê do rodapé escuro para cima (X-006, X-007). Chão, parede e poço são da mesma família, em valores diferentes. Lajes, muretas e escadas de cima devem ser **a mesma pedra**, não cor chapada.
3. **Um foco claro no centro.** O poço tem aro claro e uma faixa de runas violeta pequena. É a cor semântica da magia, em ponto pequeno (R-003), e ela dá a hierarquia. Em cada andar, o foco é o anel do poço com o mesmo aro, e o atanor, no laboratório.
4. **Luz A3t.** Lua fria no ambiente, poças quentes pequenas (vela, porta) e poeira de estrela subindo pelo poço. O andar ganha profundidade sem ficar escuro de terror (X-008). Não acender os andares de cima com cor chapada.
5. **A forma diz a função.** É redondo em volta do ralo, e a parede curva tem janelas altas. A escada precisa contar a mesma verdade: é presa na parede, tem mureta do lado do poço e é sólida embaixo.

O térreo não está aprovado: tem D3 (chão) e D8 (madeira). Ele é só o melhor ponto de partida.

---

## 4. Notas por andar (1 a 5)

| Andar | Nota | Por quê |
|---|---|---|
| Térreo | **3** | Atmosfera certa, poço lindo como foco e tudo texturizado. Perde pelas linhas do chão, pelas peças de madeira e da Forja e pela escada voadora que nasce ali |
| Galeria | **1** | Deck de faixas cor de terracota sem textura, com borda em escadinha. Anéis lisos que piscam, paredes invisíveis nos patamares e estante de madeira da Forja |
| Laboratório | **2** | O atanor de tijolo com boca acesa é a única peça boa. Chão lavanda liso, anel do poço liso, régua de madeira flutuando e borda que pisca |
| Espiral | **1** | O degrau de pedra até que tem textura boa, mas o conjunto reprova sozinho (R-006): sem parede do lado de dentro, com colisão invisível, escada voadora vista de baixo e parede preta com linhas na espiral 2 |
| Terraço | **1** | Greybox quase inteiro: sebes em caixa, telescópio duplicado, vaga-lume em quadrado gigante e parapeito liso. Vai ser refeito como Observatório |

**Ordem de trabalho sugerida:**
1. D1 + D2 + D4 juntos, com um kit de pedra para lajes, muretas e escada com alma;
2. D3, o piso;
3. D5 e D6, rápidos, do programador;
4. a seção 2 de material;
5. o pátio-jardim, do zero.

Depois de cada passo, nova captura nas mesmas posições (`c01`–`c10`), para comparar.
