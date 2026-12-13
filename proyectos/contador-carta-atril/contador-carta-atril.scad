// @titulo: Contador de puntos con atril para carta
// @descripcion: Atril para una carta USA (56 × 87 mm) enfundada con dos contadores de dos cifras (objetivo y puntos actuales) de ruedas decagonales con clic en cada número, pensado para que el resto de jugadores vea la puntuación.
// @categoria: Juegos de mesa
// @estado: Probado
// @material: PLA
// @etiquetas: juego de mesa, contador, puntuación, carta, atril, ruedas
// @imagen: piezas | -D pieza="kit"
// @imagen: corte | -D pieza="corte" --camera=0,0,0,70,0,270,300
// ---------------------------------------------------------------------------
// Piezas a imprimir: 1 base, 4 ruedas, 1 eje y 1 visera (pieza = "kit" las
// muestra todas colocadas para imprimir, sin soportes).
//   base   -> de pie, tal cual sale
//   rueda  -> tumbada sobre una cara lateral (eje vertical)
//   eje    -> tumbado sobre su cara plana
//   visera -> boca abajo, espigas hacia arriba
// Montaje: meter las 4 ruedas desde arriba (caras planas delante y detrás),
// pasar el eje por el lateral izquierdo y encajar la visera (unas gotas de
// pegamento si queda suelta). Se gira desde arriba: empujar hacia delante = +1.
// ---------------------------------------------------------------------------

/* [Pieza] */
// Qué se muestra o exporta
pieza = "conjunto"; // [conjunto:Conjunto montado, kit:Todas las piezas para imprimir, base:Base con atril, rueda:Una rueda, ruedas:Cuatro ruedas, eje:Eje, visera:Visera, corte:Corte por una rueda]
// Dígitos mostrados en la vista de conjunto (objetivo y puntos)
mostrar = [2, 0, 0, 7];

/* [Carta] */
// Ancho de la carta sin funda (mm)
carta_ancho = 56; // [40:0.5:80]
// Alto de la carta sin funda (mm)
carta_alto = 87; // [60:0.5:130]
// Lo que añade la funda al ancho (mm)
extra_funda_ancho = 3; // [0:0.5:6]
// Lo que añade la funda al alto (mm)
extra_funda_alto = 5; // [0:0.5:8]
// Holgura total de la carta en la ranura (mm)
holgura_carta = 1; // [0:0.1:3]
// Grosor de la ranura de la carta (mm)
ranura_grosor = 1.5; // [0.8:0.1:3]
// Cuánto sobresale la carta por arriba, para sacarla (mm)
carta_asoma = 8; // [0:1:30]

/* [Ruedas] */
// Largo de cada cara del decágono = altura visible del dígito (mm)
cara = 10; // [8:0.5:16]
// Ancho de cada rueda (mm)
ancho_rueda = 10; // [8:0.5:16]
// Tamaño del texto de los dígitos
tam_digito = 7; // [4:0.5:12]
// Profundidad del grabado de los dígitos (mm)
prof_digito = 0.8; // [0.4:0.1:1.5]
// Fuente de dígitos y etiquetas
fuente = "Liberation Sans:style=Bold";
// Holgura entre cada rueda y sus paredes laterales (mm)
holgura_lateral = 0.4; // [0.2:0.05:1]
// Hueco entre la cara plana delantera y la pared frontal (mm)
hueco_frontal = 1.2; // [0.9:0.1:3]

/* [Eje] */
// Diámetro del eje impreso (mm)
eje_d = 5; // [3:0.5:8]
// Holgura diametral rueda-eje (mm)
holgura_rueda = 0.5; // [0.2:0.05:1]
// Holgura diametral eje-paredes (mm)
holgura_eje_pared = 0.3; // [0.1:0.05:0.8]
// Holgura en la pared derecha, donde el eje queda apretado (mm)
ajuste_eje_final = 0.05; // [-0.2:0.05:0.4]
// Diámetro de la cabeza del eje (mm)
cabeza_d = 9; // [6:0.5:14]
// Grosor de la cabeza del eje (mm)
cabeza_l = 1.6; // [1:0.1:3]
// Plano inferior del eje para imprimirlo tumbado (mm)
eje_plano = 0.4; // [0:0.1:1]

