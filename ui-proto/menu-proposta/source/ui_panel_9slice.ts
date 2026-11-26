/**
 * Pork Barrel Assurance — Reusable 9-Slice Parchment Panel (48x48, 8px border)
 * Shared UI container for all 8 menus (Office Hub, Career Board, Edna's Shop,
 * Coach Max, Inspector's Report, Clauses, End of Week).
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

    // Subtle 2px drop shadow right/bottom
    px.rect(3, 3, 45, 45, PAL.shadowWarm, true);
    // Warm umber outer edge (selout, not harsh black)
    px.rect(0, 0, 46, 46, PAL.paper4, true);
    // Main aged parchment fill
    px.rect(1, 1, 44, 44, PAL.paper1, true);
    // Top-left cream bevel & bottom-right aged edge
    px.hSpan(1, 1, 43, PAL.cream);
    px.vSpan(1, 1, 43, PAL.cream);
    px.hSpan(44, 1, 44, PAL.paper2);
    px.vSpan(44, 1, 44, PAL.paper2);
    // Inner corporate ledger hairline border
    px.rect(4, 4, 38, 38, PAL.paper3, false);
    // 4 tiny gilded corner pips
    for (const [cx, cy] of [[4, 4], [41, 4], [4, 41], [41, 41]]) {
      px.set(cx, cy, PAL.gold3);
    }

    px.render(ctx);
  },
});
