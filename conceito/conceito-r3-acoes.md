# Conceito r3: uma mecânica por ação, tensão e escala (proposta para o dono)

Origem: a rodada 1 do greybox (22/11). Nas palavras do dono: *"o ponto mais forte foi o entendimento do que eu tenho que fazer, e o ponto mais fraco foi a facilidade... cada ação atrelada a um tipo... limpar é esfregar. Consertar, tem que fazer outra mecânica. Guardar, outra mecânica. Levar o carro, então, tem que segurar. Desfazer prova, queimar."*

Regra que não muda: **os controles continuam responsivos e a ação acontece ao chegar perto** (Keep). Cada mecânica nova cabe num clique ou num segurar. Nada de menu.

## 1. As 5 ações: cada uma com a sua mecânica e o seu jeito de errar
A tensão não vem de mais tempo. Vem de **ações que pedem atenção e que, feitas com pressa, criam prova nova**. A regra é fixa e se aprende uma vez (roguelite previsível, como o dono pediu).

| Ação | Em quê | Mecânica | Feita com pressa... | Por que é tensa |
|---|---|---|---|---|
| **Esfregar** | manchas | Clique e esfregue (como hoje) | ...espalha: esfregar rápido demais **borra** a mancha para o lado e aumenta a área | Esfregar com ritmo vence esfregar com força |
| **Consertar** | danos (viga, mesa, porta) | **Anel de precisão:** um anel fecha sobre cada prego; clique quando ele encaixa. São 3 a 5 pregos por dano | ...**racha**: errar o tempo abre uma rachadura nova (+1 prova pequena) | Concentração no meio da correria, como o dono descreveu |
| **Guardar** | objetos fora do lugar (livro, ferramenta, panela) | Pegue o objeto e **ache o lugar dele**: a estante e o painel de ferramentas têm **contornos vazios**, e o objeto só encaixa no contorno certo (aparece ao segurar) | ...colocar no lugar errado é **prova** ("isto não fica aqui"), e o Fiscal anota | Busca e memória: "onde fica isto?" |
| **Queimar** | provas incriminadoras (faca, carta, pé de cabra) | Leve à fornalha e **mantenha no fogo bombeando o fole** (cliques alternados); uma barra de queima enche | ...se parar no meio, a prova sai **meio queimada** e fumaça denuncia (vira prova de fuligem) | Você fica preso na fornalha enquanto o tempo corre: escolha quando |
| **Levar ao carro** | artefatos (a coisa boba e valiosa) | **Segure o botão** o caminho todo; o objeto balança e a mira oscila | ...soltar ou bater em parede deixa cair, ele **quebra** e vira cacos (prova) e perde valor | Risco puro: vale a pena agora ou depois? |

"Jogar fora" (os restos comuns na fornalha) continua como o verbo rápido de sempre. É a ação "barata", e as outras cinco são as "caras".

## 2. Acontecimentos: cada um traz o seu kit de ações
O acontecimento decide **quais provas** aparecem; o cenário só dá as superfícies (D008). Os monstros seguem, e entram os crimes que o dono citou, sempre bobos:

| Acontecimento | Motivo bobo (o segurado diz) | Esfregar | Consertar | Guardar | Queimar | Artefato |
|---|---|---|---|---|---|---|
| **Slime** | "veio só tomar água" | gosma (chão, parede) | prateleira derretida | potes que ele espalhou | — | ovo de slime |
| **Dragão** | "espirrou, estava resfriado" | fuligem | porta chamuscada | ferramentas caídas | escama (prova de dragão) | dente de ouro derretido |
| **Gigante** | "tropeçou no telhado" | pegadas de lama | viga, mesa achatada | telhas no lugar | — | a meia gigante |
| **Roubo** | "levaram tudo, juro" | pegadas de bota | gaveta e cofre arrombados | tudo fora do lugar (muito guardar) | o pé de cabra que ele mesmo usou | o "tesouro roubado" escondido no barril |
| **Assassinato** (cômico) | "morreu de tédio" | mancha vermelha ("é vinho") | cadeira quebrada | a cena "arrumada" | a faca, a carta de ameaça | o testamento |

