# Handoff r37: o passeio do dono no Porto (D075–D078), com a Forja adiantada (não publicado)

**Estado:**
- Código pronto e exportado em `game/build/web-r37/` (BUILD r37). **A 8124 continua com o r35.**
- O crítico confere antes da publicação.
- Capturas tiradas do pck do r37: `evidencias/auditoria-placeholder/_f_r37_*.png` (resumo em `_f_r37_RESUMO.png`).
- Ainda não jogado por uma pessoa.

## O que entrou (Porto)

| Item do dono | O que foi feito | Onde ver |
|---|---|---|
| Quadro de ferramenta dentro da parede (dono_01) | `_encostar_na_parede()`: 10 raios acham a face da parede e o fundo do quadro encosta nela, 5 mm para fora. Teste novo `painel_parede`: 13/13 nos 5 cenários. Na Torre, a vela de θ 270 subiu para 2,0 m porque atravessava o quadro | `_f_r37_porto01_painel` |
| Itens dentro do chão ou da decoração | Teste novo `assentar` (abaixo); a colisão do cais subiu 6 mm | tabela abaixo |
| Marcador atravessando o chão (dono_05) | O shader da mancha puxa 3 cm para a câmera ao longo do raio | `_f_r37_porto05_mancha` |
| Pregos | Saíram de todos os danos dos 5 cenários; o anel fica no ponto (nó invisível) | — |
| Porta com z-fighting na moldura (dono_10) | A folha despencada atravessava o batente e foi 6 cm para a frente | `_f_r37_porto10_porta` |
| Z-fighting nos portais (skill godot-z-fighting) | Ombreira, padieira, batente, moldura, poste, verga e frechal engrossam 8 mm; o pedaço de parede de 0,7 m sai 4 mm; o trapiche 6 mm abaixo do cais; as fitas de espuma ganham 1,5 mm de diferença | `zr_porto*.json` no scratch |
| Porta consertada abre e fecha (D076) | Clique na porta consertada: 0,45 s, dobradiça à esquerda | `_f_r37_porto10_portac` |
| A porta que fecha sozinha (D077) | **CR-10 proposto** no GDD §4.4, não implementado | GDD.md |
| Lanterna mais alta (dono_08) | 2,0 m (a 2,2 o `deco_livre` não achava visada em 2 trechos de parede do P, que ficaram excluídos) | `_f_r37_porto08_lampiao` |
| Chama do caldeirão menor | Largura de 2,2 para 1,5; altura ×0,65 | `_f_r37_porto_caldeira` |
| Borda mar/areia e barco/areia (dono_03, dono_06) | `orla.gdshader`: língua de água irregular com espuma que vai e volta na beira da areia (carreira, vala e canal); na baixa, a espuma bate no pé do barranco; anel de espuma no casco da coca | `_f_r37_porto03_orla_b`, `_f_r37_porto06_barco` |
| Gaivotas e golfinho (D078) | **Provisório meu:** 3 bandos de gaivotas em V e um golfinho que salta a cada 20–60 s, com espirro (`porto_vida.gd`). Os quadros da arte entram sozinhos ao chegar em `assets/modelos/porto/vida/` (`gaivota_0/1`, `golfinho_0`, `espirro`) | `_f_r37_porto_gaivotas`, `_f_r37_porto06_barco` |

## Forja (D079), adiantado no mesmo build
- O cartão `janela_vista` (a casa pintada que boiava fora da janela) saiu da oficina e do depósito.
- Lanternas de prop (as 5 cenas usam o mesmo código): a omni tem queda suave (atenuação 2, alcance +40%, energia ×1,25, sombra macia) e sai 25 cm à frente da peça. O disco de borda dura sumiu (`_f_r37_forja03_lanterna`).
- O campo de trigo desceu 5 cm: cortava objetos deitados no chão da oficina.
- **Esperam a arte:** trigo até o horizonte, colinas e céu novo.

## Teste novo `assentar` (o reforço do dono)
- **3 fases por contrato:**
  - **nasce:** no quadro do nascimento;
  - **assenta:** depois da física;
  - **cai:** cada objeto 1,5 m acima, arremessado a 6 m/s.
