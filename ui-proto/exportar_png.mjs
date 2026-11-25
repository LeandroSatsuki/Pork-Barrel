// Exporta os sprites e painéis do protótipo de UI (pixel.js) para PNGs reais a 1x, para o Godot.
// Roda o próprio pixel.js com um canvas mínimo em memória (fillRect/clearRect/getImageData), sem redesenhar nada.
// Uso: node ui-proto/exportar_png.mjs <pasta-saida>
import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
import vm from 'node:vm';
import { fileURLToPath } from 'node:url';

const AQUI = path.dirname(fileURLToPath(import.meta.url));
const SAIDA = process.argv[2] || path.join(AQUI, '..', 'game', 'ui', 'sprites');
fs.mkdirSync(SAIDA, { recursive: true });

// ---------- canvas mínimo ----------
function corRGBA(s) {
  if (!s) return [0, 0, 0, 255];
  if (s[0] === '#') { const n = parseInt(s.slice(1), 16); return [n >> 16, (n >> 8) & 255, n & 255, 255]; }
  const m = s.match(/rgba?\(([^)]+)\)/);
  if (m) { const p = m[1].split(',').map(Number); return [p[0], p[1], p[2], p.length > 3 ? Math.round(p[3] * 255) : 255]; }
  throw new Error('cor? ' + s);
}
class Ctx {
  constructor(c) { this.c = c; this.fillStyle = '#000'; this.globalCompositeOperation = 'source-over'; }
  fillRect(x, y, w, h) {
    const [r, g, b, a] = corRGBA(this.fillStyle); const c = this.c;
    for (let yy = Math.max(0, y); yy < Math.min(c.height, y + h); yy++)
      for (let xx = Math.max(0, x); xx < Math.min(c.width, x + w); xx++) {
        const i = (yy * c.width + xx) * 4;
        if (this.globalCompositeOperation === 'source-atop' && c.data[i + 3] === 0) continue;
        c.data[i] = r; c.data[i + 1] = g; c.data[i + 2] = b; c.data[i + 3] = this.globalCompositeOperation === 'source-atop' ? c.data[i + 3] : a;
      }
  }
  clearRect(x, y, w, h) {
    const c = this.c;
    for (let yy = Math.max(0, y); yy < Math.min(c.height, y + h); yy++)
      for (let xx = Math.max(0, x); xx < Math.min(c.width, x + w); xx++) c.data.fill(0, (yy * c.width + xx) * 4, (yy * c.width + xx) * 4 + 4);
  }
  drawImage(img, dx, dy) {
    for (let y = 0; y < img.height; y++) for (let x = 0; x < img.width; x++) {
      const i = (y * img.width + x) * 4; if (img.data[i + 3] === 0) continue;
      const X = dx + x, Y = dy + y; if (X < 0 || Y < 0 || X >= this.c.width || Y >= this.c.height) continue;
      const j = (Y * this.c.width + X) * 4; for (let k = 0; k < 4; k++) this.c.data[j + k] = img.data[i + k];
    }
  }
}
class Canvas {
  constructor() { this._w = 0; this._h = 0; this.data = new Uint8ClampedArray(0); this.style = {}; this.className = ''; this.classList = { add() {} }; }
  set width(v) { this._w = v; this.data = new Uint8ClampedArray(v * this._h * 4); } get width() { return this._w; }
  set height(v) { this._h = v; this.data = new Uint8ClampedArray(this._w * v * 4); } get height() { return this._h; }
  getContext() { return this._ctx || (this._ctx = new Ctx(this)); }
}
const documento = { createElement: () => new Canvas(), addEventListener() {}, fonts: { load: async () => {} } };

// ---------- PNG ----------
function crc32(buf) { let c, crc = 0xffffffff; for (let n = 0; n < buf.length; n++) { c = (crc ^ buf[n]) & 0xff; for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1; crc = (crc >>> 8) ^ c; } return (crc ^ 0xffffffff) >>> 0; }
function chunk(t, d) { const l = Buffer.alloc(4); l.writeUInt32BE(d.length); const td = Buffer.concat([Buffer.from(t), d]); const c = Buffer.alloc(4); c.writeUInt32BE(crc32(td)); return Buffer.concat([l, td, c]); }
function png(c, arquivo) {
  const raw = Buffer.alloc((c.width * 4 + 1) * c.height);
  for (let y = 0; y < c.height; y++) { raw[y * (c.width * 4 + 1)] = 0; Buffer.from(c.data.buffer, y * c.width * 4, c.width * 4).copy(raw, y * (c.width * 4 + 1) + 1); }
  const ih = Buffer.alloc(13); ih.writeUInt32BE(c.width, 0); ih.writeUInt32BE(c.height, 4); ih[8] = 8; ih[9] = 6;
  fs.writeFileSync(path.join(SAIDA, arquivo), Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ih), chunk('IDAT', zlib.deflateSync(raw)), chunk('IEND', Buffer.alloc(0))]));
}

