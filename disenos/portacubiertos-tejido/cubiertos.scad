// Cubiertos (solo para las fotos): tenedor, cuchillo y cuchara planos asomando
include <comun.scad>
$fn = 32;
module mango() { hull() { scale([1, 0.35, 1]) cylinder(d = 10, h = 1); translate([0, 0, 115]) scale([1, 0.35, 1]) cylinder(d = 16, h = 1); } }
for (i = [0:2]) rotate(i * 120 + 30) translate([10, 0, e_fondo]) rotate([0, 6, 0]) {
    mango();
    translate([0, 0, 116]) if (i == 0) {
        hull() { scale([1, 0.3, 1]) cylinder(d = 14, h = 1); translate([0, 0, 12]) scale([1, 0.3, 1]) cylinder(d = 22, h = 1); }
        for (x = [-9, -3, 3, 9]) translate([x, 0, 12]) scale([1, 0.6, 1]) cylinder(d = 3.4, h = 30);
    } else if (i == 1) {
        hull() { scale([1, 0.25, 1]) cylinder(d = 14, h = 1); translate([2, 0, 50]) scale([1, 0.25, 1]) cylinder(d = 6, h = 1); translate([-3, 0, 30]) scale([1, 0.25, 1]) cylinder(d = 16, h = 1); }
    } else {
        translate([0, 0, 2]) hull() { scale([1, 0.3, 1]) cylinder(d = 8, h = 1); }
        translate([0, 0, 24]) scale([0.72, 0.22, 1]) sphere(r = 22);
    }
}
