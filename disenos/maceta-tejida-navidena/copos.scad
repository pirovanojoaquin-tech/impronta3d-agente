// Rojo: copos de nieve en relieve sobre la banda
include <comun.scad>
module copo(r) {
    for (k = [0:2]) rotate(k * 60) square([2 * r, 1.8], center = true);
    for (k = [0:5]) rotate(k * 60) translate([r * 0.55, 0]) for (s = [-1, 1]) rotate(s * 45) translate([1.8, 0]) square([4, 1.5], center = true);
}
zc = zb + (H - zb) / 2;
for (i = [0:7]) rotate(i * 45) translate([forma(zc) + e_in + 2.0, 0, zc]) rotate([0, 90, 0]) rotate([0, 0, 90]) linear_extrude(1.4) copo(6.5);
