// Medidas compartidas del pingüino tejido (cuerpo + acentos)
Rb = 36; zb = 40; Hb = 42;      // cuerpo: elipsoide (radio, centro, semieje vertical)
Rh = 24; zh = 86;               // cabeza: esfera
function r_cuerpo(z) = let(c = (z - zb) / Hb) c >= 1 || c <= -1 ? 0 : Rb * sqrt(1 - c * c);
function r_cabeza(z) = let(c = z - zh) abs(c) >= Rh ? 0 : sqrt(Rh * Rh - c * c);
function forma(z) = max(r_cuerpo(z), r_cabeza(z), z < 4 ? 24 : 0, 10);
alto = zh + Rh - 0.4;
relieve_max = 1.8;
// sólido liso del cuerpo, agrandado `e` mm (para restar a los acentos y que no se pisen con el tejido)
module cuerpo_liso(e = 0) {
    translate([0, 0, zb]) scale([1, 1, (Hb + e) / (Rb + e)]) sphere(r = Rb + e, $fn = 96);
    translate([0, 0, zh]) sphere(r = Rh + e, $fn = 96);
    cylinder(r = 24 + e, h = 4.01);
}
