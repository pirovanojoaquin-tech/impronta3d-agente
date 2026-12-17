// Piel: carita y nariz
include <comun.scad>
$fn = 72;
difference() {
    union() {
        intersection() { cascara(e_in, e_out); cara_arriba(); }
        translate([0, -Rh - 2.4, zh]) sphere(r = 3.8);
    }
    for (x = [-6, 6]) translate([x, -Rh, zh + 5]) rotate([90, 0, 0]) cylinder(r = 1.9, h = 30, center = true, $fn = 20);
}
