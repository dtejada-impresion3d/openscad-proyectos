#!/usr/bin/env python3
"""Regenera el índice del README principal y la ficha (README) de cada proyecto.

Solo se reescribe lo que hay entre los marcadores AUTO de cada README; el resto
(notas, historial, fotos de impresiones...) se conserva tal cual.

Uso:  python scripts/generar_indice.py
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from scad_meta import Proyecto, buscar_proyectos  # noqa: E402

RAIZ = Path(__file__).resolve().parent.parent
INICIO = "<!-- AUTO:INICIO - no editar a mano, lo genera scripts/generar_indice.py -->"
FIN = "<!-- AUTO:FIN -->"
RE_BLOQUE = re.compile(r"<!-- AUTO:INICIO.*?-->.*?<!-- AUTO:FIN -->", re.S)
EXT_IMG = (".png", ".jpg", ".jpeg", ".gif", ".webp")
META_FICHA = [
    ("categoria", "Categoría"),
    ("estado", "Estado"),
    ("material", "Material"),
    ("etiquetas", "Etiquetas"),
    ("autor", "Autor"),
    ("licencia", "Licencia"),
]


def celda(texto: str) -> str:
    return texto.replace("|", "\\|").replace("\n", " ")


def imagenes(p: Proyecto) -> tuple[Path | None, list[Path]]:
    """Devuelve (imagen principal, resto de imágenes) del proyecto."""
    carpeta = p.ruta.parent / "imagenes"
    if not carpeta.is_dir():
        return None, []
    todas = sorted(f for f in carpeta.iterdir() if f.suffix.lower() in EXT_IMG)
    principal = next((f for f in todas if f.stem == p.nombre), None)
    resto = [f for f in todas if f != principal]
    return principal, resto


def reemplazar_bloque(ruta: Path, bloque: str, plantilla_nueva: str) -> None:
    contenido_auto = f"{INICIO}\n{bloque.rstrip()}\n{FIN}"
    if ruta.exists():
        texto = ruta.read_text(encoding="utf-8")
        if RE_BLOQUE.search(texto):
            texto = RE_BLOQUE.sub(lambda _: contenido_auto, texto, count=1)
        else:
            texto = texto.rstrip() + "\n\n" + contenido_auto + "\n"
    else:
        texto = plantilla_nueva.replace("{AUTO}", contenido_auto)
    ruta.write_text(texto, encoding="utf-8", newline="\n")


# ---------------------------------------------------------------- fichas ----

def ficha(p: Proyecto) -> str:
    carpeta = p.ruta.parent
    lineas = [f"# {p.titulo}", ""]
    if p.meta.get("descripcion"):
        lineas += [p.meta["descripcion"], ""]

    principal, resto = imagenes(p)
    if principal:
        lineas += [f"![{p.titulo}](imagenes/{principal.name})", ""]

    filas = [(et, p.meta[k]) for k, et in META_FICHA if p.meta.get(k)]
    if filas:
        lineas += ["| | |", "|---|---|"]
        lineas += [f"| **{et}** | {celda(v)} |" for et, v in filas]
        lineas.append("")

    lineas += ["## Parámetros", ""]
    if not p.parametros:
        lineas += ["_Este diseño no tiene parámetros configurables._", ""]
    for grupo, params in p.grupos().items():
        lineas += [f"### {grupo}", ""]
        lineas += [
            "| Parámetro | Por defecto | Rango / opciones | Descripción |",
            "|---|---|---|---|",
        ]
        for prm in params:
            lineas.append(
                f"| `{prm.nombre}` | `{celda(prm.valor)}` | "
                f"{celda(prm.rango_legible()) or '—'} | {celda(prm.descripcion) or '—'} |"
            )
        lineas.append("")

    if resto:
        lineas += ["## Imágenes", ""]
        vistas = {v.nombre: v for v in p.vistas}
        for img in resto:
            nombre = img.stem.removeprefix(f"{p.nombre}-")
            pie = nombre.replace("-", " ").replace("_", " ").capitalize()
            v = vistas.get(nombre)
            titulo = f"**{pie}**"
            if v and v.argumentos:
                titulo += f" — `{v.argumentos}`"
            lineas += [titulo, "", f"![{pie}](imagenes/{img.name})", ""]

    ejemplo = " ".join(
        f"-D {q.nombre}={q.valor}" for q in p.parametros[:2] if q.tipo == "número"
    )
    lineas += [
        "## Cómo usarlo",
        "",
        f"1. Abre `{p.ruta.name}` en OpenSCAD.",
        "2. Ventana → **Customizer** para cambiar los parámetros con controles.",
        "3. F6 para renderizar y F7 para exportar el STL.",
        "",
        "Desde la línea de comandos:",
        "",
        "```bash",
        f"openscad -o {p.nombre}.stl {ejemplo} {p.ruta.name}".replace("  ", " "),
        "```",
        "",
    ]

    otros = sorted(
        f.name for f in carpeta.iterdir()
        if f.is_file() and f != p.ruta and f.name.lower() != "readme.md"
    )
    if otros:
        lineas += ["## Archivos", ""] + [f"- [`{n}`]({n})" for n in otros] + [""]
    return "\n".join(lineas)


PLANTILLA_FICHA = """{AUTO}

