// ============================================
// Candle Mold Module Library
// ============================================
// Reusable parametric modules for candle vessel molds
// All dimensions in millimeters
//
// REQUIRES: BOSL2 library for curved logo projection
// Install: https://github.com/BelfrySCAD/BOSL2
// Put in: Documents/OpenSCAD/libraries/BOSL2/

include <BOSL2/std.scad>

$fn = 10;  // Reduced for faster rendering (increase to 100 for final export)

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

// ============================================
// LOGO MODULES
// ============================================
// SVG file: lucera_razitko.svg
// Original dimensions: 1644.35 x 410.945 units (4:1 aspect ratio)

// Logo dimensions for scaling
LOGO_ORIGINAL_WIDTH = 1644.35;
LOGO_ORIGINAL_HEIGHT = 410.945;

// ============================================
// MODULE: logo_2d_scaled
// ============================================
// Imports and scales the logo SVG to desired width
// Centers the logo at origin
//
module logo_2d_scaled(target_width) {
    scale_factor = target_width / LOGO_ORIGINAL_WIDTH;

    // Empirical offsets: SVG content is not centered in viewBox
    // Adjusted based on test renders
    x_correction = target_width * 0.33;
    y_correction = target_width * 0.09;  // Move up ~5.5mm at 60mm width

    translate([x_correction, y_correction])
        scale([scale_factor, scale_factor, 1])
            translate([-LOGO_ORIGINAL_WIDTH/2, -LOGO_ORIGINAL_HEIGHT/2])
                import("lucera_razitko.svg");
}

// ============================================
// MODULE: logo_emboss_cylinder_flat (OLD - kept for reference)
// ============================================
// Flat approximation - doesn't curve with cylinder
// Use logo_emboss_cylinder_curved instead for proper results
//
module logo_emboss_cylinder_flat(
    cylinder_diameter,
    logo_width,
    depth,
    z_position,
    draft_angle = 15
) {
    radius = cylinder_diameter / 2;
    scale_factor = 1 - (2 * depth * tan(draft_angle) / logo_width);

    translate([0, radius, z_position])
        rotate([90, 0, 0])
            linear_extrude(height=depth, scale=scale_factor)
                mirror([1, 0, 0])
                    logo_2d_scaled(logo_width);
}

// ============================================
// MODULE: logo_emboss_cylinder (BOSL2 version)
// ============================================
// Creates an embossed logo that curves around the cylinder surface
// REQUIRES: BOSL2 library installed in OpenSCAD libraries folder
//
// Parameters:
//   cylinder_diameter - Diameter of the cylinder to emboss onto
//   logo_width        - Desired width of the logo (arc length on surface)
//   depth             - How far the logo protrudes (0.5-0.6mm typical)
//   z_position        - Height on cylinder where logo center goes
//
module logo_emboss_cylinder(
    cylinder_diameter,
    logo_width,
    depth,
    z_position
) {
    radius = cylinder_diameter / 2;

    // Calculate the angle the logo spans on the cylinder
    // arc_length = radius * angle_in_radians
    // angle_in_degrees = (logo_width / radius) * (180 / PI)
    logo_angle = (logo_width / radius) * (180 / PI);

    // Position at correct height, rotate to front (+Y direction)
    translate([0, 0, z_position])
        rotate([0, 0, -90])  // Rotate so logo faces +Y
            cylindrical_extrude(or=radius + depth, ir=radius)
                logo_2d_scaled(logo_width);
}

