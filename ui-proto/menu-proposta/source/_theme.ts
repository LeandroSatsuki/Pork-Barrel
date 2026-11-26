/**
 * Pork Barrel Assurance — Unified Menu System Palette ("Pintado Quente" + Moonlight)
 * Derived directly from pesquisa/identidade-visual.md (Forja + Torre moonlight)
 * and game/ui/gerar_tema.gd TOKENS.
 */

export const PAL = {
  // Deep rest & nocturnal office shadows
  bg: '#0e0712',
  outline: '#24152a',
  plumDark: '#351f38',
  plumMid: '#583352',
  shadowWarm: '#2a131c',

  // Cool moonlight counterpoint (Gothic window & crystal reflections — Rule I2)
  nightSky: '#161b33',
  nightMid: '#253052',
  nightLit: '#3d5180',
  cool1: '#a9cdf0',
  cool2: '#6485bf',
  cool3: '#3a4a7a',

  // Parchment & ink (contract menus & ledgers)
  cream: '#fff3d6',
  paper1: '#f0dcae',
  paper2: '#d9b783',
  paper3: '#b48660',
  paper4: '#8b634b',
  ink: '#3a2232',
  inkWeak: '#7a5548',

  // Mahogany & walnut wood (desk, wainscoting, ledger)
  wood1: '#eea55e',
  wood2: '#c46a38',
  wood3: '#85402f',
  wood4: '#542525',
  wood5: '#35161c',

  // Steel & glass (inkwell, window mullions, stamp trim)
  iron1: '#cfc9df',
  iron2: '#8f88ab',
  iron3: '#5b527c',
  iron4: '#3b3352',

  // Crimson velvet, leather, wax & DENIED stamp
  wax1: '#f26c4c',
  wax2: '#c43a3c',
  wax3: '#7e2238',
  wax4: '#4a1426',
  wax5: '#2d0c19',

  // Gold & brass (banker's lamp, candlestick, frame, corporate crest)
  gold1: '#ffe27a',
  gold2: '#f0aa3a',
  gold3: '#b5652e',
  gold4: '#733a22',

  // Subtle warm portrait skin/boar tones (painterly oil portrait, desaturated)
  boar1: '#d99b88',
  boar2: '#b36e62',
  boar3: '#7a4442',
} as const;

export function hash2d(x: number, y: number, seed = 1337): number {
  let h = (x * 374761393 + y * 668265263 + seed * 1442695041) | 0;
  h = ((h ^ (h >>> 13)) * 1274126177) | 0;
  return ((h ^ (h >>> 16)) >>> 0) / 4294967296;
}
