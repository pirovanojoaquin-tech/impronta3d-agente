// Rojo: moñito (pajarita) al frente, debajo del pico
include <comun.scad>
zm = 44;
difference() {
    translate([0, -(forma(zm) + e_in + 3), zm]) rotate([-90, 0, 0]) linear_extrude(10) {
        for (s = [-1, 1]) scale([s, 1]) polygon([[2, -3], [15, -9], [17, 0], [15, 9], [2, 3]]);
        offset(r = 1) square([6, 7], center = true);
    }
    liso(e_in);
}
