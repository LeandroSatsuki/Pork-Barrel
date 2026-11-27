// Dossiês de demonstração provenientes de diferentes rodadas. A mesa do jogo
// sorteia candidatos em game/scripts/jogo.gd. O protótipo não altera o sorteio.
// Pares de tradução da UI: [pt, en]. Valores expressos em coroas da empresa.
// Os nomes vêm de game/scripts/txt.gd e game/dados/narrativa.json. Os relatos
// condensam as falas de abertura. Porto e mansão adaptam a abertura genérica
// do sinistro ao endereço selecionado, como faz a seleção de segurados do jogo.
// As cláusulas são redação editorial desta seguradora para as ações de perícia.
// As fotos são duas vistas do Local executado no Godot, antes da intervenção.
window.Apolices = [
  {
    id: "forja",
    place: ["A Forja", "The Forge"],
    incident: ["Invasão de slime", "Slime intrusion"],
    insured: ["Ulrich", "Ulrich"],
    story: [
      "Um homem de cartola passou correndo. Logo depois, um slime entrou pela janela e alagou a forja de Ulrich.",
      "A man in a top hat ran past. Moments later a slime came through the window and flooded Ulrich’s forge."
    ],
    scope: [
      "O agente retirará o lodo e sanará as avarias antes da chegada do fiscal.",
      "The agent shall remove slime residue and repair the damage before the inspector arrives."
    ],
    amount: 4510, time: "1:40", risky: false,
    captions: [
      ["Oficina de fundição", "Furnace floor"],
      ["Depósito da forja", "Forge storeroom"]
    ]
  },
  {
    id: "porto",
    place: ["O Porto", "The Harbor"],
    incident: ["Fogo de dragão", "Dragon fire"],
    insured: ["Dona Gertrudes", "Dame Gertrude"],
    story: [
      "Gertrudes relata que um dragão espirrou ao lado de um saco aberto de pimenta. Pediu desculpas e deixou o cais em chamas.",
      "Gertrude reports that a dragon sneezed beside an open sack of pepper. It apologized and left the dock on fire."
    ],
    scope: [
      "O agente removerá as marcas de queimadura para a vistoria do cais.",
      "The agent shall remove scorch marks ahead of the dock inspection."
    ],
    amount: 5110, time: "2:20", risky: false,
    captions: [
      ["Cais de atracação", "Dockside"],
      ["Armazém do cais", "Dock warehouse"]
    ]
  },
  {
    id: "mansao",
    place: ["A Mansão do Barão", "The Baron’s Mansion"],
    incident: ["Furto na residência", "Household theft"],
    insured: ["Bodo", "Bodo"],
    story: [
      "Bodo ouviu cascos no corredor ao descobrir que suas economias haviam sumido. A casa não tem cavalo.",
      "Bodo heard hooves in the hall as he discovered his savings were gone. The household keeps no horse."
    ],
    scope: [
      "O agente recolocará os bens em seus lugares antes que o fiscal examine a residência.",
      "The agent shall return displaced property to its place before the inspector examines the residence."
    ],
    // Oferta arriscada real na mesa registrada em evidencias/ui-agencia/qa-mesa.log.
    amount: 6440, time: "1:40", risky: true,
    captions: [
      ["Salão de bilhar", "Billiard hall"],
      ["Cozinha da mansão", "Mansion kitchen"]
    ]
  },
  {
    id: "moinho",
    place: ["O Moinho", "The Mill"],
    incident: ["Farinha contaminada", "Flour contamination"],
    insured: ["Dona Mafalda", "Mother Mafalda"],
    story: [
      "Um slime caiu na farinha e atravessou o moinho feito uma bola de massa. Mafalda encontrou pegadas miúdas junto à porta aberta.",
      "A slime fell into the flour and rolled through the mill as a ball of dough. Mafalda found tiny footprints by the open door."
    ],
    scope: [
      "O agente retirará o resíduo de slime do piso e recolherá os restos antes da vistoria.",
      "The agent shall clear slime from the floor and dispose of debris before inspection."
    ],
    amount: 6430, time: "2:20", risky: false,
    captions: [
      ["Canal do moinho", "Millrace"],
      ["Roda d’água", "Waterwheel"]
    ]
  },
  {
    id: "torre",
    place: ["A Torre do Mago", "The Wizard’s Tower"],
    incident: ["Incêndio no acervo", "Library fire"],
    insured: ["Mestre Ambrósio", "Master Ambrose"],
    story: [
      "Ambrósio declara que o dragão era pequeno. Do acervo inteiro, arderam apenas os livros que o mago ainda pretendia ler.",
      "Ambrose insists the dragon was small. Of the entire collection, only the books he still meant to read went up in flames."
    ],
    scope: [
      "O agente eliminará a fuligem e os vestígios do dragão antes da chegada do fiscal.",
      "The agent shall clear soot and traces of the dragon before the inspector arrives."
    ],
    amount: 6340, time: "2:20", risky: false,
    captions: [
      ["Biblioteca da torre", "Tower library"],
      ["Laboratório arcano", "Arcane laboratory"]
    ]
  }
];
