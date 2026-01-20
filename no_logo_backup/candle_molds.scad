// ============================================
// Candle Mold Module Library
// ============================================
// Reusable parametric modules for candle vessel molds
// All dimensions in millimeters

$fn = 100;  // Smoothness for curved surfaces

// ============================================
// MODULE: hollow_vessel
// ============================================
// Creates a hollow cylinder vessel (for Models #1 and #2)
// This is a POSITIVE model for silicone mold making
//
// Parameters:
//   outer_diameter  - External diameter of the vessel
//   height          - Total height of the vessel
//   wall_thickness  - Thickness of the side walls
//   bottom_thickness - Thickness of the bottom
//
module hollow_vessel(
    outer_diameter,
    height,
    wall_thickness,
    bottom_thickness
) {
    inner_diameter = outer_diameter - (2 * wall_thickness);
    inner_height = height - bottom_thickness;

    difference() {
        // Outer cylinder (solid)
        cylinder(d=outer_diameter, h=height);

        // Inner cavity (subtracted)
        translate([0, 0, bottom_thickness])
            cylinder(d=inner_diameter, h=inner_height + 0.1);  // +0.1 ensures clean boolean
    }
}

// ============================================
// MODULE: tapered_coaster
// ============================================
// Creates a coaster/dish with draft angles on inner walls
// Used for Models #3 (round) and base for #4 (oval)
//
// The inner walls taper outward (wider at top) so concrete
// can release from the silicone mold without vacuum lock.
//
// Parameters:
//   outer_diameter    - External diameter
//   inner_diameter    - Internal diameter at BOTTOM (where candle sits)
//   height            - Total height of coaster
//   bottom_thickness  - Thickness of the base
//   draft_angle       - Angle in degrees for inner wall taper (5-10 typical)
//
module tapered_coaster(
    outer_diameter,
    inner_diameter,
    height,
    bottom_thickness,
    draft_angle = 7
) {
    cavity_depth = height - bottom_thickness;

    // Calculate top inner diameter based on draft angle
    // tan(angle) = opposite/adjacent = radius_increase/height
    radius_increase = cavity_depth * tan(draft_angle);
    inner_diameter_top = inner_diameter + (2 * radius_increase);

    difference() {
        // Outer cylinder (straight walls - silicone is flexible)
        cylinder(d=outer_diameter, h=height);

        // Inner cavity - tapered (truncated cone)
        // r1 = bottom radius, r2 = top radius
        translate([0, 0, bottom_thickness])
            cylinder(
                r1 = inner_diameter / 2,
                r2 = inner_diameter_top / 2,
                h = cavity_depth + 0.1
            );
    }
}

// ============================================
// MODULE: pill_tray
// ============================================
// Creates a pill/stadium shaped tray with tapered inner walls
// Used for Model #4 (oval tray)
//
// Pill shape = rectangle with semicircles on ends
// Created using hull() of two cylinders
//
// Parameters:
//   length            - Total length (long axis)
//   width             - Total width (short axis, also diameter of end caps)
//   height            - Total height of tray
//   wall_thickness    - Thickness of walls
//   bottom_thickness  - Thickness of base
//   draft_angle       - Angle in degrees for inner wall taper
//
module pill_tray(
    length,
    width,
    height,
    wall_thickness,
    bottom_thickness,
    draft_angle = 5
) {
    cavity_depth = height - bottom_thickness;

    // Inner dimensions at bottom
    inner_length = length - (2 * wall_thickness);
    inner_width = width - (2 * wall_thickness);

    // Calculate taper for top of cavity
    taper = cavity_depth * tan(draft_angle);
    inner_length_top = inner_length + (2 * taper);
    inner_width_top = inner_width + (2 * taper);

    // Distance between cylinder centers for pill shape
    // (length minus one full width, since each end is a semicircle)
    outer_spacing = length - width;
    inner_spacing = inner_length - inner_width;
    inner_spacing_top = inner_length_top - inner_width_top;

    difference() {
        // Outer pill shape (solid)
        hull() {
            translate([-outer_spacing/2, 0, 0])
                cylinder(d=width, h=height);
            translate([outer_spacing/2, 0, 0])
                cylinder(d=width, h=height);
        }

        // Inner cavity - tapered pill shape
        translate([0, 0, bottom_thickness]) {
            hull() {
                translate([-inner_spacing/2, 0, 0])
                    cylinder(r1=inner_width/2, r2=inner_width_top/2, h=cavity_depth + 0.1);
                translate([inner_spacing/2, 0, 0])
                    cylinder(r1=inner_width/2, r2=inner_width_top/2, h=cavity_depth + 0.1);
            }
        }
    }
}
