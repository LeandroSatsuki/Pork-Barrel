/**
 * Pork Barrel Assurance — Minimalist Corporate Gold Crest (48x48)
 * Inspired by Concept C: sleek, prestigious old-money banking/insurance emblem.
 * Two-tone heraldic shield + 3-point coronet + delicate laurel sprigs.
 * Zero cartoon faces, zero black outlines — reusable across all 8 game menus.
 */

import { defineAsset } from '@core';
import { PixelCanvas } from '@core/pixel';
import { PAL } from './_theme';

export default defineAsset({
  width: 48,
  height: 48,
  scale: 1,
  antialiasing: 'none',
  render({ ctx }) {
    const px = new PixelCanvas(48, 48, 1);

    // 1. Delicate golden laurel wreaths curving around the shield
    const laurelLeft: [number, number][] = [
      [10, 17], [8, 20], [8, 24], [9, 28], [11, 32],
      [14, 35], [17, 38], [21, 40],
    ];
    for (let i = 0; i < laurelLeft.length; i++) {
      const [lx, ly] = laurelLeft[i];
      const rx = 47 - lx;
      // Left sprig leaf pair
      px.set(lx, ly, PAL.gold2);
      px.set(lx - 1, ly - 1, PAL.gold1);
      px.set(lx + 1, ly + 1, PAL.gold3);
      if (i % 2 === 0) px.set(lx - 2, ly, PAL.gold2);
      // Right mirrored sprig leaf pair
      px.set(rx, ly, PAL.gold2);
      px.set(rx + 1, ly - 1, PAL.gold3);
      px.set(rx - 1, ly + 1, PAL.gold3);
      if (i % 2 === 0) px.set(rx + 2, ly, PAL.gold3);
    }
    // Stem knot at bottom
    px.hSpan(41, 22, 25, PAL.gold3);
    px.hSpan(40, 23, 24, PAL.gold1);

    // 2. Sleek 3-point heraldic coronet above shield (y=5..12)
    const crown: [number, number][] = [
      [17, 12],
      [16, 7],
      [20, 9],
      [24, 5],
      [28, 9],
      [32, 7],
      [31, 12],
    ];
    px.fillPolygon(crown, PAL.gold2);
    px.line(16, 7, 20, 9, PAL.gold1);
    px.line(20, 9, 24, 5, PAL.cream);
    px.set(24, 5, PAL.cream);
    px.hSpan(11, 17, 31, PAL.gold3);
    px.set(24, 9, PAL.wax2);

    // 3. Clean two-tone corporate heater shield (x=13..34, y=14..38)
    const shield: [number, number][] = [
      [14, 14],
      [33, 14],
      [34, 16],
      [33, 28],
      [29, 34],
      [24, 38],
      [19, 34],
      [14, 28],
      [13, 16],
    ];
    px.fillPolygon(shield, PAL.gold3);

    // Inner heraldic split: left half warm sunlit gold, right half antique gold
    const inner: [number, number][] = [
      [16, 16],
      [31, 16],
      [31, 27],
      [28, 32],
      [24, 35],
      [20, 32],
      [16, 27],
    ];
    px.fillPolygon(inner, PAL.gold2);

    for (let y = 16; y <= 35; y++) {
      for (let x = 16; x <= 31; x++) {
        if (px.get(x, y) !== PAL.gold2) continue;
        if (x < 24) {
          px.set(x, y, y < 22 ? PAL.gold1 : PAL.gold2);
        } else {
          px.set(x, y, PAL.gold3);
        }
      }
    }
    // Crisp specular top-left shield bevel
    px.line(14, 14, 33, 14, PAL.gold1);
    px.line(14, 14, 14, 27, PAL.gold1);
    px.set(15, 15, PAL.cream);
    // Subtle minimalist embossed diamond/hoof chevron at center
    px.fillPolygon([[24, 20], [27, 24], [24, 28], [21, 24]], PAL.cream);
    px.fillPolygon([[24, 21], [26, 24], [24, 27], [22, 24]], PAL.gold2);
    px.set(23, 23, PAL.cream);

    px.render(ctx);
  },
});
