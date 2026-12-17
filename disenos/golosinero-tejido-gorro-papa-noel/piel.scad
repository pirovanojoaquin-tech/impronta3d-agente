// Blanco: ribete de la tapa y pompón
include <comun.scad>
$fn = 96;
zt = H + 1;
hull() { translate([0, 0, zt]) cylinder(r = rb + 5, h = 7); translate([0, 0, zt + 1.5]) cylinder(r = rb + 7, h = 4); }
translate([30, 0, zt + 64]) sphere(r = 9, $fn = 48);
