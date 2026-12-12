# Muestreo en poblaciones biológicas
## Propuesta de libro para la Maestría en Estadística y Ciencia de Datos

**Decisión editorial propuesta.** Organizar la lectura obligatoria en ocho unidades, una por sesión. Conservar los capítulos actuales como fuentes y lecturas de ampliación hasta validar la secuencia. Cada unidad debe responder qué población se estudia, cómo se selecciona u observa, qué se estima, con qué incertidumbre y qué conclusión admite el diseño.

**Base institucional.** Syllabus aportado, páginas impresas 48–51, apartados 43–49. Asignatura obligatoria del tercer cuatrimestre, 3 créditos, 40 horas acompañadas y 80 independientes. El cronograma pide ocho sesiones. Propongo repartir 5 y 10 horas por sesión, respectivamente, siguiendo el plan docente local. El reparto uniforme y los pesos internos de los talleres son decisiones docentes.

## Criterio de escritura y revisión previa

La [revisión de coherencia de los quince capítulos](planificacion/COHERENCIA_CAPITULOS.md) forma parte de este plan. Para cada fuente identifica qué conservar, qué relación teórica desarrollar, cómo leer la aplicación y cómo evaluar la transferencia. Sus precisiones metodológicas deben incorporarse antes de dar por terminada cada unidad.

El libro se dirige a estudiantes de maestría con buenas bases en probabilidad, inferencia y programación. La voz docente plantea una decisión, hace explícitos sus supuestos, desarrolla la matemática necesaria y vuelve a los datos para discutir las consecuencias. Se admite toda la extensión que contribuya a esa comprensión. La guía de las ocho sesiones delimita el trabajo en clase, sin imponer un tope de páginas a los capítulos. La ruta impresa debe ser suficiente para entender el argumento. Los notebooks permiten reproducirlo, modificarlo y ponerlo a prueba.

## Índice y correspondencia con las fuentes actuales

Los códigos corresponden al nombre de archivo en chapters, sin el prefijo chapter. P1–P5 identifican las prácticas actuales.

| Sesión y título propuesto | Lectura base | Trabajo y evidencia de aprendizaje | Ajuste editorial pendiente |
|---|---|---|---|
| 1. Del marco al estimador | 01, 02 y 02-planificacion | Con trees, comparar media, proporción y razón bajo dos diseños. Justificar tamaño, sesgo y precisión. P1 diagnóstica e inicio de P2. | Separar el repaso previo de R, probabilidad e intervalos. Repartir GREG, calibración y multiplicidad entre esta unidad y las siguientes. |
| 2. Parcelas, transectos e intersección de puntos | 03 y fundamentos de 04 | Diseñar un protocolo con BCI, calcular densidad y cobertura, distinguir punto de línea. Entregar P2 e iniciar P3. | Usar el ejercicio N4 de 03 para contrastar la intercepción puntual con la lineal de P3. Retomar el muestreo indirecto por vínculos. |
| 3. Experimentos, cuasi-experimentos y ensayos clínicos | 08 | Comparar asignación y selección en NPK y en un ensayo hipotético. Justificar control, tamaño por brazo y pérdidas. Entregar P3 de la sesión previa. | Dar unidad propia al diseño experimental. Añadir un protocolo de ensayo con criterios de inclusión y seguimiento. |
| 4. Selección en estudios observacionales | 08 y comienzo de 08-epidemiologia | Dibujar el marco y el mecanismo de selección de un transversal. Estimar prevalencia y comparar una estimación ponderada con la cruda. Avance de P4. | Usar el caso transversal NHANES incorporado en Python. Retomar calibración con totales auxiliares y discutir qué sesgos quedan. |
| 5. Cohortes, casos y controles y supervivencia | 08-epidemiologia | En P4, distinguir riesgo, tasa y odds, justificar la selección de controles en esoph y explicar la censura en lung. | Separar las decisiones de selección de las de modelado. Añadir una comparación de diseños para una misma pregunta. |
| 6. Estructura, tablas de vida, crecimiento y dispersión | 10, con apoyo de 09 | Construir una tabla de vida, interpretar crecimiento y distinguir dispersión espacial de cambio temporal. | Crear un taller formativo que conecte edad, estadio, supervivencia y movimiento. |
| 7. Comunidades y utilización de recursos | 11 y primera sección de 11-interacciones | Auditar la escala de cobertura de dune, comparar diversidad y construir curvas de utilización frente a disponibilidad. Iniciar P5. | Trasladar la lectura de uso de recursos a esta unidad. Diferenciar una curva continua de una razón por hábitat. |
| 8. Competencia, depredación y redes tróficas | Resto de 11-interacciones y síntesis de 12 | Interpretar una red, proponer mecanismos alternativos y defender P5. Resolver el parcial individual. | Reservar el análisis de datos para antes de clase. Usar la sesión para discusión, defensa y evaluación. |

