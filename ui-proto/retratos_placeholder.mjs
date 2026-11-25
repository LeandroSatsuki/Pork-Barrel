// Retratos PROVISÓRIOS (r5, D025): placeholders em pixel por código, 64x64, 4 expressões cada.
// A arte final virá depois; o jogo lê res://ui/retratos/<quem>_<expr>.png, então basta trocar os PNGs.
// Uso: node ui-proto/retratos_placeholder.mjs [pasta-saida]
import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
import { fileURLToPath } from 'node:url';

const AQUI = path.dirname(fileURLToPath(import.meta.url));
const SAIDA = process.argv[2] || path.join(AQUI, '..', 'game', 'ui', 'retratos');
fs.mkdirSync(SAIDA, { recursive: true });
const PAL = JSON.parse(fs.readFileSync(path.join(AQUI, '..', 'game', 'ui', 'sprites', 'paleta.json'), 'utf8'));

const T = 64;
function novo() { return new Uint8ClampedArray(T * T * 4); }
function rgb(c) { const h = PAL[c] || c; const n = parseInt(h.slice(1), 16); return [n >> 16, (n >> 8) & 255, n & 255]; }
function px(b, x, y, c) { if (x < 0 || y < 0 || x >= T || y >= T) return; const [r, g, bb] = rgb(c); const i = (y * T + x) * 4; b[i] = r; b[i + 1] = g; b[i + 2] = bb; b[i + 3] = 255; }
function ret(b, x, y, w, h, c) { for (let j = y; j < y + h; j++) for (let i = x; i < x + w; i++) px(b, i, j, c); }
function elipse(b, cx, cy, rx, ry, c) { for (let j = -ry; j <= ry; j++) for (let i = -rx; i <= rx; i++) if ((i * i) / (rx * rx) + (j * j) / (ry * ry) <= 1) px(b, cx + i, cy + j, c); }
function contorno(b) {
  const o = b.slice();
  for (let y = 0; y < T; y++) for (let x = 0; x < T; x++) {
    const i = (y * T + x) * 4; if (b[i + 3]) continue;
    const viz = [[1, 0], [-1, 0], [0, 1], [0, -1]].some(([dx, dy]) => { const X = x + dx, Y = y + dy; return X >= 0 && Y >= 0 && X < T && Y < T && b[(Y * T + X) * 4 + 3]; });
    if (viz) { const [r, g, bb] = rgb('K'); o[i] = r; o[i + 1] = g; o[i + 2] = bb; o[i + 3] = 255; }
  }
  return o;
}
function crc32(buf) { let c, crc = 0xffffffff; for (let n = 0; n < buf.length; n++) { c = (crc ^ buf[n]) & 0xff; for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1; crc = (crc >>> 8) ^ c; } return (crc ^ 0xffffffff) >>> 0; }
function chunk(t, d) { const l = Buffer.alloc(4); l.writeUInt32BE(d.length); const td = Buffer.concat([Buffer.from(t), d]); const c = Buffer.alloc(4); c.writeUInt32BE(crc32(td)); return Buffer.concat([l, td, c]); }
function grava(b, nome) {
  b = contorno(b);
  const raw = Buffer.alloc((T * 4 + 1) * T);
  for (let y = 0; y < T; y++) { raw[y * (T * 4 + 1)] = 0; Buffer.from(b.buffer, y * T * 4, T * 4).copy(raw, y * (T * 4 + 1) + 1); }
  const ih = Buffer.alloc(13); ih.writeUInt32BE(T, 0); ih.writeUInt32BE(T, 4); ih[8] = 8; ih[9] = 6;
  fs.writeFileSync(path.join(SAIDA, nome + '.png'), Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ih), chunk('IDAT', zlib.deflateSync(raw)), chunk('IEND', Buffer.alloc(0))]));
}

