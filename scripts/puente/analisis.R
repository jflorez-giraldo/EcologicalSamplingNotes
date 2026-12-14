# chapter01
dis <- survey::svydesign(ids=~1, fpc=~poblacion,
                         data=transform(s_mas, poblacion=nrow(U)))
m <- survey::svymean(~Sepal.Length, dis)
stopifnot(abs(coef(m)[1]-ybar)<1e-8, abs(survey::SE(m)[1]-se_mas)<1e-8)
c(media_cm=unname(coef(m)), EE=unname(survey::SE(m)), LI=ic_mas[1], LS=ic_mas[2])
# chapter02
pi_i <- rep(nrow(s_mas)/nrow(U), nrow(s_mas))
ht <- sampling::HTestimator(s_mas$Volume, pi_i)
dis <- survey::svydesign(ids=~1, fpc=~poblacion,
                         data=transform(s_mas, poblacion=nrow(U)))
total <- survey::svytotal(~Volume, dis)
tabla <- srvyr::summarise(srvyr::as_survey(dis), volumen=srvyr::survey_total(Volume))
stopifnot(abs(ht-coef(total))<1e-7, abs(ht-tabla$volumen)<1e-7)
stopifnot(sum(pres)==23, length(redes)==6, res_red[["esfuerzo"]]==39)
c(costo_red=costo_medio, HT_red=res_red[["HT"]],
  RMSE_HT=sqrt(mean(errores[,"HT"]^2)), RMSE_MAS=sqrt(mean(errores[,"MAS_costo"]^2)),
  total_HT=as.numeric(ht), EE=as.numeric(survey::SE(total)), error_censo=as.numeric(ht)-sum(U$Volume))
# chapter02-planificacion
dis <- survey::svydesign(ids=~1, fpc=~poblacion, data=transform(s, poblacion=nrow(U)))
cal <- survey::calibrate(dis, ~x_aux, c("(Intercept)"=nrow(U), x_aux=sum(U$x_aux)))
total <- survey::svytotal(~Volume, cal)
stopifnot(abs(coef(total)-Y_cal)<1e-6)
c(visitas_90=k90, visitas_precision=plan_vis$K[which.min(plan_vis$EE_referencia)], total_calibrado=as.numeric(coef(total)), EE=as.numeric(survey::SE(total)),
  inviables=sum(!sensibilidad$factible), deficit_fila15=sensibilidad$n_contactar[15]-N)
# chapter03
set.seed(310)
# La cuadrícula conserva las distancias locales en metros. Solo se usa para selección.
puntos <- sf::st_as_sf(marco, coords=c("UTM.EW","UTM.NS"), crs=32617)
grts <- spsurvey::grts(puntos, n_base=nrow(s))$sites_base
stopifnot(nrow(grts)==nrow(s), all(grts$wgt>0))
c(Byth=unname(por_area(completas)["Byth"]), robles=nrow(robles), MAS=D_hat, EE_MAS=SE_D, GRTS=weighted.mean(grts$tallos, grts$wgt),
  censo=mean(marco$tallos))
# chapter04
dens <- fit_final$dht$individuals$D
stopifnot(nrow(dens)==1, dens$lcl <= dens$Estimate, dens$Estimate <= dens$ucl)
c(CV_centro=mar$CV_pct[2]/100, CV_sur=mar$CV_pct[3]/100, densidad=dens$Estimate, EE=dens$se, LI=dens$lcl, LS=dens$ucl, CV=dens$cv)
# chapter05
c(eventos_100_dias=tasa, LI=resultado_tasa$LI_95, LS=resultado_tasa$LS_95,
  dispersion=as.numeric(dispersion)[1])
# chapter06
cerrado <- Rcapture::closedp(as.matrix(v1[cols_y]))$results
# Ejemplo espacial independiente incluido en secr. No se imputan ubicaciones a ALFL.
loadNamespace("secr")
data(secrdemo, package="secr")
espacial <- predict(secrdemo.0)
c(remocion=rem$N, regresion=unname(N_reg), EE_venados=ee_ven, N_perfil=m0$N, N_loglineal=cerrado["M0","abundance"], EE=cerrado["M0","stderr"],
  demo_D_ha=espacial["D","estimate"], demo_LI=espacial["D","lcl"], demo_LS=espacial["D","ucl"])
# chapter07
c(colonizacion=pr_din[[2]], extincion=pr_din[[3]], inicio=tray[1], fin=tray[9], ocupacion_media=mean(psi_hat), deteccion_media=mean(p_hat),
  sitios_ocupados_sin_registro=sum(psi_hat*(1-p_hat)^3))
# chapter08
c(efecto_N=unname(coef(fit)["N1"]), LI=intervals["N1",1], LS=intervals["N1",2],
  efecto_sin_bloque=unname(coef(lm(yield~N+P+K,data=d))["N1"]))
