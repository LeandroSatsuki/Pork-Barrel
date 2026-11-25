// Frame & Deny: pixels da UI, desenhados à mão como matriz de caracteres (pixel-art-2d, caminho B).
// Cada caractere é um tom de uma rampa da paleta "Pintado Quente". O código só centraliza,
// fecha o contorno (1 px, ameixa-escuro, vizinhança de 4) e espelha/recolore quando pedido.
// Luz de cima-esquerda; sombra puxa para o ameixa.

const PAL = {
  K: '#24152a', k: '#3f2540', p: '#6b3a5a', W: '#fff3d6',
  P: '#f0dcae', Q: '#d9b783', R: '#b48660',
  o: '#eea55e', O: '#c46a38', D: '#85402f',
  i: '#cfc9df', I: '#8f88ab', J: '#5b527c',
  r: '#f26c4c', X: '#c43a3c', x: '#7e2238',
  y: '#ffe27a', Y: '#f0aa3a', G: '#b5652e',
  g: '#c8ee5c', L: '#76b63e', l: '#3f6e42',
  b: '#a9cdf0', B: '#5c79b6', n: '#3a4580',
  s: '#f4bf92', S: '#d38862', T: '#95524c',
  c: '#d8a56a', C: '#b07a46', E: '#8a5634', // cortiça
};

// ---------- ícones 32x32 (desenho em até 28x28; o código centraliza e põe o contorno) ----------
const SPR = {};

// AÇÕES
SPR.esfregar = { tam: 32, rows: [
  "................ooO",
  "...............oooOD",
  "..bWWb........ooooODi",
  ".bWWWWb......ooooODiIJ",
  ".bWWWbb.....ooooODiIJ",
  "..bbbb.....ooooODiIJ",
  "..........ooooODiIJ",
  ".........ooooODiIJ",
  "........ooooODiIJ",
  ".......ooooODiIJ",
  "......ooooODiIJ",
  ".....oOODpIJ",
  "................bWb",
  "...............bWWWb",
  "................bbb",
]};

SPR.consertar = { tam: 32, rows: [
  "..iiiiiiiiiiiiI.......",
  ".iiiiiiiiiiiiiIJ......",
  ".iIIIIIIIIIIIIIJJJ....",
  ".IJJJJJJJJJJJJJJ.JJ...",
  ".........oO.......Jp..",
  ".........oO...........",
  ".........oO......iiiI.",
  ".........oO......IIIJ.",
  ".........oO.......IJ..",
  ".........oO.......IJ..",
  ".........oO.......IJ..",
  ".........OD.......IJ..",
  ".........OD.......IJ..",
  ".........OD........J..",
  ".........OD...........",
  "........ODDp..........",
  "........DDpp..........",
]};

SPR.guardar = { tam: 32, no: 'J', rows: [
  "..........yy............",
  "..........yy............",
  "........yyyyyy..........",
  ".........yyyy...........",
  "..........yy............",
  "................rrrrrX..",
  "........JJ..JJ..rXXXXx..",
  "..bbbbB.........rXXXXx..",
  "..bBBBn.J.....J.ryyyyx..",
  "..bBBBn.J.....J.rXXXXx..",
  "..byyBn.........rXXXXx..",
  "..bBBBn.........rXXXXx..",
  "..bBBBn.J.....J.rXXXXx..",
  "..bBBBn.J.....J.rXXXXx..",
  "..bBBBn.........rXXXXx..",
  "..byyBn.........ryyyyx..",
  "..bBBBn.J.....J.rXXXXx..",
  "..bBBBn.JJ..JJ..rXXXXx..",
  "ooooooooooooooooooooooO.",
  "OOOOOOOOOOOOOOOOOOOOOOD.",
  ".DDDDDDDDDDDDDDDDDDDDp..",
]};

SPR.queimar = { tam: 32, rows: [
  ".........y............",
  "........yy............",
  "........yyY.....y.....",
  ".......yyyY....yY.....",
  "......yyWyYY...yY.....",
  "......yWWyYYY.yYY.....",
  ".....yyWWWyYYYYYr.....",
  "....yyWWWWyyYYYrr.....",
  "....yWWWWWyyYYrrX.....",
  "...ryWWWWyyYYYrrX.....",
  "...ryyWWyyYYYrrXX.....",
  "...rryyyyYYYrrrXX.....",
  "....rrYYYYYrrrXXx.....",
  ".....XrrrrrrXXXx......",
  "......xXXXXXXxx.......",
  "..ooOOOODDp.ooOOODDp..",
  "..OODDDDDpp.OODDDDpp..",
]};

