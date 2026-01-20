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
//   - Logo: Embossed on side, 0.5-0.6mm depth, 10-15 deg draft
// ============================================

use <candle_molds.scad>

// === VESSEL PARAMETERS ===
OUTER_DIAMETER = 84;      // mm (can be 85 if preferred)
HEIGHT = 85;              // mm
WALL_THICKNESS = 8;       // mm
BOTTOM_THICKNESS = 10;    // mm (range: 10-12mm per doc)

// === LOGO PARAMETERS ===
LOGO_WIDTH = 60;          // mm (~70% of diameter arc length)
LOGO_DEPTH = 0.6;         // mm (doc: 0.5-0.6mm)
LOGO_Z_POSITION = HEIGHT / 2;  // vertically centered

// === RENDER THE MODEL ===
union() {
    // Base vessel
    color("gold")
    hollow_vessel(
        outer_diameter = OUTER_DIAMETER,
        height = HEIGHT,
        wall_thickness = WALL_THICKNESS,
        bottom_thickness = BOTTOM_THICKNESS
    );

    // Embossed logo on side (BOSL2 curved projection)
    color("darkred")
    logo_emboss_cylinder(
        cylinder_diameter = OUTER_DIAMETER,
        logo_width = LOGO_WIDTH,
        depth = LOGO_DEPTH,
        z_position = LOGO_Z_POSITION
    );
}
