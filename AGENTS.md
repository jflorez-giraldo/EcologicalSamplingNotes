# AGENTS.md

## What this repo is

- Spanish-language Quarto **book** on ecological sampling (`_quarto.yml`), rendered to HTML and PDF into `_book/` (gitignored).
- Canonical content is `chapters/*.qmd`; the site is deployed to GitHub Pages on push to `main`.
- Content rules live in `.opencoderules`: explanatory R comments, `tidyverse`/`vegan`/`lme4` where appropriate, modern `#|` chunk options, and ecological interpretation of results (not just p-values).

## Build and verify (run from repo root, in this order)

```bash
Rscript -e 'renv::restore()'
Rscript scripts/build-notebooks.R    # chapters/*.qmd -> notebooks/qmd + notebooks/ipynb (R)
Rscript scripts/check-planning.R     # asserts the planning example numbers/functions
python3 scripts/build-python.py      # notebooks/ipynb -> notebooks/python (rpy2)
quarto render                        # HTML + PDF; PDF needs LaTeX/TinyTeX
python3 scripts/check-book.py        # links, download freshness, PDF links
```

- CI (`.github/workflows/publish.yml`) runs the same pipeline on `main` with R 4.5.2, then publishes `_book/` to `gh-pages`. It uses `quarto render --profile ci`.
- Focused lab check: `python3 scripts/check-python.py chapter03` (accepts several stems). Needs `nbclient` + `nbformat` and executes each notebook end-to-end in a fresh `python3` kernel.
- `quarto render` also builds the PDF; for fast HTML-only iteration use `quarto render --to html`, but `check-book.py` still expects the PDF.

## Source vs generated

- Edit `chapters/*.qmd` only. `notebooks/qmd/`, `notebooks/ipynb/`, and `notebooks/python/` are generated; `check-book.py` fails if they are stale, missing, or not linked from the HTML.
- `scripts/build-notebooks.R` requires every chapter to start with `---` and contain exactly one `{{< chapter-actions >}}`; that shortcode emits the QMD / R-IPYNB / Python-IPYNB / PDF download buttons.
- `scripts/build-python.py` maps each notebook to sections in `scripts/puente/analisis.R` and `scripts/puente/lectura.py` by filename stem (`# chapterNN` / `# practicaNN`). Every notebook needs an entry in **both** files or the build raises. `scripts/puente/inicio.py` is the rpy2 bootstrap.
- `_extensions/chapter-actions/` is the Lua shortcode; `_freeze/` is the Quarto cache (`execute.freeze: auto`).
- Update `_quarto.yml` when adding/moving chapters, then regenerate notebooks and render. `execute-dir: project` means paths inside chunks resolve from the repo root, not from `chapters/`.

## R vs Python environments (common failure)

- Book rendering uses `renv` (`.Rprofile` sources `renv/activate.R`). Do not mix these packages into `.venv` or `.rpy2-library`.
- Python notebooks drive R through rpy2 using a **separate** library at `.rpy2-library/advanced`, created by `Rscript --vanilla scripts/puente/instalar.R`. `inicio.py` points `R_LIBS_USER` there and disables renv via `R_PROFILE_USER=/dev/null`.
- Python setup: `python3.12 -m venv .venv`, activate it, `pip install -r requirements-rpy2.txt`, then register the `eco-rpy2` kernel. Tested on macOS arm64 with CRAN R 4.6.0; Homebrew R 4.5.2 is known to fail rpy2 initialization (see `README.md`).
- Spatial labs (prácticas 2, 3, 5) need `units`, `spdep`, and `terra`. After changing spatial code, run `Rscript --vanilla scripts/puente/figuras-espaciales.R` to regenerate `resources/figures/practica0*-espacial.png`; `check-python.py` asserts each of those notebooks produces a PNG.

## Content conventions

- Write the book in Spanish (prose, captions, comments, messages).
- Keep the chapter rhythm from `README.md`: fundamentals, guided project, interpretation, exercises, autonomous project.
- Practice blocks are intentionally incomplete (`# COMPLETAR`, `____`, `#| eval: false`). The generator tags `eval: false` cells as `skip-execution`, and `check-python.py` expects that correspondence. Solutions belong in `instructor/` (gitignored/private), not in `chapters/`.
- Cite with `[@key]` from `references.bib`; duplicate BibTeX keys break `build-notebooks.R`.
- New datasets need YAML metadata in `data/metadata/` based on `resources/templates/dataset-metadata.yml`. Prefer datasets provided by R packages and do not duplicate them in `data/raw/`.
- `instructor/` and `references/` are private/gitignored: do not add them to `_quarto.yml` or public links. `planificacion/`, `PLAN_LIBRO.md`, and `REPORTE_REVISION.md` are internal editorial/verification material, not book chapters.
