# Comprobaciones editoriales sobre archivos y datos existentes. Ejecutar en la raíz.
.libPaths(c(normalizePath(".rpy2-library/advanced", mustWork = TRUE), .Library),
          include.site = FALSE)
options(width = 96)
capitulos <- list.files("chapters", pattern = "^chapter.*[.]qmd$", full.names = TRUE)
stopifnot(length(capitulos) == 16) # 15 capítulos y laboratorio transversal
for (f in capitulos) {
  texto <- readLines(f, warn = FALSE, encoding = "UTF-8")
  stopifnot(any(grepl("^## (Aplicación|Ejemplo|Uso frente)", texto)) ||
              any(grepl("^## Población finita", texto)),
            any(grepl("^## (Actividad propuesta|Ejercicios)", texto)))
}
# 01. El balance del marco no implica balance de una muestra aleatoria simple.
print(with(ToothGrowth, table(supp, dose)))
# 02 y planificación. Usar el piloto y los 54 escenarios del libro.
set.seed(2101)
N <- nrow(trees)
piloto <- trees[sample.int(N, 8), ]
a <- expand.grid(S = c(12, sd(piloto$Volume), 22), d = 3:5,
                 deff = c(1, 1.3), respuesta = c(.75, .85, .95))
n0 <- with(a, deff*qnorm(.975)^2*S^2/d^2)
# Mantener numéricamente fijo S permite aislar el efecto de la fórmula.
convencion_N <- ceiling(N*n0/(N-1+n0))
convencion_N1 <- ceiling(N*n0/(N+n0))
n0_convertido <- n0*(N-1)/N
stopifnot(isTRUE(all.equal(N*n0/(N+n0), N*n0_convertido/(N-1+n0_convertido))))
print(c(cambios = sum(convencion_N!=convencion_N1),
        inviables_N = sum(ceiling(convencion_N/a$respuesta)>N),
        inviables_N1 = sum(ceiling(convencion_N1/a$respuesta)>N)))
stopifnot(sum(convencion_N != convencion_N1)==12,
          all(c(sum(convencion_N/a$respuesta>N),sum(convencion_N1/a$respuesta>N))==11))
# 03 y 11. Consultar además ?vegan::varespec y ?vegan::dune para la escala.
data(varespec, varechem, dune, package="vegan")
stopifnot(identical(rownames(varespec),rownames(varechem)), nrow(varespec)==24)
print(c(fracciones=sum(varespec%%1>0), extremos_dune=range(dune)))
print(names(varechem))
# 04 y 05. No inferir el número de puntos independientes a partir de filas.
data(amakihi, DuikerCameraTraps, package="Distance")
stopifnot(all(amakihi$Area==0), all(is.na(amakihi$object)==is.na(amakihi$distance)))
print(c(filas=nrow(amakihi), detecciones=sum(!is.na(amakihi$object)),
        estratos=length(unique(amakihi$Region.Label)),
        etiquetas=length(unique(amakihi$Sample.Label)),
        combinaciones=nrow(unique(amakihi[c("Region.Label","Sample.Label")]))))
print(table(substr(unique(DuikerCameraTraps$Sample.Label),1,1)))
# 07 y 08. Comprobar réplicas y precisión del coeficiente de nitrógeno.
data(MesoCarnivores, package="unmarked")
print(dim(MesoCarnivores$coyote))
stopifnot(ncol(MesoCarnivores$coyote)==3)
efecto <- function(modelo) coef(summary(modelo))["N1",c("Estimate","Std. Error")]
tabla <- rbind(con_bloque=efecto(lm(yield~block+N+P+K,npk)),
               sin_bloque=efecto(lm(yield~N+P+K,npk)))
print(tabla)
stopifnot(abs(diff(tabla[,1]))<1e-9,tabla[1,2]<tabla[2,2])
# 10. Distinguir un destino de un individuo seguido de una nueva incorporación.
data(aq.trans, package="popbio")
print(table(aq.trans$year,aq.trans$fate))
ultimo <- subset(aq.trans, year==max(year))
print(table(ultimo$stage))
stopifnot(nrow(ultimo)==13, !any(ultimo$stage=="flower"))
stopifnot(!any(aq.trans$fate=="recruit"), any(aq.trans$stage=="recruit"))
# 12. Comprobación con las omisiones de sectores ya calculadas.
b <- read.csv("planificacion/resultados/mite-influencia.csv")
stopifnot(sum(b$excluidos)==70,all(b$contraste>0))
print(range(b$contraste))