SPR.levar = { tam: 32, rows: [
  "....iooooooooooI.........",
  "....ioOOOOOOOOOJ.........",
  "....iIIIIIIIIIIJ.........",
  "....ioOOOOOOOOOJ.........",
  "....ioOODDDDOOOJ.........",
  "....IJJJJJJJJJJJ.........",
  "..ooooooooooooooooO......",
  "..oOOOOOOOOOOOOOOOD......",
  "..ODDDDDDDDDDDDDDDpoooO..",
  "...pp.iiIJ...iiIJ.pp..OD.",
  ".....iIIIJJ.iIIIJJ.......",
  ".....iIkIJJ.iIkIJJ.......",
  ".....IIIJJ..IIIJJ........",
  "......JJJ....JJJ.........",
]};

// ÁRVORE: Maleta
SPR.tapete = { tam: 32, rows: [
  "..rrrrrrrrrrrrrrrrrrrrX..",
  ".rXXXXXXXXXXXXXXXXXXXXXx.",
  ".rXrrrrrrrrrrrrrrrrrrXXx.",
  ".xXXXXXXXXXXXXXXXXXXXXxx.",
  "..xxxxxxxxxxxxxxxxxxxxx..",
  "..XrrrrrrrrrrrrrrrrrrrX..",
  "..XryyYrrrryyYrrrryyYrX..",
  "..XrYGYrrrrYGYrrrrYGYrX..",
  "..XryyYrrrryyYrrrryyYrX..",
  "..XrrrrrrrrrrrrrrrrrrrX..",
  "..XrrrryyyyyyyyyyyrrrrX..",
  "..XrrrrrrrrrrrrrrrrrrrX..",
  "..XXXXXXXXXXXXXXXXXXXXX..",
  "..P.P.P.P.P.P.P.P.P.P.P..",
  "..Q.Q.Q.Q.Q.Q.Q.Q.Q.Q.Q..",
]};

SPR.esfregao3 = { tam: 32, rows: [
  "...........ooO..........",
  "..........oOOOD.........",
  ".........oD.oO.OD.......",
  "........oD..oO..OD......",
  ".......oD...oO...OD.....",
  "......oD....oO....OD....",
  ".....oD.....oO.....OD...",
  "....iIJ....iIJ.....iIJ..",
  "...PPQQRR.PPQQRR..PPQQRR",
  "...PQPQRR.PQPQRR..PQPQRR",
  "...PQ.QRR.PQ.QRR..PQ.QRR",
  "...P..Q.R.P..Q.R..P..Q.R",
]};

SPR.espuma = { tam: 32, rows: [
  ".........yy...............",
  "........yWWy..............",
  ".........yy.....bbbb......",
  "...............bWWbbB.....",
  "....bbbbbb....bWbbbbbB....",
  "..bbWWWbbbbB..bbbbbbbB....",
  "..bWWbbbbbbB...bbbbBB.....",
  ".bWWbbbbbbbbB...BBBB......",
  ".bWbbbbbbbbbB.............",
  ".bbbbbbbbbbbB..bbbb.......",
  ".bbbbbbbbbbBB.bWWbbB......",
  "..bbbbbbbbBB..bWbbbB......",
  "..BbbbbbbBBB...bbbBB......",
  "...BBBBBBBB.....BBB.......",
]};

SPR.martelo_arremesso = { tam: 32, rows: [
  "...............iiiiiiiiiiI....",
  "..............iiiiiiiiiiiIJ...",
  "..iiiii.......iIIIIIIIIIIIJJ..",
  "..............IJJJJJJJJJJJJ...",
  "......iiiii...........oO......",
  ".......................oO.....",
  "...iiiiii..............oO.....",
  ".......................oO.....",
  ".......................oO.....",
  ".......................OD.....",
  ".......................OD.....",
  "......................ODDp....",
  "..............iiii....DDpp....",
  "............ii....ii..........",
  "...........i........iIy.......",
  "....................IIy.......",
  "....................yyy.......",
]};

SPR.vassoura = { tam: 32, rows: [
  ".............oO............",
  ".............oO....bbbbb...",
  ".............oO..bb.....b..",
  ".............oO............",
  ".............oO.....bbbbb..",
  ".............oO...bb.....b.",
  ".............oO............",
  ".............OD............",
  "............iIIJ...........",
  "...........yyYYYG..........",
  "..........yyYYYGGG.........",
  "..........yyYYYGGG.........",
  ".........yyYYYYGGGG........",
  ".........yyYYYYGGGG........",
  "........yyYYYYYGGGGG.......",
  "........yYyYyYGYGYGG.......",
]};