/* [Retén elástico] */
// Grosor de la lámina del retén: más grueso = clic más duro (mm)
reten_grosor = 1.2; // [0.8:0.1:2]
// Presión del diente sobre la cara plana de la rueda (mm)
reten_precarga = 0.3; // [0:0.05:0.8]
// Radio del diente del retén (mm)
diente_r = 1.5; // [0.8:0.1:3]
// Holgura del retén respecto a los separadores (mm)
reten_hueco_lateral = 0.8; // [0.4:0.1:2]
// Espacio libre detrás del retén para flexar (mm)
reten_hueco = 2.5; // [1.5:0.1:5]

/* [Caja y atril] */
// Grosor del suelo (mm)
suelo = 2; // [1.2:0.2:4]
// Grosor de la pared frontal (mm)
pared_frontal = 2; // [1.2:0.2:4]
// Grosor de los separadores entre ruedas (mm)
separador = 2.4; // [1.6:0.2:4]
// Separación entre los dos contadores (mm)
divisor = 6; // [2:0.5:15]
// Inclinación del atril respecto a la vertical (grados)
inclinacion = 15; // [0:1:30]
// Grosor del marco delantero del atril (mm)
panel_marco = 1.6; // [1:0.1:3]
// Grosor del fondo del atril (mm)
panel_fondo = 2; // [1.2:0.1:4]
// Margen del marco alrededor de la ventana de la carta (mm)
margen_ventana = 3; // [1:0.5:8]
// Pie trasero para la estabilidad (mm)
pie = 45; // [20:1:80]
// Radio de las esquinas de la base (mm)
radio_base = 4; // [0.5:0.5:10]

/* [Visera] */
// Grosor de la visera que tapa la parte superior de las ruedas (mm)
visera_grosor = 1.6; // [1:0.1:3]
// Altura de los separadores detrás de la visera, sobre el eje (mm)
altura_trasera = 4; // [0:0.5:10]
// Diámetro de las espigas de la visera (mm)
espiga_d = 3; // [2:0.5:5]
// Largo de las espigas de la visera (mm)
espiga_l = 3.5; // [2:0.5:6]
// Holgura diametral de las espigas (mm)
holgura_espiga = 0.25; // [0:0.05:0.6]

/* [Etiquetas] */
// Textos grabados bajo cada contador
etiquetas = ["OBJETIVO", "PUNTOS"];
// Tamaño del texto de las etiquetas
tam_etiqueta = 3.6; // [2:0.1:6]
// Profundidad del grabado de las etiquetas (mm)
prof_etiqueta = 0.6; // [0.3:0.1:1.2]

/* [Hidden] */
$fn = 48;
e = 0.01;

// ---------- Medidas derivadas ----------
R  = cara / (2 * sin(18));          // radio a vertice
ri = R * cos(18);                   // radio a cara plana
hc = suelo + 1.3 + R;               // altura del eje
yc = pared_frontal + hueco_frontal + ri;
bahia = ancho_rueda + 2 * holgura_lateral;
interior = 4 * bahia + 2 * separador + divisor;
slot_w = carta_ancho + extra_funda_ancho + holgura_carta;
carta_h = carta_alto + extra_funda_alto;
panel_w = slot_w + 8;
W = max(panel_w, interior + 6);
pared_ext = (W - interior) / 2;

diente_y = yc + ri - reten_precarga + diente_r;
reten_y1 = diente_y + reten_grosor;
panel_y0 = reten_y1 + reten_hueco;

vent_w = ancho_rueda - 2;
vent_h = cara + 1;
z_techo = hc + R + 0.8;             // cara inferior de la visera
y_techo = yc - 1;                   // fondo de la visera
h_bajo = hc + altura_trasera;       // separadores detras de la visera

pt = panel_marco + ranura_grosor + panel_fondo;
ruedas_top = hc + R;
s_ventana = (z_techo + visera_grosor + 1.5) / cos(inclinacion);
s_ranura = s_ventana - margen_ventana;
s_top = s_ranura + carta_h - carta_asoma;

function bx(i) = -W/2 + pared_ext + bahia/2 + i * (bahia + separador)
                 + (i >= 2 ? divisor - separador : 0);

echo(str("Rueda: decagono R=", R, " (entre caras ", 2*ri, ")"));
echo(str("Base: ", W, " x ", panel_y0 + pie, " mm, alto ", s_top * cos(inclinacion) + pt * sin(inclinacion), " mm"));
echo(str("Ranura carta: ", slot_w, " x ", ranura_grosor, " mm"));
echo(str("Deflexion max. reten: ", R - ri + reten_precarga, " mm"));

