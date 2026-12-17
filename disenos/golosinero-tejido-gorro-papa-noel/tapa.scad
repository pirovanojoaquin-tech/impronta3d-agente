// Tapa gorro (rojo): cono que se cae hacia un costado, con un tapón que entra en la boca
include <comun.scad>
$fn = 96;
zt = H + 1;
difference() {
    union() {
        translate([0, 0, zt - 8]) cylinder(r = rb - 2.8, h = 8);           // tapón
        hull() { translate([0, 0, zt + 7]) cylinder(r = rb + 3, h = 1); translate([4, 0, zt + 40]) sphere(r = 14); }
        hull() { translate([4, 0, zt + 40]) sphere(r = 14); translate([30, 0, zt + 60]) sphere(r = 4); }
    }
    translate([0, 0, zt - 9]) cylinder(r = rb - 5.2, h = 10);
}