## Cómo decidir hasta dónde llega cada resultado

Al cerrar cada capítulo, el estudiante debe poder escribir **qué se estimó, para quién, con qué incertidumbre y bajo qué condiciones cambiaría la conclusión**. La ficha de evaluación distingue una cifra calculada de una propiedad demostrada del procedimiento. El [protocolo transversal](planificacion/ALCANCE_Y_VALIDACION.md) desarrolla los 23 criterios, las excepciones y las comprobaciones con datos del libro.

**Regla de selección.** Incorporar una técnica cuando responda una pregunta del capítulo y pueda cambiar la elección del diseño, la magnitud comunicada, la incertidumbre o el alcance de la inferencia. Si falta la unidad, la ubicación, la fecha, el esfuerzo o el denominador pertinente, explicar el límite. No inventar esa información. En las prácticas existentes se distingue el material didáctico previo de la evidencia empírica. No se requieren nuevas poblaciones artificiales.

### Tres niveles de revisión

1. **Siempre.** Definir población, periodo, unidad, parámetro y mecanismo de selección u observación. Declarar cómo se obtuvieron los datos, las pérdidas y los pesos, si existen. Comunicar magnitud y unidad, incertidumbre defendible, sensibilidad y condiciones de reproducción. Si un indicador carece de base, registrar el motivo.
2. **Según el estimador.** Revisar pesos, efecto de diseño, tamaño efectivo, detectabilidad, dependencia espacial o temporal, influencia y robustez allí donde puedan cambiar una decisión. Un censo cerrado, un índice descriptivo y un modelo predictivo tienen objetivos distintos.
3. **Con referencia conocida y selección repetible.** Evaluar sesgo, MSE, RMSE, calibración de la varianza y cobertura del intervalo. Usar los marcos observados de iris, trees y BCI. Documentar error Monte Carlo y fallos. No exigir simulación en todos los capítulos.

### Matriz de decisiones para los 15 capítulos

