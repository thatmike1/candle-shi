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
//   - Logo: Debossed on bottom, ~40mm wide, MIRRORED
//
// NOTE: For Bambu A1 Mini (180x180 bed), place diagonally!
//       Diagonal of 180x180 = ~254mm, so 220mm fits on angle.
// ============================================

use <candle_molds.scad>

// === TRAY PARAMETERS ===
LENGTH = 220;               // mm (reduce to 210 if needed)
WIDTH = 110;                // mm
HEIGHT = 18;                // mm
WALL_THICKNESS = 8;         // mm
BOTTOM_THICKNESS = 8;       // mm
DRAFT_ANGLE = 5;            // degrees (min per doc)

// === LOGO PARAMETERS ===
LOGO_WIDTH = 70;            // mm (increased from doc's 40mm for visibility)
LOGO_DEPTH = 0.4;           // mm
LOGO_MIRRORED = true;       // Required for mold process

// === RENDER THE MODEL ===
difference() {
    // Base tray
    pill_tray(
        length = LENGTH,
        width = WIDTH,
        height = HEIGHT,
        wall_thickness = WALL_THICKNESS,
        bottom_thickness = BOTTOM_THICKNESS,
        draft_angle = DRAFT_ANGLE
    );

    // Debossed logo cut into bottom
    logo_deboss_flat(
        logo_width = LOGO_WIDTH,
        depth = LOGO_DEPTH,
        mirrored = LOGO_MIRRORED,
        z_offset = -0.05
    );
}
