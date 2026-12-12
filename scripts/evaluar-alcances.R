# Desde la raíz del proyecto, con el R del puente. No necesita conexión.
.libPaths(c(normalizePath(".rpy2-library/advanced", mustWork = TRUE), .Library),
          include.site = FALSE)
suppressPackageStartupMessages({
  library(spdep)
})
destino <- "planificacion/resultados"
dir.create(destino, recursive = TRUE, showWarnings = FALSE)
guardar <- function(x, nombre) {
  write.csv(x, file.path(destino, paste0(nombre, ".csv")), row.names = FALSE)
}
RNGkind("Mersenne-Twister", "Inversion", "Rejection")

# 01. El mismo experimento del capítulo, con varianza de diseño conocida.
set.seed(1102)
y <- datasets::iris$Sepal.Length
N <- length(y); n <- 30L; B <- 2000L
theta <- mean(y)
V <- (1 - n/N) * var(y)/n
sim <- replicate(B, {
  z <- y[sample.int(N, n)]
  c(media = mean(z), v = (1 - n/N)*var(z)/n)
})
e <- sim["media", ] - theta
v <- sim["v", ]
cubre <- abs(e) <= qt(.975, n-1)*sqrt(v)
resumen <- function(x) c(valor = mean(x), EE_MC = sd(x)/sqrt(length(x)))
mc <- rbind(sesgo = resumen(e), sesgo_relativo_pct = resumen(100*e/theta),
            MSE = resumen(e^2), RMSE = c(sqrt(mean(e^2)),
              sd(e^2)/sqrt(B)/(2*sqrt(mean(e^2)))),
            cobertura = resumen(cubre), sesgo_varianza = resumen(v-V),
            varianza_media = resumen(v), varianza_empirica = c(var(e),NA))
stopifnot(all(v>=0), abs(mean(e)) < 4*sd(e)/sqrt(B),
          abs(mean(v)-V) < 4*sd(v)/sqrt(B))
guardar(data.frame(metrica=rownames(mc), mc, theta, V, B), "monte-carlo")
print(mc); print(c(theta=theta, V=V))

# 03. Estadísticos globales, contraste unilateral de asociación positiva.
# El mismo conjunto de permutaciones conserva el marco y la distribución marginal.
global <- function(x, nb, B=9999L, geary_check=TRUE) {
  W <- nb2mat(nb, style="W")
  z <- x-mean(x)
  den <- sum(z^2)
  stopifnot(den>0, all(abs(rowSums(W)-1)<1e-8))
  X <- cbind(z, replicate(B, sample(z)))
  cruz <- colSums(X*(W%*%X))
  I <- cruz/den
  if (!geary_check) return(data.frame(pares=sum(card(nb))/2, I=I[1], p_I=mean(I>=I[1])))
  C <- (length(x)-1)/(2*length(x)*den) *
       (den + colSums(colSums(W)*X^2) - 2*cruz)
  lw <- nb2listw(nb, style="W")
  stopifnot(abs(I[1]-moran(x,lw,length(x),Szero(lw))$I)<1e-8,
            abs(C[1]-geary(x,lw,length(x),length(x)-1,Szero(lw))$C)<1e-8)
  data.frame(pares=sum(card(nb))/2, I=I[1], p_I=mean(I>=I[1]),
             C=C[1], p_C=mean(C<=C[1]))
}
data(BCI, BCI.env, package="vegan")
xy <- as.matrix(BCI.env[,c("UTM.EW","UTM.NS")])
x <- rowSums(BCI)
stopifnot(nrow(xy)==50, !anyDuplicated(xy), identical(rownames(BCI),rownames(BCI.env)))
lado <- dnearneigh(xy,0,101)
diag_nb <- dnearneigh(xy,0,142)
set.seed(3101)
g <- rbind(lado=global(x,lado), esquina=global(x,diag_nb))
print(g)
guardar(data.frame(vecindad=rownames(g),g), "bci-global")
D <- as.matrix(dist(xy)); u <- upper.tri(D)
par_geo <- data.frame(d=D[u], gamma=outer(x,x,"-")[u]^2/2)
par_geo$banda <- cut(par_geo$d,c(0,150,250,350,550,Inf))
semi <- aggregate(cbind(d,gamma)~banda,par_geo,mean)
semi$pares <- as.vector(table(par_geo$banda))
stopifnot(sum(semi$pares)==choose(50,2))
print(semi); guardar(semi,"bci-semivariograma")