| Fuente y sesión | Comprobación prioritaria | Prueba de sensibilidad o contraste | Límite que debe quedar escrito |
|---|---|---|---|
| 01 · S1 | Media de longitud del sépalo, varianza con corrección finita, EE e intervalo t. | Repetir el MAS sobre iris. Comparar varianza estimada con la exacta y cobertura con 95 %. | Las 150 flores constituyen el marco didáctico. Una muestra no revela el sesgo del método. |
| 02 · S1 | Probabilidades de inclusión, pesos y totales. Conservar el estimando en todos los diseños. | Contrastar error, RMSE y DEFF contra MAS al mismo tamaño. Variar orden y orientación de conglomerados. | Un solo arranque sistemático puede impedir estimar la varianza. La proximidad al censo en una selección no ordena diseños. |
| 02-planificacion · S1 | Precisión, contactos requeridos y posibles, balance de calibración y pesos extremos. | Cambiar dispersión, respuesta y costo. Contrastar GREG y calibración sobre la misma muestra. | La respuesta esperada no garantiza la meta. Un auxiliar correlacionado no subsana falta de cobertura. |
| 03 · S2 | Densidad, frecuencia y cobertura con su denominador. Distinguir parcela, línea y punto. | Variar soporte y orientación. Usar Moran global y semivariograma para definir separación entre parcelas. | Asociación entre hectáreas no identifica la ubicación de los árboles ni el mecanismo que generó el patrón. |
| 04 · S2 | Densidad, probabilidad de detección, esfuerzo, EE, CV e intervalo del ajuste. | Cambiar truncamiento y función de detección. Retirar una línea cada vez. | Las distancias al transecto no son coordenadas individuales. La detección en la línea y el marco recorrido condicionan la expansión. |
| 05 · S2 | Tasa por 100 cámara-días, ceros y esfuerzo por estación. | Remuestrear estaciones y retirar las de mayor influencia. Revisar sobredispersión. | La tasa de eventos no identifica individuos ni densidad. Una superficie de eventos sin esfuerzo localizado confundiría observación y abundancia. |
| 06 · S6 | Abundancia cerrada y detección. Examinar recapturas, heterogeneidad e intervalo de perfil. | Contrastar modelos comparables de las mismas historias y retirar ocasiones justificadamente. | No extrapolar a densidad sin detectores georreferenciados y área de referencia. El ejemplo ficticio previo de secr queda como ilustración opcional. |
| 07 · S6 | Ocupación y detección por separado, historia de ceros, convergencia e intervalos. | Contrastar modelos de detección y estimar visitas adicionales con probabilidades por sitio. | Un cero no confirma ausencia. La extrapolación depende de cierre, replicación y covariables observadas. |
| 08 · S3 | Efecto absoluto por parcela, unidad de asignación, bloqueo, EE e intervalo. | Comparar con y sin bloques. Retirar un bloque y distinguir aleatorización de selección. | Un efecto en las parcelas experimentales no establece representatividad territorial ni transportabilidad clínica. |
| 08-epidemiologia · S4–5 | Prevalencia y EE de diseño en NHANES. OR e intervalo en esoph. HR, censura e intervalo en lung. | Cuantificar faltantes, contrastar ponderación y revisar riesgos proporcionales y cambios de muestra. | OR, HR y prevalencia tienen denominadores distintos. Estratos y unidades primarias no son ubicaciones. |
| 09 · S6 | Cambio anual, intervalo en escala porcentual y autocorrelación residual. | Cambiar ventana y estructura temporal, revisar años influyentes. | Un intervalo que incluye cero admite disminución y aumento. El índice de capturas no mide por sí solo la población. |
| 10 · S6 | Transiciones, supervivencia y crecimiento por paso con intervalo por parcela. | Separar validación temporal de remuestreo. Revisar parcelas y periodos influyentes. | El crecimiento asintótico depende de tasas y estructura. No inferir movimiento individual de una matriz de estadios. |
| 11 · S7 | Riqueza, escala de cobertura y comparabilidad del esfuerzo. Especificar qué faltaría para evaluar completitud. | Contrastar métricas de disimilitud, transformación y pesos por sitio o manejo. | Ponderar manejos cambia el resumen. No genera pesos de inclusión ni demuestra grupos naturales. |
| 11-interacciones · S7–8 | Uso y disponibilidad por individuo, solapamiento y definición de enlaces. | Revisar disponibilidad y enlaces influyentes con el material existente. Separar los mecanismos simulados de los datos observados. | Sin movimientos ni barreras medidos no se identifica el área accesible. Coocurrencia y solapamiento no prueban competencia. |
| 12 · S8 | Media y diferencia de riqueza entre ambientes, tamaño de cada grupo e incertidumbre descriptiva. | Comparar influencia por sitio y por franja. Revisar dependencia de riqueza y residuos con mite.xy. | El signo del contraste se mantiene en las omisiones ensayadas. Su magnitud y la precisión basada en independencia requieren cautela. |

### Qué se lleva al aula

En la sesión 1 se evalúa el procedimiento con un marco conocido. En la 2 se distingue cubrir territorio de estimar bien una media. En las sesiones 3–5 se defiende la interpretación de un efecto según la selección y el seguimiento. En la 6 se separa observación de proceso poblacional. En la 7 se revisan esfuerzo y escala. La sesión 8 exige defender una conclusión y señalar qué nueva observación podría modificarla. La ficha se integra en las entregas actuales y no cambia las ponderaciones.

## Laboratorios de Python y R por capítulo

