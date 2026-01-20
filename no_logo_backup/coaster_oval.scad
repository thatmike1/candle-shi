// ============================================
// Model #4: The Oval Tray
// ============================================
// Positive model for silicone mold making
// Final product: Concrete tray for Signature candle (85mm)
//                + space for matches/snuffer
//
// Specs from doc:
//   - Shape: Pill/Stadium (rectangle with semicircle ends)
//   - Length: 220mm (use 210mm if printer bed too small)
//   - Width: 110mm
//   - Height: 18mm
//   - Inner walls: min 5 deg draft
//   - Logo: Debossed on bottom, ~40mm wide, MIRRORED (to add later)
//
// NOTE: For Bambu A1 Mini (180x180 bed), place diagonally!
//       Diagonal of 180x180 = ~254mm, so 220mm fits on angle.
// ============================================

use <candle_molds.scad>

// === ADJUSTABLE PARAMETERS ===
LENGTH = 220;               // mm (reduce to 210 if needed)
WIDTH = 110;                // mm
HEIGHT = 18;                // mm
WALL_THICKNESS = 8;         // mm
BOTTOM_THICKNESS = 8;       // mm
DRAFT_ANGLE = 5;            // degrees (min per doc)

// === RENDER THE MODEL ===
pill_tray(
    length = LENGTH,
    width = WIDTH,
    height = HEIGHT,
    wall_thickness = WALL_THICKNESS,
    bottom_thickness = BOTTOM_THICKNESS,
    draft_angle = DRAFT_ANGLE
);
