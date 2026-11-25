# Torre do Mago r2: a coluna, depois da crítica (contrato de construção)

Substitui o `torre-r1.md`. Aplica as 8 mudanças obrigatórias de `critica-torre-r1.md`. A base continua sendo o estudo `pesquisa/estrategia-de-cenarios.md` e a decisão D039 do dono: torre mágica, atmosfera totalmente diferente, jardim mágico com beleza e confusão.

## A ideia em uma frase
**A Torre é uma coluna. O lixo some pelo poço em qualquer andar. O caro é cada objeto de fogo, porque cada um é uma viagem até o atanor, lá em cima.**

## Contra os cenários que já existem
| | Forja | Moinho | **Torre** |
|---|---|---|---|
| Formato | sala quadrada | salão comprido | **andares redondos em volta de um poço** |
| Ralo | um ponto (a fornalha) | uma linha (o canal) | **um anel por andar (o parapeito do poço); só leva restos** |
| Queima | a fornalha (o mesmo ralo) | estufa no fundo | **atanor no laboratório, a 4 m; uma viagem por objeto** |
| Volta | em volta da sala | escolher a margem, cruzar nas tábuas | **subir pela espiral ou pelo atalho da galeria; descer pela calha** |
| Atmosfera | fogo, ferro, interior | madeira, farinha, manhã | **noite, lua fria, índigo e violeta, latão velho** |

## Regras do poço (mudança 1)
- O poço leva **só restos**: o resto sobe girando, à vista, e some no céu com estrelas e moedas.
- **Qualquer outra coisa** (o que é para queimar, o que é para guardar) volta ao parapeito em até 2 s, com um sopro.
- **O artefato** jogado no poço quebra. O valor cai pela metade, como já acontece em qualquer quebra.
- Teste: `torre_poco_filtra`.

## P: a Biblioteca (apresenta a coluna; mudança 2)
- **Térreo redondo**, ~9 m de diâmetro. O poço fica no centro (r 1,0 m, parapeito de 0,9 m). Poeira de estrela sobe por ele a ~0,2 m/s.
- **A galeria** (a 2,4 m) se alcança pelo **primeiro trecho da espiral**: o jogador já aprende a subir. Ela guarda as prateleiras altas. É ali que se guarda.
- **Atanor no laboratório**, já no P. O laboratório fica fechado no P, sem provas, mas o **brilho do atanor se vê do térreo, através do poço**. Queimar no P pede subir a espiral até o andar de 4 m e voltar. No P há 1 ou 2 provas de fogo, para ensinar o custo.
- **Carga do P em camada:** guardar na galeria e queimar no alto. Nada de mais provas.

## M: + o Laboratório de Poções, aberto (desenvolve: atalho de subida; mudança 3)
- O laboratório (anel a 4 m) passa a ter provas.
- **Guardar cruza andares:** livros da biblioteca guardados no laboratório, e frascos do laboratório guardados na galeria. Ao menos 2 subidas por contrato.
- **O livro-selo** (selo violeta, diferente do contorno branco) é guardado **na galeria**. A estante gira **à vista** de quem está ali e abre uma **escadinha da galeria ao laboratório** (de 2,4 para 4 m). É um atalho de subida, sempre opcional.
- **Medida:** o robô mostra que o atalho economiza pelo menos o dobro do que custa guardar o selo.
- **Regra nova do M:** só o atalho.

## G: + o Terraço do Observatório com o Jardim Mágico (torce; mudanças 4 e 5)
- **Terraço** a 8 m, a céu aberto. No centro ficam o telescópio e a boca do poço.
- **Duas saídas** do terraço: a espiral e a **calha de descida**, um escorregador que vai até a biblioteca. **Quem carrega o artefato não entra na calha** (ela barra, com aviso).
- **O Relógio de Flores, com uma regra só:**
  - 4 canteiros em volta do telescópio. A cada **15 s**, **um canteiro dorme**, em ordem horária fixa: as folhas dele fecham e a sebe da entrada fecha. **Sempre 3 ficam acordados.**
  - **O progresso nunca zera:** a mancha meio esfregada e os pregos meio batidos esperam o canteiro acordar.
  - **A sebe espera o jogador sair.** Não empurra nem prende. As passagens não têm provas. Um objeto largado na passagem vai com um "puf" para o anel da borda.
  - **Aviso 3 s antes:** as pétalas se dobram, o **sino de vento toca na própria passagem** (som 3D) e o ponteiro do relógio no chão brilha apontando para ela.
  - **Sebes de 1,1–1,2 m de altura:** dá para ver por cima.
  - **Provas divididas entre os canteiros**, com diferença de no máximo 1 entre eles.
  - **O que fazer enquanto um canteiro dorme:** a **erva daninha mágica** (prova de fogo) nasce num canteiro, e a ida e volta até o atanor (terraço → calha → espiral até 4 m → espiral até o terraço) cabe em até 15 s. "O canteiro dormiu, vou queimar" é a jogada de quem presta atenção.
  - Testes: `torre_sebe_jogador_parado` (jogador na passagem na hora da troca) e `torre_canteiro_pregos_meio` (o canteiro dorme com os pregos pela metade).
