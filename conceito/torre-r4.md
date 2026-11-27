# Torre r4: delta sobre a r3 (D087, o disco mágico; e a D080 na Torre)

26/11. **Aprovado pelo dono em 26/11 (D090, "Aprovo os quatro"), com as opções recomendadas. Em construção.** A r3 (`torre-r3.md`) continua valendo onde este documento não fala.

## 1. O que existe hoje (a "calha", r20–r35)

- É uma boca no terraço, em (−1,8; 8; 0), no G.
- Quem pisa nela é levado num arco de 2,25 s (5 pontos de 0,45 s) até o pátio-jardim, em (0,9; 0; 5,8).
- Só desce, e barra quem carrega o artefato (com aviso).
- No jogo ela parece um teleporte invisível: o jogador "voa" pela parede de fora. É isso que o dono chamou de portal.

## 2. A proposta: o disco mágico

**O que é:** um disco de pedra azul de 1,2 m, com runas de latão que acendem, flutuando rente ao piso do terraço sobre um anel de luz. Quem sobe nele desce **junto com ele** pela coluna de fora da torre, como um elevador de uma viagem só, e o disco volta sozinho.

| Pergunta | Resposta |
|---|---|
| **De onde sai** | Do terraço (G), no lugar da boca da calha, encostado no parapeito oeste. No P e no M (D080: o alto existe, mas com o alçapão do terraço trancado), o disco fica lá em cima, parado e apagado, visto de baixo |
| **Até onde desce** | Até o pátio-jardim, no chão, no mesmo ponto onde a calha termina hoje. Ele desce reto pela coluna de fora (8 m) |
| **Quanto tempo** | **3,0 s de descida** (contra 2,25 s da calha): 0,4 s para as runas acenderem e o disco descolar, 2,2 s de descida com freio no fim e 0,4 s para pousar. Durante a viagem o jogador olha à vontade, mas não anda |
| **Leva resto junto?** | **Sim, o que o jogador carrega na mão**, menos o artefato (a regra da calha fica: o disco não acende com o artefato na mão, e a runa fica vermelha). Objetos soltos em cima do disco não vão: só a mão conta |
| **Sobe de volta?** | **Sobe vazio, sozinho, em 6 s.** Ninguém sobe nele, nem pulando no meio da subida: ele só aceita passageiro parado no terraço. Enquanto volta, quem está lá em cima espera ou desce pela espiral |
| **"Subir é caro"** | Continua: o disco só desce, e subir continua sendo a espiral e o atalho da galeria. A espera de até 6 s para descer de novo é o custo novo. Descer rápido duas vezes seguidas custa caro |
| **Tempo do robô** | O robô já usa a calha (tipo "calha" na rota). Passa a usar o disco com +0,75 s por viagem e espera o disco voltar se ele não estiver em cima (no máximo 6 s). Estimativa: +1 a +3 s por contrato de G, menos de 2% do relógio de 180 s. Recalibro depois da D080, junto com o resto |

**A leitura:**
- O disco aceso no alto, visto do pátio, é o sinal de "dá para descer rápido daqui".
- O anel de luz no chão do pátio marca onde ele pousa: ninguém deixa prova ali, e o gerador exclui o círculo de 1 m.
- Som: zumbido baixo de pedra e um "plim" quando pousa.

**O que muda no código (estimativa):**
- O `_deslizar()` vira o `_disco()`: um nó animado com o jogador e a mão presos nele, sem teleporte.
- Novo: o estado "voltando" e a runa vermelha com o artefato.
- A rota do robô troca "calha" por "disco", com a espera.

**Da arte:**
- o disco (pedra azul, runas de latão, 2 estados de emissivo: apagado e aceso);
- o anel de pouso no pátio;
- as runas de "não" (vermelhas).

## 3. A D080 na Torre

A planta é uma só, a do G (biblioteca, laboratório, terraço, pátio), e o teto pontudo e o alto existem nos 3 tamanhos.

| Porta | P | M | G |
|---|---|---|---|
| Biblioteca → pátio (porta de baixo) | carrinho na porta (entrega) | carrinho na porta | aberta; o carrinho fica no pátio |
| Espiral → laboratório (4 m) | aberta; o laboratório fica sem prova (D095: o atanor, único fogo da Torre, mora nele) | aberta | aberta |
| Atalho da galeria (estante-selo) | não existe (a galeria fica, a estante não gira) | existe | existe |
| Alçapão → terraço (8 m) | grade com selo | **grade com selo** | aberto |
| Disco | parado e apagado lá em cima | parado e apagado | funciona |

## 4. Perguntas para o dono (a recomendada primeiro)

1. O disco **leva o que está na mão** (menos o artefato)? (alternativa: desce só o jogador, de mão vazia)
2. **Volta sozinho em 6 s**? (alternativa: volta na hora, sem espera)
3. **3,0 s de descida**? (alternativa: 2,25 s, o mesmo tempo da calha)

## 5. Medidas para a arte (r37b; as coordenadas são as do jogo, em metros)

- **Disco:** Ø 1,2 m e 0,18 m de espessura, pedra azul da torre, com runas de latão no aro de cima. Pivô no centro da face de baixo.
  - **2 estados por nós irmãos:** `estado_apagado` (runas escuras) e `estado_aceso` (runas emissivas, cor do latão).
  - Mais um nó `runa_nao` (as mesmas runas em vermelho, para quem carrega o artefato).
- **Anel de luz embaixo do disco** (o que o faz "flutuar"): Ø 1,3 m, um plano emissivo com o recorte do anel. Fica 3 cm abaixo do disco.
- **Posição no alto:** terraço, no lugar da boca da calha, com o centro em (−1,8; 8,0; 0,0), encostado no parapeito oeste.
- **Posição embaixo:** pátio-jardim, com o centro em (0,9; 0,0; 5,8).
- **Anel de pouso no pátio:** Ø 1,4 m, pedra com runas gastas, no chão, rente (+1 cm).
- **O caminho:** a boca do terraço fica dentro do anel da torre, por isso a descida tem 2 trechos.
  - **Sair:** o disco sobe 0,3 m e desliza por cima do parapeito sul até (0,9; 8,3; 5,8), em 0,6 s.
  - **Descer:** cai reto pela face de fora da torre até o pátio, em (0,9; 0; 5,8), em 2,0 s com freio. O raio da parede de fora é 4,9 m, então o disco passa a 0,9 m dela.
  - Os tempos fecham com os 3,0 s do §2 (0,4 s de acender + 2,6 s de viagem). A volta faz o mesmo caminho ao contrário.
  - O parapeito sul precisa de um **vão de 1,4 m** no ponto de saída, com o anel de luz no chão do terraço.
