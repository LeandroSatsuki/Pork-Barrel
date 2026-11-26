/**
 * Pork Barrel Assurance — Nocturnal Executive Office Scene (640x360)
 * Concept A + C Hybrid Architecture in Painterly Lineless/Selout Pixel Art.
 *
 * Composition (follows pesquisa/identidade-visual.md Rules I1-I5):
 * - Left (x=0..150):   Gothic moonlit arched window (cool blue moonlight + medieval village skyline)
 *                      framed by rich crimson velvet drapes.
 * - Center (x=116..388): Quiet dark-walnut wainscoted wall resting zone where the parchment
 *                      Contract Scroll menu sits cleanly.
 * - Right (x=392..640): Ornate gilded portrait of Baron Hogsworth on the back wall;
 *                      polished mahogany executive desk in the foreground lit by a glowing
 *                      brass banker's lamp + candlestick, with crystal inkwell, brass magnifying
 *                      glass, leather ledger, and executive rubber stamp.
 */

import { defineAsset } from '@core';
import { PixelCanvas } from '@core/pixel';
import { PAL, hash2d } from './_theme';

const BAYER4 = [
  [0, 8, 2, 10],
  [12, 4, 14, 6],
  [3, 11, 1, 9],
  [15, 7, 13, 5],
];

function bayer(x: number, y: number): number {
  return BAYER4[y & 3][x & 3] / 16;
}

function fillEllipse(
  px: PixelCanvas,
  cx: number,
  cy: number,
  rx: number,
  ry: number,
  col: string
): void {
  const rx2 = rx * rx;
  const ry2 = ry * ry;
  for (let dy = -Math.ceil(ry); dy <= Math.ceil(ry); dy++) {
    const t = 1 - (dy * dy) / (ry2 + 0.001);
    if (t < 0) continue;
    const hw = Math.floor(Math.sqrt(t * rx2));
    px.hSpan(Math.round(cy + dy), Math.round(cx - hw), Math.round(cx + hw), col);
  }
}

function drawCylinder(
  px: PixelCanvas,
  cx: number,
  topY: number,
  rx: number,
  ry: number,
  h: number,
  ramp: [string, string, string, string, string],
  topCol?: string
): void {
  const botY = topY + h;
  for (let row = 0; row <= h; row++) {
    const y = topY + row;
    for (let dx = -rx; dx <= rx; dx++) {
      const nx = dx / Math.max(1, rx);
      const b = bayer(cx + dx, y);
      let col = ramp[2];
      if (nx < -0.58) col = ramp[1];
      else if (nx < -0.22) col = nx + b * 0.14 < -0.34 ? ramp[0] : ramp[1];
      else if (nx < 0.20) col = nx + b * 0.14 < 0.04 ? ramp[1] : ramp[2];
      else if (nx < 0.62) col = ramp[3];
      else col = ramp[4];
      if (row === h) {
        const curveY = Math.round(Math.sqrt(Math.max(0, 1 - nx * nx)) * ry);
        for (let k = 0; k <= curveY; k++) {
          px.set(cx + dx, botY + k, k === curveY ? ramp[4] : col);
        }
      } else {
        px.set(cx + dx, y, col);
      }
    }
  }
  fillEllipse(px, cx, topY, rx, ry, ramp[3]);
  fillEllipse(px, cx, topY, Math.max(1, rx - 1), Math.max(1, ry - 1), topCol ?? ramp[1]);
}

