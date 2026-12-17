// Impronta 3D — Golosinero tejido con tapa de gorro de Papá Noel: frasco redondo con textura de punto
// y tapa con forma de gorro (rojo, ribete y pompón blancos). Ø 10 cm, 17 cm con la tapa.
// Frasco y tapa se imprimen por separado sin soportes (la tapa boca abajo... ver tapa.scad).
Rm = 50; H = 92;
function forma(z) = let(t = z / H) z < 4 ? 38 : max(36, Rm * sin(25 + 150 * t) + 2);   // panza redonda, boca angosta
relieve_max = 1.8; e_in = relieve_max + 0.2;
rb = forma(H) ;          // radio de la boca
module liso(e = 0) { rotate_extrude($fn = 120) polygon(concat([[0, 0]], [for (k = [0:60]) let(z = H * k / 60) [forma(z) + e, z]], [[0, H]])); }
