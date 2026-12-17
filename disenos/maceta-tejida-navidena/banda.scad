// Crema: banda arriba (como el borde de un gorro tejido)
include <comun.scad>
difference() {
    translate([0, 0, zb]) cylinder(r1 = forma(zb) + e_in + 2.4, r2 = forma(H) + e_in + 2.4, h = H - zb, $fn = 120);
    liso(e_in);
    translate([0, 0, 3]) cylinder(r1 = R0 - 2.4, r2 = R1 - 2.4, h = H, $fn = 120);
}