- **O que confere:**
  - a colisão não entra mais de 3 cm no mundo;
  - a caixa visual (pelos vértices) não corta nenhum triângulo do cenário, incluindo o MultiMesh da calçada;
  - nenhuma prova nem decalque em vão de porta.
- **Como rodar:** `--lab-teste=assentar --lab-cenario=X --lab-dia=N --lab-assentar-dias=N --lab-assentar-n=200`.
- **Números (falhas / objetos conferidos):**
  - **Porto, antes** (só a fase "assenta", 200 contratos por ataque):
    - P 0/4489;
    - M 8/5117: panela afundando nas tábuas do cais. A colisão do cais subiu 6 mm.
  - **Porto, depois** (3 fases; amostra de 12 por ataque):
    - P 3/671;
    - M 7/755.
    - Todas na fase "cai" ou "nasce": cacos e escamas arremessados a 6 m/s que param 3–6 cm dentro de parede ou chão, e 1 objeto que nasce encostado em outro.
    - A rodada longa (200 por ataque) ia em P 17/4244 e M 21/3572 quando o relatório saiu.
  - **Outros cenários, antes de qualquer conserto deles** (3 fases, 60 por ataque):
    - **Torre P 14/3719 → 0/68** na semente que falhava: o chão de fora estava 5 mm acima da colisão. Agora está a 1 mm, e a caixa visual do teste é medida pelos vértices.
    - **Torre M 56/4274:** 51 são da fase "nasce", com prova nascendo dentro da colisão da escadinha que chega ao laboratório (r ≈ 3,1, θ ≈ 216°). Fica para a rodada da Torre (exclusão no `torre.json` e escadas da D085).
    - **Torre G 24/753** (amostra parada pelo arquivo de parada): erva nascendo junto de outro objeto e carta no terraço perto da boca da calha.
    - **Moinho P 11/3669:** artefato nascendo 10 cm dentro de outro objeto e escama na escada do mezanino. Fica para a rodada do Moinho.
    - **Forja P:** parcial, 6/4039 (rodando).
    - **Mansão:** ainda não rodou.
- **Logs:** `scratchpad/a37_*.log` e `q_*.log`. As rodadas que ainda não começaram param sozinhas: o arquivo `user://assentar_parar` encerra o teste no próximo contrato.

## Robô (0 erros nos 3 que terminaram; % do relógio; provas abertas entre parênteses)
**Rodou com a máquina carregada** (5 testes `assentar` em paralelo), e os tempos subiram 5–15 pontos contra o r36 em todos. Isso é carga, não mudança de mecânica. Refazer sozinho antes de calibrar.

| | Dragão | Roubo | Slime |
|---|---|---|---|
| Porto P | 82,6 (1) | 89,9 | 90,3 |
| Porto M | 91,8 (1) | 89,4 | 78,5 (4) |
| Mansão P | 81,5 | 90,4 | 83,1 |
| Mansão M | relógio (1) | 92,9 | 97,1 |
| Forja P | 80,6 | rodando | rodando |

## Desenhos entregues para o dono decidir (não construídos)
- **D080/D081** (mesmo mapa P/M/G, portas travadas): CR-11 no GDD §4.5, com a tabela de portas por cenário.
- **D077** (a porta fecha sozinha): CR-10 no GDD §4.4.
- **D083/D084** (sala nova e sinuca): `conceito/mansao-r3.md`, que passou pela coerencia-de-mecanicas.
- **D087** (o disco mágico): `conceito/torre-r4.md`.

## Fila (o que não começou)
- **Mansão (D082):** z-fighting, muro com colisão, porta principal, porta quebrada em vão, móveis longe da cortina, estrelas, cozinha.
- **Torre (D085–D087):** escadas, telescópio com colisão e virado para a lua, disco, flores.
- **Moinho (D088):** escada do mezanino, provas fora de vão, borbulhas, encontro da água, cerca da ponte.
- **D080** em todos os cenários (depois da decisão do dono sobre o CR-11).
