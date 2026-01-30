// ============================================
// Refill Large (Centerpiece) - Candle Mold Master
// ============================================
// Solid cylinder for silicone mold making
//
// Dimensions: Ø 120 mm × H 75 mm
// Bottom fillet: 3 mm
// Centering dimple on top
//
// PRINT SETTINGS:
// - Layer height: 0.08-0.10 mm (High Quality)
// - Perimeters: 4+ (for aggressive sanding)
// - Infill: 15% Gyroid
// - Ironing: ON (critical for smooth top)
// - Seam: Aligned (for easy cleanup)
// - Supports: NONE
// - Cooling: Maximum
//
// Goal: Glass-smooth finish for mold making

include <BOSL2/std.scad>

$fn = 100;  // High resolution for smooth curves

// Parameters
diameter = 120;
height = 75;
bottom_fillet = 3;
dimple_diameter = 5;
dimple_depth = 2;

// Render
difference() {
    cyl(
        d = diameter,
        h = height,
        rounding1 = bottom_fillet,
        rounding2 = 0,
        anchor = BOTTOM
    );

    translate([0, 0, height])
        cyl(
            d1 = dimple_diameter,
            d2 = dimple_diameter * 0.3,
            h = dimple_depth + 0.1,
            anchor = TOP
        );
}