// ÁRVORE: Lábia
SPR.gato = { tam: 32, rows: [
  "..oo................oo..",
  "..oOo..............oOO..",
  "..oSOo............oOSO..",
  "..oSSOoooooooooooooSSOD.",
  "..ooooooooooooooooooooD.",
  ".ooooooooooooooooooooOD.",
  ".oooOOOOooooooooOOOOoOD.",
  ".oooWWWWooooooooWWWWOOD.",
  ".ooWWkkWooooooooWkkWWOD.",
  ".oooooooooooooooooooOOD.",
  ".oooooooooookkooooooOOD.",
  ".ooPPPPooooooooooPPPPOD.",
  "..oPPPPPokkPPkkoPPPPOD..",
  "...OPPPPPPPPPPPPPPPOD...",
  "....OOPPPPPPPPPPPOOD....",
  ".....DDOOOOOOOOODDp.....",
  ".......DDDDDDDDDpp......",
]};

SPR.letra_miuda = { tam: 32, rows: [
  "WPPPPPPPPPPPPPPQ..........",
  "PPPPPPPPPPPPPPPR..........",
  "PRRRRRRRRRRRPPPR..........",
  "PPPPPPPPPPPPPPPR..........",
  "PRRRRRRRRPPiiiiiI.........",
  "PPPPPPPPPiibbbbbIJ........",
  "PRRRRRRRiibWWbbbBIJ.......",
  "PPPPPPPPibWbbbbbBBJ.......",
  "PRRRRRRRibbbbbbbBBJ.......",
  "PPPPPPPPibbbbbbBBBJ.......",
  "PRRRRRRRIbbbbBBBBJJ.......",
  "PPPPPPPPPIIBBBBBJJoO......",
  "PRRRRPPPPPJJJJJJJ.oOO.....",
  "PPPPPPPPPPPPPPPR...oOO....",
  "QRRRRRRRRRRRRRRR....oOO...",
  ".....................ODD..",
  "......................Dp..",
]};

SPR.carimbo = { tam: 32, rows: [
  "........oooO........",
  ".......oooOOD.......",
  ".......oOOODD.......",
  "........ODDD........",
  ".........OD.........",
  ".........OD.........",
  ".....ooooooooOO.....",
  "....oOOOOOOOOOOD....",
  "....ODDDDDDDDDDp....",
  "....xXXXXXXXXXXx....",
  "....XXXXXXXXXXXx....",
  "....................",
  "....XX........XX....",
  ".....XX......XX.....",
  "......XX....XX......",
  ".......XX..XX.......",
  "........XXXX........",
  ".......XX..XX.......",
]};

SPR.cha = { tam: 32, rows: [
  "......bb...bb.......",
  ".....bb...bb........",
  "......bb...bb.......",
  ".......bb...bb......",
  "......bb...bb.......",
  "....................",
  "..iiiiiiiiiiiiiI....",
  "..iOOOOOOOOOOOOI....",
  "..iiiiiiiiiiiiiIiii.",
  "..iiiiiiiiiiiiiIJ.iJ",
  "...iiiXXiiiiiiIJ..iJ",
  "...iiXXXXiiiiiIJ.iJ.",
  "....iiXXiiiiiIJiJ...",
  ".....iiiiiiiIJJ.....",
  "..iiiiiiiiiiiiiiiJ..",
  "...IIIIIIIIIIIIIJ...",
]};

SPR.dois_contratos = { tam: 32, rows: [
  "......WPPPPPPPPPPPQ..",
  "......PRRRRRRRRRRPQ..",
  "......PPPPPPPPPPPPQ..",
  "..WPPPPPPPPPPPQPPPQ..",
  "..PRRRRRRRRRRPQPPPQ..",
  "..PPPPPPPPPPPPQRRPQ..",
  "..PRRRRRRRRRPPQPPPQ..",
  "..PPPPPPPPPPPPQPPPQ..",
  "..PRRRRRRRPPPPQPPPQ..",
  "..PPPPPPPPPPPPQrXXQ..",
  "..PPPPPPPPPPPPQXXxQ..",
  "..PPPPPPPPrrXPQQQQ...",
  "..PPPPPPPrXXXxQ......",
  "..PPPPPPPXXXxxQ......",
  "..QQQQQQQQxxQQQ......",
]};

