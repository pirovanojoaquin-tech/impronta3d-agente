// Blanco: barba y bigote, ribete del gorro y pompón, ribete del abrigo y franja del frente
include <comun.scad>
$fn = 72;
difference() {
    union() {
        intersection() { cascara(e_in, e_out + 1.2); zona_barba(); }
        // boca/bigote: tapa el tejido entre la carita y la barba
        intersection() { cascara(e_in, e_out + 1.2); translate([0, -Rh, zh - 3]) scale([1.4, 1, 0.6]) sphere(r = 9); }
        for (s = [-1, 1]) hull() {
            translate([s * 2, -Rh - 1.5, zh - 3]) sphere(r = 3.2);
            translate([s * 10, -Rh + 2.5, zh - 5]) sphere(r = 2.6);
        }
        translate([0, 0, zg - 3]) difference() {
            cylinder(r = r_cabeza(zg - 3) + relieve_max + 3.6, h = 6);
            translate([0, 0, -zg + 3]) cuerpo_liso(e_in);
        }
        translate([0, 9, zh + 43]) sphere(r = 6.5, $fn = 48);
        intersection() { cascara(e_in, e_out + 1); translate([0, 0, 3]) cylinder(r = 60, h = 9); }
        intersection() { cascara(e_in, e_out); translate([-4.5, -60, 5]) cube([9, 40, 25]); }
    }
    cara_arriba();
}
