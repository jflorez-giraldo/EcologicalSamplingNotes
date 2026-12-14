# Ejecutar con Rscript --vanilla desde la raíz del proyecto.
dir.create(".rpy2-library/advanced", recursive = TRUE, showWarnings = FALSE)
lib <- normalizePath(".rpy2-library/advanced")
.libPaths(c(lib, .Library), include.site = FALSE)
paquetes <- c("survey", "sampling", "TeachingSampling", "spsurvey", "sf",
              "units", "spdep", "terra", "spatstat.data", "nlme",
              "Distance", "Rcapture", "secr", "WeightedCluster", "srvyr",
              "unmarked", "survival", "vegan", "popbio")
faltan <- setdiff(paquetes, rownames(installed.packages()))
if (length(faltan)) {
  install.packages(faltan, lib = lib, repos = "https://cloud.r-project.org")
}
stopifnot(all(vapply(paquetes, requireNamespace, logical(1), quietly = TRUE)))
writeLines(R.home(), ".rpy2-library/R_HOME")
print(vapply(paquetes, function(p) as.character(packageVersion(p)), character(1)))
