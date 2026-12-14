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

// Gorrito con pompón (rojo): tapa la coronilla. Se le resta la carita blanca para que no se pisen.
difference() {
    union() {
zg = zh + 11;
difference() {
    intersection() {
        translate([0, 0, zh]) sphere(r = Rh + relieve_max + 2.6, $fn = 96);
        translate([0, 0, zg]) cylinder(r = 60, h = 60);
    }
    translate([0, 0, zh]) sphere(r = Rh + relieve_max + 0.2, $fn = 96);
}
// doblez del gorro (banda) y pompón
translate([0, 0, zg]) difference() {
    cylinder(r1 = r_cabeza(zg) + relieve_max + 3.6, r2 = r_cabeza(zg + 4) + relieve_max + 3.6, h = 4, $fn = 96);
    translate([0, 0, -zg]) cuerpo_liso(relieve_max + 0.2);
}
translate([0, 0, zh + Rh + 6]) sphere(r = 7.5, $fn = 48);
    }
    import("acento.stl");
}
