// Crema: panza con "plumitas" (festones) y discos de los ojos con pupila calada
include <comun.scad>
$fn = 72;
difference() {
    union() {
        intersection() {
            cascara(e_in, e_out);
            union() {
                translate([0, -Rb, 4]) scale([0.62, 1, 1]) cylinder(r = Rb, h = 46);
                translate([0, -Rb, 50]) scale([0.62, 1, 0.35]) sphere(r = Rb);
            }
            translate([-60, -120, 0]) cube([120, 120 - Rb * 0.3, 200]);
        }
        intersection() { cascara(e_in, e_out + 1.5); for (s = [-1, 1]) translate([s * ojo_x, 0, ojo_z]) rotate([90, 0, 0]) cylinder(r = ojo_r, h = Rb + 6); }
    }
    liso(e_in);
    for (s = [-1, 1]) translate([s * ojo_x, 0, ojo_z + 1]) rotate([90, 0, 0]) cylinder(r = 4.6, h = 80);
}
