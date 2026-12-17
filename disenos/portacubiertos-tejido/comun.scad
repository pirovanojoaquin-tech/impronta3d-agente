// Impronta 3D — Portacubiertos tejido para la mesa navideña: vaso con textura de punto, cinta roja con moño y
// hojas de acebo. 10 cm de alto, Ø 7,5 cm. Se imprime parado (vaso abierto arriba), sin soportes.
R0 = 37; R1 = 34; H = 100; e_fondo = 3;
function forma(z) = R0 + (R1 - R0) * z / H;
relieve_max = 1.8; e_in = relieve_max + 0.2;
zc = 58; hc = 12;        // cinta
module liso(e = 0) { cylinder(r1 = R0 + e, r2 = R1 + e, h = H, $fn = 120); }
