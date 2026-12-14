// Rojo: moño abajo + bayas. El moño es una silueta extruida que se para en la cama (sin voladizos);
// las bayas son medias esferas apoyadas arriba del tejido.
include <comun.scad>
$fn = 40;
module silueta() {
    // dos lazos, nudo y dos colas
    for (s = [-1, 1]) {
        hull() { circle(r = 4); translate([s * 22, 7]) scale([1, 0.75]) circle(r = 10); }
        hull() { translate([s * 3, -2]) circle(r = 3.5); translate([s * 15, -26]) square([9, 3], center = true); }
    }
    scale([1, 1.1]) circle(r = 7);
}
difference() {
    intersection() {
        translate([0, -R - 2, 0]) linear_extrude(h + relieve + 8) offset(r = 1) silueta();
        // tapa abombada: el moño se ve "inflado" como una cinta de tela
        translate([0, -R + 2, 0]) scale([1.5, 1.25, 0.62]) sphere(r = 34, $fn = 96);
    }
    // vaciado de los lazos para que se vean como cinta
    for (s = [-1, 1]) translate([s * 19, -R + 5, h + 2.5]) scale([1, 0.6, 1]) cylinder(r = 5.5, h = 10);
}
// bayas en grupos de tres, sobre la cresta del aro
for (g = [30, 150, 210, 330]) for (k = [0:2]) let(ang = g + (k - 1) * 4.5, rr = R + (k == 1 ? 3 : -3))
    translate([rr * cos(ang), rr * sin(ang), h - 1]) sphere(r = 4.2);