export default defineAsset({
  width: 640,
  height: 360,
  scale: 1,
  antialiasing: 'none',
  render({ ctx }) {
    const W = 640;
    const H = 360;
    const px = new PixelCanvas(W, H, 1);

    const lampX = 562;
    const lampY = 212;

    // -------------------------------------------------------------------------
    // 1. BACK WALL: Deep Walnut & Plum Wainscoting (calm dark resting mass!)
    // -------------------------------------------------------------------------
    for (let y = 0; y < H; y++) {
      for (let x = 0; x < W; x++) {
        // Warm glow on the back wall from the banker's lamp & candle on the right
        const dLamp = Math.hypot((x - lampX) * 0.85, (y - lampY) * 0.9);
        const b = bayer(x, y);
        let col: string = PAL.bg;
        if (dLamp < 95 + b * 36) col = PAL.wood4;
        else if (dLamp < 175 + b * 48) col = PAL.shadowWarm;
        else if (dLamp < 270 + b * 55) col = PAL.outline;
        else col = PAL.bg;
        px.set(x, y, col);
      }
    }

    // Subtle recessed wall paneling frames (architectural depth, very low contrast so it rests!)
    const drawWallPanel = (x0: number, y0: number, w: number, h: number) => {
      px.rect(x0, y0, w, h, PAL.bg, false);
      px.hSpan(y0 + 1, x0 + 1, x0 + w - 2, PAL.plumDark);
      px.vSpan(x0 + 1, y0 + 1, y0 + h - 2, PAL.plumDark);
      px.hSpan(y0 + h - 2, x0 + 2, x0 + w - 2, PAL.shadowWarm);
      px.vSpan(x0 + w - 2, y0 + 2, y0 + h - 2, PAL.shadowWarm);
    };
    // Upper molding panels
    drawWallPanel(170, 16, 200, 198);
    drawWallPanel(384, 16, 176, 198);
    // Chair rail molding at y=224
    px.hSpan(222, 145, W - 1, PAL.plumDark);
    px.hSpan(223, 145, W - 1, PAL.wood4);
    px.hSpan(224, 145, W - 1, PAL.shadowWarm);
    px.hSpan(225, 145, W - 1, PAL.bg);
    // Lower wainscoting panels
    drawWallPanel(170, 234, 196, 114);
    drawWallPanel(384, 234, 176, 114);

    // -------------------------------------------------------------------------
    // 2. LEFT: GOTHIC MOONLIT ARCHED WINDOW (Cool Counterpoint — Rule I2!)
    // -------------------------------------------------------------------------
    const winX0 = 20;
    const winX1 = 136;
    const winCX = 78;
    const winArchY = 104;
    const winBotY = 278;

    const inGothicWindow = (x: number, y: number): boolean => {
      if (x < winX0 || x > winX1 || y < 22 || y > winBotY) return false;
      if (y >= winArchY) return true;
      // Pointed Gothic arch curve
      const dy = winArchY - y;
      const t = dy / (winArchY - 22);
      const halfW = (winX1 - winX0) / 2 * Math.sqrt(Math.max(0, 1 - t * t * 0.92));
      return Math.abs(x - winCX) <= halfW;
    };

    // Stone window recess bevel
    for (let y = 16; y <= winBotY + 8; y++) {
      for (let x = winX0 - 8; x <= winX1 + 8; x++) {
        if (!inGothicWindow(x, y) && inGothicWindow(x + 4, y + 3)) {
          px.set(x, y, PAL.nightMid);
        } else if (!inGothicWindow(x, y) && inGothicWindow(x - 4, y - 2)) {
          px.set(x, y, PAL.bg);
        }
      }
    }

    // Night sky, luminous moon, drifting clouds, and medieval village rooftops inside window
    for (let y = 22; y <= winBotY; y++) {
      for (let x = winX0; x <= winX1; x++) {
        if (!inGothicWindow(x, y)) continue;
        const b = bayer(x, y);
        // Sky gradient (lighter misty blue near moon & horizon)
        const dMoon = Math.hypot(x - 74, y - 82);
        let col: string = PAL.nightSky;
        if (dMoon < 24) col = PAL.cream;
        else if (dMoon < 28 + b * 6) col = PAL.cool1;
        else if (dMoon < 52 + b * 14) col = PAL.nightLit;
        else if (y > 165 + b * 24) col = PAL.nightMid;
        else col = PAL.nightSky;

        // Subtle drifting night cloud bands
        if (y >= 112 && y <= 130 && Math.sin(x * 0.08) * 5 + 121 > y && dMoon > 26) {
          col = PAL.nightLit;
        }
        px.set(x, y, col);
      }
    }

    // Distant medieval village rooftops & church spire silhouette inside window
    const rooftops: [number, number][] = [
      [18, 278], [18, 206], [42, 174], [64, 204], [64, 224],
      [78, 224], [84, 152], [90, 224], // church spire!
      [102, 224], [116, 186], [140, 212], [140, 278],
    ];
    const roofTmp = new PixelCanvas(W, H, 1);
    roofTmp.fillPolygon(rooftops, PAL.nightSky);
    for (let y = 148; y <= winBotY; y++) {
      for (let x = winX0; x <= winX1; x++) {
        if (inGothicWindow(x, y) && roofTmp.get(x, y)) {
          px.set(x, y, y > 230 ? PAL.bg : PAL.nightSky);
        }
      }
    }
    // Two tiny warm amber lit village windows in the distance ("there's a world outside!")
    px.rect(38, 214, 5, 7, PAL.gold2, true);
    px.rect(39, 215, 3, 5, PAL.gold1, true);
    px.rect(112, 220, 4, 6, PAL.gold2, true);

    // Gothic leaded-glass stone mullions & tracery bars
    for (let y = 22; y <= winBotY; y++) {
      for (let x = winX0; x <= winX1; x++) {
        if (!inGothicWindow(x, y)) continue;
        const isVert = Math.abs(x - winCX) <= 2 || Math.abs(x - 49) <= 1 || Math.abs(x - 107) <= 1;
        const isHoriz = y === 138 || y === 139 || y === 194 || y === 195 || y === 242 || y === 243;
        if (isVert || isHoriz) {
          px.set(x, y, PAL.bg);
          if (x === winCX + 3 || y === 140 || y === 196) px.set(x, y, PAL.nightLit);
        }
      }
    }
    // Stone windowsill catching cool blue moonlight
    px.rect(14, winBotY, 130, 12, PAL.nightMid, true);
    px.hSpan(winBotY, 14, 143, PAL.cool2);
    px.hSpan(winBotY + 1, 16, 140, PAL.cool1);
    px.hSpan(winBotY + 10, 14, 143, PAL.bg);
    px.hSpan(winBotY + 11, 14, 143, PAL.bg);

    // -------------------------------------------------------------------------
    // 3. HEAVY CRIMSON VELVET DRAPES (framing left window & far right edge)
    // -------------------------------------------------------------------------
    const drawDrape = (leftSide: boolean) => {
      for (let y = 0; y < H; y++) {
        // Gentle curtain tie-back curve
        const sway = Math.round(Math.sin((y / H) * Math.PI) * 14);
        const width = leftSide ? 36 - sway * 0.5 : 52 - sway * 0.6;
        for (let i = 0; i < width; i++) {
          const x = leftSide ? i : W - 1 - i;
          // Vertical velvet pleat folds
          const fold = Math.sin(i * 0.42 + y * 0.012);
          let col: string = PAL.wax4;
          if (fold > 0.55) col = leftSide && i > width - 8 ? PAL.wax2 : PAL.wax3;
          else if (fold < -0.45) col = PAL.wax5;
          // Warm banker's lamp rim light on right curtain inner edge
          if (!leftSide && i > width - 5 && y > 130 && y < 290) col = PAL.wax2;
          // Cool moonlight grazing left curtain inner edge
          if (leftSide && i === Math.floor(width) - 1 && y > 40 && y < 280) col = PAL.plumMid;
          px.set(x, y, col);
        }
      }
    };
    drawDrape(true);
    drawDrape(false);

    // -------------------------------------------------------------------------
    // 4. BACK WALL RIGHT: GILDED OIL PORTRAIT OF BARON HOGSWORTH (x=408..536, y=30..186)
    // -------------------------------------------------------------------------
    const fX = 408;
    const fY = 30;
    const fW = 128;
    const fH = 152;

    // Frame drop shadow on wall
    px.rect(fX + 4, fY + 5, fW, fH, PAL.bg, true);
    // Ornate gilded baroque frame (multi-step gold bevel, zero cartoon black border)
    px.rect(fX, fY, fW, fH, PAL.gold4, true);
    px.rect(fX + 2, fY + 2, fW - 4, fH - 4, PAL.gold3, true);
    px.rect(fX + 4, fY + 4, fW - 8, fH - 8, PAL.gold2, true);
    px.rect(fX + 6, fY + 6, fW - 12, fH - 12, PAL.gold4, true);
    // Specular gold catchlights on frame edges facing the lamp (bottom-right & top-left)
    px.hSpan(fY + 3, fX + 4, fX + fW - 5, PAL.gold1);
    px.vSpan(fX + 3, fY + 4, fY + fH - 5, PAL.gold1);
    px.hSpan(fY + fH - 4, fX + 24, fX + fW - 4, PAL.gold1);
    px.vSpan(fX + fW - 4, fY + 30, fY + fH - 4, PAL.gold1);
    // Corner ornate gold bosses
    for (const [bx, by] of [
      [fX + 2, fY + 2], [fX + fW - 8, fY + 2],
      [fX + 2, fY + fH - 8], [fX + fW - 8, fY + fH - 8],
    ]) {
      px.rect(bx, by, 6, 6, PAL.gold2, true);
      px.rect(bx + 1, by + 1, 3, 3, PAL.gold1, true);
    }

    // Dark oil-painting canvas interior
    const cX = fX + 10;
    const cY = fY + 10;
    const cW = fW - 20;
    const cH = fH - 20;
    for (let y = cY; y < cY + cH; y++) {
      for (let x = cX; x < cX + cW; x++) {
        const d = Math.hypot((x - (cX + cW / 2)) * 1.1, y - (cY + 54));
        const b = bayer(x, y);
        let col: string = PAL.bg;
        if (d < 34 + b * 12) col = PAL.plumDark;
        else if (d < 56 + b * 14) col = PAL.shadowWarm;
        else col = PAL.bg;
        px.set(x, y, col);
      }
    }

    // Dignified Oil Portrait Bust of Baron Hogsworth (painterly chiaroscuro, zero cartoon eyes!)
    const pCX = cX + 54;
    // Broad tailored Victorian dark suit shoulders & burgundy waistcoat
    px.fillPolygon(
      [[pCX - 42, cY + cH], [pCX - 34, cY + 96], [pCX - 14, cY + 86], [pCX + 14, cY + 86], [pCX + 36, cY + 96], [pCX + 44, cY + cH]],
      PAL.bg
    );
    // Lit shoulder & suit lapel highlight
    px.fillPolygon([[pCX - 33, cY + 96], [pCX - 14, cY + 86], [pCX - 6, cY + cH], [pCX - 38, cY + cH]], PAL.outline);
    px.fillPolygon([[pCX + 14, cY + 86], [pCX + 34, cY + 96], [pCX + 38, cY + cH], [pCX + 8, cY + cH]], PAL.plumDark);
    // Burgundy waistcoat & gold watch chain
    px.fillPolygon([[pCX - 13, cY + 92], [pCX + 13, cY + 92], [pCX + 16, cY + cH], [pCX - 16, cY + cH]], PAL.wax4);
    px.fillPolygon([[pCX - 8, cY + 95], [pCX + 10, cY + 95], [pCX + 11, cY + cH], [pCX - 9, cY + cH]], PAL.wax3);
    // Crisp cream aristocratic high collar & crimson cravat
    px.fillPolygon([[pCX - 13, cY + 84], [pCX + 13, cY + 84], [pCX + 7, cY + 98], [pCX - 7, cY + 98]], PAL.paper1);
    px.fillPolygon([[pCX - 6, cY + 90], [pCX + 6, cY + 90], [pCX + 4, cY + 110], [pCX - 4, cY + 110]], PAL.wax2);
    px.rect(pCX - 1, cY + 94, 3, 3, PAL.gold1, true); // gold cravat pin!
    // Gold pocket watch chain curve
    for (let dx = -12; dx <= 12; dx++) {
      const cy = cY + 116 + Math.round((dx * dx) * 0.045);
      px.set(pCX + dx, cy, dx % 2 === 0 ? PAL.gold2 : PAL.gold3);
    }

    // Sculpted Painterly Aristocratic Boar Head (Rembrandt side-lit oil portrait!)
    // Ears
    px.fillPolygon([[pCX - 26, cY + 42], [pCX - 32, cY + 26], [pCX - 12, cY + 32]], PAL.boar3);
    px.fillPolygon([[pCX - 24, cY + 38], [pCX - 28, cY + 29], [pCX - 15, cY + 34]], PAL.boar2);
    px.fillPolygon([[pCX + 12, cY + 32], [pCX + 30, cY + 25], [pCX + 25, cY + 42]], PAL.boar2);
    px.fillPolygon([[pCX + 15, cY + 34], [pCX + 26, cY + 29], [pCX + 22, cY + 39]], PAL.boar1);
    // Heavy jowls & cranium (chiaroscuro: lit right side from lamp, shaded left side)
    fillEllipse(px, pCX, cY + 58, 24, 27, PAL.boar3);
    fillEllipse(px, pCX + 3, cY + 56, 20, 24, PAL.boar2);
    fillEllipse(px, pCX + 7, cY + 52, 13, 16, PAL.boar1);
    // Sleek silver-gray combed aristocrat hair tuft on crown
    fillEllipse(px, pCX, cY + 31, 13, 5, PAL.iron3);
    fillEllipse(px, pCX + 3, cY + 30, 9, 3, PAL.iron2);
    px.hSpan(cY + 29, pCX, pCX + 7, PAL.iron1);
    // Heavy stern brow ridge casting shadow over narrow commanding eyes (ZERO cartoon circles!)
    px.hSpan(cY + 46, pCX - 14, pCX - 3, PAL.shadowWarm);
    px.hSpan(cY + 47, pCX - 13, pCX - 4, PAL.bg);
    px.set(pCX - 8, cY + 48, PAL.boar1); // tiny glint under shadow
    px.hSpan(cY + 46, pCX + 3, pCX + 15, PAL.shadowWarm);
    px.hSpan(cY + 47, pCX + 4, pCX + 14, PAL.bg);
    px.set(pCX + 9, cY + 48, PAL.cream); // monocle eye glint!
    // Gleaming gold monocle rim + thin gold chain hanging down cheek
    fillEllipse(px, pCX + 9, cY + 49, 6, 5, PAL.gold2);
    fillEllipse(px, pCX + 9, cY + 49, 4, 3, PAL.cool3);
    px.set(pCX + 8, cY + 48, PAL.cool1);
    px.set(pCX + 11, cY + 48, PAL.cream);
    for (let k = 0; k < 22; k++) {
      px.set(pCX + 15 + Math.floor(k * 0.12), cY + 52 + k, k % 2 === 0 ? PAL.gold2 : PAL.gold3);
    }
    // Sculpted boar snout + nostrils + stern downturned mouth
    fillEllipse(px, pCX - 1, cY + 62, 11, 7, PAL.boar3);
    fillEllipse(px, pCX, cY + 61, 10, 6, PAL.boar2);
    fillEllipse(px, pCX + 2, cY + 60, 7, 4, PAL.boar1);
    px.rect(pCX - 4, cY + 60, 2, 3, PAL.shadowWarm, true);
    px.rect(pCX + 2, cY + 60, 2, 3, PAL.shadowWarm, true);
    // Stern aristocratic frown
    px.hSpan(cY + 72, pCX - 8, pCX + 7, PAL.shadowWarm);
    px.set(pCX - 9, cY + 73, PAL.shadowWarm);
    px.set(pCX + 8, cY + 73, PAL.shadowWarm);
    // Subtle ivory tusk tips
    px.rect(pCX - 10, cY + 70, 2, 3, PAL.paper1, true);
    px.rect(pCX + 8, cY + 70, 2, 3, PAL.cream, true);

    // -------------------------------------------------------------------------
    // 5. FOREGROUND RIGHT: REAL POLISHED MAHOGANY EXECUTIVE DESK (y=266..359)
    //    Unmistakably a perspective desk in the room (slanted left edge + front apron!)
    // -------------------------------------------------------------------------
    const deskTopPts: [number, number][] = [
      [368, 266],
      [639, 266],
      [639, 359],
      [402, 359],
    ];
    // Desk left vertical mahogany apron (proves it's a real 3D desk in perspective!)
    px.fillPolygon([[368, 266], [402, 359], [386, 359], [362, 278]], PAL.wood5);
    px.line(368, 266, 402, 359, PAL.wood3);
    px.line(362, 278, 386, 359, PAL.bg);

    // Polished mahogany desktop surface with warm radial glow from the banker's lamp & candle!
    const deskMask = new PixelCanvas(W, H, 1);
    deskMask.fillPolygon(deskTopPts, PAL.wood3);
    for (let y = 266; y < H; y++) {
      for (let x = 368; x < W; x++) {
        if (!deskMask.get(x, y)) continue;
        const dLamp = Math.hypot((x - 548) * 0.72, (y - 286) * 1.15);
        const dCandle = Math.hypot((x - 504) * 0.9, (y - 278) * 1.2);
        const d = Math.min(dLamp, dCandle * 1.15);
        const b = bayer(x, y);
        const grain = hash2d(Math.floor(x / 10), y, 404);
        const val = 1 - d / 195 + (b - 0.5) * 0.16 + (grain - 0.5) * 0.06;

        let col: string = PAL.wood5;
        if (y === 266) col = val > 0.45 ? PAL.wood1 : PAL.wood3; // polished back rim catchlight
        else if (val > 0.74) col = PAL.wood1;
        else if (val > 0.46) col = PAL.wood2;
        else if (val > 0.22) col = PAL.wood3;
        else if (val > 0.02) col = PAL.wood4;
        else col = PAL.wood5;

        px.set(x, y, col);
      }
    }

    // -------------------------------------------------------------------------
    // 6. CURATED DESK PROPS (User's Favorites: Candle, Crystal Inkwell, Magnifier + Lamp & Ledger)
    // -------------------------------------------------------------------------

    // 6A. Glowing Brass Banker's Lamp (back-right of desk, x=558, y=184..284)
    // Shadow
    fillEllipse(px, 566, 286, 24, 9, PAL.wood5);
    // Heavy tiered brass base
    drawCylinder(px, 560, 276, 20, 7, 5, [PAL.cream, PAL.gold1, PAL.gold2, PAL.gold3, PAL.gold4], PAL.gold2);
    drawCylinder(px, 560, 270, 12, 4, 6, [PAL.cream, PAL.gold1, PAL.gold2, PAL.gold3, PAL.gold4], PAL.gold1);
    // Curved brass stem
    px.rect(558, 224, 5, 46, PAL.gold3, true);
    px.vSpan(558, 224, 269, PAL.gold1);
    px.vSpan(559, 224, 269, PAL.cream);
    px.vSpan(562, 224, 269, PAL.gold4);
    // Warm glowing amber-gold banker's lamp shade (angled trapezoidal cowl)
    // Luminous bulb glow underneath shade
    fillEllipse(px, 558, 228, 26, 9, PAL.gold1);
    fillEllipse(px, 558, 227, 18, 6, PAL.cream);
    // Brass cowl hood
    px.fillPolygon([[532, 204], [588, 204], [596, 224], [524, 224]], PAL.gold2);
    px.fillPolygon([[534, 205], [574, 205], [578, 221], [528, 221]], PAL.gold1);
    px.hSpan(204, 532, 588, PAL.cream);
    px.hSpan(205, 532, 588, PAL.cream);
    px.hSpan(223, 524, 596, PAL.gold3);
    px.hSpan(224, 524, 596, PAL.gold4);
    // Side brass hinge pin
    px.rect(592, 211, 10, 3, PAL.gold2, true);
    px.set(594, 211, PAL.cream);

    // 6B. Brass Chamber Candlestick & Glowing Candle (x=504, y=236..282 — User's favorite!)
    fillEllipse(px, 508, 282, 18, 7, PAL.wood5);
    drawCylinder(px, 504, 276, 15, 6, 3, [PAL.cream, PAL.gold1, PAL.gold2, PAL.gold3, PAL.gold4], PAL.gold2);
    fillEllipse(px, 504, 276, 11, 4, PAL.gold3);
    // Candle pillar
    drawCylinder(px, 504, 254, 5, 2, 22, [PAL.cream, PAL.cream, PAL.paper1, PAL.paper2, PAL.paper4], PAL.paper1);
    // Wax drips
    px.rect(501, 256, 2, 8, PAL.cream, true);
    px.rect(505, 257, 2, 11, PAL.cream, true);
    // Wick & sculpted flame
    px.vSpan(504, 250, 253, PAL.shadowWarm);
    px.fillPolygon([[504, 237], [508, 245], [507, 250], [501, 250], [500, 245]], PAL.wax1);
    px.fillPolygon([[504, 241], [506, 246], [505, 250], [503, 250], [502, 246]], PAL.gold1);
    px.rect(503, 246, 2, 3, PAL.cream, true);

    // 6C. Faceted Cut-Glass Crystal Inkwell (x=442, y=252..282 — User's favorite, NO quill!)
    fillEllipse(px, 446, 282, 16, 6, PAL.wood5);
    px.fillPolygon([[432, 264], [456, 264], [459, 278], [453, 283], [435, 283], [429, 278]], PAL.iron4);
    px.fillPolygon([[432, 264], [440, 267], [438, 282], [430, 278]], PAL.iron1);
    px.fillPolygon([[440, 267], [450, 267], [452, 282], [438, 282]], PAL.iron3);
    px.fillPolygon([[439, 272], [451, 272], [452, 281], [438, 281]], PAL.bg);
    px.hSpan(272, 440, 450, PAL.cool2);
    px.vSpan(434, 267, 279, PAL.cream);
    fillEllipse(px, 444, 264, 12, 5, PAL.iron2);
    drawCylinder(px, 444, 257, 6, 3, 6, [PAL.cream, PAL.gold1, PAL.gold2, PAL.gold3, PAL.gold4], PAL.gold2);
    fillEllipse(px, 444, 257, 4, 2, PAL.bg);

    // 6D. Brass Magnifying Glass (x=462..516, y=294..324 — User's favorite!)
    fillEllipse(px, 480, 312, 18, 9, PAL.wood5);
    // Handle angling toward bottom-left
    for (let i = 0; i < 20; i++) {
      const hx = 466 - i;
      const hy = 313 + Math.round(i * 0.55);
      const isBrass = i < 4 || i > 16;
      px.circle(hx, hy, 2, isBrass ? PAL.gold4 : PAL.wood5, true);
      px.set(hx, hy - 1, isBrass ? PAL.gold1 : PAL.wood2);
    }
    drawCylinder(px, 480, 304, 16, 9, 4, [PAL.cream, PAL.gold1, PAL.gold2, PAL.gold3, PAL.gold4], PAL.gold2);
    fillEllipse(px, 480, 304, 12, 6, PAL.cool3);
    fillEllipse(px, 479, 303, 10, 5, PAL.cool2);
    fillEllipse(px, 477, 302, 6, 3, PAL.cool1);
    px.line(472, 300, 477, 298, PAL.cream);

    // 6E. Heavy Leather-Bound Ledger (bottom-right, x=512..624, y=294..352)
    px.fillPolygon([[516, 304], [616, 296], [626, 344], [526, 354]], PAL.wood5);
    const bTL: [number, number] = [514, 300];
    const bTR: [number, number] = [608, 292];
    const bBR: [number, number] = [620, 332];
    const bBL: [number, number] = [524, 342];
    // Cream page thickness along front-left and bottom
    px.fillPolygon([bBL, bBR, [bBR[0], bBR[1] + 10], [bBL[0], bBL[1] + 10]], PAL.paper2);
    for (let r = 2; r < 10; r += 2) {
      px.line(bBL[0] + 1, bBL[1] + r, bBR[0] - 1, bBR[1] + r, PAL.paper1);
    }
    px.line(bBL[0], bBL[1] + 10, bBR[0], bBR[1] + 10, PAL.wax5);
    // Leather cover
    px.fillPolygon([bTL, bTR, bBR, bBL], PAL.wax4);
    px.fillPolygon([[518, 302], [604, 295], [614, 329], [527, 338]], PAL.wax3);
    px.line(bTL[0], bTL[1], bTR[0], bTR[1], PAL.wax2);
    px.line(524, 306, 598, 300, PAL.gold2);
    px.line(598, 300, 606, 326, PAL.gold3);
    px.line(606, 326, 532, 333, PAL.gold3);
    px.line(532, 333, 524, 306, PAL.gold1);

    // 6F. Executive Rubber Stamp beside lamp (x=592..628, y=250..294)
    fillEllipse(px, 610, 292, 16, 6, PAL.wood5);
    px.rect(596, 286, 28, 5, PAL.wax3, true);
    px.rect(596, 279, 28, 7, PAL.wood3, true);
    px.hSpan(279, 596, 623, PAL.wood1);
    drawCylinder(px, 610, 270, 5, 2, 9, [PAL.cream, PAL.gold1, PAL.gold2, PAL.gold3, PAL.gold4], PAL.gold2);
    px.circle(610, 261, 8, PAL.wood5, true);
    px.circle(609, 260, 7, PAL.wood3, true);
    px.circle(607, 258, 4, PAL.wood2, true);
    px.set(606, 257, PAL.wood1);

    px.render(ctx);
  },
});
