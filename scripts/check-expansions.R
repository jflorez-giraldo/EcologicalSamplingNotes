# Recalcular los ejemplos desde las descargas, sin duplicar sus estimadores.
grDevices::pdf(NULL)
comprobar <- function(capitulo, etiquetas, prueba) {
  ruta <- sprintf("notebooks/ipynb/chapter%02d.ipynb", capitulo)
  celdas <- jsonlite::read_json(ruta)$cells
  for (etiqueta in etiquetas) {
    bloque <- Filter(function(celda) {
      celda$cell_type == "code" &&
        any(trimws(unlist(celda$source)) == paste("#| label:", etiqueta))
    }, celdas)
    if (length(bloque) != 1L) stop(ruta, " — revisar bloque ", etiqueta)
    eval(parse(text = paste0(bloque[[1]]$source, collapse = "")))
  }
  eval(substitute(prueba))
  message("Resultados verificados en ", ruta)
}

comprobar(2, paste0("ed-red-", 0:2), {
  stopifnot(sum(pres) == 23, length(redes) == 6, res_red["esfuerzo"] == 39,
            round(costo_medio, 2) == 41.70, nrow(ensayos) == 3000,
            mean(errores[, "HT"]^2) > mean(errores[, "MAS_costo"]^2))
})
comprobar(3, c("ed-puntos-0", "ed-puntos-1", "lansing-repeticion"), {
  stopifnot(nrow(robles) == 929, length(err_T) == 296,
            round(mean(err_T), 1) == -101.3)
})
comprobar(4, "dist-cachalotes", {
  stopifnot(is.na(mar$EE_aprox[1]), mar$EE_aprox[2] > mar$N[2],
            abs(sum(mar$esfuerzo_pct) - 100) < 1e-8)
})
comprobar(6, c("ed-rem-0", "ed-ven-0"), {
  stopifnot(sum(retiros) == 182, rem$N == 324, round(N_reg) == 350,
            round(N_ven) == 1318, round(ee_ven) == 309)
})
comprobar(10, paste0("ed-pol-", c(0, 1, 3, 2)), {
  stopifnot(sum(frec) == 140, all(round(N_aj, 1) == c(88.1, 95.9, 101.3)),
            aj_pol$convergence == 0, all(is.finite(ee_pol)))
})
comprobar(7, c("ed-din-0", "ed-din-1"), {
  stopifnot(all(dim(y_din) == c(267, 27)), sum(is.na(y_din)) == 536,
            max(abs(tray[c(1, 9)] - c(.311, .409))) < .002)
})
comprobar(9, c("ed-panel-0", "ed-panel-1"), {
  stopifnot(length(unique(panel$Tree)) == 79, length(xt) == 8,
            all(var_entre > 0), all(is.finite(res_panel)))
})
invisible(grDevices::dev.off())
