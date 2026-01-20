// ============================================
// Model #1: Small Candle Vessel
// ============================================
// Positive model for silicone mold making
// Final product: Concrete candle holder
//
// Specs from doc:
//   - Outer diameter: 84mm
//   - Height: 85mm
//   - Wall thickness: 8mm
//   - Bottom thickness: 10mm
//   - Logo: To be added later
// ============================================

use <candle_molds.scad>

// === ADJUSTABLE PARAMETERS ===
OUTER_DIAMETER = 84;      // mm (can be 85 if preferred)
HEIGHT = 85;              // mm
WALL_THICKNESS = 8;       // mm
BOTTOM_THICKNESS = 10;    // mm (range: 10-12mm per doc)

// === RENDER THE MODEL ===
hollow_vessel(
    outer_diameter = OUTER_DIAMETER,
    height = HEIGHT,
    wall_thickness = WALL_THICKNESS,
    bottom_thickness = BOTTOM_THICKNESS
);