// ============================================
// MODULE: logo_deboss_cylinder (BOSL2 version)
// ============================================
// Creates a debossed (cut-in) logo that curves around the cylinder surface
// Use with difference() to subtract from vessel
// REQUIRES: BOSL2 library installed in OpenSCAD libraries folder
//
// Parameters:
//   cylinder_diameter - Diameter of the cylinder to deboss into
//   logo_width        - Desired width of the logo (arc length on surface)
//   depth             - How deep to cut (0.5-0.6mm typical)
//   z_position        - Height on cylinder where logo center goes
//
module logo_deboss_cylinder(
    cylinder_diameter,
    logo_width,
    depth,
    z_position
) {
    radius = cylinder_diameter / 2;

    // Position at correct height, rotate to front (+Y direction)
    translate([0, 0, z_position])
        rotate([0, 0, -90])  // Rotate so logo faces +Y
            cylindrical_extrude(or=radius, ir=radius - depth)
                logo_2d_scaled(logo_width);
}

// ============================================
// MODULE: logo_deboss_flat
// ============================================
// Creates a debossed (cut-in) logo for flat surfaces
// Used with difference() to cut into coaster bottoms
//
// Parameters:
//   logo_width  - Desired width of the logo
//   depth       - How deep to cut (0.4mm typical)
//   mirrored    - If true, mirrors the logo (for mold making)
//   z_offset    - Height offset (usually 0 or small negative)
//
module logo_deboss_flat(
    logo_width,
    depth,
    mirrored = false,
    z_offset = 0
) {
    mirror_scale = mirrored ? -1 : 1;

    translate([0, 0, z_offset])
        linear_extrude(height=depth + 0.1)
            scale([mirror_scale, 1, 1])
                logo_2d_scaled(logo_width);
}

// ============================================
// MODULE: refill_cylinder
// ============================================
// Creates a solid cylinder master for candle refill molds
// These are POSITIVE models - the silicone mold is cast around them
//
// Features:
//   - Filleted (rounded) bottom edge for smooth mold release
//   - Centering dimple on top for wick positioning
//   - Solid construction for aggressive sanding/polishing
//
// Parameters:
//   diameter        - External diameter of the cylinder
//   height          - Total height of the cylinder
//   bottom_fillet   - Radius of the bottom edge fillet (2-3mm typical)
//   dimple_diameter - Diameter of the centering dimple (default 5mm)
//   dimple_depth    - Depth of the centering dimple (default 2mm)
//
module refill_cylinder(
    diameter,
    height,
    bottom_fillet,
    dimple_diameter = 5,
    dimple_depth = 2
) {
    radius = diameter / 2;

    difference() {
        // Main cylinder with filleted bottom edge using BOSL2
        cyl(
            d = diameter,
            h = height,
            rounding1 = bottom_fillet,  // Bottom edge fillet
            rounding2 = 0,              // Top edge sharp (will be sanded)
            anchor = BOTTOM
        );

        // Centering dimple on top (conical for easy wick insertion)
        translate([0, 0, height])
            cyl(
                d1 = dimple_diameter,
                d2 = dimple_diameter * 0.3,
                h = dimple_depth + 0.1,
                anchor = TOP
            );
    }
}

// ============================================
// REFILL MOLD CONFIGURATIONS
// ============================================
// Solid cylinder masters for silicone mold making
// Print settings: 0.08-0.10mm layer height, 4+ perimeters,
// ironing ON, aligned seam, no supports needed

// Refill Large (Centerpiece)
REFILL_LARGE_DIAMETER = 120;
REFILL_LARGE_HEIGHT = 75;
REFILL_LARGE_FILLET = 3;

// Refill Small (Signature)
REFILL_SMALL_DIAMETER = 65;
REFILL_SMALL_HEIGHT = 70;
REFILL_SMALL_FILLET = 2;

// ============================================
// RENDER SELECTION
// ============================================
// Uncomment ONE of the following to render:

// --- Refill Large (Centerpiece) ---
// refill_cylinder(REFILL_LARGE_DIAMETER, REFILL_LARGE_HEIGHT, REFILL_LARGE_FILLET);

// --- Refill Small (Signature) ---
// refill_cylinder(REFILL_SMALL_DIAMETER, REFILL_SMALL_HEIGHT, REFILL_SMALL_FILLET);
