// ---------------------------------------------------------------------------
// PLANTILLA DE PROYECTO
// 1. Copia la carpeta plantilla/ a proyectos/<nombre-del-proyecto>/
// 2. Renombra este archivo a <nombre-del-proyecto>.scad (mismo nombre que la carpeta)
// 3. Rellena la cabecera @... y los parámetros, y borra este bloque de ayuda
// 4. Ejecuta:  python scripts/renderizar.py <nombre-del-proyecto>
// ---------------------------------------------------------------------------
// @titulo: Nombre legible del proyecto
// @descripcion: Qué es, para qué sirve y cualquier detalle importante, en una o dos frases.
// @categoria: Sin categoría
// @estado: En desarrollo
// @material: PLA
// @etiquetas: etiqueta1, etiqueta2
// Imágenes extra (opcional, una línea por vista):  nombre | parámetros -D de OpenSCAD
// @imagen: detalle | -D vista="detalle"

/* [Dimensiones] */
// Descripción del parámetro (unidades)
ancho = 50; // [10:1:200]
// Descripción del parámetro (unidades)
alto = 20; // [5:0.5:100]

/* [Opciones] */
// Un sí/no se muestra como casilla en el Customizer
con_agujeros = true;
// Lista desplegable con etiquetas
vista = "normal"; // [normal:Vista normal, detalle:Vista de detalle]

/* [Hidden] */
// Lo que va aquí no aparece en el Customizer ni en la documentación
$fn = 48;

module pieza() {
    cube([ancho, ancho, alto]);
}

pieza();