// ---------- rostos: olhos, sobrancelhas e boca por expressão ----------
// e: { olho: 'aberto'|'arregalado'|'fechado'|'estreito'|'torto', sob: 'neutra'|'brava'|'alta'|'triste'|'uma', boca: 'sorriso'|'grito'|'o'|'reta'|'triste'|'sorriso_torto', suor, rubor }
function rosto(b, cx, cy, e, pele, sombra) {
  const oy = cy - 4;
  for (const s of [-1, 1]) {
    const ox = cx + s * 7;
    if (e.olho === 'fechado') ret(b, ox - 2, oy, 5, 1, 'K');
    else if (e.olho === 'estreito' || (e.olho === 'torto' && s > 0)) { ret(b, ox - 2, oy, 5, 2, 'W'); ret(b, ox, oy, 2, 2, 'K'); }
    else if (e.olho === 'arregalado') { ret(b, ox - 2, oy - 2, 5, 5, 'W'); ret(b, ox - 1, oy - 1, 2, 2, 'K'); }
    else { ret(b, ox - 2, oy - 1, 4, 3, 'W'); ret(b, ox, oy - 1, 2, 3, 'K'); }
    // sobrancelhas
    const sy = oy - 4;
    if (e.sob === 'brava') { ret(b, ox - 3, sy + (s < 0 ? 0 : 2), 3, 1, 'K'); ret(b, ox, sy + 1, 3, 1, 'K'); ret(b, ox - 3 + (s < 0 ? 3 : 0), sy + (s < 0 ? 2 : 0), 3, 1, 'K'); }
    else if (e.sob === 'alta' || (e.sob === 'uma' && s > 0)) ret(b, ox - 3, sy - 2, 6, 1, 'K');
    else if (e.sob === 'triste') { ret(b, ox - 3, sy + (s < 0 ? 2 : 0), 3, 1, 'K'); ret(b, ox, sy + (s < 0 ? 0 : 2), 3, 1, 'K'); }
    else ret(b, ox - 3, sy, 6, 1, 'K');
  }
  const my = cy + 8;
  switch (e.boca) {
    case 'sorriso': ret(b, cx - 5, my, 11, 1, 'K'); px(b, cx - 6, my - 1, 'K'); px(b, cx + 6, my - 1, 'K'); break;
    case 'grito': ret(b, cx - 5, my - 2, 11, 6, 'K'); ret(b, cx - 4, my - 1, 9, 4, 'x'); ret(b, cx - 3, my + 2, 7, 1, 'r'); break;
    case 'o': ret(b, cx - 2, my - 1, 5, 4, 'K'); ret(b, cx - 1, my, 3, 2, 'x'); break;
    case 'triste': ret(b, cx - 5, my + 1, 11, 1, 'K'); px(b, cx - 6, my + 2, 'K'); px(b, cx + 6, my + 2, 'K'); break;
    case 'sorriso_torto': ret(b, cx - 2, my, 8, 1, 'K'); px(b, cx + 6, my - 1, 'K'); break;
    default: ret(b, cx - 4, my, 9, 1, 'K');
  }
  if (e.suor) { for (const [x, y] of [[cx + 15, cy - 10], [cx - 16, cy - 4]]) { ret(b, x, y, 2, 3, 'b'); px(b, x, y + 3, 'B'); } }
  if (e.rubor) { ret(b, cx - 12, cy + 3, 4, 2, 'r'); ret(b, cx + 9, cy + 3, 4, 2, 'r'); }
}