// ÁRVORE: Contatos
SPR.goblin = { tam: 32, rows: [
  "........gggggg........",
  ".......gggggggL.......",
  "g.....ggggggggLL.....L",
  "gg...gggggggggLLL...LL",
  "ggggggggggggggggLLLLLl",
  ".gggggWWggggWWggLLLLl.",
  "..ggggWkggggWkgggLLl..",
  "...gggggggggggggLLl...",
  "....gggggLLggggLLl....",
  "....ggkWkWkWkkgLLl....",
  ".....gkkkkkkkkLLl.....",
  "......LLLLLLLLLl......",
  ".......llllllll.......",
]};

SPR.rato = { tam: 32, rows: [
  "..........iiI...........",
  ".........iisIJ..........",
  "......iiiiisIJ..........",
  "....iiiiiiiIIJ..........",
  "...iWkiiiiiiIIJ.........",
  "..iiiiiiiiiiIIIJ........",
  ".siiiiiiiiiiIIIJJ.......",
  "..IIiiiiiiiIIIJJJ.......",
  "....IIIIIIIIJJJJJ.......",
  ".....JJ....JJ...ss......",
  ".................ss.....",
  "..................sss...",
  "....................ss..",
]};

SPR.corvo = { tam: 32, rows: [
  ".......nnnn...........",
  "......nnnnnn..........",
  ".....nnWknnnn.........",
  "..yyYnnnnnnnnn........",
  "...YGnnnnnnnnnk.......",
  "......nnnnnnnnkk......",
  "......nBnnnnnnnkk.....",
  ".....nBBnnnnnnnkkk....",
  ".....nBBBnnnnnnkkkk...",
  "......nBBnnnnnkkkkkk..",
  ".......nnnnnnkkkkkkkkk",
  "........nnnnkk...kkkk.",
  ".........y..y.........",
  ".........yy.yy........",
]};

SPR.serrote = { tam: 32, rows: [
  "ooooO.....................",
  "oOOOOD....................",
  "oO..OD....................",
  "oO..ODiiiiiiiiiiiiiiiiiiI.",
  "oOOOODiiiiiiiiiiiiiiiiiIJ.",
  "oOOOODIIIIIIIIIIIIIIIIIJ..",
  ".ODDDDJJJJJJJJJJJJJJJJJ...",
  "......JJ.JJ.JJ.JJ.JJ.J....",
]};

SPR.bode = { tam: 32, rows: [
  "..II..............II..",
  ".IJJI............IJJI.",
  "..IJJI..........IJJI..",
  "...IJJPPPPPPPPPPJJI...",
  "QQ..PPPPPPPPPPPPPP..QQ",
  "QPPPPPPPPPPPPPPPPPPPPQ",
  ".QQPPkWPPPPPPPPkWPPQQ.",
  "....PPPPPPPPPPPPPQQ...",
  ".....PPPPPPPPPPPQQ....",
  "......PPPPPPPPPQQR....",
  "......PPPPkkPPPQRR....",
  ".......PPPPPPPPQ......",
  "........QWWWWQQ.......",
  ".........WWWWQ........",
  "..........WWQ.........",
]};

