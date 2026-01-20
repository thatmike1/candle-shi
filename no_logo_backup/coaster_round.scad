// ============================================
// Model #3: The Grand Base (Round Coaster)
// ============================================
// Positive model for silicone mold making
// Final product: Concrete coaster for 14cm candle
//
// Specs from doc:
//   - Inner diameter (bottom): 144mm (candle is 140mm + 2mm clearance each side)
//   - Outer diameter: 160mm (wall ~8mm)
//   - Total height: 20mm
//   - Bottom thickness: 8mm
//   - Inner walls: 95-100 deg (5-10 deg draft, opening outward)
//   - Logo: Debossed on bottom, 0.4mm, MIRRORED (to add later)
// ============================================

use <candle_molds.scad>

// === ADJUSTABLE PARAMETERS ===
OUTER_DIAMETER = 160;       // mm
INNER_DIAMETER = 144;       // mm (at bottom, where candle sits)
HEIGHT = 20;                // mm (total height)
BOTTOM_THICKNESS = 8;       // mm
DRAFT_ANGLE = 7;            // degrees (range: 5-10 per doc)

// === RENDER THE MODEL ===
tapered_coaster(
    outer_diameter = OUTER_DIAMETER,
    inner_diameter = INNER_DIAMETER,
    height = HEIGHT,
    bottom_thickness = BOTTOM_THICKNESS,
    draft_angle = DRAFT_ANGLE
);