// ---------- personagens ----------
function hogsworth(e) {
  const b = novo();
  // colete e camisa
  ret(b, 10, 48, 44, 16, 'x'); ret(b, 26, 48, 12, 16, 'W'); ret(b, 30, 50, 4, 10, 'K');
  ret(b, 16, 50, 4, 2, 'y'); ret(b, 44, 50, 4, 2, 'y');
  // cabeça de porco rosa
  elipse(b, 32, 28, 20, 19, 's'); elipse(b, 34, 31, 16, 14, 's');
  ret(b, 14, 10, 6, 8, 'S'); ret(b, 44, 10, 6, 8, 'S'); ret(b, 15, 12, 4, 4, 'T'); ret(b, 45, 12, 4, 4, 'T');
  // focinho
  elipse(b, 32, 33, 7, 5, 'S'); ret(b, 29, 32, 2, 3, 'T'); ret(b, 34, 32, 2, 3, 'T');
  rosto(b, 32, 28, { ...e, boca: 'none' }, 's', 'S');
  // boca abaixo do focinho
  const my = 41;
  if (e.boca === 'grito') { ret(b, 26, my - 1, 12, 5, 'K'); ret(b, 27, my, 10, 3, 'x'); }
  else if (e.boca === 'sorriso') { ret(b, 27, my, 10, 1, 'K'); px(b, 26, my - 1, 'K'); px(b, 37, my - 1, 'K'); }
  else if (e.boca === 'triste') { ret(b, 27, my + 1, 10, 1, 'K'); px(b, 26, my + 2, 'K'); px(b, 37, my + 2, 'K'); }
  else ret(b, 28, my, 8, 1, 'K');
  // charuto
  ret(b, 37, my - 1, 12, 3, 'O'); ret(b, 49, my - 1, 2, 3, 'r'); px(b, 51, my - 4, 'I'); px(b, 52, my - 6, 'I');
  // cartola
  ret(b, 18, 4, 28, 3, 'K'); ret(b, 22, 0, 20, 5, 'k'); ret(b, 22, 3, 20, 1, 'x');
  return b;
}
function bart(e) {
  const b = novo();
  // barriga e camisa
  elipse(b, 32, 60, 26, 12, 'b'); ret(b, 30, 50, 2, 14, 'B'); px(b, 33, 54, 'W'); px(b, 33, 59, 'W');
  // cabeça redonda e careca com tufos
  elipse(b, 32, 28, 17, 19, 's'); elipse(b, 33, 33, 15, 12, 's');
  ret(b, 15, 18, 4, 6, 'O'); ret(b, 45, 18, 4, 6, 'O'); ret(b, 28, 9, 2, 3, 'O'); ret(b, 33, 8, 2, 3, 'O');
  rosto(b, 32, 28, e, 's', 'S');
  // óculos tortos
  const oy = 23;
  ret(b, 20, oy, 10, 1, 'J'); ret(b, 20, oy + 6, 10, 1, 'J'); ret(b, 20, oy, 1, 7, 'J'); ret(b, 29, oy, 1, 7, 'J');
  ret(b, 35, oy + 1, 10, 1, 'J'); ret(b, 35, oy + 7, 10, 1, 'J'); ret(b, 35, oy + 1, 1, 7, 'J'); ret(b, 44, oy + 1, 1, 7, 'J');
  ret(b, 30, oy + 2, 5, 1, 'J');
  // nariz e queixo duplo
  ret(b, 31, 30, 3, 3, 'S'); ret(b, 24, 44, 16, 1, 'S');
  return b;
}
function segurado(e, cor_roupa, cabelo, barba, chapeu) {
  const b = novo();
  ret(b, 12, 48, 40, 16, cor_roupa); ret(b, 28, 48, 8, 16, 'D');
  elipse(b, 32, 28, 15, 18, e.rubor ? 'S' : 's');
  if (cabelo) { ret(b, 17, 10, 30, 6, cabelo); ret(b, 16, 14, 4, 10, cabelo); ret(b, 44, 14, 4, 10, cabelo); }
  if (chapeu) { ret(b, 14, 9, 36, 3, 'D'); ret(b, 20, 3, 24, 7, 'O'); }
  rosto(b, 32, 28, e, 's', 'S');
  ret(b, 31, 30, 3, 4, 'S');
  if (barba) { elipse(b, 32, 42, 12, 6, barba); rosto(b, 32, 28, { olho: 'x', sob: 'x', boca: e.boca }, 's', 'S'); }
  return b;
}