// ---------- ícones 16x16 (em linha: laudo, HUD, degraus da árvore) ----------
SPR.mancha16 = { tam: 16, rows: [
  ".....g....",
  "....ggL...",
  "...gWgLL..",
  "..gWggLL..",
  "..ggggLL.g",
  ".ggggLLl.L",
  "..gLLll...",
]};
SPR.prego16 = { tam: 16, rows: [
  "iiiiI...",
  "IIIJJ...",
  "..IJ....",
  "..IJ....",
  "..IJ.i..",
  "..IJ..i.",
  "...J.i..",
  ".....i..",
]};
SPR.livro16 = { tam: 16, rows: [
  "rrrrrX..",
  "rXXXXx..",
  "ryyyyx..",
  "rXXXXx..",
  "rXXXXx..",
  "rXXXXx..",
  "WPPPPP..",
]};
SPR.chama16 = { tam: 16, rows: [
  "...y....",
  "..yyY...",
  "..yWY.y.",
  ".yWWYYY.",
  ".yWWyYr.",
  "ryyyYrrX",
  ".XrrrXx.",
]};
SPR.carro16 = { tam: 16, rows: [
  "....yyY....",
  "oooooooooO.",
  "OOOOOOOOODoo",
  ".DDDDDDDDp..",
  "..iJ...iJ...",
]};
SPR.cacos16 = { tam: 16, rows: [
  "..yy.......",
  ".yyY..yY...",
  ".YYG.yyYG..",
  "......YG.y.",
  "...yY....Y.",
  "...YG......",
]};
SPR.moeda16 = { tam: 16, rows: [
  "..yyyyY..",
  ".yWyyyYG.",
  "yWyYYYyYG",
  "yyyYyyyYG",
  "yyyYyyyYG",
  "yyyYYYyYG",
  ".YyyyyYG.",
  "..GGGGG..",
]};
SPR.relogio16 = { tam: 16, rows: [
  "....oO....",
  "..iiiiiI..",
  ".iPPPPPQI.",
  "iPPPkPPPQJ",
  "iPPPkPPPQJ",
  "iPPPkkkPQJ",
  "iPPPPPPPQJ",
  ".IQQQQQQJ.",
  "..IJJJJJ..",
]};
SPR.sala16 = { tam: 16, rows: [
  "....oO....",
  "...oOOD...",
  "..oOOOOD..",
  ".oOOOOOOD.",
  "oooooooOOD",
  ".PPPPPPPR.",
  ".PPkkPPPR.",
  ".PPkkPPPR.",
  ".QQkkQQQR.",
]};
SPR.gato16 = { tam: 16, rows: [
  "o.......o.",
  "oO.....oO.",
  "ooooooooOD",
  "oWkooooWkD",
  "oooookooOD",
  ".oPPPPPPD.",
  "..DDDDDD..",
]};
SPR.cadeado16 = { tam: 16, rows: [
  "..iiiI..",
  ".iI..IJ.",
  ".iI..IJ.",
  "yyyyyyyY",
  "yYYkkYYG",
  "yYYkkYYG",
  "YGGGGGGG",
]};
SPR.bolso16 = { tam: 16, rows: [
  "OOOOOOOOD",
  "OoooooooD",
  "ODDDDDDDp",
  "OoooooooD",
  "OooyyoooD",
  "OooyGoooD",
  ".OoooooD.",
  "..DDDDD..",
]};
SPR.saco16 = { tam: 16, rows: [
  "...OD....",
  "..oOOD...",
  "...XX....",
  ".oooooO..",
  "oooyyoOD.",
  "ooyYYGOD.",
  "oooyGoOD.",
  ".OOOOOD..",
]};
SPR.bota16 = { tam: 16, rows: [
  "...oooO..",
  "...oOOD..",
  "...oOOD.y",
  "...oOOD.y",
  "...oOODy.",
  "ooooOOD..",
  "oOOOOOD..",
  "DDDDDDp..",
]};
SPR.mouse16 = { tam: 16, rows: [
  ".iiiiI..",
  "iiXXiIJ.",
  "iiXXiIJ.",
  "iIIIIIJ.",
  "iiiiiIJ.",
  "iiiiiIJ.",
  ".IIIIJ..",
]};


SPR.esfregar16 = { tam: 16, rows: [
  "...oooO...",
  "oooooooooO",
  "ODDDDDDDDp",
  ".PQPQPQPR.",
  ".QRQRQRQR.",
  "..........",
  "bWWb.bWWb.",
  ".bb...bb..",
]};
// percevejos do quadro
SPR.pino = { tam: 8, rows: [
  ".rrX.",
  "rWrXx",
  "rrXXx",
  ".Xxx.",
]};
SPR.pino_lata = { tam: 8, rows: [
  ".yyY.",
  "yWyYG",
  "yyYYG",
  ".YGG.",
]};

// ---------- selo de cera (36) e retrato provisório (64) ----------
SPR.selo = { tam: 36, rows: [
  ".........rrrrrrX..........",
  "......rrrrrrrrrrrXX.......",
  ".....rrrXXXXXXXXXXXx......",
  "....rrXXrrrrrrrrrXXXx.....",
  "...rrXrrrrxxxxxrrrrXXx....",
  "..rrXrrrxxrrrrrxxrrXXx....",
  "..rXrrrxrrrrrrrrrxrXXxx...",
  ".rrXrrxrrrryyrrrrrxXXxx...",
  ".rXrrrxrrryyyyrrrrxXXxxx..",
  ".rXrrrxrrrryyrrrrrxXXxxx..",
  ".rXrrrxrrrryyrrrrrxXXxxx..",
  ".rXrrrrxrrrrrrrrrxXXXxxx..",
  ".rXXrrrrxxrrrrrxxXXXxxxx..",
  "..rXXrrrrrxxxxxrrXXXxxx...",
  "..xXXXrrrrrrrrrXXXXxxxx...",
  "...xXXXXXXXXXXXXXXxxxx....",
  "....xxXXXXXXXXXXXxxxx..X..",
  ".X...xxxxXXXXXxxxxx...Xx..",
  "xX......xxxxxxxx.......x..",
]};

