// ============================================
// Model #4: The Oval Tray
// ============================================
// Positive model for silicone mold making
// Final product: Concrete tray for Signature candle (85mm)
//                + space for matches/snuffer
//
// NOTE: For Bambu A1 Mini (180x180 bed), place diagonally!
//       Diagonal = ~254mm, so 220mm fits on angle.
// ============================================

use <candle_molds.scad>

// ╔════════════════════════════════════════════╗
// ║  TWEAK THESE VALUES TO CUSTOMIZE MODEL     ║
// ╚════════════════════════════════════════════╝

// --- TRAY DIMENSIONS ---
LENGTH = 220;               // mm (reduce to 210 if doesn't fit printer)
WIDTH = 110;                // mm
HEIGHT = 18;                // mm
WALL_THICKNESS = 8;         // mm
BOTTOM_THICKNESS = 8;       // mm
DRAFT_ANGLE = 5;            // degrees (min 5 for mold release)

// --- LOGO SETTINGS ---
LOGO_ENABLED = true;        // true = show logo, false = no logo
LOGO_WIDTH = 70;            // mm (doc: ~40mm, increased for visibility)
LOGO_DEPTH = 0.4;           // mm
LOGO_MIRRORED = true;       // true for mold process (logo reads correct on concrete)

// ╔════════════════════════════════════════════╗
// ║  DON'T EDIT BELOW UNLESS YOU KNOW OPENSCAD ║
// ╚════════════════════════════════════════════╝

if (LOGO_ENABLED) {
    difference() {
        color("gold")
        pill_tray(LENGTH, WIDTH, HEIGHT, WALL_THICKNESS, BOTTOM_THICKNESS, DRAFT_ANGLE);

        color("darkred")
        logo_deboss_flat(LOGO_WIDTH, LOGO_DEPTH, LOGO_MIRRORED, -0.05);
    }
} else {
    color("gold")
    pill_tray(LENGTH, WIDTH, HEIGHT, WALL_THICKNESS, BOTTOM_THICKNESS, DRAFT_ANGLE);
}