## Notas

<!-- Esta sección es libre: ajustes de impresión, problemas encontrados,
     fotos de piezas impresas, cambios entre versiones... -->

- Ajustes de impresión probados: _pendiente_
"""


# ---------------------------------------------------------------- índice ----

def indice(proyectos: list[Proyecto]) -> str:
    if not proyectos:
        return "_Todavía no hay proyectos._"
    por_categoria: dict[str, list[Proyecto]] = {}
    for p in proyectos:
        por_categoria.setdefault(p.meta.get("categoria", "Sin categoría"), []).append(p)

    lineas = [
        f"**{len(proyectos)} proyecto(s)** · "
        + " · ".join(f"[{c}](#{ancla(c)}) ({len(ps)})" for c, ps in sorted(por_categoria.items())),
        "",
    ]
    for cat, ps in sorted(por_categoria.items()):
        lineas += [f"### {cat}", ""]
        lineas += [
            "| Vista | Proyecto | Descripción | Parámetros | Estado |",
            "|:---:|---|---|:---:|---|",
        ]
        for p in sorted(ps, key=lambda x: x.titulo.lower()):
            rel = p.ruta.parent.relative_to(RAIZ).as_posix()
            principal, _ = imagenes(p)
            mini = (
                f'<a href="{rel}/"><img src="{rel}/imagenes/{principal.name}" width="140"></a>'
                if principal else "—"
            )
            etiquetas = p.meta.get("etiquetas", "")
            desc = celda(p.meta.get("descripcion", ""))
            if etiquetas:
                desc += "<br><sub>" + " ".join(f"`{e.strip()}`" for e in etiquetas.split(",")) + "</sub>"
            lineas.append(
                f"| {mini} | [**{celda(p.titulo)}**]({rel}/)<br><sub>`{p.ruta.name}`</sub> "
                f"| {desc} | {len(p.parametros)} | {celda(p.meta.get('estado', '—'))} |"
            )
        lineas.append("")
    return "\n".join(lineas)


def ancla(texto: str) -> str:
    t = texto.lower().strip()
    t = re.sub(r"[^\w\s-]", "", t)
    return re.sub(r"\s+", "-", t)


def main() -> None:
    proyectos = buscar_proyectos(RAIZ)
    for p in proyectos:
        reemplazar_bloque(p.ruta.parent / "README.md", ficha(p), PLANTILLA_FICHA)
        print(f"Ficha actualizada: {p.ruta.parent.relative_to(RAIZ).as_posix()}/README.md")
    reemplazar_bloque(RAIZ / "README.md", indice(proyectos), "{AUTO}\n")
    print(f"Índice actualizado con {len(proyectos)} proyecto(s)")


if __name__ == "__main__":
    main()
