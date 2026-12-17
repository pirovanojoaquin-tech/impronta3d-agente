// Frasco tejido (blanco o crema): hueco por dentro, boca abierta arriba
include <tejido.scad>
include <comun.scad>
difference() {
    tejido(function(z) forma(z), H, nz = 140);
    difference() { liso(-2.4); cylinder(r = 100, h = 3); }
    translate([0, 0, H - 1]) cylinder(r = rb - 2.4, h = 5, $fn = 96);
}
