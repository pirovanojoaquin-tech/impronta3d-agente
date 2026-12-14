// Rojo: bufanda (banda cónica en el cuello + una punta que cae al costado). Sin voladizos.
include <comun.scad>
z0 = 62; z1 = 72; e = relieve_max + 0.2; t = 2.4;
function rr(z) = max(r_cuerpo(z), r_cabeza(z));
difference() {
    union() {
        translate([0, 0, z0]) cylinder(r1 = rr(z0) + e + t, r2 = rr(z1) + e + t, h = z1 - z0, $fn = 96);
        // punta: cáscara del cuerpo, en una cuña de 26° al costado, de z0-24 a z0
        intersection() {
            cuerpo_liso(e + t);
            rotate(-118) translate([0, 0, z0 - 24]) linear_extrude(25) polygon([[0, 0], [80, 0], [80 * cos(26), 80 * sin(26)]]);
        }
    }
    cuerpo_liso(e);
}