// r16 (D037): segurados do Moinho (farinha em tudo)
function farinha(b, pts) { for (const [x, y] of pts) px(b, x, y, 'W'); }
function mafalda(e) {
  const b = segurado(e, 'p', null, null, false);
  ret(b, 20, 50, 24, 14, 'W'); ret(b, 20, 50, 24, 1, 'P');           // avental
  ret(b, 16, 8, 32, 8, 'b'); ret(b, 15, 13, 4, 12, 'b'); ret(b, 45, 13, 4, 12, 'b'); ret(b, 44, 6, 6, 3, 'b');   // lenço
  farinha(b, [[22, 34], [41, 30], [25, 40], [38, 41], [14, 52], [48, 55], [30, 12]]);
  return b;
}
function grao(e) {
  const b = segurado(e, 'C', 'i', 'i', false);
  ret(b, 16, 7, 32, 3, 'E'); ret(b, 21, 1, 22, 7, 'C'); ret(b, 21, 6, 22, 1, 'E');   // chapéu de feltro
  ret(b, 22, 21, 8, 2, 'i'); ret(b, 34, 21, 8, 2, 'i');   // sobrancelhas grossas
  farinha(b, [[18, 52], [44, 56], [27, 60], [36, 49]]);
  return b;
}
function pipo(e) {
  const b = novo();
  ret(b, 16, 50, 32, 14, 'L'); ret(b, 30, 50, 4, 14, 'l');
  ret(b, 29, 44, 6, 6, 's');
  elipse(b, 32, 31, 13, 14, e.rubor ? 'S' : 's');
  ret(b, 18, 15, 28, 5, 'C'); ret(b, 30, 17, 18, 3, 'E');   // boné de pano
  rosto(b, 32, 31, e, 's', 'S');
  ret(b, 31, 33, 2, 3, 'S');
  for (const [x, y] of [[24, 34], [26, 36], [39, 34], [37, 36]]) px(b, x, y, 'O');   // sardas
  farinha(b, [[21, 39], [44, 33], [20, 55], [42, 58]]);
  return b;
}

// r20: segurados da Torre (noite, violeta e latão)
function ambrosio(e) {
  const b = segurado(e, 'n', 'i', 'i', false);
  for (let k = 0; k < 9; k++) ret(b, 22 + k, 10 - k, 20 - 2 * k, 2, 'n');   // chapéu de mago
  ret(b, 14, 10, 36, 3, 'n'); px(b, 33, 3, 'y'); px(b, 26, 6, 'y'); px(b, 38, 8, 'y');
  return b;
}
function selene(e) {
  const b = segurado(e, 'p', 'J', null, false);
  ret(b, 14, 14, 4, 22, 'J'); ret(b, 46, 14, 4, 22, 'J');   // cabelo comprido
  ret(b, 29, 50, 6, 6, 'y'); px(b, 31, 52, 'Y');             // broche de lua
  return b;
}
function gaspar(e) {
  const b = segurado(e, 'l', 'C', 'C', true);
  for (const [x, y] of [[18, 52], [44, 56], [26, 60]]) { px(b, x, y, 'g'); px(b, x + 1, y, 'L'); }   // folhinhas
  return b;
}

const EXPR_H = { grita: { olho: 'estreito', sob: 'brava', boca: 'grito', rubor: true }, desconfia: { olho: 'torto', sob: 'uma', boca: 'reta' },
  satisfeito: { olho: 'fechado', sob: 'neutra', boca: 'sorriso' }, sua: { olho: 'arregalado', sob: 'triste', boca: 'triste', suor: true } };
const EXPR_B = { assustado: { olho: 'arregalado', sob: 'alta', boca: 'o', suor: true }, carapau: { olho: 'estreito', sob: 'uma', boca: 'sorriso_torto' },
  aliviado: { olho: 'fechado', sob: 'neutra', boca: 'sorriso' }, derrotado: { olho: 'fechado', sob: 'triste', boca: 'triste' } };
const EXPR_S = { preocupado: { olho: 'aberto', sob: 'triste', boca: 'reta', suor: true }, feliz: { olho: 'fechado', sob: 'alta', boca: 'sorriso' },
  desconfiado: { olho: 'torto', sob: 'uma', boca: 'reta' }, furioso: { olho: 'estreito', sob: 'brava', boca: 'grito', rubor: true } };

