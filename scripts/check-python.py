"""Ejecutar los laboratorios con el mismo Python que inicia la prueba."""
from pathlib import Path
import sys
import nbformat
from nbclient import NotebookClient

rutas = sorted(Path("notebooks/python").glob("*.ipynb"))
assert rutas
for ruta in rutas:
    if sys.argv[1:] and ruta.stem not in sys.argv[1:]:
        continue
    nb = nbformat.read(ruta, as_version=4)
    nbformat.validate(nb)
    cliente = NotebookClient(nb, kernel_name="python3", timeout=300)
    cliente.execute()
    assert nb.cells[-1].outputs
    for cell in nb.cells:
        if cell.cell_type != "code":
            continue
        omitida = "skip-execution" in cell.metadata.get("tags", [])
        assert omitida == ("#| eval: false" in cell.source)
        assert (cell.execution_count is None) == omitida
    if ruta.stem in {"practica02", "practica03", "practica05"}:
        mapas = [cell for cell in nb.cells if cell.cell_type == "code"
                 and f"#| label: {ruta.stem}-espacial" in cell.source]
        assert len(mapas) == 1
        assert any("image/png" in output.get("data", {}) for output in mapas[0].outputs), ruta
    print(ruta.stem, "OK", flush=True)