// ---------- Utilidades ----------
module lagrima(d, l) {   // agujero horizontal (eje X) imprimible
    rotate([90, 0, 90]) linear_extrude(l)
        hull() { circle(d = d); translate([0, d/2 * sqrt(2)]) square(0.01, center = true); }
}

module perfil_x(x0, w, pts) {  // extruye un perfil YZ a lo largo de X
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(w) polygon(pts);
}

// ---------- Rueda (coordenadas de montaje: eje X) ----------
module rueda(d0 = 0) {
    difference() {
        rotate([0, 90, 0]) translate([0, 0, -ancho_rueda/2])
            cylinder(r = R, h = ancho_rueda, $fn = 10);
        rotate([0, 90, 0]) cylinder(d = eje_d + holgura_rueda, h = ancho_rueda + 2, center = true);
        // chaflan ligero en el agujero
        for (s = [-1, 1]) translate([s * (ancho_rueda/2 + e), 0, 0]) rotate([0, s * 90, 0])
            translate([0, 0, -0.6]) cylinder(d1 = eje_d + holgura_rueda, d2 = eje_d + holgura_rueda + 1.4, h = 0.6 + e);
        for (d = [0:9]) {
            a = (d - d0) * 36;
            multmatrix([[1, 0, 0, 0],
                        [0, sin(a), -cos(a), -ri * cos(a)],
                        [0, cos(a),  sin(a),  ri * sin(a)],
                        [0, 0, 0, 1]])
                translate([0, 0, -prof_digito])
                    linear_extrude(prof_digito + 1)
                        text(str(d), size = tam_digito, font = fuente,
                             halign = "center", valign = "center");
        }
    }
}

// ---------- Eje ----------
module eje() {   // a lo largo de X, empieza en x=0 (cabeza)
    largo = W - 0.2 - 0.3;
    intersection() {
        union() {
            rotate([0, 90, 0]) cylinder(d = cabeza_d, h = cabeza_l);
            rotate([0, 90, 0]) cylinder(d = eje_d, h = largo);
            translate([largo, 0, 0]) rotate([0, 90, 0])
                cylinder(d1 = eje_d, d2 = eje_d - 1, h = 0.01);
        }
        translate([-1, -cabeza_d, -eje_d/2 + eje_plano]) cube([largo + 2, 2 * cabeza_d, cabeza_d]);
    }
}

// ---------- Atril ----------
module panel() {
    intersection() {
        translate([0, panel_y0, 0]) rotate([-inclinacion, 0, 0])
            difference() {
                translate([-panel_w/2, 0, -12]) cube([panel_w, pt, s_top + 12]);
                // ranura de la carta (abierta arriba)
                translate([-slot_w/2, panel_marco, s_ranura]) cube([slot_w, ranura_grosor, s_top]);
                // ventana delantera (abierta arriba)
                translate([-(slot_w/2 - margen_ventana), -1, s_ventana])
                    cube([slot_w - 2 * margen_ventana, panel_marco + 1 + e, s_top]);
                // muesca trasera para empujar la carta hacia arriba
                translate([0, panel_marco + ranura_grosor - e, s_top])
                    rotate([-90, 0, 0]) cylinder(r = 9, h = panel_fondo + 1);
            }
        translate([-W, -1, 0]) cube([2 * W, s_top + pt + 20, s_top + 20]);
    }
}