// r7 (D029/D030): elenco novo do escritório
function rosana(e) {
  const b = novo();
  // cardigã ameixa com botões e prancheta
  ret(b, 10, 48, 44, 16, 'p'); ret(b, 29, 48, 6, 16, 'W'); px(b, 26, 52, 'y'); px(b, 26, 57, 'y');
  ret(b, 38, 50, 14, 14, 'C'); ret(b, 39, 52, 12, 11, 'W'); ret(b, 42, 49, 6, 3, 'I');
  for (const y of [55, 58, 61]) ret(b, 41, y, 8, 1, 'I');
  // cabeça, cabelo grisalho e coque alto
  elipse(b, 32, 29, 15, 17, 's');
  ret(b, 17, 11, 30, 6, 'i'); ret(b, 16, 14, 4, 12, 'i'); ret(b, 44, 14, 4, 12, 'i');
  elipse(b, 32, 6, 7, 5, 'i'); ret(b, 27, 6, 10, 1, 'I');
  rosto(b, 32, 29, e, 's', 'S');
  // óculos de leitura na ponta (armação fina) e corrente
  ret(b, 20, 24, 9, 1, 'x'); ret(b, 35, 24, 9, 1, 'x'); ret(b, 20, 24, 1, 5, 'x'); ret(b, 28, 24, 1, 5, 'x');
  ret(b, 35, 24, 1, 5, 'x'); ret(b, 43, 24, 1, 5, 'x'); ret(b, 20, 29, 9, 1, 'x'); ret(b, 35, 29, 9, 1, 'x'); ret(b, 29, 25, 6, 1, 'x');
  for (let y = 30; y < 48; y += 3) { px(b, 19, y, 'Y'); px(b, 44, y, 'Y'); }
  ret(b, 31, 31, 3, 3, 'S');
  return b;
}
function juninho(e) {
  const b = novo();
  // camisa larga demais, gravatinha e crachá
  ret(b, 14, 50, 36, 14, 'W'); ret(b, 31, 50, 3, 10, 'X'); ret(b, 18, 56, 8, 6, 'b'); ret(b, 19, 57, 6, 2, 'B'); ret(b, 21, 50, 1, 6, 'B');
  // copinho de café da Pork Barrel na mão
  ret(b, 40, 52, 8, 10, 'W'); ret(b, 40, 55, 8, 3, 'X'); ret(b, 41, 50, 6, 2, 'P'); px(b, 43, 47, 'I'); px(b, 45, 45, 'I');
  // cabeça miúda, pescoço fino, franjinha
  ret(b, 29, 44, 6, 6, 's');
  elipse(b, 32, 30, 13, 15, 's');
  ret(b, 20, 15, 24, 5, 'O'); ret(b, 19, 18, 6, 5, 'O'); ret(b, 30, 18, 8, 3, 'O'); px(b, 33, 12, 'O'); px(b, 34, 11, 'O');
  rosto(b, 32, 30, e, 's', 'S');
  ret(b, 31, 32, 2, 3, 'S');
  if (e.rubor) { ret(b, 21, 34, 3, 2, 'r'); ret(b, 41, 34, 3, 2, 'r'); }
  return b;
}
function gato(e) {
  const b = novo();
  // corpo gordo cinza e coleira dourada com medalha
  elipse(b, 32, 56, 24, 12, 'I'); elipse(b, 32, 58, 14, 7, 'i');
  ret(b, 18, 43, 28, 3, 'Y'); ret(b, 18, 43, 28, 1, 'y'); ret(b, 30, 46, 4, 4, 'y'); px(b, 31, 47, 'Y');
  // cabeça larga e orelhas
  elipse(b, 32, 29, 20, 15, 'I');
  for (let k = 0; k < 8; k++) { ret(b, 13 + k, 10 + k, 8 - k, 1, 'I'); ret(b, 43 + k * 0, 10 + k, 8 - k, 1, 'I'); }
  for (let k = 0; k < 4; k++) { ret(b, 15 + k, 13 + k, 3 - Math.min(k, 2), 1, 's'); ret(b, 46, 13 + k, 3 - Math.min(k, 2), 1, 's'); }
  elipse(b, 32, 34, 9, 6, 'i');
  // olhos: pálpebras pesadas
  const oy = 26;
  for (const s of [-1, 1]) {
    const ox = 32 + s * 8;
    if (e.olho === 'fechado') ret(b, ox - 3, oy + 1, 7, 1, 'K');
    else if (e.olho === 'aberto') { ret(b, ox - 3, oy - 2, 7, 5, 'g'); ret(b, ox, oy - 2, 1, 5, 'K'); }
    else { ret(b, ox - 3, oy, 7, 3, 'g'); ret(b, ox, oy, 1, 3, 'K'); ret(b, ox - 3, oy - 1, 7, 2, 'J'); }
    if (e.sob === 'uma' && s > 0) ret(b, ox - 3, oy - 3, 6, 1, 'J');
  }
  // focinho, boca e bigodes
  ret(b, 31, 32, 3, 2, 'T');
  if (e.boca === 'torto') { ret(b, 31, 36, 5, 1, 'K'); px(b, 36, 35, 'K'); } else { px(b, 30, 36, 'K'); px(b, 34, 36, 'K'); ret(b, 31, 37, 3, 1, 'K'); }
  for (const s of [-1, 1]) { ret(b, 32 + s * 10 - (s < 0 ? 8 : 0), 33, 8, 1, 'W'); ret(b, 32 + s * 10 - (s < 0 ? 8 : 0), 36, 8, 1, 'W'); }
  if (e.zzz) { ret(b, 50, 8, 5, 1, 'W'); px(b, 53, 9, 'W'); px(b, 52, 10, 'W'); px(b, 51, 11, 'W'); ret(b, 50, 12, 5, 1, 'W'); }
  return b;
}
const EXPR_R = { rabugenta: { olho: 'estreito', sob: 'neutra', boca: 'triste' }, irritada: { olho: 'estreito', sob: 'brava', boca: 'reta', rubor: true },
  desconfiada: { olho: 'torto', sob: 'uma', boca: 'reta' }, sorriso_forcado: { olho: 'arregalado', sob: 'alta', boca: 'sorriso' } };
