// Golosinas al pie del frasco (solo para las fotos): caramelos envueltos
$fn = 24;
for (p = [[-58, -30, 0], [-44, -52, 20], [56, -40, -30]]) translate([p[0], p[1], 6]) rotate([0, 0, p[2]]) {
    scale([1, 0.75, 0.75]) sphere(r = 8);
    for (s = [-1, 1]) translate([s * 9, 0, 0]) rotate([0, s * 90, 0]) cylinder(r1 = 3, r2 = 6, h = 6, center = true);
}
