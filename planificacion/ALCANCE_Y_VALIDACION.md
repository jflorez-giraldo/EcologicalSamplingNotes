# Cómo evaluar y comunicar los resultados

Guía para aplicar la [matriz de los 15 capítulos](../PLAN_LIBRO.md). Una estimación debe indicar su unidad, a quién representa y qué fuentes de error siguen abiertas. La evaluación distingue tres situaciones.

- **Una muestra observada.** Se puede describir la muestra y, con un diseño o modelo justificable, estimar incertidumbre. El error verdadero suele ser desconocido.
- **Censo usado como marco didáctico.** La media del marco está disponible. Al elegir una sola muestra se conoce su error particular. Al repetir la selección se evalúa el procedimiento para ese marco.
- **Medición repetida o escenario de modelo.** Identificar qué cambia y qué se mantiene fijo. El bootstrap aproxima incertidumbre bajo supuestos. Las permutaciones evalúan una hipótesis de intercambio. Ninguna de las dos operaciones revela por sí sola la verdad poblacional.

En las pruebas de este documento solo se usaron observaciones ya disponibles. El experimento de iris repite la selección del capítulo 01. En BCI y mite se permutan valores observados o se omiten grupos de sitios. No se añaden organismos, posiciones ni atributos.

## Lista transversal de 23 criterios

Registrar cada criterio pertinente como **evaluado**, **no identificable** o **no aplicable**. Explicar las ausencias que afecten la decisión. Por ejemplo, si no se conocen las probabilidades de inclusión, no procede inventar pesos iguales para presentar una estimación de diseño.

| Criterio | Una muestra o un censo observado | Repetición sobre un marco conocido |
|---|---|---|
| 1. Parámetro | Definir cantidad, unidad, dominio, población y periodo antes de calcular. | Fijar la referencia y comprobar que todos los métodos estiman lo mismo. |
| 2. Diseño | Auditar cobertura del marco, selección, asignación, etapas, no respuesta y unidad independiente. | Reproducir las reglas reales, incluido reemplazo y esfuerzo. |
| 3. Pesos | Si existen, revisar origen, ceros, extremos, suma por dominio y balance de auxiliares. Distinguir pesos de inclusión, calibración y ponderación descriptiva. | Examinar su variación y qué sucede al truncarlos o calibrarlos. |
| 4. Estimación puntual | Comunicar magnitud, unidad y denominador. | Conservar cada estimación, también los fallos y su causa. |
| 5. Varianza | Indicar método, corrección finita, conglomerados, estratos o supuestos del modelo. | Comparar la varianza empírica de estimaciones con la media de varianzas estimadas. |
| 6. Error estándar | Informar la raíz de la varianza estimada en unidades del estimador. Distinguirla de la dispersión de los individuos. | Comparar la desviación empírica con la raíz de la varianza media. |
| 7. Intervalo | Especificar nivel, método, escala, unidad de réplica y supuestos. Un censo del marco fijo no requiere intervalo por selección. | Verificar que los extremos estén ordenados y respeten el espacio del parámetro. Registrar intervalos fallidos. |
| 8. CV | Usar 100 × EE / valor absoluto de la estimación en magnitudes de razón alejadas de cero. | Comparar precisión relativa en la misma escala. Evitarlo en diferencias cercanas a cero y pendientes con signo. |
| 9. Margen | Usar semiamplitud si el intervalo es simétrico. En otro caso, informar ambas distancias a los límites. | Informar qué fracción de muestras alcanza la precisión de planificación. |
| 10. Sesgo | Una diferencia observada respecto al censo es un error realizado. | Promediar los errores con signo. El resultado aproxima el sesgo bajo el diseño evaluado. |
| 11. Sesgo relativo | Requiere referencia conocida y con cero significativo. | Dividir el sesgo por la referencia si está suficientemente lejos de cero. |
| 12. MSE y RMSE | Un único error al cuadrado no mide el desempeño medio. | Promediar errores cuadrados y extraer la raíz. El RMSE recupera la unidad original. |
| 13. Cobertura empírica | Un intervalo concreto contiene o no contiene la referencia si esta se conoce. | Estimar la proporción de intervalos que la contienen. Separar cobertura entre ajustes válidos y frecuencia de fallos. |
| 14. Sesgo de la varianza | Generalmente desconocido. | Restar a la varianza media estimada la varianza real del estimador. Si se usa la varianza empírica como referencia, declarar que es aproximada. |
| 15. Error Monte Carlo | Solo cuando interviene una aproximación aleatoria. | Informar repeticiones, semilla, error de simulación y si las diferencias superan el ruido numérico. |
| 16. Efecto de diseño | Definir el comparador antes de dividir varianzas. | Comparar con MAS del mismo tamaño, población y estimando. La eficiencia a igual costo es otra pregunta. |
| 17. Tamaño efectivo | Para pesos positivos, el tamaño de Kish es (suma de pesos)² / suma de cuadrados. Solo resume desigualdad de pesos. | Usar n/DEFF cuando la relación varianza–tamaño lo justifique. Documentar la corrección finita y la dependencia. |
| 18. Sensibilidad | Cambiar una elección defendible, como truncamiento, radio o periodo. | Aplicar alternativas a las mismas selecciones cuando sea posible y comparar diferencias emparejadas. |
| 19. Robustez | Determinar si el signo, el orden o la decisión resisten alternativas plausibles. | Precisar qué conclusiones se mantienen y en qué condiciones fallan. |
| 20. Influencia | Retirar una unidad independiente o un bloque coherente. Revisar antes de excluir observaciones. | Registrar cambios máximos y dependencia de unidades extremas. |
| 21. Espacio | Comprobar geometría, coordenadas, soporte, esfuerzo y escala. | Mantener la estructura del marco. Una permutación espacial requiere una hipótesis de intercambio explícita. |
| 22. Detectabilidad | Distinguir ausencia, no detección y dato faltante. Requiere información del proceso de observación. | Comparar modelos de observación identificables con las visitas, distancias o historias existentes. |
| 23. Reproducibilidad | Registrar fuente, versiones, filtros, unidades, código y supuestos. | Conservar semillas, reglas de selección, fallos, resultados y condiciones de reconstrucción. |

