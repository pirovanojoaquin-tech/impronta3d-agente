// Impronta 3D — Maceta tejida navideña: maceta con textura de punto, banda crema con copos rojos en relieve
// y agujero de drenaje. Para el pinito o la flor de Navidad de 9-10 cm. Se imprime parada, sin soportes.
R0 = 42; R1 = 54; H = 92;
function forma(z) = R0 + (R1 - R0) * z / H;
relieve_max = 1.8; e_in = relieve_max + 0.2;
zb = 64; hb = 18;
module liso(e = 0) { cylinder(r1 = R0 + e, r2 = R1 + e, h = H, $fn = 120); }
