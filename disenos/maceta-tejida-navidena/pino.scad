// Pinito (solo para las fotos): tierra y un pino de 3 pisos
include <comun.scad>
$fn = 48;
translate([0, 0, H - 10]) cylinder(r = forma(H - 10) - 3, h = 6);
translate([0, 0, H - 6]) cylinder(r = 4, h = 20);
for (k = [0:3]) translate([0, 0, H + 6 + k * 26]) cylinder(r1 = 46 - k * 9, r2 = 6, h = 46 - k * 6);