- **A confusão que o dono pediu:** o jardim é lindo parado, e a pergunta passa a ser "qual canteiro está acordado agora?". Quem lê o relógio planeja; quem não lê dá de cara com a sebe e perde 1 a 2 s.
- **Regra nova do G:** só o relógio.

## Espiral e artefato (mudanças 6 e 7)
- **Espiral:** um quarto de volta por 4 m de subida, ao longo da parede (r ~4,0 m), com cerca de 7 m de rampa. A inclinação na borda interna fica em até 37°, e os degraus têm 0,9 m de largura. Subir 4 m leva ~1,6 s andando.
  - Cada objeto de fogo é uma viagem, porque só cabe 1 na mão. O Balde não aceita prova de fogo.
  - Um resto parado na escada desce até o pé dela (ninguém o perde).
  - O robô sobe e desce 10 vezes sem travar.
- **Artefato:** a quebra usa só a componente normal do impacto. Descer 8 m encostado na parede curva não quebra. Bater de frente acima de 3,5 m/s quebra. Testes: `torre_artefato_parede` e `torre_artefato_frente`.

## Como cada verbo muda
| Verbo | Na Torre |
|---|---|
| Esfregar | manchas no parapeito e nos degraus; no G, o progresso espera o canteiro acordar |
| Jogar fora | qualquer ponto do parapeito, em qualquer andar; o poço recusa o que não é resto |
| Consertar | degraus, parapeito, alambiques; no G, vasos e treliças, com a batida podendo ficar pela metade |
| Guardar | estantes curvas em 2 alturas; no M, guardar cruza andares e o livro-selo abre o atalho |
| Queimar | atanor a 4 m, uma viagem por objeto; no G, a erva queimada no tempo do sono |
| Artefato | desce a espiral (não entra na calha), e só quebra batendo de frente |

## Provas da Torre (somam ao kit do acontecimento)
- **Guardar:** livros fora da estante, frascos do laboratório; no G, mudas fora do vaso.
- **Jogar fora:** frascos quebrados.
- **Esfregar:** poção derramada (mancha ciano).
- **Consertar:** degrau rachado.
- **Queimar:** pergaminho chamuscado; no G, a erva daninha mágica.

## Escalada e robô (mudança 8)
- O tempo continua 100 / 140 / 180 s (pin do dono).
- Provas por contrato: **~14 / ~19 / ~25**.
- **O robô vertical existe antes do greybox ser mostrado.** A tabela P/M/G fecha em 70–85% do relógio. Se o P fechar abaixo de 70%, a carga sobe em camada (guardar na galeria, queimar), não em número de provas.

## Atmosfera e Web
- **Atmosfera:**
  - noite limpa, lua fria (~7.500 K), pedra azul fria, madeira escura, latão velho;
  - velas e atanor são poças quentes pequenas;
  - o jardim brilha em ciano e magenta, só em pontos pequenos;
  - 20–40 vaga-lumes;
  - mesmo traço da Forja (A3), com a paleta nova A3t.
- **No Web (GL Compatibility):**
  - poucas luzes omni; as velas são emissivas, sem luz própria;
  - partículas em `CPUParticles3D`;
  - o glow é testado no build Web.

## Decisões tomadas sem o dono (para ele confirmar na volta)
1. (Confirmada em D041, com a espiral dando a volta entre 2,4 e 4 m.) O atalho do M é **de subida** (galeria → laboratório), não de descida. A descida rápida passou a ser a calha do terraço.
2. A confusão do jardim é **"qual canteiro está acordado"**, não um labirinto que muda de lugar.
