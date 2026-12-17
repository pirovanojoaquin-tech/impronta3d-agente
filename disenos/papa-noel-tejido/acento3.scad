// Negro: cinturón, marco de la hebilla, ojitos y botas
include <comun.scad>
$fn = 72;
z0 = 30; z1 = 39;
difference() {
    union() {
        intersection() { cascara(e_in, e_in + 2.2); translate([0, 0, z0]) cylinder(r = 60, h = z1 - z0); }
        for (x = [-6, 6]) translate([x, -Rh - 0.8, zh + 5]) sphere(r = 2.1, $fn = 24);
        for (x = [-10, 10]) translate([x, -24, 0]) scale([1, 1.45, 1]) cylinder(r1 = 8.5, r2 = 7, h = 5);
    }
    translate([0, -Rb - 2, (z0 + z1) / 2]) cube([7, 10, 4], center = true);
}
difference() {
    intersection() { cascara(e_in + 2, e_in + 3.4); translate([-7, -60, z0 - 1]) cube([14, 40, z1 - z0 + 2]); }
    translate([0, -Rb - 2, (z0 + z1) / 2]) cube([7, 30, 4], center = true);
}
