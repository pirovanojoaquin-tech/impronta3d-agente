// Impronta 3D — Papá Noel tejido: medidas compartidas (cuerpo + acentos). 15 cm, se imprime parado.
Rb = 34; zb = 36; Hb = 37;      // cuerpo (abrigo): elipsoide
Rh = 21; zh = 84;               // cabeza
function r_cuerpo(z) = let(c = (z - zb) / Hb) c >= 1 || c <= -1 ? 0 : Rb * sqrt(1 - c * c);
function r_cabeza(z) = let(c = z - zh) abs(c) >= Rh ? 0 : sqrt(Rh * Rh - c * c);
function forma(z) = max(r_cuerpo(z), r_cabeza(z), z < 5 ? 25 : 0, 10);
alto = zh + Rh - 0.4;
relieve_max = 1.8;
zg = zh + 12;                   // donde empieza el gorro
module cuerpo_liso(e = 0) {
    translate([0, 0, zb]) scale([1, 1, (Hb + e) / (Rb + e)]) sphere(r = Rb + e, $fn = 96);
    translate([0, 0, zh]) sphere(r = Rh + e, $fn = 96);
    cylinder(r = 25 + e, h = 5.01);
}
module cascara(e_in, e_out) { difference() { cuerpo_liso(e_out); cuerpo_liso(e_in); } }
e_in = relieve_max + 0.2; e_out = relieve_max + 2.0;
module zona_barba() {
    hull() {
        translate([0, -Rh + 1, zh - 7]) scale([1.3, 1, 0.85]) sphere(r = 13);
        translate([0, -Rb + 4, 58]) scale([1.1, 1, 1]) sphere(r = 13);
    }
}
module zona_cara() { translate([0, -Rh, zh + 3]) scale([1.1, 1, 0.8]) sphere(r = 14); }
// la carita va de la nariz para arriba; de ahí para abajo, barba y bigote
module cara_arriba() { intersection() { zona_cara(); translate([-60, -60, zh - 1]) cube([120, 120, 60]); } }
