# Ejecutar los bloques publicados para detectar cambios en la descarga.
nb <- jsonlite::read_json("notebooks/ipynb/chapter02-planificacion.ipynb")
for (label in c("plan-auditoria", "plan-funciones", "plan-sensibilidad")) {
  blocks <- Filter(function(cell) {
    cell$cell_type == "code" &&
      any(trimws(unlist(cell$source)) == paste("#| label:", label))
  }, nb$cells)
  stopifnot(length(blocks) == 1L)
  eval(parse(text = paste0(blocks[[1]]$source, collapse = "")))
}
stopifnot(
  all(plan_media[c("n_completa", "n_contactar")] == c(24, 29)),
  all(plan_prop[c("n_completa", "n_contactar")] == c(24, 29)),
  nrow(sensibilidad) == 54, sum(!sensibilidad$factible) == 11,
  sensibilidad$margen[15] > sensibilidad$d[15],
  n_media(31, 22, 4, deff = 1.3, respuesta = 0.75)["esperadas"] == 23.25
)

for (args in list(list(N = 1), list(N = 3.5), list(d = 0), list(d = Inf),
                  list(conf = 0), list(conf = 1), list(deff = -1),
                  list(respuesta = -0.5), list(respuesta = 1.1),
                  list(respuesta = NA_real_), list(d = c(1, 2)))) {
  common <- modifyList(list(N = 31, d = 0.12), args)
  stopifnot(inherits(try(do.call(n_media, c(common, S = 12)), silent = TRUE), "try-error"),
            inherits(try(do.call(n_proporcion, common), silent = TRUE), "try-error"))
}
stopifnot(inherits(try(n_media(31, 0, 4), silent = TRUE), "try-error"),
          inherits(try(n_proporcion(31, 0, 0.1), silent = TRUE), "try-error"),
          inherits(try(n_proporcion(31, 1, 0.1), silent = TRUE), "try-error"))
message("Planificación verificada.")