Assim, **cada acontecimento pede uma mistura diferente** das 5 ações: roubo é quase todo guardar, dragão é fogo e queimar, assassinato é queimar e esfregar. O contrato mostra o acontecimento e os **ícones das ações** que ele pede, numa linha só (contrato breve, como o dono pediu).

## 3. Como escala (sem só aumentar sala)
1. **Mistura de ações** por dia: segunda pede 2 tipos de ação, sexta pede 4 ou 5.
2. **Acontecimento duplo** no fim da semana (roubo + dragão).
3. **Condições do contrato**, sempre escritas antes de assinar:
   - "o segurado está em casa": testemunha com rota fixa e cone de visão (a análise de 22/11 vale);
   - "chão encerado": esfregar borra mais;
   - "pregos velhos": o anel do conserto fica mais rápido.
4. **Salas M e G de verdade** (depósito, quintal) e os 3 cenários.
5. **A árvore muda as mecânicas,** não só os números:
   - martelo pneumático acerta 2 pregos por clique;
   - fole automático;
   - etiquetas mostram o lugar de cada objeto;
   - luva firme não deixa cair o artefato.

## 4. O que muda no protótipo (proposta de escopo)
- **Entram:** consertar com anel, guardar com contornos, queimar com fole, levar segurando, e o "borrar" do esfregar.
- **Acontecimentos no protótipo:** slime, dragão e **roubo**. O roubo testa o guardar, e os três juntos usam as 5 ações. Gigante e assassinato vêm depois do próximo portão.
- **Em paralelo:**
  - **UI de verdade:** contrato breve em pixel art e laudo, desenhados primeiro em HTML sobre captura do jogo para o dono aprovar (skill `game-ui`);
  - **árvore incremental de verdade:** um quadro de cortiça com nós desenhados (ícones em pixel art), caminhos que abrem e nós travados visíveis.

## 5. Perguntas para o dono
1. As 5 mecânicas da tabela §1 são o que você imaginou, ou alguma deve ser outra?
2. O "feita com pressa cria prova nova" é a tensão que você quer?
3. Protótipo com slime, dragão e roubo? (O assassinato cômico fica para depois.)

## 6. Ajustes depois da crítica isolada (`critica-r3.md`)
- **Esfregar continua como está** (Keep). O "borrar" sai e pode voltar só como condição de contrato ("chão encerado").
- **Regra contra a punição em cadeia:** o erro custa **tempo ou valor**, nunca cria uma prova de outro tipo. A única exceção é o artefato que cai: vira cacos e perde metade do valor.
  - Prego errado: entorta e custa +1 clique.
  - Fole parado: a barra cai 10% por segundo, sem criar fuligem.
- **Guardar só encaixa no lugar certo,** então não há erro possível. A tensão está em achar o lugar e carregar o objeto.
- **Todo erro aparece** no quadro em que acontece, no lugar do erro e com a causa escrita no laudo.
- **Números iniciais:**
  - anel: 3–5 pregos, fecha em 0,8 s, perfeito ±0,06 s, bom ±0,15 s;
  - guardar: 3 objetos no P, 6 no G, 8 no roubo; o contorno brilha a até 8 m;
  - queimar: 8 bombadas (~2,5 s);
  - artefato: anda a 2,7 m/s e quebra se bater acima de 3,5 m/s.
- **Conta de tempo:** o robô leva ~70 s no P, uma pessoa ~140 s, contra 100 s de relógio. Isso força a escolher o que fazer, sem cortar mais tempo.
- **Roubo:** ganha a prova que cresce dele. Enquanto o "tesouro roubado" estiver no barril, as pegadas que levam até lá contam em dobro.
- **Dragão:** só a escama grande vai para o fole; as pequenas continuam como resto.
- **Árvore:** os nós deixam a mecânica mais fácil, mas não a apagam:
  - fole com metade das bombadas;
  - etiquetas que mostram o lugar por 5 s;
  - luva que perdoa 1 batida.
