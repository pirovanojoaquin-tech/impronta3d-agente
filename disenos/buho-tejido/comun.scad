// Impronta 3D — Búho tejido con bufanda: medidas compartidas. 13 cm, se imprime parado.
Rb = 36; zb = 46; Hb = 46;      // cuerpo: un huevo (más ancho abajo)
function r_cuerpo(z) = let(c = (z - zb) / Hb, k = c < 0 ? 1 : 1 - 0.14 * min(1, c * 2)) c >= 1 || c <= -1 ? 0 : Rb * k * sqrt(1 - c * c);
function forma(z) = max(r_cuerpo(z), z < 5 ? 26 : 0, 0.01);
alto = zb + Hb - 0.4;
relieve_max = 1.8;
e_in = relieve_max + 0.2; e_out = relieve_max + 2.0;
// sólido liso con el mismo perfil que el tejido (agrandado e mm)
module liso(e = 0) {
    rotate_extrude($fn = 96) polygon(concat([[0, 0]], [for (k = [0:80]) let(z = alto * k / 80) [forma(z) + e, z]], [[0, alto + e]]));
}
module cascara(a, b) { difference() { liso(b); liso(a); } }
ojo_z = 66; ojo_x = 12.5; ojo_r = 10.5;
