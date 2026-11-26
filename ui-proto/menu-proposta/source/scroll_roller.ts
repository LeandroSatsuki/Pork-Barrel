/**
 * Pork Barrel — Ornate Wooden & Brass Scroll Roller (296x18)
 * Turned oak cylinder with warm top-lit shading and brass end-caps.
 */

import { defineAsset } from '@core';
import { PixelCanvas } from '@core/pixel';
import { PAL } from './_theme';

export default defineAsset({
  width: 296,
  height: 18,
  scale: 1,
  antialiasing: 'none',
  render({ ctx }) {
    const W = 296;
    const H = 18;
    const px = new PixelCanvas(W, H, 1);

    // Cylindrical wood body (x=14..W-15, y=3..14)
    const woodRows: string[] = [
      PAL.outline, // 3
      PAL.wood1,   // 4
      PAL.cream,   // 5 (crisp highlight)
      PAL.wood1,   // 6
      PAL.wood2,   // 7
      PAL.wood2,   // 8
      PAL.wood2,   // 9
      PAL.wood3,   // 10
      PAL.wood3,   // 11
      PAL.wood4,   // 12
      PAL.wood4,   // 13
      PAL.outline, // 14
    ];

    for (let i = 0; i < woodRows.length; i++) {
      px.hSpan(3 + i, 14, W - 15, woodRows[i]);
    }
    // Subtle woodgrain streaks along the roller
    for (let x = 22; x < W - 24; x += 19) {
      px.hSpan(8, x, x + 7, PAL.wood3);
      px.hSpan(6, x + 5, x + 10, PAL.wood2);
    }

    // Brass collars next to finials
    const drawCollar = (cx: number) => {
      const collarRows = [
        PAL.outline, // 2
        PAL.gold1,   // 3
        PAL.cream,   // 4
        PAL.gold1,   // 5
        PAL.gold2,   // 6
        PAL.gold2,   // 7
        PAL.gold2,   // 8
        PAL.gold2,   // 9
        PAL.gold3,   // 10
        PAL.gold3,   // 11
        PAL.wood4,   // 12
        PAL.wood4,   // 13
        PAL.outline, // 14
        PAL.outline, // 15
      ];
      for (let i = 0; i < collarRows.length; i++) {
        px.hSpan(2 + i, cx, cx + 4, collarRows[i]);
      }
      px.vSpan(cx - 1, 3, 14, PAL.outline);
      px.vSpan(cx + 5, 3, 14, PAL.outline);
    };
    drawCollar(11);
    drawCollar(W - 16);

    // Turned brass end-cap finials (left & right)
    const drawFinial = (leftSide: boolean) => {
      const knobX = leftSide ? 5 : W - 6;
      // Outer knob ball
      px.circle(knobX, 8, 4, PAL.gold2, true);
      px.circle(knobX - 1, 7, 2, PAL.gold1, true);
      px.set(knobX - 1, 6, PAL.cream);
      px.set(knobX + 1, 10, PAL.gold3);
      px.set(knobX + 2, 10, PAL.gold3);
      px.set(knobX, 11, PAL.gold3);
      // Tip nub
      const tipX = leftSide ? 1 : W - 2;
      px.vSpan(tipX, 7, 10, PAL.gold2);
      px.set(tipX, 7, PAL.gold1);
      px.set(tipX, 10, PAL.gold3);
    };
    drawFinial(true);
    drawFinial(false);

    px.addOutline(PAL.outline, false);
    px.render(ctx);
  },
});
