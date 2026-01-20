// ============================================
// Model #3: The Grand Base (Round Coaster)
// ============================================
// Positive model for silicone mold making
// Final product: Concrete coaster for 14cm candle
// ============================================

use <candle_molds.scad>

// ╔════════════════════════════════════════════╗
// ║  TWEAK THESE VALUES TO CUSTOMIZE MODEL     ║
// ╚════════════════════════════════════════════╝

// --- COASTER DIMENSIONS ---
OUTER_DIAMETER = 160;       // mm
INNER_DIAMETER = 144;       // mm (candle is 140mm + 2mm clearance each side)
HEIGHT = 20;                // mm (total height)
BOTTOM_THICKNESS = 8;       // mm
DRAFT_ANGLE = 7;            // degrees (doc: 5-10, for mold release)

// --- LOGO SETTINGS ---
LOGO_ENABLED = true;        // true = show logo, false = no logo
LOGO_WIDTH = 100;           // mm (must fit inside inner diameter)
LOGO_DEPTH = 0.4;           // mm (doc: 0.4mm)
LOGO_MIRRORED = true;       // true for mold process (logo reads correct on concrete)

// ╔════════════════════════════════════════════╗
// ║  DON'T EDIT BELOW UNLESS YOU KNOW OPENSCAD ║
// ╚════════════════════════════════════════════╝

if (LOGO_ENABLED) {
    difference() {
        color("gold")
        tapered_coaster(OUTER_DIAMETER, INNER_DIAMETER, HEIGHT, BOTTOM_THICKNESS, DRAFT_ANGLE);

        color("darkred")
        logo_deboss_flat(LOGO_WIDTH, LOGO_DEPTH, LOGO_MIRRORED, -0.05);
    }
} else {
    color("gold")
    tapered_coaster(OUTER_DIAMETER, INNER_DIAMETER, HEIGHT, BOTTOM_THICKNESS, DRAFT_ANGLE);
}
