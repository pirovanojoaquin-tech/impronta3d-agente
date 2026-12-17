// Dorado: piquito y patitas
include <comun.scad>
$fn = 48;
zp = ojo_z - 9;
difference() {
    union() {
        hull() {
            translate([0, -(forma(zp) + 1.5), zp]) scale([1, 0.8, 1]) sphere(r = 4.8);
            translate([0, -(forma(zp - 8) + 5), zp - 8]) sphere(r = 1.3);
        }
        for (x = [-11, 11]) translate([x, -26, 0]) for (a = [-25, 0, 25]) rotate([0, 0, a]) translate([0, -6, 0]) scale([0.5, 1, 1]) cylinder(r1 = 5, r2 = 4, h = 4);
    }
    liso(e_in);
}
