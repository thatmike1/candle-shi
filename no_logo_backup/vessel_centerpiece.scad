// ============================================
// Model #2: Centerpiece (Large Bowl)
// ============================================
// Positive model for silicone mold making
// Final product: Large concrete candle holder
//
// Specs from doc:
//   - Outer diameter: 140mm
//   - Height: 95mm
//   - Wall thickness: 8mm (thick walls, min 3 perimeters)
//   - Bottom thickness: 10mm
//   - Logo: Embossed on side, 0.6mm, draft 15-20 (to add later)
// ============================================

use <candle_molds.scad>

// === ADJUSTABLE PARAMETERS ===
OUTER_DIAMETER = 140;     // mm
HEIGHT = 95;              // mm
WALL_THICKNESS = 8;       // mm
BOTTOM_THICKNESS = 10;    // mm

// === RENDER THE MODEL ===
hollow_vessel(
    outer_diameter = OUTER_DIAMETER,
    height = HEIGHT,
    wall_thickness = WALL_THICKNESS,
    bottom_thickness = BOTTOM_THICKNESS
);
