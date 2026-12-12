#!/usr/bin/env Rscript

project_root <- normalizePath(getwd(), mustWork = TRUE)
chapter_dir <- file.path(project_root, "chapters")
qmd_dir <- file.path(project_root, "notebooks", "qmd")
ipynb_dir <- file.path(project_root, "notebooks", "ipynb")

dir.create(qmd_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(ipynb_dir, recursive = TRUE, showWarnings = FALSE)

chapters <- list.files(chapter_dir, pattern = "\\.qmd$", full.names = TRUE)

if (length(chapters) == 0L) {
  message("No se encontraron capítulos QMD.")
  quit(status = 0L)
}

expected_qmd <- basename(chapters)
expected_ipynb <- sub("\\.qmd$", ".ipynb", expected_qmd)
stale_qmd <- setdiff(list.files(qmd_dir, pattern = "\\.qmd$"), expected_qmd)
stale_ipynb <- setdiff(list.files(ipynb_dir, pattern = "\\.ipynb$"), expected_ipynb)

unlink(file.path(qmd_dir, stale_qmd))
unlink(file.path(ipynb_dir, stale_ipynb))

quarto <- Sys.which("quarto")
if (!nzchar(quarto)) {
  stop("No se encontró Quarto en PATH.")
}

bib <- system2(quarto, c("pandoc", "-f", "bibtex", "-t", "csljson",
                         "references.bib"), stdout = TRUE)
stopifnot(is.null(attr(bib, "status")))
refs <- jsonlite::fromJSON(paste(bib, collapse = "\n"), simplifyVector = FALSE)
keys <- vapply(refs, function(x) x$id, character(1))
stopifnot(!anyDuplicated(keys))

for (chapter in chapters) {
  target_qmd <- file.path(qmd_dir, basename(chapter))
  target_ipynb <- file.path(
    ipynb_dir,
    sub("\\.qmd$", ".ipynb", basename(chapter))
  )

  source <- readLines(chapter, warn = FALSE, encoding = "UTF-8")
  stopifnot(source[1] == "---", sum(source == "{{< chapter-actions >}}") == 1)
  source <- source[source != "{{< chapter-actions >}}"]
  # Una descarga individual no dispone de los demás capítulos.
  source <- gsub("\\[([^]]+)\\]\\([^)]+[.]qmd\\)", "\\1", source)
  tokens <- unlist(regmatches(source, gregexpr("@[[:alnum:]_-]+", source)))
  cited <- refs[keys %in% substring(tokens, 2)]
  standalone <- append(source, "lang: es", after = 1L)
  if (length(cited)) {
    entries <- vapply(cited, function(ref)
      as.character(jsonlite::toJSON(ref, auto_unbox = TRUE)), character(1))
    standalone <- append(standalone, c("references:", paste("  -", entries)), after = 1L)
  }
  writeLines(standalone, target_qmd, useBytes = TRUE)
  # La conversión solo necesita metadatos. Evitamos buscar IRkernel en el
  # servidor de publicación o incluir rutas locales en las descargas.
  notebook_source <- append(source, c(
    "jupyter:",
    "  kernelspec:",
    "    name: ir",
    "    language: R",
    "    display_name: R"
  ), after = 1L)

  temporary_qmd <- tempfile(fileext = ".qmd")
  writeLines(notebook_source, temporary_qmd, useBytes = TRUE)

  status <- system2(
    quarto,
    c("convert", shQuote(temporary_qmd), "--output", shQuote(target_ipynb))
  )

  unlink(temporary_qmd)
  if (!identical(status, 0L)) {
    stop("No fue posible convertir ", basename(chapter), " a IPYNB.")
  }
  notebook <- jsonlite::read_json(target_ipynb)
  cells <- Filter(function(cell) cell$cell_type == "code", notebook$cells)
  stopifnot(notebook$metadata$kernelspec$name == "ir",
            notebook$metadata$kernelspec$language == "R",
            is.null(notebook$metadata$kernelspec$path),
            length(cells) == sum(grepl("^```[{]r", source)),
            all(vapply(cells, function(cell) length(cell$source) > 0, logical(1))))
}

message("Recursos generados para ", length(chapters), " capítulo(s).")
