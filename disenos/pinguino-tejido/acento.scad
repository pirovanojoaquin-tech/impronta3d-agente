// Blanco: panza y carita (cáscaras apoyadas sobre el tejido; los ojos calados dejan ver el cuerpo oscuro)
include <comun.scad>
$fn = 72;
e_in = relieve_max + 0.2; e_out = relieve_max + 1.7;
difference() {
    intersection() {
        cuerpo_liso(e_out);
        union() {
            translate([0, -Rb, 6]) scale([0.6, 1, 1]) cylinder(r = Rb, h = 56);                          // panza
            for (x = [-8, 8]) translate([x, -Rh, zh + 2]) scale([1, 1, 1.15]) sphere(r = 11);          // carita
        }
        translate([-60, -120, 0]) cube([120, 120 - Rb * 0.35, 200]);                                    // solo el frente
    }
    cuerpo_liso(e_in);
    for (x = [-8, 8]) translate([x, -Rh, zh + 5]) rotate([90, 0, 0]) cylinder(r = 2.8, h = 30, center = true, $fn = 24);
}
