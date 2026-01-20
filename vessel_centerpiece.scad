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
//   - Logo: Embossed on side, 0.6mm, draft 15-20
// ============================================

use <candle_molds.scad>

// === VESSEL PARAMETERS ===
OUTER_DIAMETER = 140;     // mm
HEIGHT = 95;              // mm
WALL_THICKNESS = 8;       // mm
BOTTOM_THICKNESS = 10;    // mm

// === LOGO PARAMETERS ===
LOGO_WIDTH = 100;         // mm (~70% of diameter)
LOGO_DEPTH = 0.6;         // mm (per doc)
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