// ---------- Base ----------
module base() {
    largo_pie = panel_y0 + pie;
    difference() {
        union() {
            // suelo con esquinas redondeadas
            hull() for (x = [-W/2 + radio_base, W/2 - radio_base])
                      for (y = [radio_base, largo_pie - radio_base])
                          translate([x, y, 0]) cylinder(r = radio_base, h = suelo);
            // bloque de las ruedas menos las bahias
            difference() {
                union() {
                    perfil_x(-W/2, W, [[0, 0], [panel_y0 + 1, 0],
                                       [panel_y0 + 1 + h_bajo * tan(inclinacion), h_bajo],
                                       [0, h_bajo]]);
                    translate([-W/2, 0, 0]) cube([W, y_techo, z_techo]);
                }
                for (i = [0:3])
                    perfil_x(bx(i) - bahia/2, bahia,
                             [[pared_frontal, suelo], [panel_y0, suelo],
                              [panel_y0 + 200 * tan(inclinacion), 200], [pared_frontal, 200]]);
            }
            panel();
            // retenes elasticos con diente
            for (i = [0:3]) {
                rw = bahia - 2 * reten_hueco_lateral;
                translate([bx(i) - rw/2, diente_y, 0]) cube([rw, reten_grosor, hc + diente_r + 1]);
                translate([bx(i) - rw/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(rw)
                    hull() {
                        translate([diente_y, hc]) circle(r = diente_r);
                        translate([diente_y + reten_grosor/2, hc - 2 * diente_r]) square(0.01, center = true);
                    }
            }
        }
        // agujero del eje (teardrop) con avellanado para la cabeza
        translate([-W/2 - 1, yc, hc]) lagrima(eje_d + holgura_eje_pared, W - pared_ext + 1);
        translate([W/2 - pared_ext - 1, yc, hc]) lagrima(eje_d + ajuste_eje_final, pared_ext + 2);
        translate([-W/2 - 1, yc, hc]) lagrima(cabeza_d + 0.6, cabeza_l + 0.2 + 1);
        // agujeros para las espigas de la visera
        for (x = pos_espigas()) translate([x, y_techo/2, z_techo - espiga_l - 0.5])
            cylinder(d = espiga_d + holgura_espiga, h = espiga_l + 1);
        // ventanas
        for (i = [0:3])
            translate([bx(i) - vent_w/2, -1, hc - vent_h/2]) cube([vent_w, pared_frontal + 2, vent_h]);
        // etiquetas grabadas
        for (k = [0:1]) {
            cx = (bx(2*k) + bx(2*k + 1)) / 2;
            translate([cx, prof_etiqueta, (suelo + hc - vent_h/2) / 2])
                rotate([90, 0, 0]) linear_extrude(prof_etiqueta + 1)
                    text(etiquetas[k], size = tam_etiqueta, font = fuente,
                         halign = "center", valign = "center");
        }
    }
}

// ---------- Visera (coordenadas de montaje) ----------
function pos_espigas() = [-W/2 + pared_ext/2, (bx(1) + bx(2))/2, W/2 - pared_ext/2];

module visera() {
    translate([0, 0, z_techo]) {
        difference() {
            hull() {
                translate([-W/2, 0, 0]) cube([W, y_techo - 1, visera_grosor]);
                translate([-W/2, 0, 0]) cube([W, y_techo, visera_grosor - 0.8]);
            }
        }
        for (x = pos_espigas()) translate([x, y_techo/2, -espiga_l])
            cylinder(d1 = espiga_d - 0.4, d2 = espiga_d, h = espiga_l + e);
    }
}

// ---------- Salidas ----------
module rueda_impresion() { translate([0, 0, ancho_rueda/2]) rotate([0, -90, 0]) rueda(0); }
module visera_impresion() { translate([0, 0, z_techo + visera_grosor]) rotate([180, 0, 0]) visera(); }
module eje_impresion()   { translate([0, 0, eje_d/2 - eje_plano]) eje(); }

if (pieza == "conjunto") {
    color("SteelBlue") base();
    for (i = [0:3]) color("Orange") translate([bx(i), yc, hc]) rueda(mostrar[i]);
    color("Silver") translate([-W/2 + 0.2, yc, hc]) eje();
    color("SkyBlue") visera();
    // carta de muestra
    color("White", 0.8) translate([0, panel_y0, 0]) rotate([-inclinacion, 0, 0])
        translate([-(carta_ancho + extra_funda_ancho)/2, panel_marco + 0.4, s_ranura])
            cube([carta_ancho + extra_funda_ancho, 0.6, carta_h]);
}
else if (pieza == "base")   base();
else if (pieza == "rueda")  rueda_impresion();
else if (pieza == "ruedas") for (i = [0:3]) translate([(i % 2) * (2*R + 4), floor(i / 2) * (2*R + 4), 0]) rueda_impresion();
else if (pieza == "eje")    eje_impresion();
else if (pieza == "visera") visera_impresion();
else if (pieza == "corte") intersection() {
    union() { color("SteelBlue") base(); color("Orange") translate([bx(0), yc, hc]) rueda(mostrar[0]);
              color("Silver") translate([-W/2 + 0.2, yc, hc]) eje(); color("SkyBlue") visera(); }
    translate([bx(0), -1, -1]) cube([W, panel_y0 + pie + 40, s_top + 20]);
}
else if (pieza == "kit") {
    base();
    for (i = [0:3]) translate([W/2 + R + 6, i * (2*R + 4) - 20, 0]) rueda_impresion();
    translate([-W/2, -15, 0]) eje_impresion();
    translate([0, -30 - y_techo, 0]) visera_impresion();
}
