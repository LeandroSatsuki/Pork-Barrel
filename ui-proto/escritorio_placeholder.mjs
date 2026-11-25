// Sprites PROVISÓRIOS do escritório (r7, D029/D030): o Gato andando/deitado, a almofada do "cantinho do chefe",
// a mesa do Juninho (crachá + caneca) e as fotos dos artefatos com dono para o quadro.
// Saída: game/ui/sprites/*.png. Uso: node ui-proto/escritorio_placeholder.mjs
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
function grava(b, nome, comContorno = true) {
  if (comContorno) contorno(b);
  const raw = Buffer.alloc((b.w * 4 + 1) * b.h);
  for (let y = 0; y < b.h; y++) { raw[y * (b.w * 4 + 1)] = 0; Buffer.from(b.d.buffer, y * b.w * 4, b.w * 4).copy(raw, y * (b.w * 4 + 1) + 1); }
  const ih = Buffer.alloc(13); ih.writeUInt32BE(b.w, 0); ih.writeUInt32BE(b.h, 4); ih[8] = 8; ih[9] = 6;
  fs.writeFileSync(path.join(SAIDA, nome + '.png'), Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ih), chunk('IDAT', zlib.deflateSync(raw)), chunk('IEND', Buffer.alloc(0))]));
}

// Gato gordo cinza de coleira dourada, 26x16, olhando para a direita
function gatoAnda(passo) {
  const b = img(28, 18);
  elipse(b, 12, 10, 9, 5, 'I'); elipse(b, 12, 12, 6, 2, 'i');
  // rabo
  ret(b, 1, 5, 2, 5, 'I'); ret(b, 2, 3, 2, 3, 'I');
  // patas
  const a = passo ? 1 : 0;
  ret(b, 6 + a, 14, 2, 3, 'I'); ret(b, 10 - a, 14, 2, 3, 'J'); ret(b, 14 + a, 14, 2, 3, 'I'); ret(b, 17 - a, 14, 2, 3, 'J');
  // cabeça
  elipse(b, 21, 7, 5, 4, 'I'); ret(b, 17, 1, 2, 3, 'I'); ret(b, 23, 1, 2, 3, 'I'); px(b, 18, 2, 's'); px(b, 24, 2, 's');
  ret(b, 20, 6, 2, 1, 'J'); ret(b, 23, 6, 2, 1, 'J'); px(b, 21, 7, 'g'); px(b, 24, 7, 'g');
  px(b, 25, 9, 'T');
  ret(b, 18, 11, 5, 1, 'Y'); px(b, 20, 12, 'y');
  return b;
}
function gatoDeitado() {
  const b = img(28, 14);
  elipse(b, 13, 8, 11, 4, 'I'); elipse(b, 13, 10, 7, 2, 'i');
  ret(b, 1, 9, 5, 2, 'I');
  elipse(b, 22, 6, 5, 4, 'I'); ret(b, 18, 1, 2, 3, 'I'); ret(b, 24, 1, 2, 3, 'I');
  ret(b, 19, 6, 3, 1, 'K'); ret(b, 23, 6, 3, 1, 'K');
  ret(b, 19, 10, 5, 1, 'Y'); px(b, 21, 11, 'y');
  return b;
}
function almofada() {
  const b = img(34, 10);
  elipse(b, 17, 5, 16, 4, 'x'); elipse(b, 17, 4, 14, 2, 'X'); px(b, 1, 3, 'y'); px(b, 33, 3, 'y'); px(b, 1, 7, 'y'); px(b, 33, 7, 'y');
  return b;
}
function mesaJuninho() {
  const b = img(36, 14);
  // crachá caído
  ret(b, 2, 4, 12, 8, 'W'); ret(b, 3, 5, 4, 4, 'b'); ret(b, 8, 6, 5, 1, 'I'); ret(b, 8, 8, 4, 1, 'I'); ret(b, 6, 1, 1, 3, 'B'); ret(b, 7, 0, 6, 1, 'B');
  // caneca da Pork Barrel
  ret(b, 20, 2, 9, 11, 'W'); ret(b, 20, 6, 9, 3, 'X'); ret(b, 29, 5, 3, 1, 'W'); ret(b, 31, 5, 1, 5, 'W'); ret(b, 29, 9, 3, 1, 'W');
  ret(b, 21, 2, 7, 1, 'E');
  return b;
}
// fotos do quadro (28x26): moldura creme, fundo escuro, o objeto
const FOTOS = {
  cartola_barao: (b) => { ret(b, 6, 15, 16, 2, 'K'); ret(b, 9, 5, 10, 11, 'K'); ret(b, 9, 12, 10, 2, 'x'); ret(b, 10, 6, 2, 5, 'J'); },
  chinelo_casco: (b) => { elipse(b, 14, 13, 9, 4, 'x'); elipse(b, 14, 12, 7, 2, 'X'); ret(b, 17, 8, 4, 5, 'K'); ret(b, 18, 9, 1, 3, 'J'); },
  copinho_cafe: (b) => { ret(b, 10, 6, 8, 11, 'W'); ret(b, 10, 10, 8, 3, 'X'); ret(b, 11, 6, 6, 1, 'E'); px(b, 12, 4, 'I'); px(b, 14, 3, 'I'); },
  carimbo_rh: (b) => { ret(b, 12, 4, 4, 7, 'E'); elipse(b, 14, 4, 3, 2, 'C'); ret(b, 8, 11, 12, 4, 'J'); ret(b, 8, 15, 12, 2, 'X'); },
};

grava(gatoAnda(0), 'gato_anda1');
grava(gatoAnda(1), 'gato_anda2');
grava(gatoDeitado(), 'gato_deitado');
grava(almofada(), 'almofada_chefe');
grava(mesaJuninho(), 'mesa_juninho');
for (const [k, f] of Object.entries(FOTOS)) { const b = img(28, 26); ret(b, 0, 0, 28, 26, 'W'); ret(b, 2, 2, 24, 18, 'k'); f(b); grava(b, 'foto_' + k, false); }
console.log('sprites do escritório salvos em ' + SAIDA);
