// Cuerpo (marroncito): huevo tejido + orejitas de plumas arriba
include <tejido.scad>
include <comun.scad>
tejido(function(z) forma(z), alto, nz = 200);
for (s = [-1, 1]) hull() {
    translate([s * 14, 0, zb + Hb - 12]) sphere(r = 9, $fn = 40);
    translate([s * 26, 2, zb + Hb + 8]) sphere(r = 2.5, $fn = 24);
}
