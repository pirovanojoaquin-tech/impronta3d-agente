// Dorado: pico y patitas
include <comun.scad>
$fn = 48;
difference() {
    union() {
        // pico apuntando hacia abajo (voladizo ~45°)
        hull() {
            translate([0, -Rh + 1, zh - 2]) scale([1, 0.7, 0.8]) sphere(r = 5.5);
            translate([0, -Rh - 6, zh - 12]) sphere(r = 1.2);
        }
        // patitas apoyadas en la cama, asomando por delante
        for (x = [-11, 11]) translate([x, -24, 0]) scale([1, 1.4, 1]) cylinder(r1 = 8, r2 = 6.5, h = 4.5);
    }
    cuerpo_liso(relieve_max + 0.2);
}