## Qué aportaron las pruebas

### 01 · ¿El intervalo del 95 % cumple su objetivo?

En iris se conocen tanto la media de las 150 flores (5,8433 cm) como la varianza exacta de la media de 30 flores bajo MAS sin reemplazo (0,018285 cm²). En el capítulo, una muestra dio 5,73 cm. Su error de −0,1133 cm no demuestra sesgo.

Con la semilla 1102 se repitió la selección 2000 veces. Se usó el intervalo t con 29 grados de libertad y corrección finita. Las [métricas reproducibles](resultados/monte-carlo.csv) distinguen el error de muestreo del error de aproximar una propiedad mediante repeticiones.

| Propiedad estimada | Resultado | Error estándar Monte Carlo |
|---|---:|---:|
| Sesgo | 0,00182 cm | 0,00297 cm |
| Sesgo relativo | 0,031 % | 0,051 puntos porcentuales |
| MSE | 0,01760 cm² | 0,00054 cm² |
| RMSE | 0,13267 cm | 0,00205 cm |
| Cobertura | 95,35 % | 0,47 puntos porcentuales |
| Sesgo de la varianza | 0,000087 cm² | 0,000082 cm² |

Para una media de réplicas se divide su desviación estándar por la raíz de 2000. En cobertura la variable es el indicador de inclusión del parámetro. Para el RMSE se aplica el método delta al MSE. La varianza empírica de las estimaciones fue 0,01761 cm² y la media de las varianzas estimadas fue 0,01837 cm².

**Conclusión.** La desviación de cobertura del objetivo es 0,35 puntos, menor que un error estándar Monte Carlo. El resultado es compatible con el nivel nominal en este marco. No demuestra cobertura exacta para otras poblaciones ni para muestras con no respuesta.

### 02–03 · ¿Cómo distribuir el esfuerzo y qué se puede decir de las parcelas?

El contraste de MAS y GRTS ya realizado en P2 sirve para decidir dónde observar. Su criterio espacial es la distancia de la parcela peor cubierta al sitio seleccionado más cercano. Para estimar una media interesa, además, el RMSE. No sustituirlo por un mapa visualmente uniforme.

En BCI, las ubicaciones corresponden a 50 hectáreas contiguas. La pregunta pertinente es si se parecen los conteos de parcelas próximas. La prueba global reasigna los conteos a ubicaciones fijas 9999 veces, bajo intercambio espacial, con pesos estandarizados por fila. Una alternativa unilateral busca asociación positiva. Se cuenta la observación original al calcular la proporción extrema.

- **Mantener Moran global.** I fue 0,450 por lado y 0,282 incluyendo esquinas. En ambas escalas p = 0,0001, el mínimo resoluble con estas permutaciones. La práctica usa 999 permutaciones y otra semilla, por lo que sus valores de p tienen distinta resolución. [Resultados globales](resultados/bci-global.csv).
- **Mantener el semivariograma descriptivo.** La semivarianza media pasa de 1198 en la banda hasta 150 m a 2272 entre 350 y 550 m y baja a 1330 más allá de 550 m, en unidades de densidad al cuadrado. Los pares comparten parcelas. No hay base para fijar una distancia universal de independencia ni afirmar un crecimiento monótono. [Bandas y números de pares](resultados/bci-semivariograma.csv).
- **Dejar Geary como comprobación docente.** C fue 0,522 y 0,658. Ambas escalas apoyan la misma lectura que Moran. Añadirlo como ejercicio obligatorio no cambia la decisión.
- **Descartar mapas confirmatorios de focos.** Con vecinos por lado, Moran local y Gi* señalaron siete parcelas cada uno antes del ajuste a 0,05. Se usaron permutaciones locales bilaterales, con la observación focal incluida en Gi*. Tras ajustar los 100 contrastes juntos por Holm, ninguno quedó por debajo de 0,05. Los cuadrantes describen la posición en el diagrama, no significación local. No se concluye que el patrón global desaparezca. [Auditoría local](resultados/bci-local.csv).

