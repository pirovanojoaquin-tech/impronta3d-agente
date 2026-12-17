// Vaso tejido (crema u otro color)
include <tejido.scad>
include <comun.scad>
difference() {
    tejido(function(z) forma(z), H, nz = 140);
    translate([0, 0, e_fondo]) cylinder(r1 = R0 - 2.4, r2 = R1 - 2.4, h = H, $fn = 120);
}
