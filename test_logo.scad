// Test file to verify logo centering
// Render this to see if the logo is properly centered at origin

use <candle_molds.scad>

// Test: logo should be centered at origin
// The crosshairs (axes) should pass through the middle of the logo

// Show the 2D logo
color("blue") logo_2d_scaled(60);

// Show origin crosshairs for reference
color("red") {
    translate([-40, 0, 0]) cube([80, 0.5, 0.5]);  // X axis
    translate([0, -20, 0]) cube([0.5, 40, 0.5]);  // Y axis
}