// retrato: metade esquerda desenhada; o código espelha e depois põe sombra no lado direito
const RETRATO_ESQ = [
  "................................",
  "................................",
  "................................",
  "................................",
  "..........................ssssss",
  ".......................sssssssss",
  ".....................ssssWWsssss",
  "....................sssWWWssssss",
  "...................sssssssssssss",
  "...................sssssssssssss",
  "...................sssssssssssss",
  "...................sssssssssssss",
  "...................ssskkkkksssss",
  "...................sskkkkkkkssss",
  ".................SSsssssssssssss",
  ".................SSsssWkksssssss",
  ".................SSsssskkssssssS",
  ".................SSssssssssssSSS",
  ".................SSsssssssssSSSS",
  "..................SsssssssssTSSS",
  "...................iisssssssTTSS",
  "...................iiissssiiiiii",
  "...................iiiissiiiiiii",
  "..................iiiiiiiiiIIIII",
  "..................iiiiiiiiiikkkk",
  "..................iiiiiiiiiiiIII",
  "..................iiiiiiiiiiIIII",
  "..................IiiiiiiiiiIIII",
  "...................Iiiiiiiiiiiii",
  "....................Iiiiiiiiiiii",
  ".....................IIiiiiiiiii",
  "............BBBBBBBBBIIiiiiiiiii",
  "........BBBBBBBBBBBBBBIIiiiiiiii",
  "......BBBBBBBBBBBBBBnBIIIiiiiiii",
  "....bBBBBBBBBBBBBBBnOOOJIIIiiiii",
  "...bbBBBBBBBBBBBBBBnOOOOJIIIIiii",
  "..bbBBBBBBBBBBBBBBnOOOOOOJJIIIII",
  "..bBBBBBBBBBBBBBBBnOOOOOOOJJJIII",
  ".bBBBBBBBBBBBBBBBBnOoOOOOOOOJJJJ",
  ".bBBBBBBBBBBBBBBBBnOooOOOOOOOOOO",
  ".bBBBBBBBBBBBBBBBBnOooOOOOOOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOOOOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOOOOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOOOOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODDDDDD",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODooooo",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
  ".bBBBBBBBBBBBBBBBBnOoOOOOODOOOOO",
];
SPR.retrato = (() => {
  const SOMBRA = { s: 'S', S: 'T', i: 'I', I: 'J', B: 'n', b: 'B', O: 'D', o: 'O', W: 's' };
  const rows = RETRATO_ESQ.map(l => {
    const dir = l.split('').reverse().map((ch, j) => (j >= 10 && SOMBRA[ch]) ? SOMBRA[ch] : ch).join('');
    return l + dir;
  });
  // olho direito com o brilho do mesmo lado que o esquerdo (luz única, de cima-esquerda)
  rows[15] = rows[15].slice(0, 39) + 'Wkk' + rows[15].slice(42);
  return { tam: 64, rows, fixo: true };
})();

// ---------- render ----------
function grade(def) {
  let rows = def.rows.map(r => r.replace(/\s/g, ''));
  const w = Math.max(...rows.map(r => r.length));
  rows = rows.map(r => r.padEnd(w, '.'));
  return rows;
}
function spriteCanvas(nome, opt = {}) {
  const def = SPR[nome];
  if (!def) throw new Error('sprite? ' + nome);
  const tam = def.tam, rows = grade(def);
  const h = rows.length, w = rows[0].length;
  const ox = def.fixo ? 0 : Math.floor((tam - w) / 2), oy = def.fixo ? 0 : Math.floor((tam - h) / 2);
  const M = Array.from({ length: tam }, () => Array(tam).fill('.'));
  rows.forEach((r, y) => [...r].forEach((ch, x) => { if (ch !== '.' && M[y + oy] && x + ox < tam) M[y + oy][x + ox] = ch; }));
  // contorno de 1 px fora da forma (vizinhança de 4)
  const no = def.no || '';
  const cheio = (x, y) => y >= 0 && y < tam && x >= 0 && x < tam && M[y][x] !== '.' && M[y][x] !== '#' && !no.includes(M[y][x]);
  const out = M.map(r => r.slice());
  for (let y = 0; y < tam; y++) for (let x = 0; x < tam; x++) {
    if (M[y][x] !== '.') continue;
    if (cheio(x - 1, y) || cheio(x + 1, y) || cheio(x, y - 1) || cheio(x, y + 1)) out[y][x] = 'K';
  }
  const c = document.createElement('canvas'); c.width = tam; c.height = tam;
  const g = c.getContext('2d');
  for (let y = 0; y < tam; y++) for (let x = 0; x < tam; x++) {
    const ch = out[y][x]; if (ch === '.') continue;
    if (opt.silhueta) g.fillStyle = ch === 'K' ? opt.silhueta[0] : opt.silhueta[1];
    else if (opt.apagado && ch !== 'K') g.fillStyle = apagar(PAL[ch], opt.apagado);
    else g.fillStyle = PAL[ch];
    g.fillRect(x, y, 1, 1);
  }
  c.className = 'spr spr' + tam;
  c.style.width = tam + 'px'; c.style.height = tam + 'px';
  return c;
}

