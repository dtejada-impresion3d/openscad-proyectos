# Proyectos OpenSCAD

Colección de diseños paramétricos en [OpenSCAD](https://openscad.org/) para impresión 3D.
Cada proyecto tiene su propia carpeta con el archivo `.scad`, una ficha con todos sus
parámetros explicados e imágenes del resultado.

## Índice

<!-- AUTO:INICIO - no editar a mano, lo genera scripts/generar_indice.py -->
_Todavía no hay proyectos._
<!-- AUTO:FIN -->

## Estructura del repositorio

```
proyectos/
  <nombre-proyecto>/
    <nombre-proyecto>.scad   ← archivo principal (mismo nombre que la carpeta)
    README.md                ← ficha: descripción, parámetros, imágenes, notas
    imagenes/
      <nombre-proyecto>.png          ← vista con los valores por defecto
      <nombre-proyecto>-<vista>.png  ← vistas extra declaradas con @imagen
    (otros .scad auxiliares, STL, fotos de la pieza impresa...)
plantilla/
  plantilla.scad             ← punto de partida para un proyecto nuevo
scripts/
  renderizar.py              ← genera imágenes (y STL) y actualiza el índice
  generar_indice.py          ← solo actualiza el índice y las fichas
  scad_meta.py               ← lee la cabecera y los parámetros de los .scad
```

## Añadir un proyecto nuevo

1. Copia `plantilla/` a `proyectos/<nombre-proyecto>/` (minúsculas y guiones).
2. Renombra `plantilla.scad` a `<nombre-proyecto>.scad`.
3. Rellena la cabecera y define los parámetros siguiendo las convenciones de abajo.
4. Genera imágenes, ficha e índice:
   ```bash
   python scripts/renderizar.py <nombre-proyecto>
   ```
5. Añade lo que quieras en la sección **Notas** de su `README.md` (no se sobrescribe).

## Convenciones en los `.scad`

La documentación se saca de los propios comentarios del archivo, así que basta con
mantener el `.scad` bien comentado.

**Cabecera** (al principio del archivo):

```openscad
// @titulo: Caja con tapa
// @descripcion: Caja paramétrica con tapa a presión.
// @categoria: Organización
// @estado: En desarrollo | Probado | Obsoleto
// @material: PLA, PETG
// @etiquetas: caja, tapa
// @imagen: montada | -D vista="montada"     ← imagen extra con esos parámetros
```

**Parámetros**: la sintaxis del Customizer de OpenSCAD, así funcionan igual en el programa
y en la documentación:

```openscad
/* [Dimensiones] */                  // grupo
// Ancho interior útil (mm)          // descripción: comentario justo encima
ancho = 60; // [20:1:200]            // rango  mín:paso:máx
vista = "a"; // [a:Opción A, b:Opción B]   // desplegable con etiquetas
con_tapa = true;                     // casilla sí/no

/* [Hidden] */                       // lo que va después no se documenta
$fn = 48;
```

## Requisitos

- [OpenSCAD](https://openscad.org/downloads.html) (2021.01 o posterior). Si no está en el
  `PATH`, el script lo busca en `C:\Program Files\OpenSCAD\` o en la variable `OPENSCAD`.
- Python 3.9 o posterior para los scripts (sin dependencias externas).