const EXPR_J = { sorriso: { olho: 'fechado', sob: 'alta', boca: 'sorriso', rubor: true }, preocupado: { olho: 'aberto', sob: 'triste', boca: 'reta', suor: true },
  animado: { olho: 'arregalado', sob: 'alta', boca: 'o', rubor: true }, inocente: { olho: 'aberto', sob: 'alta', boca: 'sorriso' } };
const EXPR_G = { tedio: { olho: 'pesado', boca: 'reta' }, desdem: { olho: 'pesado', sob: 'uma', boca: 'torto' },
  dormindo: { olho: 'fechado', boca: 'reta', zzz: true }, olhar: { olho: 'aberto', boca: 'reta' } };

let n = 0;
for (const [k, e] of Object.entries(EXPR_H)) { grava(hogsworth(e), 'hogsworth_' + k); n++; }
for (const [k, e] of Object.entries(EXPR_B)) { grava(bart(e), 'bart_' + k); n++; }
for (const [k, e] of Object.entries(EXPR_S)) {
  grava(segurado(e, 'B', 'I', 'W', false), 'ulrich_' + k);
  grava(segurado(e, 'X', 'O', null, false), 'gertrude_' + k);
  grava(segurado(e, 'L', null, null, true), 'bodo_' + k);
  grava(mafalda(e), 'mafalda_' + k);
  grava(grao(e), 'grao_' + k);
  grava(pipo(e), 'pipo_' + k);
  grava(ambrosio(e), 'ambrosio_' + k);
  grava(selene(e), 'selene_' + k);
  grava(gaspar(e), 'gaspar_' + k);
  n += 9;
}
for (const [k, e] of Object.entries(EXPR_R)) { grava(rosana(e), 'rosana_' + k); n++; }
for (const [k, e] of Object.entries(EXPR_J)) { grava(juninho(e), 'juninho_' + k); n++; }
for (const [k, e] of Object.entries(EXPR_G)) { grava(gato(e), 'gato_' + k); n++; }
console.log('retratos: ' + n + ' em ' + SAIDA);