Cada capítulo combina una pregunta de diseño, una derivación, el ajuste en R y una decisión escrita en Python. Las fórmulas manuales sirven de referencia para comprobar la implementación. Cuando se comparan diseños, se conserva el estimando y se repite la selección. Cuando se comparan modelos, se mantiene la misma base analítica o se documenta cómo cambió.

### Unidad 1 · Diseño, estimación y planificación

**01. Del problema ecológico al diseño.** Abrir con una auditoría de las 150 flores de iris y seleccionar 30. Registrar inclusión y población finita en survey. Contrastar la estimación manual con la media de 5,73 cm y el error estándar de 0,114 cm. Python recupera los límites y calcula una semiamplitud de 0,233 cm. Para una meta de 0,20 cm, la muestra realizada queda corta. Entregar una ficha de alcance de la inferencia.

**02. Diseños probabilísticos.** Separar la selección de la estimación. P2 usa TeachingSampling para generar otra muestra, mientras sampling, survey y srvyr comparan el mismo total en los mismos diez árboles. El resultado de 1022,69 pies cúbicos excede en 87,39 el censo de 935,30. Distinguir ese error del sesgo al repetir el muestreo. Cerrar con una tabla de sesgo, error cuadrático medio y costo para MAS, estratificación y conglomerados.

**02-planificacion. Precisión e información auxiliar.** Conservar la regla de planificación, el presupuesto y la no respuesta. Pasar luego a una muestra de 12 árboles para contrastar calibración manual y survey. La estimación de 965,00 coincide. El error estándar linealizado del paquete es 16,89. Exigir que se identifique la convención de varianza antes de atribuir una diferencia al redondeo. Entregar los 11 escenarios inviables y una decisión para el déficit de cuatro contactos de la fila 15.

### Unidad 2 · Medición y detección en campo

**03. Parcelas, cuadrantes e intercepción.** Comparar en BCI dos muestras de 15 hectáreas. El MAS da 433,67 tallos/ha y GRTS de spsurvey da 436,27 frente al censo de 429,14. La distancia al censo en una muestra no establece superioridad. Solicitar nuevas selecciones y una justificación de la unidad de varianza. Cerrar con el ejercicio de puntos y la intercepción lineal de P3.

**04. Transectos y distancias.** Separar encuentro, detección y expansión. Extraer del objeto de Distance la densidad de objetos detectables, 0,957 por hectárea, con intervalo de 0,809 a 1,131 y CV del 8,1 %. Comparar truncamientos y explicar si cambia la recomendación al retirar una línea influyente.

**05. Protocolos de censo.** Reproducir la tasa de eventos por 100 cámara-días y su intervalo bootstrap por estación, de 1023,57 a 3572,42. Contrastar la amplitud con la fuerte sobredispersión y defender una unidad de remuestreo. Evitar convertir registros en individuos sin identificación o un modelo de observación.

### Unidades 3 a 5 · Tres preguntas epidemiológicas

**08. Intervención y asignación.** En NPK, el efecto estimado del nitrógeno es 5,62 libras por parcela, con intervalo de 2,13 a 9,10. Al omitir los bloques se conserva el coeficiente en estos datos. Comparar errores estándar, discutir balance y formular un protocolo de ensayo que separe selección, aleatorización y pérdidas. Contrastar con diferencias en diferencias cuando no hay asignación aleatoria.

**08-epidemiologia, primera lectura. Estudio transversal.** Abrir la sesión 4 con NHANES 2009–2010. Construir el diseño con estratos, unidades primarias y pesos de examen. HI_CHOL presenta 745 faltantes entre 8591 registros. La proporción cruda entre registros observados es 10,03 % y la ponderada 11,21 %. Explicar la diferencia de 1,18 puntos porcentuales y distinguirla de un efecto causal. Examinar si la falta del indicador compromete el alcance del resultado.

**08-epidemiologia, segunda lectura. Selección por evento y seguimiento.** En la sesión 5, el OR ajustado de esoph para 40–79 frente a 0–39 g/día es 4,20. En otra población, survival estima en lung un HR de 0,599 para mujeres frente a hombres ajustado por edad, con intervalo de 0,431 a 0,831. Exigir una línea temporal y el denominador de cada medida. No combinar estas cifras ni darles interpretación clínica individual.

### Unidad 6 · Poblaciones y procesos de observación

