// Impronta 3D — Corona navideña tejida (diseño propio, 2 colores). Aro con textura de punto, espalda plana
// para colgar en la puerta o apoyar en la mesa con una vela en el medio. 16 cm. Se imprime acostada, sin soportes.
include <comun.scad>
columnas = 72; alto_punto = 6.2; na = columnas * 8; nt = 48;
function _fr(x) = x - floor(x);
function punto(u_ang, s) =
    let(u = _fr(u_ang / 360 * columnas), pierna = _fr(u * 2),
        v = _fr(s / alto_punto + abs(u - 0.5) * 0.9))
    relieve * pow(sin(180 * pierna), 0.45) * pow(sin(180 * v), 0.7);
// sección: t de 0 (borde exterior, z=0) a 180 (borde interior, z=0)
function sec(t) = [R + a * cos(t), h * sin(t)];
function largo(t) = t * (PI / 180) * (a + h) / 2;      // largo aproximado de arco (para el alto de los puntos)
function nrm(t) = let(n = [cos(t) / a, sin(t) / h]) n / norm(n);
pts = [for (i = [0:nt]) let(t = 180 * i / nt, p = sec(t), n = nrm(t), w = (i == 0 || i == nt) ? 0 : 1)
        for (j = [0:na - 1]) let(g = 360 * j / na, d = punto(g, largo(t)) * w * min(1, sin(t) * 4), rr = p[0] + n[0] * d, z = p[1] + n[1] * d)
            [rr * cos(g), rr * sin(g), z]];
caras = concat(
    [for (i = [0:nt - 1]) for (j = [0:na - 1])
        let(A = i * na + j, B = i * na + (j + 1) % na, C = (i + 1) * na + (j + 1) % na, D = (i + 1) * na + j)
            each [[A, D, C], [A, C, B]]],
    // fondo plano: une el borde exterior (i=0) con el interior (i=nt)
    [for (j = [0:na - 1]) let(o = j, o2 = (j + 1) % na, n = nt * na + j, n2 = nt * na + (j + 1) % na) each [[o, o2, n2], [o, n2, n]]]);
union() {
    polyhedron(pts, caras, convexity = 8);
    // argolla para colgar, arriba
    translate([0, R + a - 2, 0]) difference() {
        hull() { cylinder(r = 7, h = 4, $fn = 48); translate([0, 6, 0]) cylinder(r = 7, h = 4, $fn = 48); }
        translate([0, 7, -1]) cylinder(r = 3.6, h = 6, $fn = 32);
    }
}
