// ============================================
// Model #1: Small Candle Vessel
// ============================================
// Positive model for silicone mold making
// Final product: Concrete candle holder
// ============================================

use <candle_molds.scad>

// ╔════════════════════════════════════════════╗
// ║  TWEAK THESE VALUES TO CUSTOMIZE MODEL     ║
// ╚════════════════════════════════════════════╝

// --- VESSEL DIMENSIONS ---
OUTER_DIAMETER = 84;      // mm (doc: 84-85mm)
HEIGHT = 85;              // mm
WALL_THICKNESS = 8;       // mm
BOTTOM_THICKNESS = 10;    // mm (doc: 10-12mm)

// --- LOGO SETTINGS ---
LOGO_ENABLED = true;      // true = show logo, false = no logo
LOGO_EMBOSS = false;      // true = raised logo, false = cut-in logo
LOGO_WIDTH = 60;          // mm (arc length on surface)
LOGO_DEPTH = 1.0;         // mm (doc: 0.5-0.6mm, increase to see better)
LOGO_Z_POSITION = HEIGHT / 2;  // mm from bottom (centered by default)

// ╔════════════════════════════════════════════╗
// ║  DON'T EDIT BELOW UNLESS YOU KNOW OPENSCAD ║
// ╚════════════════════════════════════════════╝

if (LOGO_ENABLED) {
    if (LOGO_EMBOSS) {
        // Embossed (raised) logo
        union() {
            color("gold")
            hollow_vessel(OUTER_DIAMETER, HEIGHT, WALL_THICKNESS, BOTTOM_THICKNESS);

            color("darkred")
            logo_emboss_cylinder(OUTER_DIAMETER, LOGO_WIDTH, LOGO_DEPTH, LOGO_Z_POSITION);
        }
    } else {
        // Debossed (cut-in) logo
        difference() {
            color("gold")
            hollow_vessel(OUTER_DIAMETER, HEIGHT, WALL_THICKNESS, BOTTOM_THICKNESS);

            color("darkred")
            logo_deboss_cylinder(OUTER_DIAMETER, LOGO_WIDTH, LOGO_DEPTH, LOGO_Z_POSITION);
        }
    }
} else {
    // No logo
    color("gold")
    hollow_vessel(OUTER_DIAMETER, HEIGHT, WALL_THICKNESS, BOTTOM_THICKNESS);
}