**06. Captura y recaptura.** Contrastar la abundancia entera por perfil de verosimilitud (50) con M0 loglineal de Rcapture (50,36). Como ampliación opcional, interpretar el ajuste preexistente de secr sobre capturas ficticias con coordenadas, que estima 5,48 individuos/ha. No existe conversión directa entre esos resultados. Pedir el esquema mínimo de datos que permitiría una inferencia espacial.

**07. Ocupación.** Usar unmarked para distinguir ocupación media (0,228) y detección por visita (0,271). Al sumar por sitio las probabilidades de ocupación sin detección se esperan cerca de 158 sitios ocupados sin registros en tres visitas. Comparar con una cuarta visita bajo los mismos supuestos y justificar su costo.

**09. Monitoreo.** Contrastar ventanas y autocorrelación. El cambio anual estimado del índice de capturas es 0,62 %, con intervalo de −1,27 % a 2,54 %. Python comprueba que contiene cero. Pedir una interpretación compatible tanto con descenso como con aumento, sin afirmar estabilidad.

**10. Demografía.** Comenzar por tablas de vida y separar edad de estadio. Con popbio, proyección matricial y remuestreo de parcelas, el valor propio dominante es 0,777, con intervalo de 0,747 a 0,810. Comparar con el umbral uno. Validar los destinos de individuos seguidos por separado del reclutamiento, que no puede contrastarse en el último corte. Discutir la diferencia entre movimiento y distribución espacial.

### Unidades 7 y 8 · Comunidades e interacciones

**11. Comunidades.** Partir de registros positivos y Jaccard. Justificar qué implica aplicar Bray–Curtis a clases de cobertura en dune. Usar WeightedCluster para agrupar en cuatro conjuntos con dos ponderaciones. Al equilibrar los manejos, la riqueza media pasa de 9,85 a 10,025 y el 6,3 % de los pares cambia de condición de coagrupamiento. Justificar cuál población descriptiva interesa y contrastar con la ordenación.

**11-interacciones. Recursos y mecanismos.** En la sesión 7, las razones de selección del bosque son 1,45 y 0,41. Relacionarlas con la curva de utilización. En la sesión 8, confrontar el solapamiento de Pianka de 0,620 con simulaciones y una conectancia de 0,233. Pedir un diseño capaz de discriminar competencia y disponibilidad compartida. Se trata de ejemplos didácticos.

**12. Proyecto integrador.** Redactar desde Python un informe sobre los 70 sitios observados, con media de 15,11 especies por sitio. Interpretar el intervalo de 14,01 a 16,22 como referencia bajo independencia y discutir la dependencia residual. Examinar el contraste topográfico de 3,49 especies y la sensibilidad a sitios influyentes. Entregar código, tabla de resultados, unidad, alcance y limitaciones. No extender el resultado a un territorio sin justificar la selección.

## Prácticas con análisis espacial

La progresión empieza por elegir dónde observar, continúa con la dependencia entre observaciones y termina con la delimitación del área accesible. La entrega de cada práctica conserva su peso. Los tiempos son una propuesta dentro de las horas de análisis en R ya previstas.

| Práctica | Decisión editorial y producto | Tiempo propuesto |
|---|---|---|
| P1 · Planificación | Conservar el diagnóstico de precisión y multiplicidad. La tabla de árboles no tiene coordenadas. Como transición a P2, pedir qué campos espaciales habría que levantar para calcular distancias de desplazamiento. | 10 min |
| P2 · Selección | Comparar MAS y GRTS en BCI con sf, units y spsurvey. Entregar dos mapas a igual escala y una tabla de cobertura espacial y RMSE. | 45 min |
| P3 · Parcelas | Reutilizar la cuadrícula de BCI y el mapa de P2. Con sf y spdep, cambiar el criterio de vecindad, interpretar el diagrama de Moran y proponer 15 visitas. | 45 min |
| P4 · Epidemiología | Conservar los estimadores de diseño y supervivencia. Los identificadores de conglomerado y estrato del extracto NHANES no son coordenadas. Pedir que se indique qué geometrías, población en riesgo y periodo serían necesarios para un mapa de tasas. | 10 min |
| P5 · Recursos | Justificar el denominador con la información disponible. El recorte previo de terra queda como ejemplo opcional y no aporta evidencia de movimiento. | 40 min |