// ---------- roda o pixel.js ----------
const ctx = { document: documento, location: { search: '' }, URLSearchParams, window: {}, console, Math, Array, Object, JSON, Promise, setTimeout, addEventListener() {}, innerWidth: 640, innerHeight: 360 };
ctx.window = ctx;
vm.createContext(ctx);
vm.runInContext(fs.readFileSync(path.join(AQUI, 'pixel.js'), 'utf8') + '\nthis.SPR=SPR;this.PAL=PAL;this.spriteCanvas=spriteCanvas;this.papel=papel;this.rolo=rolo;this.linhaPx=linhaPx;this.rnd=rnd;', ctx);
const { SPR, PAL, spriteCanvas, papel, rolo, linhaPx, rnd } = ctx;

let n = 0;
const grava = (c, nome) => { png(c, nome + '.png'); n++; };
for (const nome of Object.keys(SPR)) {
  grava(spriteCanvas(nome), nome);
  grava(spriteCanvas(nome, { apagado: 0.62 }), nome + '_apagado');
  grava(spriteCanvas(nome, { silhueta: ['#c9a878', '#e2c898'] }), nome + '_silhueta');
}
// painéis 9-slice (papel sem manchas, cantos e bordas de 3 px) e variações
grava(papel(24, 24, { manchas: false }), 'papel9');
grava(papel(24, 24, { manchas: false, base: '#b7a283', meio: '#9c8670', esc: '#7d6a62' }), 'papel9_apagado');
grava(papel(24, 24, { manchas: false, base: 'y', meio: 'Y', esc: 'G' }), 'papel9_latao');
grava(papel(24, 24, { manchas: false, dobra: true }), 'papel9_dobra');
// papéis grandes com manchas, no tamanho exato do protótipo
grava(papel(248, 278, { seed: 21 }), 'papel_contrato');
grava(papel(324, 328, { seed: 31, dobra: true }), 'papel_laudo');
grava(papel(88, 38, { seed: 3 }), 'papel_relogio');
grava(papel(78, 40, { seed: 5 }), 'papel_pedido');
grava(papel(78, 40, { seed: 7 }), 'papel_parte');
grava(papel(118, 40, { seed: 3, manchas: false }), 'papel_calendario');
grava(rolo(264), 'rolo');

