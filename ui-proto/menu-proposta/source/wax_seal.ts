/**
 * Pork Barrel — Crimson Wax Seal with Twin Ribbon Tails (32x36)
 * Melted irregular crimson wax seal with embossed pig snout mark.
 */

import { defineAsset } from '@core';
import { PixelCanvas } from '@core/pixel';
import { PAL } from './_theme';

export default defineAsset({
  width: 32,
  height: 36,
  scale: 1,
  antialiasing: 'none',
  render({ ctx }) {
    const px = new PixelCanvas(32, 36, 1);

    // Twin ribbon tails hanging below the seal
    // Left tail
    px.fillPolygon(
      [
        [9, 20],
        [15, 20],
        [13, 33],
        [10, 30],
        [7, 33],
      ],
      PAL.wax3
    );
    px.fillPolygon(
      [
        [10, 21],
        [14, 21],
        [12, 30],
        [9, 29],
      ],
      PAL.wax2
    );

    // Right tail
    px.fillPolygon(
      [
        [17, 20],
        [23, 20],
        [25, 33],
        [21, 30],
        [19, 33],
      ],
      PAL.wax3
    );
    px.fillPolygon(
      [
        [18, 21],
        [22, 21],
        [23, 30],
        [20, 29],
      ],
      PAL.wax2
    );

    // Irregular melted wax blob (organic lobes around center 16,14)
    px.circle(16, 14, 11, PAL.wax2, true);
    px.circle(11, 10, 5, PAL.wax2, true);
    px.circle(22, 11, 4, PAL.wax2, true);
    px.circle(21, 19, 5, PAL.wax3, true);
    px.circle(11, 19, 4, PAL.wax3, true);

    // Top-left glossy wax rim highlight
    px.circle(14, 12, 8, PAL.wax1, false);
    px.circle(16, 14, 9, PAL.wax3, false);
    // Inner pressed ring
    px.circle(16, 14, 7, PAL.wax2, true);
    px.circle(16, 14, 7, PAL.wax3, false);

    // Embossed pig snout mark inside the wax seal (no letters!)
    const snoutPalette: Record<string, string> = {
      'H': PAL.wax1,
      'D': PAL.wax3,
      'M': PAL.wax2,
    };
    const snoutMatrix = [
      '..HHHHHH..',
      '.HMMMMMMH.',
      'HMDDMMDDR.',
      'HMDDMMDDR.',
      '.HMMMMMMD.',
      '..DDDDDD..',
    ].map((r) => r.replace(/R/g, 'D'));
    px.drawMatrix(snoutMatrix, snoutPalette, 11, 11);

    // Specular wax dot top-left
    px.set(10, 8, PAL.cream);
    px.set(11, 8, PAL.wax1);

    px.addOutline(PAL.outline, false);
    px.render(ctx);
  },
});