# Los p simulados bilaterales se ajustan en una sola familia de 100 contrastes.
lw <- nb2listw(lado,style="W")
lisa <- localmoran_perm(x,lw,nsim=9999,iseed=3102,no_repeat_in_row=TRUE)
gstar <- localG_perm(x,nb2listw(include.self(lado), style="B"),
                     nsim=9999,iseed=3103,no_repeat_in_row=TRUE,
                     fix_i_in_Gstar_permutations=TRUE)
p_l <- lisa[,"Pr(z != E(Ii)) Sim"]
p_g <- attr(gstar,"internals")[,"Pr(z != E(Gi)) Sim"]
adj <- matrix(p.adjust(c(p_l,p_g),method="holm"), ncol=2)
z <- x-mean(x)
clase <- paste(ifelse(z>0,"alto","bajo"),ifelse(lag.listw(lw,z)>0,"alto","bajo"),sep="-")
locales <- data.frame(id=seq_along(x),xy,tallos=x,Ii=lisa[,"Ii"],cuadrante=clase,
                      p_Ii=p_l,Holm_Ii=adj[,1],Gi_z=as.numeric(gstar),p_Gi=p_g,Holm_Gi=adj[,2])
stopifnot(all(is.finite(adj)),all(adj>=0 & adj<=1))
print(c(crudos_I=sum(p_l<.05),crudos_G=sum(p_g<.05),Holm_I=sum(adj[,1]<.05),Holm_G=sum(adj[,2]<.05)))
guardar(locales,"bci-local")

# 12. Sitios, no individuos. Vecindad simétrica por distancias, sin inventar CRS.
data(mite,mite.xy,mite.env,package="vegan")
stopifnot(identical(rownames(mite),rownames(mite.xy)),
          identical(rownames(mite),rownames(mite.env)), !anyDuplicated(mite.xy))
riqueza <- vegan::specnumber(mite)
set.seed(1201)
sitios <- do.call(rbind,lapply(c(1.2,1.6),function(radio) {
  nb <- dnearneigh(as.matrix(mite.xy),0,radio)
  stopifnot(all(card(nb)>0),n.comp.nb(nb)$nc==1)
  lw <- nb2listw(nb,style="W")
  residuos <- residuals(lm(riqueza ~ Topo, data=mite.env))
  data.frame(radio_m=radio,componentes=n.comp.nb(nb)$nc,
             global(riqueza,nb,geary_check=FALSE),
             I_residual=moran(residuos,lw,length(riqueza),Szero(lw))$I)
}))
print(sitios); guardar(sitios,"mite-global")

# Influencia de sectores contiguos en lugar de eliminar solo un sitio.
# Cinco franjas de 2 m a lo largo del eje mayor de la parcela de 10 m.
stopifnot(all(mite.xy$y>=0 & mite.xy$y<=10))
franja <- cut(mite.xy$y,seq(0,10,by=2),include.lowest=TRUE,right=FALSE)
contraste <- function(usar) {
  grupo <- mite.env$Topo[usar]
  r <- riqueza[usar]
  stopifnot(all(c("Hummock","Blanket") %in% grupo))
  mean(r[grupo=="Hummock"])-mean(r[grupo=="Blanket"])
}
base <- contraste(rep(TRUE,length(riqueza)))
infl <- do.call(rbind,lapply(levels(franja),function(f) {
  keep <- franja!=f
  data.frame(omitida=f, excluidos=sum(!keep),
             Hummock=sum(mite.env$Topo[keep]=="Hummock"),
             Blanket=sum(mite.env$Topo[keep]=="Blanket"),
             riqueza_media=mean(riqueza[keep]),contraste=contraste(keep),
             cambio=contraste(keep)-base)
}))
stopifnot(sum(infl$excluidos)==70, abs(base-3.48951049)<1e-7)
print(infl);guardar(infl,"mite-influencia")
guardar(data.frame(paquete=c("R","vegan","spdep"),
                   version=c(as.character(getRversion()),as.character(packageVersion("vegan")),
                             as.character(packageVersion("spdep")))), "versiones")