// cor apagada: puxa para o cinza (75%) e escurece; leve viés ameixa
function apagar(hex, v = .62) {
  const n = parseInt(hex.slice(1), 16), r = n >> 16, g = (n >> 8) & 255, b = n & 255;
  const gr = .3 * r + .59 * g + .11 * b;
  const m = (c, t) => Math.round((c + (gr - c) * .75) * v + t);
  return `rgb(${m(r, 6)},${m(g, 0)},${m(b, 8)})`;
}

// gerador determinístico (manchas de textura sempre no mesmo lugar)
function rnd(seed) { let s = seed >>> 0; return () => ((s = (s * 1664525 + 1013904223) >>> 0) / 4294967296); }

// ---------- painéis 9-slice desenhados por código (repetição), cantos à mão ----------
// pergaminho: papel com contorno, luz no topo-esquerda, sombra ameixa embaixo-direita, manchas em aglomerado
function papel(w, h, opt = {}) {
  const c = document.createElement('canvas'); c.width = w; c.height = h;
  const g = c.getContext('2d');
  const f = (col, x, y, ww = 1, hh = 1) => { g.fillStyle = PAL[col] || col; g.fillRect(x, y, ww, hh); };
  const base = opt.base || 'P', meio = opt.meio || 'Q', esc = opt.esc || 'R';
  f(base, 1, 1, w - 2, h - 2);
  // borda de luz e de sombra (2 px na sombra)
  f('W', 1, 1, w - 3, 1); f('W', 1, 1, 1, h - 3);
  f(meio, 2, h - 3, w - 4, 1); f(meio, w - 3, 2, 1, h - 4);
  f(esc, 1, h - 2, w - 2, 1); f(esc, w - 2, 1, 1, h - 2);
  // contorno (cantos cortados = canto "gasto")
  f('K', 1, 0, w - 2, 1); f('K', 1, h - 1, w - 2, 1); f('K', 0, 1, 1, h - 2); f('K', w - 1, 1, 1, h - 2);
  if (opt.manchas !== false) {
    const R = rnd(opt.seed || 7);
    const n = Math.min(5, 3 + Math.floor(w * h / 40000));
    for (let k = 0; k < n; k++) {
      const x = 6 + Math.floor(R() * (w - 16)), y = 6 + Math.floor(R() * (h - 16));
      if (R() < .5) { f(meio, x, y, 3, 2); f(meio, x + 1, y + 2, 2, 1); f(esc, x + 2, y + 1, 1, 1); }
      else { f(meio, x, y, 2, 3); f(meio, x + 2, y + 1, 1, 2); }
    }
    // borda gasta: um dente de 2 px no topo
    const bx = 10 + Math.floor(R() * (w - 24)); f(meio, bx, 1, 3, 1); f(esc, bx + 1, 1, 1, 1);
  }
  if (opt.dobra) { // canto inferior direito dobrado
    const d = 8;
    for (let i = 0; i < d; i++) { g.clearRect(w - d + i, h - 1 - i, d - i, 1); }
    for (let i = 0; i < d; i++) f('K', w - d + i, h - 1 - i, 1, 1);
    for (let i = 0; i < d - 1; i++) f(meio, w - d + i, h - 2 - i - 0, 1, 1);
  }
  return c;
}

