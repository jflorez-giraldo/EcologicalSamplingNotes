# Ecological Sampling

Libro Quarto sobre diseño, estimación y análisis reproducible en muestreo
ecológico.

## Requisitos

- Quarto 1.5 o posterior
- Python 3 para verificar enlaces y descargas
- R 4.5 o posterior
- paquetes de R administrados con `renv`
- Jupyter e IRkernel para los notebooks de R, o Python con rpy2 para los de Python
- una distribución de LaTeX con `fvextra` para ajustar las líneas de código en el PDF

## Desarrollo local

```bash
Rscript -e 'renv::restore()'
Rscript scripts/build-notebooks.R
Rscript scripts/check-planning.R
Rscript scripts/check-expansions.R
python3 scripts/build-python.py
quarto preview
```

Para construir todas las salidas:

```bash
quarto render
python3 scripts/check-book.py
```

Los archivos de `chapters/` son la fuente canónica. Las descargas QMD e IPYNB se
generan mediante `scripts/build-notebooks.R` y `scripts/build-python.py`.
Edite la fuente de los capítulos y los análisis en `scripts/puente/` y regenere
las tres versiones. El plan de ocho sesiones está en `PLAN_LIBRO.md`.

## Arquitectura editorial

- quince capítulos y un laboratorio transversal organizados en ocho unidades;
- teoría aplicada, proyectos guiados en R y ejercicios;
- un capítulo de síntesis para proyectos completos;
- cinco prácticas progresivas, desde planificación hasta interacciones;
- casos reales documentados en `data-catalog.qmd`;
- plantillas reproducibles en `resources/templates/`; y
- materiales de enseñanza privados en `instructor/`, fuera del render público.

## Desarrollar un capítulo

1. Desarrolle el contenido dentro del archivo `chapters/chapterNN.qmd` existente.
2. Conserve fundamentos, proyecto guiado, interpretación, ejercicios y proyecto autónomo.
3. Registre fuentes en `references.bib` y cite con la sintaxis `[@clave]`.
4. Documente todo nuevo dataset con la plantilla de metadatos.
5. Genere notebooks y renderice el libro antes de publicar.

## Python con rpy2

La edición de Python usa un kernel independiente. Los modelos se ajustan en R
y Python recupera indicadores numéricos con sus nombres. Para trabajar con
todos los capítulos desde la raíz del repositorio, use Python 3.12 y una
instalación de R con biblioteca compartida compatible con Python.

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements-rpy2.txt
Rscript --vanilla scripts/puente/instalar.R
python -m ipykernel install --prefix="$PWD/.venv" --name=eco-rpy2 --display-name="Python (muestreo con R)"
```

Abra los archivos de `notebooks/python/` con el intérprete de ese entorno.
Para Jupyter instalado por separado, registre el kernel con `--user` en lugar
de `--prefix` o seleccione el intérprete de .venv en su editor.
Si descarga solo un notebook, instale sus paquetes R en una biblioteca accesible
y configure R_HOME y R_LIBS_USER antes de iniciar el kernel. Reinicie el kernel
al cambiar de capítulo. En las prácticas, sustituya los huecos antes de ejecutar
las celdas etiquetadas con `skip-execution`.

La prueba en macOS arm64 usó R 4.6.0 de CRAN y Python 3.12.14. La instalación
local de R 4.5.2 de Homebrew terminó con código 139 al inicializar rpy2.
Para elegir la distribución de CRAN en este equipo se ejecutó
`/Library/Frameworks/R.framework/Resources/bin/Rscript --vanilla scripts/puente/instalar.R`.
El instalador registra R_HOME y usa .rpy2-library/advanced, separada del
renv del libro. Instala las versiones disponibles en CRAN. Las versiones
probadas se documentan en PLAN_LIBRO.md. En Linux, sf requiere bibliotecas
de sistema para GDAL, GEOS, PROJ y udunits.

### Regenerar y comprobar los laboratorios

```bash
Rscript scripts/build-notebooks.R
python scripts/build-python.py
python -m pip install nbclient nbformat
python scripts/check-python.py
```

Para comprobar un capítulo, añada su nombre sin extensión, por ejemplo
`python scripts/check-python.py chapter03`. Las pruebas ejecutan las celdas
completas con un kernel nuevo y omiten los ejercicios sin resolver.
La publicación regenera los notebooks y comprueba sus enlaces. La prueba
estadística de Python se ejecuta localmente con el entorno ampliado.

### Extensiones espaciales de las prácticas 2, 3 y 5

Si ya dispone del puente, vuelva a ejecutar el instalador con el R del puente
para añadir units, spdep y terra. Desde la raíz, con el entorno Python activo,
ejecute estas comprobaciones. En macOS puede usar la ruta completa a Rscript de
CRAN indicada arriba.

```bash
Rscript --vanilla scripts/puente/instalar.R
Rscript --vanilla scripts/puente/figuras-espaciales.R
python scripts/check-python.py practica02 practica03 practica05
```

Las figuras de referencia se reconstruyen a partir de los QMD de las prácticas.
Tras cambiar el código espacial, regenere también los notebooks y el libro.
El entorno base de renv puede publicar las figuras guardadas sin instalar las
dependencias geoespaciales. Para ejecutar el análisis en R directamente, use
una sesión que tenga acceso a la biblioteca ampliada.
