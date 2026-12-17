// Rojo: cinta alrededor y moño adelante
include <comun.scad>
difference() {
    union() {
        translate([0, 0, zc]) cylinder(r1 = forma(zc) + e_in + 2.2, r2 = forma(zc + hc) + e_in + 2.2, h = hc, $fn = 120);
        translate([0, -(forma(zc) + e_in + 1), zc + hc / 2]) rotate([90, 0, 0]) linear_extrude(7) {
            for (s = [-1, 1]) scale([s, 1]) polygon([[3, -4], [20, -12], [23, 0], [20, 12], [3, 4]]);
            circle(r = 6, $fn = 32);
        }
        // puntas de la cinta que caen
        translate([0, -(forma(zc) + e_in + 1), zc + hc / 2]) rotate([90, 0, 0]) linear_extrude(4)
            for (s = [-1, 1]) polygon([[s * 2, 0], [s * 12, -26], [s * 6, -24], [s * 2, -26]]);
    }
    liso(e_in);
}
