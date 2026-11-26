/**
 * Pork Barrel — Official Insurance Contract Scroll (272x304)
 * Aged parchment with deckled edges, subtle grain, ornate double filigree border,
 * section dividers, and fine-print squiggles at bottom. No baked text.
 */

import { defineAsset } from '@core';
import { PixelCanvas } from '@core/pixel';
import { PAL, hash2d } from './_theme';

export default defineAsset({
  width: 272,
  height: 304,
  scale: 1,
  antialiasing: 'none',
  render({ ctx }) {
    const W = 272;
    const H = 304;
    const px = new PixelCanvas(W, H, 1);

    // Drop shadow along right and bottom edges (3px offset)
    px.rect(6, 5, W - 8, H - 7, PAL.outline, true);

    // Main parchment sheet (x=3..W-5, y=2..H-5)
    const x0 = 3;
    const y0 = 2;
    const x1 = W - 6;
    const y1 = H - 6;

    for (let y = y0; y <= y1; y++) {
      // Subtle organic edge wobble (1px nicks on left/right edges)
      const nL = hash2d(1, Math.floor(y / 6), 11) > 0.86 ? 1 : 0;
      const nR = hash2d(2, Math.floor(y / 7), 19) > 0.86 ? 1 : 0;
      const lx = x0 + nL;
      const rx = x1 - nR;

      for (let x = lx; x <= rx; x++) {
        // Aged edge darkening (vignette around parchment perimeter)
        const dEdge = Math.min(x - lx, rx - x, y - y0, y1 - y);
        const h = hash2d(x, y, 42);

        let col: string = PAL.paper1;
        if (dEdge === 0) {
          col = PAL.outline;
        } else if (dEdge === 1) {
          col = (x === lx + 1 || y === y0 + 1) ? PAL.cream : PAL.paper3;
        } else if (dEdge <= 4) {
          col = (x > rx - 5 || y > y1 - 5) ? PAL.paper2 : PAL.paper1;
          if (y < y0 + 4 && x < rx - 3) col = PAL.cream;
        } else if (dEdge <= 7 && (x + y) % 2 === 0 && h > 0.72) {
          col = PAL.paper2;
        } else if (h > 0.996) {
          col = PAL.paper2; // rare subtle paper fleck
        }

        // Top and bottom shadow under the wooden scroll rollers
        if (y >= y0 + 1 && y <= y0 + 5 && dEdge > 0) {
          if (y <= y0 + 2) col = PAL.paper3;
          else if (y <= y0 + 4 && (x + y) % 2 === 0) col = PAL.paper2;
        }
        if (y <= y1 - 1 && y >= y1 - 5 && dEdge > 0) {
          if (y >= y1 - 2) col = PAL.paper3;
          else if (y >= y1 - 4 && (x + y) % 2 === 0) col = PAL.paper2;
        }

        px.set(x, y, col);
      }
    }

    // Subtle coffee/ink age stain near bottom-left
    for (let y = 248; y <= 268; y++) {
      for (let x = 22; x <= 44; x++) {
        const dx = x - 33;
        const dy = y - 258;
        const dist = Math.sqrt(dx * dx + dy * dy);
        if (dist > 7.5 && dist < 9.5 && hash2d(x, y, 77) > 0.35) {
          px.set(x, y, PAL.paper2);
        }
      }
    }

    // Ornate double-lined ledger border inside the parchment
    const bx0 = 13;
    const by0 = 12;
    const bx1 = W - 16;
    const by1 = H - 15;
    px.rect(bx0, by0, bx1 - bx0 + 1, by1 - by0 + 1, PAL.paper3, false);
    px.rect(bx0 + 3, by0 + 3, bx1 - bx0 - 5, by1 - by0 - 5, PAL.paper2, false);

    // Corner filigree brackets (4 corners)
    const drawCorner = (cx: number, cy: number, sx: number, sy: number) => {
      px.rect(cx, cy, 4, 4, PAL.paper3, false);
      px.set(cx + (sx > 0 ? 1 : 2), cy + (sy > 0 ? 1 : 2), PAL.inkWeak);
      px.set(cx + sx * 5, cy + (sy > 0 ? 0 : 3), PAL.inkWeak);
      px.set(cx + (sx > 0 ? 0 : 3), cy + sy * 5, PAL.inkWeak);
    };
    drawCorner(bx0 - 1, by0 - 1, 1, 1);
    drawCorner(bx1 - 2, by0 - 1, -1, 1);
    drawCorner(bx0 - 1, by1 - 2, 1, -1);
    drawCorner(bx1 - 2, by1 - 2, -1, -1);

    // Header separator rule (below title & crest zone, y=108)
    const divY = 108;
    px.hSpan(divY, bx0 + 10, bx1 - 10, PAL.paper3);
    px.hSpan(divY + 2, bx0 + 18, bx1 - 18, PAL.paper2);
    // Little diamond ornament at center of divider
    const midX = Math.floor((bx0 + bx1) / 2);
    px.set(midX, divY - 2, PAL.inkWeak);
    px.hSpan(divY - 1, midX - 1, midX + 1, PAL.paper3);
    px.hSpan(divY, midX - 2, midX + 2, PAL.inkWeak);
    px.set(midX, divY, PAL.gold2);
    px.hSpan(divY + 1, midX - 1, midX + 1, PAL.paper3);
    px.set(midX, divY + 2, PAL.inkWeak);

    // Footer separator & fine-print squiggles (legal boilerplate look)
    const footY = 258;
    px.hSpan(footY, bx0 + 10, bx1 - 10, PAL.paper2);

    // Faux fine-print clause squiggles (2 tiny lines on bottom-left, leaving right for wax seal)
    for (let row = 0; row < 3; row++) {
      const sy = footY + 7 + row * 5;
      const maxX = row === 2 ? 132 : 178;
      for (let x = bx0 + 12; x <= maxX; x++) {
        const h = hash2d(x, row, 901);
        if (x % 14 === 0) continue; // word spaces
        if (h > 0.32) {
          px.set(x, sy + (h > 0.72 ? 1 : 0), PAL.paper3);
        }
      }
    }

    // Dotted signature line on bottom-right (under where wax seal sits)
    for (let x = 186; x <= bx1 - 12; x += 2) {
      px.set(x, footY + 20, PAL.inkWeak);
    }

    px.render(ctx);
  },
});