// peças desenhadas nas telas do protótipo (mesmo código, copiado das páginas)
function fita() {
  const c = new Canvas(); c.width = 10; c.height = 34; const g = c.getContext('2d');
  const ff = (col, a, b, w = 1, h = 1) => { g.fillStyle = PAL[col]; g.fillRect(a, b, w, h); };
  ff('K', 0, 0, 10, 30); ff('X', 1, 0, 8, 29); ff('r', 1, 0, 3, 29); ff('x', 7, 0, 2, 29); ff('K', 0, 30, 4, 4); ff('K', 6, 30, 4, 4); ff('X', 1, 29, 2, 4); ff('X', 7, 29, 2, 4);
  return c;
}
function moldura() {
  const fr = new Canvas(); fr.width = 70; fr.height = 70; const g = fr.getContext('2d');
  const f = (col, x, y, ww = 1, hh = 1) => { g.fillStyle = PAL[col]; g.fillRect(x, y, ww, hh); };
  f('K', 0, 0, 70, 70); f('Q', 1, 1, 68, 68); f('R', 2, 2, 66, 66); f('p', 3, 3, 64, 64); f('k', 3, 3, 64, 1);
  return fr;
}
function quadroMini() {
  const c = new Canvas(); c.width = 52; c.height = 40;
  const g = c.getContext('2d'); const f = (col, x, y, w = 1, h = 1) => { g.fillStyle = PAL[col]; g.fillRect(x, y, w, h); };
  f('K', 0, 0, 52, 34); f('o', 1, 1, 50, 2); f('O', 1, 3, 2, 30); f('D', 49, 3, 2, 30); f('D', 1, 31, 50, 2); f('O', 1, 1, 2, 2);
  f('c', 3, 3, 46, 28);
  const R = rnd(5); for (let k = 0; k < 26; k++) { const x = 4 + Math.floor(R() * 42), y = 4 + Math.floor(R() * 25); f(R() < .6 ? 'C' : 'E', x, y, 2, 1); }
  const papeis = [[7, 6], [22, 15], [36, 6], [8, 20]];
  papeis.forEach(([x, y]) => { f('K', x - 1, y - 1, 10, 10); f('P', x, y, 8, 8); f('Q', x + 6, y + 1, 2, 7); f('W', x, y, 7, 1); });
  linhaPx(g, 11, 7, 26, 16, PAL.X); linhaPx(g, 26, 16, 40, 7, PAL.X); linhaPx(g, 11, 7, 12, 21, PAL.X);
  papeis.forEach(([x, y]) => { f('K', x + 2, y - 1, 4, 3); f('r', x + 3, y - 1, 2, 2); });
  f('K', 12, 33, 28, 7); f('y', 13, 34, 26, 2); f('Y', 13, 36, 26, 2); f('G', 13, 38, 26, 1);
  return c;
}
function placaArvore() {
  const c = new Canvas(); c.width = 640; c.height = 360;
  const g = c.getContext('2d'); const f = (col, x, y, w = 1, h = 1) => { g.fillStyle = PAL[col] || col; g.fillRect(x, y, w, h); };
  const BASE = '#4a2c3c', SEAM = '#2e1a28', LUZ = '#5c3848', VEIO = '#3e2432';
  f(BASE, 0, 0, 640, 360);
  const R = rnd(42);
  for (let y = 0, i = 0; y < 360; y += 24, i++) {
    f(LUZ, 0, y + 1, 640, 1); f(SEAM, 0, y, 640, 1);
    const off = (i * 173) % 260;
    for (let x = off; x < 640; x += 260) { f(SEAM, x, y, 1, 24); f(LUZ, x + 1, y + 1, 1, 22); }
    for (let k = 0; k < 7; k++) {
      const gx = Math.floor(R() * 620), gy = y + 5 + Math.floor(R() * 14), L = 8 + Math.floor(R() * 20);
      f(VEIO, gx, gy, L, 1); f(VEIO, gx + 3, gy + 1, Math.max(3, L - 9), 1);
    }
  }
  f('K', 0, 0, 640, 8); f('K', 0, 352, 640, 8); f('K', 0, 0, 8, 360); f('K', 632, 0, 8, 360);
  f('O', 1, 1, 638, 3); f('D', 1, 4, 638, 3); f('O', 1, 1, 3, 358); f('D', 4, 4, 3, 352);
  f('p', 1, 353, 638, 3); f('k', 1, 356, 638, 3); f('p', 633, 1, 3, 358); f('k', 636, 1, 3, 358);
  f('K', 8, 8, 624, 1); f('K', 8, 8, 1, 344);
  return c;
}
function divisor(w) {
  const dv = new Canvas(); dv.width = w; dv.height = 3; const dg = dv.getContext('2d');
  for (let x = 0; x < w; x += 4) { dg.fillStyle = PAL.R; dg.fillRect(x, 1, 2, 1); }
  return dv;
}
// mesa do escritório (contrato.html mesa()): fundo do menu inicial (r4)
function mesa() {
  const c = new Canvas(); c.width = 640; c.height = 360;
  const g = c.getContext('2d'); const f = (col, x, y, w = 1, h = 1) => { g.fillStyle = PAL[col] || col; g.fillRect(x, y, w, h); };
  f('k', 0, 0, 640, 60);
  for (let x = 0; x < 640; x += 40) { f('p', x, 0, 1, 58); f('K', x + 1, 0, 1, 58); }
  f('K', 0, 56, 640, 2); f('D', 0, 58, 640, 2);
  const R = rnd(11);
  f('O', 0, 60, 640, 1); f('o', 0, 60, 640, 1);
  for (let y = 61, i = 0; y < 360; y += 20, i++) {
    f('D', 0, y, 640, 20);
    f('O', 0, y, 640, 1);
    f('p', 0, y + 18, 640, 1); f('K', 0, y + 19, 640, 1);
    const off = (i * 157) % 213;
    for (let x = off; x < 640; x += 213) { f('K', x, y, 1, 19); f('O', x + 1, y + 1, 1, 17); }
    for (let k = 0; k < 18; k++) {
      const gx = Math.floor(R() * 620), gy = y + 3 + Math.floor(R() * 13), L = 6 + Math.floor(R() * 22);
      f('p', gx, gy, L, 1); if (R() < .5) f('p', gx + 3, gy + 1, Math.max(2, L - 8), 1);
      if (R() < .35) f('O', gx + 2, gy - 1, 4, 1);
    }
  }
  return c;
}
grava(mesa(), 'mesa');
grava(fita(), 'fita');
grava(moldura(), 'moldura_retrato');
grava(quadroMini(), 'quadro_mini');
grava(placaArvore(), 'placa_arvore');
grava(divisor(220), 'divisor');
// cartões da árvore (40 e 28), com o canto dourado de "comprado"
for (const tam of [40, 28]) {
  grava(papel(tam, tam, { manchas: false }), 'cartao' + tam);
  grava(papel(tam, tam, { manchas: false, base: '#b7a283', meio: '#9c8670', esc: '#7d6a62' }), 'cartao' + tam + '_apagado');
  const c = papel(tam, tam, { manchas: false }); const g = c.getContext('2d');
  for (let i = 0; i < 9; i++) { g.fillStyle = PAL.Y; g.fillRect(1, 1 + i, 9 - i, 1); g.fillStyle = PAL.y; g.fillRect(1, 1 + i, Math.max(0, 6 - i), 1); g.fillStyle = PAL.G; g.fillRect(9 - i, 1 + i, 1, 1); }
  grava(c, 'cartao' + tam + '_comprado');
}
fs.writeFileSync(path.join(SAIDA, 'paleta.json'), JSON.stringify(PAL, null, 1));
console.log('PNGs: ' + n + ' em ' + SAIDA);
