#!/usr/bin/env python3
"""Genera las imágenes (y opcionalmente los STL) de los proyectos y actualiza el índice.

Uso:
  python scripts/renderizar.py                  # todos los proyectos
  python scripts/renderizar.py caja-con-tapa    # solo uno (o varios)
  python scripts/renderizar.py --stl            # además exporta el STL
  python scripts/renderizar.py --sin-indice     # no regenerar README

Por cada proyecto crea:
  imagenes/<nombre>.png            con los valores por defecto
  imagenes/<nombre>-<vista>.png    por cada línea  // @imagen: vista | -D ...

OpenSCAD se busca en la variable OPENSCAD, en el PATH y en la ruta de
instalación habitual de Windows/macOS.
"""

from __future__ import annotations

import argparse
import os
import shlex
import shutil
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from scad_meta import Proyecto, buscar_proyectos  # noqa: E402

RAIZ = Path(__file__).resolve().parent.parent
TAMANO = "1000,750"
OPCIONES_IMAGEN = [
    f"--imgsize={TAMANO}",
    "--viewall",
    "--autocenter",
    "--colorscheme=Tomorrow",
    "--projection=perspective",
]


def buscar_openscad() -> list[str]:
    candidatos = [
        os.environ.get("OPENSCAD"),
        shutil.which("openscad"),
        shutil.which("openscad-nightly"),
        r"C:\Program Files\OpenSCAD\openscad.exe",
        r"C:\Program Files\OpenSCAD (Nightly)\openscad.exe",
        "/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD",
    ]
    exe = next((c for c in candidatos if c and Path(c).exists()), None)
    if not exe:
        sys.exit("No encuentro OpenSCAD. Instálalo o define la variable OPENSCAD con su ruta.")
    # En Linux sin pantalla, la exportación a PNG necesita un servidor X virtual
    if sys.platform.startswith("linux") and not os.environ.get("DISPLAY") and shutil.which("xvfb-run"):
        return ["xvfb-run", "-a", exe]
    return [exe]


def ejecutar(cmd: list[str]) -> bool:
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0:
        print("  ERROR:\n    " + (r.stderr or r.stdout).strip().replace("\n", "\n    "))
        return False
    return True


def renderizar(openscad: list[str], p: Proyecto, stl: bool) -> None:
    carpeta = p.ruta.parent
    (carpeta / "imagenes").mkdir(exist_ok=True)
    trabajos = [("", "")] + [(v.nombre, v.argumentos) for v in p.vistas]
    print(f"{p.nombre}:")
    for vista, args in trabajos:
        sufijo = f"-{vista}" if vista else ""
        salida = carpeta / "imagenes" / f"{p.nombre}{sufijo}.png"
        cmd = openscad + ["-o", str(salida), *OPCIONES_IMAGEN, *shlex.split(args, posix=False), str(p.ruta)]
        if ejecutar(cmd):
            print(f"  imagen  {salida.relative_to(RAIZ).as_posix()}")
    if stl:
        salida = carpeta / f"{p.nombre}.stl"
        if ejecutar(openscad + ["-o", str(salida), str(p.ruta)]):
            print(f"  stl     {salida.relative_to(RAIZ).as_posix()}")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("proyectos", nargs="*", help="nombres de carpeta; vacío = todos")
    ap.add_argument("--stl", action="store_true", help="exportar también el STL")
    ap.add_argument("--sin-indice", action="store_true", help="no regenerar los README")
    a = ap.parse_args()

    todos = buscar_proyectos(RAIZ)
    elegidos = [p for p in todos if not a.proyectos or p.nombre in a.proyectos]
    faltan = set(a.proyectos) - {p.nombre for p in elegidos}
    if faltan:
        sys.exit("No existen: " + ", ".join(sorted(faltan)))

    openscad = buscar_openscad()
    for p in elegidos:
        renderizar(openscad, p, a.stl)

    if not a.sin_indice:
        import generar_indice
        generar_indice.main()


if __name__ == "__main__":
    main()
