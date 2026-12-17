// Maceta tejida (rojo u otro color)
include <tejido.scad>
include <comun.scad>
difference() {
    tejido(function(z) forma(z), H, nz = 140);
    translate([0, 0, 3]) cylinder(r1 = R0 - 2.4, r2 = R1 - 2.4, h = H, $fn = 120);
    translate([0, 0, -1]) cylinder(r = 6, h = 6);
}
