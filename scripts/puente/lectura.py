# chapter01
print(f"Semiamplitud del intervalo t: {(x['LS']-x['LI'])/2:.3f} cm. ¿Cumple una meta de 0.2 cm?")
# chapter02
print("RMSE a esfuerzo comparable (red, MAS)", x["RMSE_HT"], x["RMSE_MAS"])
censo = x["total_HT"] - x["error_censo"]
print(f"Error relativo de esta selección: {100*x['error_censo']/censo:+.2f} %. Compare con el promedio por repetición.")
# chapter02-planificacion
print("Visitas para detección del 90 % y para EE mínimo", x["visitas_90"], x["visitas_precision"])
print(f"CV del total calibrado: {100*x['EE']/x['total_calibrado']:.2f} %. En la fila 15 faltan {x['deficit_fila15']:.0f} contactos.")
# chapter03
print("Error de Byth en el cuadrado de Lansing", x["Byth"]-x["robles"])
for metodo in ("MAS", "GRTS"):
    print(f"{metodo}: desvío respecto al censo de {x[metodo]-x['censo']:+.2f} tallos/ha en esta selección.")
# chapter04
print("Razón de CV centro/sur en el estudio marino", x["CV_centro"]/x["CV_sur"])
print(f"CV de la densidad: {100*x['CV']:.1f} %. Revise además la sensibilidad al truncamiento.")
# chapter05
print(f"Amplitud del intervalo: {x['LS']-x['LI']:.1f} eventos por 100 cámara-días. ¿Qué estación domina la tasa?")
# chapter06
print("Arañas, diferencia entre regresión y perfil", x["regresion"]-x["remocion"])
print(f"Diferencia entre estimaciones cerradas: {x['N_loglineal']-x['N_perfil']:+.2f} individuos.")
print("La densidad demo_D_ha procede de capturas ficticias distintas. No se usa para convertir la abundancia anterior.")
# chapter07
print("Ocupación de equilibrio bajo tasas constantes", x["colonizacion"]/(x["colonizacion"]+x["extincion"]))
print(f"Con tres visitas se esperan {x['sitios_ocupados_sin_registro']:.1f} sitios ocupados sin detección.")
# chapter08
print(f"Cambio al retirar el bloqueo: {x['efecto_sin_bloque']-x['efecto_N']:+.3f} libras por parcela. Compare también los errores estándar.")
# chapter08-transversal
print("Diferencia en puntos porcentuales",100*(x["prev_ponderada"]-x["prev_cruda"]))
# chapter08-epidemiologia
print(f"NHANES 2009–2010: diferencia ponderada menos cruda de {100*(x['prev_ponderada']-x['prev_cruda']):+.2f} puntos porcentuales.")
print("Se excluyeron 745 indicadores faltantes. ¿Qué sesgo podría persistir? El OR de esoph y el HR de lung corresponden a otros estudios.")
# chapter09
print("Cambio de la varianza entre árboles", x["var_final"]-x["var_inicio"])
print("¿El intervalo del cambio anual contiene cero?", x["LI"] <= 0 <= x["LS"])
# chapter10
print("Probabilidad de permanencia durante dos días en las polillas", x["phi_diaria"]**2)
print("¿El intervalo de crecimiento incluye estabilidad?", x["LI"] <= 1 <= x["LS"])
# chapter11
print("Especies adicionales registradas por sitio en cámaras", x["lista_3"]-x["lista_1"])
print(f"El {100*x['pares_que_cambian']:.1f} % de los pares cambia su condición de pertenecer al mismo grupo.")
# chapter11-interacciones
print("Diferencias por sendero y global", x["dif_sin"], x["dif_con"], x["dif_global"])
print(f"Razón de selección A/B en bosque: {x['bosque_A']/x['bosque_B']:.2f}. ¿Qué información adicional permitiría estudiar competencia?")
# chapter12
print("Fracción piloto de Hummock para estimar el contraste", x["fraccion_H"])
print(f"En los sitios observados, la riqueza media fue {x['media']:.1f} especies por sitio (intervalo descriptivo {x['LI']:.1f} a {x['LS']:.1f}).")
# practica01
print(f"Fracción piloto: {100*x['piloto']/x['poblacion']:.1f} %. ¿Puede reutilizar esos datos en la muestra final?")
# practica02
print(f"Desvío de la media seleccionada: {x['media_muestra']-x['media_marco']:+.2f}. Repita con otra semilla.")
print(f"Cambio GRTS menos MAS en radio medio: {x['radio_GRTS']-x['radio_MAS']:+.2f} m.")
print(f"Cambio en RMSE: {x['RMSE_GRTS']-x['RMSE_MAS']:+.2f} tallos/ha.")
# practica03
print(f"CV entre parcelas: {100*x['DE']/x['media_tallos']:.1f} %. Distinga variación espacial de error estándar.")
print(f"Cambio de I al incluir diagonales: {x['I_diagonal']-x['I_lado']:+.3f}.")
# practica04
print(f"Fracción censurada en lung: {100*x['censuras']/(x['eventos']+x['censuras']):.1f} %. ¿Qué supuestos exige la comparación?")
# practica05
assert abs(x["disponibilidad"]-1)<1e-8
print(f"Se registraron {int(x['individuos_A']+x['individuos_B'])} individuos. Remuestree individuos dentro de especie.")
print("¿Cambia el sentido de la selección?", (x["w_total"]-1)*(x["w_oeste"]-1) < 0)
