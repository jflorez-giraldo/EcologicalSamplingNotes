"""Genera cuadernos Python autocontenidos a partir de los IPYNB de R."""
import json
import re
from pathlib import Path

base = Path("scripts/puente")
inicio = (base / "inicio.py").read_text(encoding="utf-8")
partes = re.split(r"^# ((?:chapter|practica)[^\n]+)\n",
                  (base / "analisis.R").read_text(encoding="utf-8"), flags=re.M)
analisis = dict(zip(partes[1::2], partes[2::2]))
secciones = re.split(r"^# ((?:chapter|practica)[^\n]+)\n",
                     (base / "lectura.py").read_text(encoding="utf-8"), flags=re.M)
lectura = dict(zip(secciones[1::2], secciones[2::2]))
destino = Path("notebooks/python")
destino.mkdir(exist_ok=True)
fuentes = sorted(Path("notebooks/ipynb").glob("*.ipynb"))
if set(analisis) != {p.stem for p in fuentes}:
    raise ValueError("Cada fuente requiere un análisis final")


def celda(tipo, texto):
    c = dict(cell_type=tipo, metadata={}, source=texto.splitlines(keepends=True))
    if tipo == "code":
        compile(texto, "<celda>", "exec")
        c.update(execution_count=None, outputs=[])
    return c


for ruta in fuentes:
    original = json.loads(ruta.read_text(encoding="utf-8"))
    titulo = (Path("chapters") / (ruta.stem + ".qmd")).read_text(encoding="utf-8")
    titulo = titulo.split('title: "', 1)[1].split('"', 1)[0]
    intro = (f"# {titulo}\n\nUse un kernel Python con rpy2 y los paquetes de R del "
             "proyecto. Ejecute en orden. Complete los ejercicios antes de ejecutarlos. "
             "La última sección devuelve los indicadores a Python.")
    celdas = [celda("markdown", intro), celda("code", inicio)]
    for c in original["cells"]:
        texto = "".join(c["source"])
        if c["cell_type"] == "markdown":
            texto = re.sub(r"\A---\n.*?\n---\n?", "", texto, flags=re.S)
            texto = re.sub(r"^:::+.*$", "", texto, flags=re.M)
            if texto.strip():
                celdas.append(celda("markdown", texto.strip()))
            continue
        # Usar una cadena literal para conservar barras de las expresiones R.
        if '"""' in texto:
            raise ValueError(ruta)
        bloque = celda("code", 'ejecutar(r"""\n' + texto + '\n""")')
        if "#| eval: false" in texto:
            bloque["metadata"]["tags"] = ["skip-execution"]
        celdas.append(bloque)
    celdas.append(celda("markdown", "## Lectura de resultados en Python\n\n"
                        "Identifique la unidad de cada valor y explique qué conclusión "
                        "cambiaría al modificar el diseño o los supuestos."))
    cierre = 'valores = r(r"""\n' + analisis[ruta.stem] + '""")\n' + """
from math import isfinite
resultados = dict(zip(valores.names, map(float, valores)))
assert len(resultados) == len(valores) and all(map(isfinite, resultados.values()))
for indicador, valor in resultados.items():
    print(f"{indicador:26s} {valor:12.4f}")
"""
    cierre += "\nx = resultados\n" + lectura[ruta.stem]
    celdas.append(celda("code", cierre))
    kernel = dict(name="python3", display_name="Python 3", language="python")
    nb = dict(nbformat=4, nbformat_minor=4, metadata=dict(kernelspec=kernel), cells=celdas)
    (destino / ruta.name).write_text(json.dumps(nb, ensure_ascii=False, indent=1)
                                     + "\n", encoding="utf-8")
print(f"{len(fuentes)} notebooks Python generados")