// rolo do pergaminho (cilindro em 4 tons de papel, com ponteira de madeira)
function rolo(w) {
  const h = 10, c = document.createElement('canvas'); c.width = w; c.height = h;
  const g = c.getContext('2d');
  const f = (col, x, y, ww = 1, hh = 1) => { g.fillStyle = PAL[col]; g.fillRect(x, y, ww, hh); };
  f('K', 6, 0, w - 12, h); // corpo
  f('W', 7, 1, w - 14, 2); f('P', 7, 3, w - 14, 2); f('Q', 7, 5, w - 14, 2); f('R', 7, 7, w - 14, 1); f('p', 7, 8, w - 14, 1);
  // ponteiras
  for (const x0 of [0, w - 7]) {
    f('K', x0, 1, 7, h - 2); f('o', x0 + 1, 2, 5, 2); f('O', x0 + 1, 4, 5, 2); f('D', x0 + 1, 6, 5, 2);
  }
  return c;
}

// pixel por pixel: linha de Bresenham (barbante)
function linhaPx(g, x0, y0, x1, y1, col) {
  x0 |= 0; y0 |= 0; x1 |= 0; y1 |= 0;
  const dx = Math.abs(x1 - x0), sx = x0 < x1 ? 1 : -1, dy = -Math.abs(y1 - y0), sy = y0 < y1 ? 1 : -1;
  let e = dx + dy;
  g.fillStyle = col;
  for (;;) {
    g.fillRect(x0, y0, 1, 1);
    if (x0 === x1 && y0 === y1) break;
    const e2 = 2 * e;
    if (e2 >= dy) { e += dy; x0 += sx; }
    if (e2 <= dx) { e += dx; y0 += sy; }
  }
}

// texto pixel "de verdade": desenha a 1x e corta o meio-tom (alfa duro), para carimbo e números pintados
async function textoDuro(txt, fam, px, cor, opt = {}) {
  await document.fonts.load(`${px}px "${fam}"`);
  const m = document.createElement('canvas').getContext('2d');
  m.font = `${px}px "${fam}"`;
  const w = Math.ceil(m.measureText(txt).width) + 4, h = Math.ceil(px * 1.1) + 4;
  const c = document.createElement('canvas'); c.width = w; c.height = h;
  const g = c.getContext('2d');
  g.font = `${px}px "${fam}"`; g.textBaseline = 'top'; g.fillStyle = cor;
  g.fillText(txt, 2, 2);
  const d = g.getImageData(0, 0, w, h);
  for (let k = 3; k < d.data.length; k += 4) d.data[k] = d.data[k] > 110 ? 255 : 0;
  g.putImageData(d, 0, 0);
  return c;
}

// ---------- escala inteira do palco ----------
function encaixar(palcos, W, H, opt = {}) {
  const ajusta = () => {
    const s = Math.max(1, Math.floor(Math.min(innerWidth / W, (innerHeight - (opt.folga || 0)) / H)));
    const x0 = Math.floor((innerWidth - W * s) / 2), y0 = Math.floor((innerHeight - H * s) / 2);
    palcos.forEach(({ el, x, y }) => {
      el.style.transform = `scale(${s})`;
      el.style.left = (x0 + x * s) + 'px'; el.style.top = (y0 + y * s) + 'px';
    });
    window.ESCALA = s;
    document.documentElement.dataset.escala = s;
  };
  addEventListener('resize', ajusta); ajusta();
}

// dica de hover (descrição só no hover)
function ligarDica(palco) {
  const d = document.createElement('div'); d.className = 'dica'; palco.appendChild(d);
  palco.addEventListener('mousemove', e => {
    const alvo = e.target.closest('[data-dica]');
    if (!alvo) { d.classList.remove('on'); return; }
    d.innerHTML = alvo.dataset.dica; d.classList.add('on');
    const r = palco.getBoundingClientRect(), s = r.width / 640;
    let x = (e.clientX - r.left) / s + 10, y = (e.clientY - r.top) / s + 12;
    const dw = d.offsetWidth, dh = d.offsetHeight;
    if (x + dw > 636) x -= dw + 18; if (y + dh > 356) y -= dh + 20;
    d.style.left = Math.round(x) + 'px'; d.style.top = Math.round(y) + 'px';
  });
  palco.addEventListener('mouseleave', () => d.classList.remove('on'));
  return d;
}

// idioma: PT/EN (o jogo abre em EN; o protótipo abre em PT para o dono e para testar acentos)
const params = new URLSearchParams(location.search);
window.LANG = params.get('lang') === 'en' ? 1 : 0;
if (params.has('limpo')) document.addEventListener('DOMContentLoaded', () => document.body.classList.add('limpo'));
function T(par) { return Array.isArray(par) ? par[window.LANG] : par; }
