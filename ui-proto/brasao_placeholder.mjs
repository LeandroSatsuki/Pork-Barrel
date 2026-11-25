// Brasão PROVISÓRIO da Pork Barrel Assurance (r6, D027): escudo com porco e barril, em pixel por código.
// Saída: game/ui/sprites/brasao.png (32x36) e brasao_mini.png (16x18). Trocar pelo final depois.
import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
import { fileURLToPath } from 'node:url';

const AQUI = path.dirname(fileURLToPath(import.meta.url));
const SAIDA = process.argv[2] || path.join(AQUI, '..', 'game', 'ui', 'sprites');
const PAL = JSON.parse(fs.readFileSync(path.join(SAIDA, 'paleta.json'), 'utf8'));

function img(w, h) { return { w, h, d: new Uint8ClampedArray(w * h * 4) }; }
function px(b, x, y, c) { if (x < 0 || y < 0 || x >= b.w || y >= b.h) return; const n = parseInt(PAL[c].slice(1), 16); const i = (y * b.w + x) * 4; b.d[i] = n >> 16; b.d[i + 1] = (n >> 8) & 255; b.d[i + 2] = n & 255; b.d[i + 3] = 255; }
function ret(b, x, y, w, h, c) { for (let j = y; j < y + h; j++) for (let i = x; i < x + w; i++) px(b, i, j, c); }
function elipse(b, cx, cy, rx, ry, c) { for (let j = -ry; j <= ry; j++) for (let i = -rx; i <= rx; i++) if ((i * i) / (rx * rx || 1) + (j * j) / (ry * ry || 1) <= 1) px(b, cx + i, cy + j, c); }
function contorno(b) {
  const o = b.d.slice();
  for (let y = 0; y < b.h; y++) for (let x = 0; x < b.w; x++) {
    const i = (y * b.w + x) * 4; if (b.d[i + 3]) continue;
    if ([[1, 0], [-1, 0], [0, 1], [0, -1]].some(([dx, dy]) => { const X = x + dx, Y = y + dy; return X >= 0 && Y >= 0 && X < b.w && Y < b.h && b.d[(Y * b.w + X) * 4 + 3]; })) { o[i] = 0x24; o[i + 1] = 0x15; o[i + 2] = 0x2a; o[i + 3] = 255; }
  }
  b.d = o;
}
function crc32(buf) { let c, crc = 0xffffffff; for (let n = 0; n < buf.length; n++) { c = (crc ^ buf[n]) & 0xff; for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1; crc = (crc >>> 8) ^ c; } return (crc ^ 0xffffffff) >>> 0; }
function chunk(t, d) { const l = Buffer.alloc(4); l.writeUInt32BE(d.length); const td = Buffer.concat([Buffer.from(t), d]); const c = Buffer.alloc(4); c.writeUInt32BE(crc32(td)); return Buffer.concat([l, td, c]); }
function grava(b, nome) {
  const raw = Buffer.alloc((b.w * 4 + 1) * b.h);
  for (let y = 0; y < b.h; y++) { raw[y * (b.w * 4 + 1)] = 0; Buffer.from(b.d.buffer, y * b.w * 4, b.w * 4).copy(raw, y * (b.w * 4 + 1) + 1); }
  const ih = Buffer.alloc(13); ih.writeUInt32BE(b.w, 0); ih.writeUInt32BE(b.h, 4); ih[8] = 8; ih[9] = 6;
  fs.writeFileSync(path.join(SAIDA, nome + '.png'), Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ih), chunk('IDAT', zlib.deflateSync(raw)), chunk('IEND', Buffer.alloc(0))]));
}

function brasao(esc) {
  const W = 30 * esc, H = 34 * esc, b = img(W + 2, H + 2);
  const S = (x, y, w, h, c) => ret(b, 1 + x * esc, 1 + y * esc, w * esc, h * esc, c);
  // escudo: topo reto, laterais que afinam até a ponta
  for (let y = 0; y < 34; y++) {
    const m = y < 20 ? 0 : Math.round((y - 20) * 1.05);
    S(m, y, 30 - 2 * m, 1, y < 2 ? 'o' : 'X');
    if (30 - 2 * m > 4) { S(m, y, 2, 1, 'r'); S(28 - m, y, 2, 1, 'x'); }
  }
  // faixa de ouro no meio
  S(2, 15, 26, 3, 'Y'); S(2, 15, 26, 1, 'y');
  // porco (metade de cima)
  for (let j = -5; j <= 5; j++) for (let i = -7; i <= 7; i++) if ((i * i) / 49 + (j * j) / 25 <= 1) S(15 + i, 8 + j, 1, 1, 's');
  S(8, 2, 3, 3, 'S'); S(19, 2, 3, 3, 'S');
  S(13, 9, 5, 3, 'S'); S(14, 10, 1, 1, 'T'); S(16, 10, 1, 1, 'T');
  S(11, 6, 1, 1, 'K'); S(19, 6, 1, 1, 'K');
  // barril (metade de baixo)
  S(10, 20, 10, 9, 'O'); S(10, 20, 3, 9, 'o'); S(17, 20, 3, 9, 'D');
  S(10, 22, 10, 1, 'J'); S(10, 26, 10, 1, 'J');
  contorno(b);
  return b;
}
grava(brasao(1), 'brasao');
console.log('brasão salvo em ' + SAIDA);
