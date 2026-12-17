// Verde: dos hojas de acebo sobre la cinta, al costado del moño
include <comun.scad>
module hoja() { hull() { circle(r = 3, $fn = 16); translate([18, 0]) circle(r = 1, $fn = 8); translate([9, 0]) scale([1, 0.45]) circle(r = 9, $fn = 24); } }
difference() {
    translate([0, -(forma(zc) + e_in + 0.5), zc + hc + 2]) rotate([90, 0, 0]) linear_extrude(5)
        for (a = [25, 155]) rotate(a) translate([4, 0]) hoja();
    liso(e_in);
}
