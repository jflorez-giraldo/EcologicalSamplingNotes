# Desde la raíz, con el mismo R usado para scripts/puente/instalar.R.
.libPaths(c(normalizePath(".rpy2-library/advanced", mustWork = TRUE), .Library),
          include.site = FALSE)
stopifnot(all(vapply(c("sf", "units", "spsurvey", "spdep", "terra", "vegan"),
                     requireNamespace, logical(1), quietly = TRUE)))

# Leer el código de la fuente canónica. Los huecos de los alumnos no se evalúan.
generar <- function(nombre) {
  lineas <- readLines(file.path("chapters", paste0(nombre, ".qmd")), encoding = "UTF-8")
  inicios <- grep("^```[{]r[}]$", lineas)
  finales <- which(lineas == "```")
  archivo <- tempfile(fileext = ".png")
  on.exit(unlink(archivo))
  entorno <- new.env(parent = globalenv())
  png(archivo, width = 1300, height = 560, res = 125)
  tryCatch({
    for (i in inicios) {
      fin <- min(finales[finales > i])
      bloque <- lineas[seq.int(i + 1, fin - 1)]
      if (any(grepl("^#\\| eval: false", bloque))) next
      eval(parse(text = bloque), envir = entorno)
      if (any(bloque == paste0("#| label: ", nombre, "-espacial"))) break
    }
  }, finally = dev.off())
  if (nombre == "practica02") {
    stopifnot(all(dim(entorno$sim_geo) == c(50, 2, 2)),
              all(entorno$res_geo > 0))
  } else if (nombre == "practica03") {
    stopifnot(all(entorno$moran_geo[, "I"] > 0),
              all(entorno$moran_geo[, "p"] < .05))
  } else {
    stopifnot(entorno$seleccion_geo["completo", "bosque"] > 1,
              entorno$seleccion_geo["oeste", "bosque"] < 1)
  }
  destino <- file.path("resources/figures", paste0(nombre, "-espacial.png"))
  stopifnot(file.size(archivo) > 0, file.copy(archivo, destino, overwrite = TRUE))
}
for (p in c("practica02", "practica03", "practica05")) generar(p)
