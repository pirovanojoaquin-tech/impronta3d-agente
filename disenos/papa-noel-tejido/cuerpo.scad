// Abrigo y gorro (rojo): cuerpo tejido + gorro liso que cae hacia atrás
include <tejido.scad>
include <comun.scad>
tejido(function(z) forma(z), alto, nz = 220);
hull() {
    translate([0, 0, zg]) cylinder(r = r_cabeza(zg) + relieve_max + 1.2, h = 1, $fn = 96);
    translate([0, 9, zh + 40]) sphere(r = 3.5, $fn = 32);
}