### P2. Cobertura del territorio y precisión del estimador

Para mantener la misma carga de campo, comparar 15 hectáreas por diseño sobre las 50 de BCI. En las 50 repeticiones de referencia, el radio medio de cobertura pasa de 225,48 a 199,95 m con GRTS. El RMSE pasa de 8,23 a 8,39 tallos/ha. La proximidad de las parcelas a la muestra mejora, pero el orden de los errores puede cambiar con la semilla. Evaluar si el estudiante distingue cobertura territorial, cobertura de un intervalo y costo de recorrido. El criterio se incorpora a incertidumbre e interpretación.

**Comprobación docente.** Con la semilla 3910 y 200 repeticiones, los radios medios fueron 228,71 m para MAS y 195,67 m para GRTS. Los RMSE fueron 9,36 y 9,29 tallos/ha. La ventaja en cobertura se mantuvo y el orden de los errores se invirtió. Las diferencias pequeñas no establecen superioridad estadística.

### P3. Dependencia y soporte de observación

Mantener las mismas 50 hectáreas. Con vecinos por lado se obtienen 85 pares y un I de Moran de 0,450. Al incluir esquinas hay 157 pares e I de 0,282. Las dos pruebas de permutación son unilaterales y exploratorias. Evaluar si se identifica la escala de la asociación y si el estudiante evita atribuirla automáticamente a dispersión biológica. Usar los criterios de exploración y argumentación.

### P5. Sensibilidad al área accesible · ampliación opcional

La evidencia exigida es una explicación de cómo cambia la razón al variar su denominador y de qué se necesitaría medir para estimar la disponibilidad real. El ejercicio cartográfico previo puede omitirse. La cuadrícula didáctica representa 100 celdas de una hectárea. Al fijar el uso observado y cambiar la disponibilidad de bosque de 40 % a 64 %, la razón de selección de A cambia de 1,448 a 0,905. El resultado depende de un supuesto que no puede verificarse con conteos agregados. Evaluar la justificación del límite, el manejo de celdas sin disponibilidad y la distinción entre individuo y localización. Evaluar la justificación del área en la defensa individual. La figura es opcional.

**Comprobación docente.** Para el recorte oriental, el bosque ocupa 8 de 50 celdas. La razón de A es 3,620 para bosque, 0,820 para matorral, 0,329 para pastizal y 0,238 para humedal. El cálculo es un análisis de sensibilidad hipotético. Los datos no permiten decidir en qué mitad se observaron los animales.

### Continuidad hacia el proyecto

Se verificó la correspondencia de las 70 filas de mite, mite.env y mite.xy. En el proyecto final, retirar franjas contiguas modifica la diferencia Hummock menos Blanket de 3,49 a valores entre 2,01 y 4,59 especies por sitio. El contraste sigue siendo positivo. La magnitud depende de qué sector se incluye. Usar las coordenadas locales en metros sin asignarles una proyección geográfica. Ver [pruebas, resultados y límites](planificacion/ALCANCE_Y_VALIDACION.md).

## Entorno comprobado

Python 3.12.14 y rpy2 3.6.9 con R 4.6.0. Las versiones usadas fueron survey 4.5, sampling 2.11, TeachingSampling 4.1.1, spsurvey 5.7.0, sf 1.1.4, units 1.0-1, spdep 1.4-3, terra 1.9-60, Distance 2.0.1, Rcapture 1.4.4, secr 5.6.1, WeightedCluster 2.0, srvyr 1.3.1, unmarked 1.5.2, survival 3.8.6, vegan 2.7.8 y popbio 2.8. Los resultados anteriores describen estas ejecuciones. Los ejercicios de extensión son trabajo propuesto al estudiante.

## Qué conservar y cómo distribuir la carga

