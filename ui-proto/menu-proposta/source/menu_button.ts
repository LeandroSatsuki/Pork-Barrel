/**
 * Pork Barrel — Contract Clause Menu Button (216x24, 2 frames: normal, hover)
 * Frame 0: clean parchment ledger row with subtle corner ticks.
 * Frame 1: warm gold highlight strip with crimson wax pointer arrow.
 */

import { defineAsset } from '@core';
import { PixelCanvas } from '@core/pixel';
import { PAL } from './_theme';

export default defineAsset({
  width: 216,
  height: 24,
  scale: 1,
  frames: 2,
  fps: 2,
  animations: {
    normal: [0],
    hover: [1],
  },
  antialiasing: 'none',
  render({ ctx, frameIndex = 0 }) {
    const W = 216;
    const H = 24;
    const px = new PixelCanvas(W, H, 1);

    if (frameIndex === 0) {
      // Subtle parchment ledger button
      px.rect(2, 2, W - 4, H - 4, PAL.paper1, true);
      // Thin bottom ledger underline & subtle side brackets
      px.hSpan(H - 3, 8, W - 9, PAL.paper2);
      // Left & right tiny ink ticks
      px.vSpan(4, 9, 14, PAL.paper3);
      px.vSpan(W - 5, 9, 14, PAL.paper3);
      px.set(5, 9, PAL.paper3);
      px.set(5, 14, PAL.paper3);
      px.set(W - 6, 9, PAL.paper3);
      px.set(W - 6, 14, PAL.paper3);
    } else {
      // Hover state: lifted warm gold ribbon with crisp plum outline & crimson pointer
      px.rect(3, 3, W - 4, H - 3, PAL.paper3, true); // 1px drop shadow
      px.rect(1, 1, W - 4, H - 4, PAL.gold1, true);
      px.rect(1, 1, W - 4, H - 4, PAL.outline, false);
      // Inner top cream bevel & bottom gold2 bevel
      px.hSpan(2, 2, W - 5, PAL.cream);
      px.hSpan(H - 5, 2, W - 5, PAL.gold2);
      // Left crimson triangle pointer
      const arrow: [number, number][] = [
        [8, 7],
        [14, 11],
        [8, 15],
      ];
      px.fillPolygon(arrow, PAL.wax2);
      px.set(9, 9, PAL.wax1);
      // Right crimson triangle pointer
      const arrowR: [number, number][] = [
        [W - 11, 7],
        [W - 17, 11],
        [W - 11, 15],
      ];
      px.fillPolygon(arrowR, PAL.wax2);
      px.set(W - 12, 9, PAL.wax1);
    }

    px.render(ctx);
  },
});
