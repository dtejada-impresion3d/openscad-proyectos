"""Lectura de metadatos y parámetros de archivos .scad.

Convenciones que se reconocen:

  // @titulo: ...            Cabecera del proyecto (también @descripcion, @categoria,
  // @estado: ...            @estado, @material, @etiquetas, @autor, @licencia...)
  // @imagen: nombre | -D a=1 -D b="x"   Vista extra que se renderiza como imagen

  /* [Grupo] */             Empieza un grupo de parámetros (sintaxis del Customizer)
  // Descripción            Comentario(s) justo encima = descripción del parámetro
  nombre = valor; // [min:paso:max] o [a, b, c] o [valor:Etiqueta, ...]
  /* [Hidden] */            A partir de aquí nada se documenta

La lectura de parámetros termina en el primer module/function o en [Hidden].
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path

RE_META = re.compile(r"^\s*//\s*@(\w+)\s*:\s*(.*?)\s*$")
RE_GRUPO = re.compile(r"^\s*/\*\s*\[(.+?)\]\s*\*/\s*$")
RE_PARAM = re.compile(
    r"^\s*([A-Za-z_$][\w$]*)\s*=\s*(.+?)\s*;\s*(?://\s*(.*?)\s*)?$"
)
RE_COMENTARIO = re.compile(r"^\s*//(?!\s*@)\s?(.*?)\s*$")
RE_FIN = re.compile(r"^\s*(module|function)\b")


@dataclass
class Parametro:
    nombre: str
    valor: str
    rango: str = ""
    descripcion: str = ""
    grupo: str = "Parámetros"

    @property
    def tipo(self) -> str:
        v = self.valor
        if v in ("true", "false"):
            return "sí/no"
        if v.startswith('"'):
            return "texto"
        if v.startswith("["):
            return "vector"
        try:
            float(v)
            return "número"
        except ValueError:
            return "expresión"

    def rango_legible(self) -> str:
        r = self.rango.strip()
        if not (r.startswith("[") and r.endswith("]")):
            return r
        dentro = r[1:-1].strip()
        if not dentro:
            return ""
        # Opciones separadas por comas: [a, b] o [a:Etiqueta, b:Etiqueta]
        if "," in dentro:
            opciones = []
            for op in dentro.split(","):
                op = op.strip()
                if ":" in op:
                    val, etq = op.split(":", 1)
                    opciones.append(f"`{val.strip()}` = {etq.strip()}")
                else:
                    opciones.append(f"`{op}`")
            return "<br>".join(opciones)
        partes = [p.strip() for p in dentro.split(":")]
        if len(partes) == 3:
            return f"{partes[0]} – {partes[2]} (paso {partes[1]})"
        if len(partes) == 2:
            return f"{partes[0]} – {partes[1]}"
        if len(partes) == 1:
            return f"máx. {partes[0]}"
        return r


@dataclass
class Vista:
    nombre: str
    argumentos: str


@dataclass
class Proyecto:
    ruta: Path
    meta: dict[str, str] = field(default_factory=dict)
    parametros: list[Parametro] = field(default_factory=list)
    vistas: list[Vista] = field(default_factory=list)

    @property
    def nombre(self) -> str:
        return self.ruta.stem

    @property
    def titulo(self) -> str:
        return self.meta.get("titulo", self.nombre)

    def grupos(self) -> dict[str, list[Parametro]]:
        salida: dict[str, list[Parametro]] = {}
        for p in self.parametros:
            salida.setdefault(p.grupo, []).append(p)
        return salida


def leer_scad(ruta: Path) -> Proyecto:
    proyecto = Proyecto(ruta=ruta)
    grupo = "Parámetros"
    oculto = False
    comentarios: list[str] = []

    for linea in ruta.read_text(encoding="utf-8").splitlines():
        m = RE_META.match(linea)
        if m:
            clave, valor = m.group(1).lower(), m.group(2)
            if clave == "imagen":
                nombre, _, args = valor.partition("|")
                proyecto.vistas.append(Vista(nombre.strip(), args.strip()))
            else:
                proyecto.meta[clave] = valor
            continue

        if oculto:
            continue

        if RE_FIN.match(linea):
            oculto = True
            continue

        m = RE_GRUPO.match(linea)
        if m:
            grupo = m.group(1).strip()
            if grupo.lower() in ("hidden", "oculto"):
                oculto = True
            comentarios = []
            continue

        m = RE_PARAM.match(linea)
        if m:
            nombre, valor, rango = m.group(1), m.group(2), m.group(3) or ""
            # Un comentario final que no es un rango se trata como descripción
            descripcion = " ".join(comentarios).strip()
            if rango and not rango.startswith("["):
                descripcion = (descripcion + " " + rango).strip()
                rango = ""
            if not nombre.startswith("$"):
                proyecto.parametros.append(
                    Parametro(nombre, valor, rango, descripcion, grupo)
                )
            comentarios = []
            continue

        m = RE_COMENTARIO.match(linea)
        if m and not linea.strip().startswith("// ---"):
            comentarios.append(m.group(1))
            continue

        if not linea.strip():
            comentarios = []

    return proyecto


def buscar_proyectos(raiz: Path) -> list[Proyecto]:
    """Cada carpeta de proyectos/ con un .scad del mismo nombre es un proyecto."""
    proyectos = []
    carpeta = raiz / "proyectos"
    if not carpeta.is_dir():
        return proyectos
    for sub in sorted(p for p in carpeta.iterdir() if p.is_dir()):
        principal = sub / f"{sub.name}.scad"
        if principal.exists():
            proyectos.append(leer_scad(principal))
        else:
            print(f"Aviso: {sub.name}/ no tiene {sub.name}.scad, se ignora")
    return proyectos