- Mantener 05 (censos), 06 (captura y recaptura) y 07 (ocupación) como ampliaciones de las unidades 2 y 6. Ofrecer el ajuste avanzado de distancias de 04 y las tendencias de 09 como laboratorios optativos.
- Convertir 12 en una guía transversal de proyecto. Cada unidad añade una decisión al mismo informe. Evitar una entrega adicional en la última semana.
- Como pauta para las sesiones 1–7, dedicar 1 h a discusión, 2 h a fundamentos y 2 h a taller. Distribuir las 10 h autónomas en lectura (2), ejercicios teóricos (2), análisis en R (4) y revisión argumentada (2). Para la sesión 8 reservar 1 h de síntesis, 2 h de defensas y 2 h de parcial.
- Mantener el hilo de encuestas complejas de los apartados 45–46. Pedir una transferencia breve de una estimación ecológica a hogares o política pública, identificando marco, ponderación y denominador. Conservar el foco biológico del cronograma.
- En cada unidad incluir un ejemplo resuelto, una actividad independiente, fuentes citadas, verificación en R y una pregunta sobre límites de inferencia. Distinguir censo, muestra, dato didáctico y simulación.

## Evaluación y trazabilidad

El apartado 47 prescribe 60 % en talleres y trabajos y 40 % en un único parcial físico o virtual. Se propone mantener P1 sin nota y P2–P5 con 15 % cada una. En P5 se reservarían 10 puntos al informe grupal y 5 a la contribución y defensa individual. Dar retroalimentación formativa en las sesiones 3 y 6 e incluir en el parcial una decisión experimental y una tabla de vida para que ambas queden evaluadas.

| Dimensión del apartado 45 | Evidencia observable |
|---|---|
| Conocimiento fundamental | Diagnóstico de probabilidad, varianza, sesgo, intervalos, exploración y R. |
| Aplicación e integración | Protocolo y estimación de media, proporción o razón con información auxiliar y justificación del diseño. |
| Dimensión humana | Revisión entre pares, registro de contribuciones y defensa de decisiones. |
| Compromiso | Bitácora de correcciones tras la retroalimentación. |
| Aprender a aprender | Ficha de procedencia, cita académica y explicación de una limitación de los datos. |

## Secuencia de edición propuesta

1. Conservar las rutas actuales. Resolver primero las decisiones metodológicas de la revisión de coherencia sobre varianza finita, cobertura vegetal, puntos y líneas, tendencias y reclutamiento.
2. Iniciar la reescritura con las unidades 3–5. Son tres sesiones distintas y hoy comparten dos fuentes. Probar el caso transversal y la transición al seguimiento.
3. Ajustar las unidades 1–2 y 6–8, verificar la carga con un ensayo de las prácticas y cotejar la bibliografía del apartado 49 con las lecturas efectivamente citadas.
4. Publicar la nueva navegación solo cuando cada sesión tenga lectura delimitada, actividad, evidencia, tiempo y comprobación reproducible. Este documento es una propuesta, sin cambios de orden en el libro actual.

## Lecturas y decisiones que conviene validar

El cotejo del apartado 49 con references.bib muestra coincidencias de autor y año para Wolter (2007), Valliant y colaboradores (2013), Lehtonen y Pahkinen (2004) y Buckland y colaboradores (2001). Se recomiendan las tres primeras lecturas para diseño y varianza, y la última para transectos.

| Lectura o tema | Año en el syllabus | Año en el libro | Decisión propuesta |
|---|---:|---:|---|
| Särndal, Swensson y Wretman | 2003 | 1992 | Comprobar edición y paginación antes de asignar secciones de estimación asistida. |
| Gutiérrez | 2013 | 2016 | Usar la segunda edición disponible en la bibliografía del libro y precisar la equivalencia de capítulos. |
| R | 2014 | 2024 | Distinguir la referencia histórica de la versión ejecutable registrada en renv.lock. |
| Begon y colaboradores | 1988 | 2006 | Distinguir la edición en español de la lectura en inglés y ofrecer una ruta en español. |
| Manly y colaboradores | 2000 | 2002 | Verificar la referencia del simposio antes de equipararla al libro sobre selección de recursos. |

El apartado 46 menciona otro contexto institucional y encuestas oficiales. La propuesta conserva sus objetivos estadísticos explícitos y toma los contenidos biológicos del cronograma como eje. Conviene confirmar con la coordinación la redacción institucional antes de reproducirla en el libro.
