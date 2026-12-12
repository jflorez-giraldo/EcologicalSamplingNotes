"""Ejecute esta celda una sola vez en un kernel nuevo."""
import os
from pathlib import Path
from tempfile import TemporaryDirectory
from IPython.display import Image, display

raiz = next((p for p in (Path.cwd(), *Path.cwd().parents)
             if (p / ".rpy2-library/advanced").is_dir()), None)
if raiz:
    os.environ["R_LIBS_USER"] = str(raiz / ".rpy2-library/advanced")
    config = raiz / ".rpy2-library/R_HOME"
    if config.exists():
        os.environ["R_HOME"] = config.read_text().strip()
# No mezclar el entorno del kernel con el renv del libro.
os.environ["R_PROFILE_USER"] = os.devnull
from rpy2 import robjects as ro

r = ro.r
print(r("R.version.string")[0])


def ejecutar(codigo):
    """Conservar objetos en R y mostrar las figuras en el notebook."""
    with TemporaryDirectory() as carpeta:
        ruta = str(Path(carpeta) / "fig-%03d.png")
        ro.globalenv["ruta_figura"] = ro.StrVector([ruta])
        r("png(ruta_figura, width=1000, height=700, res=115)")
        try:
            ro.globalenv["codigo_celda"] = ro.StrVector([codigo])
            r("""
            for (expr_celda in parse(text=codigo_celda)) {
              salida_celda <- withVisible(eval(expr_celda, envir=.GlobalEnv))
              if (salida_celda$visible) print(salida_celda$value)
            }
            """)
        finally:
            r("dev.off()")
        for archivo in sorted(Path(carpeta).glob("*.png")):
            display(Image(filename=str(archivo), width=760))
