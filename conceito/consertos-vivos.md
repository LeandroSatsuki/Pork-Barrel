# Consertos vivos (D049): proposta para o r24

O dono acha a mecânica de consertar "sensacional" e quer que ela dê vida ao cenário. Hoje um dano é uma marca num lugar. Agora o dano passa a ser **uma peça do cenário que está estragada**, e o conserto muda o lugar à vista. Continua valendo a D046: o conserto fica preso ao lugar dele e usa o material do cenário.

## Três tipos de conserto
| Tipo | O que acontece ao consertar | Exemplos |
|---|---|---|
| **Volta a funcionar** | a peça muda de estado à vista, com som | tocha apagada que acende, lampião que volta a iluminar, fole furado que volta a soprar, roda do moinho travada que volta a girar |
| **Destrava outro verbo** | só depois do conserto o outro verbo aceita a prova | **armário ou estante quebrada: só se guarda nela depois de consertar**; atanor com a grelha solta: só se queima depois de consertar; tremonha emperrada no Moinho |
| **Volta ao lugar** | a peça se endireita e fica firme | quadro torto, porta fora da dobradiça, degrau rachado, prateleira caída |

## Por cenário (primeira lista; a arte confirma o que cabe)
- **Forja:** a bigorna rachada, o fole furado, a tocha da parede apagada, o armário de ferramentas quebrado (destrava o guardar).
- **Moinho:** a roda d'água travada, a tremonha emperrada (destrava o ralo do mezanino), o lampião, a escada do mezanino.
- **Torre:** a tocha ou vela da parede apagada, o degrau de pedra rachado, a estante com a prateleira caída (destrava o guardar na galeria), a grelha do atanor (destrava o queimar), o astrolábio desalinhado no Observatório.

## Regras
- **A peça estragada se reconhece de longe:** apagada, torta, rachada, com faísca ou fumaça. O contorno de prova continua como está.
- **O destravamento se lê na hora:** guardar num armário quebrado mostra o aviso "conserte antes" e a peça treme. Nunca é um bloqueio sem explicação.
- **Destravamento sem deadlock:** um contrato tem no máximo 1 conserto que destrava, e ele nunca fica atrás de outro destravamento. O gerador garante que exista ao menos um caminho.
- **Para o robô:** ele faz o conserto que destrava antes do verbo que depende dele. A meta de 70–85% fica.
- **A arte faz cada peça com 2 estados** (estragada e consertada) no mesmo GLB, com troca por nó ou material. A luz de uma tocha que acende é emissiva, sem luz omni nova (limite do Web).
- **Aleatório, mas com sentido:** pode haver peças soltas, como um quadro ou uma cadeira junto à mesa, desde que tenham suporte coerente (D046).

## Para decidir depois do r23
- **Ordem:** começar pela Forja, que o dono conhece melhor, e depois levar para a Torre e o Moinho.
- **O kit de consertar:** o anel de "clique quando fechar" serve para tudo, ou a tocha e o armário pedem gestos próprios? A proposta é manter o anel e mudar só o que acontece depois.