# chapter08-transversal
c(prev_cruda=mean(nhanes$HI_CHOL,na.rm=TRUE), prev_ponderada=p_obs, EE=as.numeric(survey::SE(prev)), faltantes=q_ausente)
# chapter08-epidemiologia
# Sesión 4. Ejemplo transversal independiente de los dos estudios de la sesión 5.
data(nhanes, package="survey")
encuesta <- survey::svydesign(ids=~SDMVPSU, strata=~SDMVSTRA,
                             weights=~WTMEC2YR, nest=TRUE, data=nhanes)
prev <- survey::svymean(~HI_CHOL, encuesta, na.rm=TRUE)
stopifnot(sum(is.na(nhanes$HI_CHOL)) == 745)
hr <- exp(c(coef(fit_cox)["sexMujer"], confint(fit_cox)["sexMujer",]))
c(prev_cruda=mean(nhanes$HI_CHOL, na.rm=TRUE),
  prev_ponderada=as.numeric(coef(prev)), EE_prev=as.numeric(survey::SE(prev)),
  OR_alcohol=unname(exp(coef(fit_esoph)[grep("^alcgp",names(coef(fit_esoph)))[1]])),
  HR_mujer=hr[[1]], LI_HR=hr[[2]], LS_HR=hr[[3]])
# chapter09
c(pendiente_panel=unname(nlme::fixef(m_pend)["t100"]), var_inicio=var_entre[1], var_final=tail(var_entre,1)[[1]], cambio_anual_pct=annual_change[[1]], LI=annual_change[[2]], LS=annual_change[[3]], phi=co[["ar1"]])
# chapter10
c(phi_diaria=unname(plogis(b_pol[1])), p_recaptura=unname(plogis(b_pol[2])), N_22=N_aj[[3]], lambda=asymptotic[["lambda"]], LI=boot_intervals["lambda",1],
  LS=boot_intervals["lambda",3], crecimiento_pct=100*(asymptotic[["lambda"]]-1))
# chapter11
# Dos objetivos descriptivos. Igual peso por sitio o igual peso total por manejo.
w <- 1/as.numeric(table(env$Management)[env$Management])
pam <- function(pesos) WeightedCluster::wcKMedoids(bray, k=4, weights=pesos, cluster.only=TRUE)
a <- pam(rep(1,nrow(comm)))
b <- pam(w/mean(w))
pares <- upper.tri(as.matrix(bray))
c(lista_1=unname(esfuerzo_com[1,"media"]), lista_3=unname(esfuerzo_com[3,"media"]), riqueza_media=mean(richness), riqueza_por_manejo=weighted.mean(richness,w),
  pares_que_cambian=mean((outer(a,a,"==") != outer(b,b,"=="))[pares]))
# chapter11-interacciones
c(dif_global=contr_cam[1,3], dif_sin=contr_cam[2,3], dif_con=contr_cam[3,3], Pianka=pianka(use_prop[1,],use_prop[2,]), bosque_A=selection_ratio[1,1],
  bosque_B=selection_ratio[2,1], conectancia=connectance)
# chapter12
c(fraccion_H=frac_contraste[["Hummock"]], media=richness_result[["estimate"]], LI=richness_result[["lower"]],
  LS=richness_result[["upper"]], contraste=richness_contrast[["difference"]])
# practica01
c(poblacion=N, piloto=nrow(piloto), sd_piloto=sd(piloto$Volume))
# practica02
set.seed(202)
ids <- which(TeachingSampling::S.SI(nrow(U),10)>0)
stopifnot(length(ids)==10)
c(n=length(ids), media_muestra=mean(U$Volume[ids]), media_marco=mean(U$Volume),
  RMSE_MAS=res_geo["MAS","RMSE"], RMSE_GRTS=res_geo["GRTS","RMSE"],
  radio_MAS=res_geo["MAS","radio_m"], radio_GRTS=res_geo["GRTS","radio_m"])
# practica03
c(parcelas=nrow(marco), media_tallos=mean(marco$tallos), DE=sd(marco$tallos),
  I_lado=moran_geo["lado","I"], I_diagonal=moran_geo["diagonal","I"],
  p_lado=moran_geo["lado","p"], p_diagonal=moran_geo["diagonal","p"])
# practica04
c(casos=sum(d_esoph$ncases), controles=sum(d_esoph$ncontrols),
  eventos=sum(d_lung$event), censuras=sum(!d_lung$event))
# practica05
c(individuos_A=nrow(use_A), individuos_B=nrow(use_B), disponibilidad=sum(availability),
  w_total=seleccion_geo["completo","bosque"], w_oeste=seleccion_geo["oeste","bosque"])