La presencia de autocorrelación en el censo no invalida la varianza de diseño de un MAS real. Sí importa al tratar parcelas vecinas como réplicas independientes de un proceso o al elegir conglomerados. La agregación de tallos por parcela no revela la posición de cada árbol.

### 11–12 · ¿Se sostiene la comparación de riqueza al cambiar el sector observado?

Los 70 sitios de mite, mite.env y mite.xy comparten identificadores y orden. Se conservaron las coordenadas locales en metros y se comprobó que no hubiera duplicados. La riqueza cuenta taxones presentes en cada muestra. El contraste se define como riqueza media de Hummock menos riqueza media de Blanket.

Un radio de 0,8 m dejaba tres sitios aislados y uno de 1 m dejaba uno. Se eligieron 1,2 y 1,6 m porque conectan los 70 sitios, antes de comparar resultados. En ambos radios se mantuvieron pesos por fila de suma uno. Los [diagnósticos](resultados/mite-global.csv) muestran I de 0,501 y 0,477 para riqueza. Después de ajustar únicamente por topografía, I residual fue 0,340 y 0,305. Los índices residuales son descriptivos. No se les asigna el valor de p de la riqueza original.

**Prueba decisiva para la interpretación.** Se dividió el eje largo de 10 m en cinco franjas de 2 m. Al excluir una por vez quedaron representados ambos ambientes. El contraste pasó de 3,49 especies por sitio en el conjunto completo a un mínimo de 2,01 al omitir la franja de 6 a 8 m y un máximo de 4,59 al omitir la de 4 a 6 m. Las franjas tienen tamaños y composición diferentes. Esta es una prueba de influencia, no un intervalo de confianza. [Detalle de las cinco omisiones](resultados/mite-influencia.csv).

**Texto propuesto para el proyecto final.** En los 70 sitios estudiados, Hummock presentó en promedio 3,49 especies más por sitio que Blanket. La diferencia permaneció positiva al retirar por separado cinco sectores contiguos, aunque su magnitud dependió del sector. La asociación espacial residual aconseja cautela con los intervalos que suponen independencia. La comparación describe los sitios estudiados y no identifica un efecto causal de la topografía.

### Métodos que se dejan fuera

| Método | Decisión editorial |
|---|---|
| K y L de Ripley | No aplicarlas a centroides de parcelas, estaciones o sitios de extracción. Se necesitarían ubicaciones individuales y una ventana observada con límites conocidos. |
| Vecino más próximo | Conservar la distancia a la muestra para cobertura en P2. No interpretar distancias de la cuadrícula como separación biológica entre árboles. |
| Análisis por cuadrantes | Conservar las parcelas reales y la comparación de soportes del capítulo 03. No crear otra malla para repetir la misma pregunta. |
| Densidad kernel | No elaborar una superficie de intensidad con totales por estación o usos agregados. Faltan posiciones de eventos y esfuerzo espacial compatible. |
| Cartografía de disponibilidad | En P5 el recorte didáctico anterior es opcional. La evaluación exige defender el denominador y explicar la incertidumbre. Los conteos no reconstruyen trayectorias. |

## Ficha breve de cierre de capítulo

1. **Población y escala.** ¿Cuál es el parámetro, su unidad, el periodo y la población representada?
2. **Origen de la inferencia.** ¿Qué permite pasar de las observaciones a esa población? ¿Cómo se trataron selección, pérdidas, pesos y detección?
3. **Resultado.** ¿Cuánto se estimó, con qué incertidumbre y bajo qué supuesto? Si es un censo o un resumen puramente descriptivo, justificarlo.
4. **Prueba que importa.** ¿Qué cambió al modificar un supuesto o retirar una unidad? ¿Qué parte de la conclusión resistió?
5. **Límite y decisión.** Escribir una conclusión defendible, una afirmación que excedería la evidencia y qué información adicional permitiría evaluarla.

## Reproducción

Desde la raíz del repositorio, emplear el R registrado por el instalador del puente. El [script](../scripts/evaluar-alcances.R) utiliza los paquetes ya requeridos por el libro. Guarda siete tablas en esta carpeta, incluidas las [versiones](resultados/versiones.csv). No descarga datos ni requiere paquetes adicionales para procesos puntuales.

```bash
"$(cat .rpy2-library/R_HOME)/bin/Rscript" --vanilla scripts/evaluar-alcances.R
```
