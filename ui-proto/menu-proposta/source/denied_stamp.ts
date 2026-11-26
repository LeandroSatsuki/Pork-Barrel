/**
 * Pork Barrel — Distressed Red Rubber Stamp Frame (92x28)
 * Official text-free stamp border with ink-grit gaps for "DENIED" / "NEGADO".
 */

import { defineAsset } from '@core';
import { PixelCanvas } from '@core/pixel';
import { PAL, hash2d } from './_theme';

export default defineAsset({
  width: 92,
  height: 28,
  scale: 1,
  antialiasing: 'none',
  render({ ctx }) {
    const W = 92;
    const H = 28;
    const px = new PixelCanvas(W, H, 1);

    // Outer double rubber-stamp border (2px thick)
    px.rect(1, 1, W - 2, H - 2, PAL.wax2, false);
    px.rect(2, 2, W - 4, H - 4, PAL.wax2, false);
    // Inner hairline border
    px.rect(5, 5, W - 10, H - 10, PAL.wax2, false);

    // Tiny corner star dots
    for (const [cx, cy] of [
      [8, 8],
      [W - 9, 8],
      [8, H - 9],
      [W - 9, H - 9],
    ]) {
      px.set(cx, cy, PAL.wax2);
    }

    // Distressed ink dry-spots & darker ink pooling
    for (let y = 0; y < H; y++) {
      for (let x = 0; x < W; x++) {
        if (px.get(x, y) === PAL.wax2) {
          const h = hash2d(x, y, 505);
          if (h < 0.14) {
            px.set(x, y, null); // dry stamp gap
          } else if (h > 0.82) {
            px.set(x, y, PAL.wax3); // heavy ink pool
          }
        }
      }
    }

    px.render(ctx);
  },
});
