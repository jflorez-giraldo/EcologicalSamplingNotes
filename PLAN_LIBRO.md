# Muestreo en poblaciones biológicas
## Plan editorial de la próxima edición · 14 de diciembre de 2026

**Estado.** Edición implementada localmente. Véanse los [resultados y límites de la ejecución](planificacion/EJECUCION_MANLY.md). La [inspección de la edición publicada](planificacion/INSPECCION_FINAL.md) documenta el punto de partida. Se conservan las ocho unidades, los 15 capítulos, el laboratorio transversal de NHANES, las cinco prácticas y sus rutas. Las ampliaciones se integraron dentro de esas fuentes. Los dos laboratorios avanzados se plantean como itinerarios formativos dentro de capítulos existentes.

**Objetivo.** Conectar el diseño de selección, el proceso biológico y la observación. En cada caso, pedir al lector que identifique la población, el parámetro, los registros que permiten estimarlo, los supuestos identificadores y la decisión que admite la incertidumbre obtenida. El [programa de ampliaciones](#ampliaciones) y el [inventario de casos](#casos) distinguen el trabajo futuro de los resultados ya disponibles.

**Base institucional.** Syllabus aportado, páginas impresas 48–51, apartados 43–49. Asignatura obligatoria del tercer cuatrimestre, 3 créditos, 40 horas acompañadas y 80 independientes. El cronograma pide ocho sesiones. Propongo repartir 5 y 10 horas por sesión, respectivamente, siguiendo el plan docente local. El reparto uniforme y los pesos internos de los talleres son decisiones docentes.

## Criterio de escritura y revisión previa

La [revisión de coherencia de los quince capítulos](planificacion/COHERENCIA_CAPITULOS.md) forma parte de este plan. Para cada fuente identifica qué conservar, qué relación teórica desarrollar, cómo leer la aplicación y cómo evaluar la transferencia. Usarla junto con la inspección final para comprobar que las ampliaciones conservan las correcciones ya realizadas.

El libro se dirige a estudiantes de maestría con buenas bases en probabilidad, inferencia y programación. La voz docente plantea una decisión, hace explícitos sus supuestos, desarrolla la matemática necesaria y vuelve a los datos para discutir las consecuencias. Se admite toda la extensión que contribuya a esa comprensión. La guía de las ocho sesiones delimita el trabajo en clase, sin imponer un tope de páginas a los capítulos. La ruta impresa debe ser suficiente para entender el argumento. Los notebooks permiten reproducirlo, modificarlo y ponerlo a prueba.

## Índice y correspondencia con las fuentes actuales

Los códigos corresponden al nombre de archivo en chapters, sin el prefijo chapter. P1–P5 identifican las prácticas actuales.

| Sesión | Fuentes | Núcleo y evidencia | Complemento de la próxima edición |
|---|---|---|---|
| 1. Diseños muestrales | 01, 02 y 02-planificacion | Estimar con trees, justificar la precisión y el presupuesto. P1 diagnóstica e inicio de P2. | De iris a BCI, distinguir cobertura del marco, disponibilidad y detección. Introducir la regla adaptativa. Conservar GREG, calibración y multiplicidad. |
| 2. Parcelas, transectos e intercepción | 03, 04 y consulta de 05 | Entregar P2 e iniciar P3. Distinguir cobertura por intercepción, densidad por distancia y actividad por unidad de esfuerzo. | Contrastar expansión adaptativa, métodos sin parcelas y detección sobre la línea. Elegir un solo caso avanzado para el trabajo autónomo. |
| 3. Experimentos, cuasiexperimentos y ensayos clínicos | 08 | Entregar P3. Defender asignación, tamaño por brazo, pérdidas y bloqueo a partir de NPK y del protocolo de ensayo. | Comparar selección de sitios con asignación de tratamientos. Mantener la bibliografía experimental y clínica especializada. |
| 4. Selección en estudios observacionales | 08-transversal | Avanzar P4. Comparar prevalencias de NHANES y explicar pesos, estratos, unidades primarias y faltantes. | Contrastar marcos probabilísticos, selección por juicio, informal y por conveniencia. Precisar qué puede compensar la calibración. |
| 5. Cohortes, casos y controles y supervivencia | 08-epidemiologia | Cerrar P4. Defender denominadores, selección de controles en esoph y censura en lung. | Comparar censura, pérdida de seguimiento y falta de recaptura. Preparar la transición a supervivencia aparente. |
| 6. Estructura, tablas de vida, crecimiento y dispersión | 10 como eje, 09, 06 y 07 como apoyo | Construir una tabla de vida, interpretar crecimiento y diferenciar movimiento, distribución y desaparición aparente. | Elegir una ruta formativa de estimación de abundancia o monitoreo. Preservar el tiempo de demografía. |
| 7. Comunidades y utilización de recursos | 11 y primera sección de 11-interacciones | Iniciar P5. Interpretar la escala de dune y las curvas de uso frente a disponibilidad. | Relacionar detectabilidad diferencial y riqueza observada. Delimitar qué réplicas exigiría estimar riqueza latente. |
| 8. Competencia, depredación y redes tróficas | Resto de 11-interacciones y síntesis de 12 | Defender P5, contrastar mecanismos y resolver el parcial individual. | Preparar antes de la clase una propuesta para la siguiente campaña de mite. Integrarla en el informe existente. |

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
| 03 · S2 | Densidad, frecuencia y cobertura con su denominador. Distinguir parcela, línea y punto. | Variar soporte y orientación. Evaluar si Moran global o el semivariograma aportan evidencia sobre la separación entre parcelas. | Asociación entre hectáreas no identifica la ubicación de los árboles ni el mecanismo que generó el patrón. |
| 04 · S2 | Densidad, probabilidad de detección, esfuerzo, EE, CV e intervalo del ajuste. | Cambiar truncamiento y función de detección. Retirar una línea cada vez. | Las distancias al transecto no son coordenadas individuales. La detección en la línea y el marco recorrido condicionan la expansión. |
| 05 · S2 | Tasa por 100 cámara-días, ceros y esfuerzo por estación. | Remuestrear estaciones y retirar las de mayor influencia. Revisar sobredispersión. | La tasa de eventos no identifica individuos ni densidad. Una superficie de eventos sin esfuerzo localizado confundiría observación y abundancia. |
| 06 · S6 | Abundancia cerrada y detección. Examinar recapturas, heterogeneidad e intervalo de perfil. | Contrastar modelos comparables de las mismas historias y retirar ocasiones justificadamente. | No extrapolar a densidad sin detectores georreferenciados y área de referencia. El ejemplo ficticio previo de secr queda como ilustración opcional. |
| 07 · S6 | Ocupación y detección por separado, historia de ceros, convergencia e intervalos. | Contrastar modelos de detección y estimar visitas adicionales con probabilidades por sitio. | Un cero no confirma ausencia. La extrapolación depende de cierre, replicación y covariables observadas. |
| 08 · S3 | Efecto absoluto por parcela, unidad de asignación, bloqueo, EE e intervalo. | Comparar con y sin bloques. Retirar un bloque y distinguir aleatorización de selección. | Un efecto en las parcelas experimentales no establece representatividad territorial ni transportabilidad clínica. |
| 08-transversal · S4 | Prevalencia y EE de diseño en NHANES. | Cuantificar faltantes, contrastar ponderación y examinar elegibilidad. | Los estratos y unidades primarias no proporcionan coordenadas. |
| 08-epidemiologia · S5 | OR e intervalo en esoph. HR, censura e intervalo en lung. | Revisar riesgos proporcionales, conjuntos en riesgo y cambios de muestra. | OR, HR y prevalencia responden a preguntas diferentes. |

| 09 · S6 | Cambio anual, intervalo en escala porcentual y autocorrelación residual. | Cambiar ventana y estructura temporal, revisar años influyentes. | Un intervalo que incluye cero admite disminución y aumento. El índice de capturas no mide por sí solo la población. |
| 10 · S6 | Transiciones, supervivencia y crecimiento por paso con intervalo por parcela. | Separar validación temporal de remuestreo. Revisar parcelas y periodos influyentes. | El crecimiento asintótico depende de tasas y estructura. No inferir movimiento individual de una matriz de estadios. |
| 11 · S7 | Riqueza, escala de cobertura y comparabilidad del esfuerzo. Especificar qué faltaría para evaluar completitud. | Contrastar métricas de disimilitud, transformación y pesos por sitio o manejo. | Ponderar manejos cambia el resumen. No genera pesos de inclusión ni demuestra grupos naturales. |
| 11-interacciones · S7–8 | Uso y disponibilidad por individuo, solapamiento y definición de enlaces. | Revisar disponibilidad y enlaces influyentes con el material existente. Separar los mecanismos simulados de los datos observados. | Sin movimientos ni barreras medidos no se identifica el área accesible. Coocurrencia y solapamiento no prueban competencia. |
| 12 · S8 | Media y diferencia de riqueza entre ambientes, tamaño de cada grupo e incertidumbre descriptiva. | Comparar influencia por sitio y por franja. Revisar dependencia de riqueza y residuos con mite.xy. | El signo del contraste se mantiene en las omisiones ensayadas. Su magnitud y la precisión basada en independencia requieren cautela. |

### Qué se lleva al aula

En la sesión 1 se evalúa el procedimiento con un marco conocido. En la 2 se distingue cubrir territorio de estimar bien una media. En las sesiones 3–5 se defiende la interpretación de un efecto según la selección y el seguimiento. En la 6 se separa observación de proceso poblacional. En la 7 se revisan esfuerzo y escala. La sesión 8 exige defender una conclusión y señalar qué nueva observación podría modificarla. La ficha se integra en las entregas actuales y no cambia las ponderaciones.

## Laboratorios de Python y R por capítulo · base de la edición publicada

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

**08-transversal. Estudio transversal.** Abrir la sesión 4 con NHANES 2009–2010. Construir el diseño con estratos, unidades primarias y pesos de examen. HI_CHOL presenta 745 faltantes entre 8591 registros. La proporción cruda entre registros observados es 10,03 % y la ponderada 11,21 %. Explicar la diferencia de 1,18 puntos porcentuales y distinguirla de un efecto causal. Examinar si la falta del indicador compromete el alcance del resultado.

**08-epidemiologia. Selección por evento y seguimiento.** En la sesión 5, el OR ajustado de esoph para 40–79 frente a 0–39 g/día es 4,20. En otra población, survival estima en lung un HR de 0,599 para mujeres frente a hombres ajustado por edad, con intervalo de 0,431 a 0,831. Exigir una línea temporal y el denominador de cada medida. No combinar estas cifras ni darles interpretación clínica individual.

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

1. Auditar procedencia, versión, permisos de reutilización, variables y unidad de cada caso. Registrar cuáles admiten cálculo reproducible y cuáles se trabajarán mediante interpretación. Verificar los suplementos antes de prometer descargas.
2. Aprovechar los casos existentes. Priorizar BCI en 01–03, la comparación de detección en 04, las arañas en 06 y la planificación de visitas en 02-planificacion y 07. Mantener la continuidad de P1–P3.
3. Preparar la transición de P4 a demografía. Desarrollar captura abierta, ocupación dinámica y tendencias por sitio según los datos disponibles. Comprobar la carga de las dos rutas formativas antes de asignarlas.
4. Enlazar comunidades, recursos y P5 con el rediseño de la campaña de 12. Revisar bibliografía por autor de capítulo y cotejar los objetivos de las ocho sesiones.
5. Solo durante la ejecución editorial, validar cálculos manuales frente a R, contrastar resultados recuperados por rpy2 y revisar que cada interpretación corresponda a las salidas. Regenerar descargas, ejecutar cuadernos, comprobar HTML, PDF y enlaces y revisar el tiempo real de las prácticas. Conservar una ruta de lectura impresa autosuficiente.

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

<a id="ampliaciones"></a>

## Programa de ampliaciones a partir de Manly y Navarro Alberto

El volumen de 2015 se usará como complemento de métodos de campo, inferencia poblacional y monitoreo. Las páginas indicadas corresponden a la numeración impresa. Conservar el desarrollo propio en encuestas complejas, epidemiología, demografía matricial, diversidad, interacción entre especies y reproducibilidad.

### Prioridad 1 · Siete ampliaciones esenciales para la edición

La prioridad corresponde al trabajo editorial. En clase se seleccionarán los fundamentos y una decisión aplicada por sesión. Las derivaciones adicionales, comparaciones de modelos y análisis extensos quedarán disponibles para consulta autónoma.

| Ampliación y destino | Desarrollo teórico previsto | Aplicación y criterio de aceptación | Extensión orientativa |
|---|---|---|---|
| A1. Muestreo adaptativo, 02 y 03, P2–P3 | Definir muestra inicial, umbral, vecindad, expansión, redes y bordes. Derivar probabilidades de inclusión de redes bajo MAS inicial, probabilidades conjuntas, estimadores modificados de Hansen–Hurwitz y Horvitz–Thompson y sus varianzas. | BCI. Distinguir unidades seleccionadas inicialmente y alcanzadas por expansión. Comparar estimadores, incluida la media ingenua como diagnóstico, a costo esperado comparable. Informar tamaño final, dispersión del costo, riesgo de exceder presupuesto y precisión. | 12–18 pp. |
| A2. Muestreo sin parcelas, 03 y P3 | Deducir la distribución de distancia desde un punto aleatorio al individuo más próximo bajo Poisson homogéneo. Desarrollar T-square y contrastar con cuadrante errante. Separar distancia punto–árbol y árbol–árbol. | Con posiciones individuales y ventana conocidas, contrastar la densidad con el censo del área. Examinar agregación, efectos de borde, escala y sensibilidad a la trayectoria. Si faltan posiciones, limitarse a interpretar el estudio publicado. | 10–15 pp. |
| A3. Transectos avanzados, 04 y 05 | Distinguir intercepción puntual, transecto lineal y transecto de puntos. Precisar la referencia angular al convertir distancias. Desarrollar error de medición, sesgo de tamaño de grupo y detección imperfecta en el origen. | Mantener Montrave y contrastar con cachalotes. Descomponer incertidumbre de encuentros, detección y tamaño de grupo según el diseño. Registrar esfuerzo y variación entre transectos. Exigir historias emparejadas de observadores para estimar detección sobre la línea. | 8–12 pp. |
| A4. Remoción y captura cerrada, 06 | Derivar la verosimilitud conjunta de abundancia y capturabilidad en remoción. En cambio en razón, examinar el denominador y el método delta. Introducir la familia de Otis con tiempo, conducta, heterogeneidad y sus combinaciones. | Reconstruir las seis remociones de arañas y comparar regresión con máxima verosimilitud. Revisar perfil, ajuste, agotamiento y última ocasión. Mantener el mosquero para M0. Seleccionar alternativas identificables según ocasiones y recapturas. | 15–20 pp. |
| A5. Captura abierta, 10 y 06, transición desde 08-epidemiologia | Diferenciar supervivencia real, permanencia, emigración, detección y entrada. Contrastar Cormack–Jolly–Seber condicionado a la primera captura con Jolly–Seber para una población abierta. | Preservar Aquilegia para tasas y proyección. Usar historias independientes del caso abierto para separar supervivencia aparente y recaptura. Revisar parámetros confundidos, bondad de ajuste y sobredispersión. No inferir abundancia total de un ajuste CJS convencional. | 15–20 pp. |
| A6. Ocupación dinámica y planificación, 07 y 02-planificacion | Conectar ocupación simple y transición entre temporadas mediante persistencia, extinción local y colonización. Derivar detección acumulada y visitas mínimas bajo independencia condicional. | Con el zorro, comparar añadir sitios o visitas bajo un presupuesto declarado. Separar detección acumulada de precisión de la ocupación. Para dinámica exigir temporadas reales con réplicas, cierre intratemporada y esfuerzo. Interpretar expansión geográfica sin atribuir trayectorias individuales. | 12–18 pp. |
| A7. Monitoreo longitudinal, 09 y 12 | Comparar sitios permanentes, paneles rotativos, selección sistemática y balanceada, reservas y reemplazos. Pasar de tendencias por sitio a un modelo conjunto con interceptos y pendientes aleatorios cuando el diseño lo permita. | Conservar lynx como serie agregada. Para un panel real, distinguir tendencia media e individual, componentes de varianza, correlación intercepto–pendiente y dependencia residual. Evaluar ajustes singulares, influencia de sitios, años y escala temporal. Fundamentar la elección entre más estaciones y más visitas. | 15–25 pp. |

**Presupuesto de extensión.** Las siete ampliaciones sumarían entre 87 y 128 páginas si se desarrollan por completo. Sobre las 374 de la edición consultada, la referencia de planificación es de 461 a 502 páginas antes de ajustar maquetación y solapamientos. No hay cuota ni máximo. El criterio de cierre es que se pueda reconstruir el razonamiento y defender la decisión.

### Prioridad 2 · Profundización dentro de cada recorrido

- **01, 02 y 02-planificacion.** Volver desde iris al umbral de diámetro de BCI. Distinguir unidad biológica, unidad espacial, unidad de selección y población detectable. Separar errores muestrales, de cobertura y observación. Retomar postestratificación, información auxiliar y planificación de cuántos individuos marcar cuando haya datos piloto.
- **03, 04 y 05.** Preparar una matriz de elección de métodos según movilidad, identificación, agregación, esfuerzo y detectabilidad. Contrastar individuos, grupos, sitios y eventos por cámara-día. La doble observación y la corrección por tamaño de grupo quedan sujetas a la información registrada.
- **08, 08-transversal y 08-epidemiologia.** Mantener NPK, NHANES, esoph y lung. Usar Manly como apoyo para representatividad, validez externa y seguimiento. Comparar censura y falta de reencuentro mediante una línea temporal que distinga muerte, pérdida de observación y emigración.
- **10, 09, 06 y 07.** Retomar heterogeneidad de captura, cambio en razón, posible sobredispersión, diagnóstico temporal y optimización del esfuerzo en los casos de A4–A7. Pedir al estudiante que indique qué observación adicional resolvería la ambigüedad del modelo.
- **11.** Relacionar riqueza observada con presencia y detección por especie. Mantener dune para composición y escala ordinal. Sin réplicas válidas, discutir la riqueza no observada sin ajustar ocupación multiespecie. Buscar bibliografía específica para completitud, cobertura de muestra y números de Hill.
- **11-interacciones.** Contrastar área disponible, uso, detectabilidad diferencial y selección de recursos. Separar coocurrencia, interacción y mecanismo. Priorizar la búsqueda de estudios empíricos independientes sobre competencia, depredación y redes. Mantener identificadas las simulaciones didácticas existentes.
- **12.** Pedir un diseño prospectivo para la siguiente campaña de mite. Debe especificar objetivo, marco, estratos, selección, separación, repetición, precisión, costo y contingencias. Usar la influencia por franjas y la dependencia residual para argumentar decisiones sin atribuir a los 70 sitios un diseño desconocido.

### Prioridad 3 · Lecturas optativas

Reservar para consulta recuperación de animales muertos, telemetría, captura multiestado y transiciones entre áreas, ocupación multiespecie avanzada, variantes adaptativas, ajustes históricos mediante series de Fourier y muestreo espacial BAS frente a GRTS. Incluir una lectura solo cuando aclare una decisión o limitación concreta del caso principal.

<a id="casos"></a>

## Inventario de casos y condiciones para utilizarlos

**Cálculo** indica que existen observaciones o resúmenes suficientes para el análisis delimitado. **Interpretación** permite trabajar con resultados publicados. **Diseño** pide definir o comparar protocolos. Una posible aplicación con datos originales queda condicionada a verificar acceso, correspondencia con el estudio y permisos. Ningún caso requiere inventar registros ni reconstruir observaciones individuales a partir de estimaciones agregadas.

| Caso de referencia y páginas | Destino | Modalidad inicial y decisión |
|---|---|---|
| Patos de alas azules, 36–39 | A1 | Diseño. Identificar redes y bordes. Ejecutar la expansión sobre la cuadrícula real de BCI. |
| Plantas de Castle Hill, 43–44 | A1 | Diseño. Comparar rareza y agregación antes de recomendar asignación adaptativa. |
| Nidos de aves acuáticas, 52–53 | A3 | Interpretación. Comparar el histograma de distancias con la función ajustada en el caso principal. |
| Cachalotes del golfo de California, 57–59 | A3 | Interpretación. Contrastar ausencia de detecciones al norte y CV de abundancia de 102,11 % y 55,77 % en centro y sur. Justificar qué estrato exigiría más información. |
| Arañas cangrejo, 68–69 | A4 | Cálculo. Seis remociones, 182 observaciones acumuladas. Contrastar con los valores publicados de 350 por regresión y 324 por máxima verosimilitud. Documentar diferencias de algoritmo e intervalo. |
| Venados, 71–72 | A4 | Interpretación. Auditar cantidades removidas y denominadores antes de calcular la varianza del cambio en razón. |
| Árboles de Lansing Woods, 79–81 | A2 | Diseño. Comprobar ventana, unidades, grupos taxonómicos y correspondencia de lansing con el estudio de 2251 árboles antes de calcular densidades. |
| Pinos japoneses, 84–85 | A2 | Diseño. Verificar japanesepines, escala y límites antes de evaluar trayectorias. |
| Liebres americanas, 94–96 | A4 | Interpretación. Evaluar qué historias permitirían separar conducta, tiempo y heterogeneidad. |
| Polillas, 105–107 | A5 | Interpretación. Identificar encuentros, entradas y supervivencia. Ajustar solo con historias o estadísticos suficientes para el modelo elegido. |
| Salamandras, 126 | A6 | Cálculo parcial. Con 18 de 39 transectos positivos y cinco visitas, contrastar 0,46 observado con 0,59 estimado. Comprobar la omisión condicional con p de 0,26. El reajuste requiere las historias. |
| Pinzón mexicano, 132–137 | A6 | Interpretación. Examinar 694 rutas durante seis años de interés. Verificar réplicas, cobertura desigual, distancias y esfuerzo antes de modelar colonización y extinción. |
| Mercurio en peces, 167–185 | A7 | Interpretación. Analizar diez estaciones durante doce años. Discutir el 14,87 % de variación entre estaciones en el año inicial y su dependencia del tiempo. El ajuste requiere registros por estación y año. |

### Comprobación preliminar que orienta A1

En las 50 hectáreas de BCI, Miconia argentea figura en 23. Con la semilla 3401 de P3, MAS inicial de 15, umbral de al menos un registro y expansión recursiva por lados, se pasa de 4 positivas iniciales a 17 en 39 parcelas visitadas. Hay seis redes positivas y el tamaño final esperado es de 41,70 parcelas bajo esa regla. El capítulo 02 reproduce estos resultados y contrasta su precisión a costo comparable.

El interés de este caso es el costo de expansión. Para estudiar rareza, BCI ofrece 21 especies registradas en una parcela, 19 en dos y 10 en tres. Definir la especie y el criterio antes de comparar diseños. Una frecuencia baja por sí sola no garantiza agregación ni ventaja adaptativa. Conservar los centros de parcela como soporte de vecindad. Las distancias entre árboles, K de Ripley y T-square requieren ubicaciones individuales y ventana conocida.

## Prácticas y laboratorios formativos

| Práctica | Incorporación prevista | Producto dentro de la entrega existente |
|---|---|---|
| P1 | Costos de sitios, visitas e individuos marcados. Retomar el cálculo al estudiar 07. | Tabla de alternativas viables que separe detección objetivo y precisión requerida. |
| P2 | Selección adaptativa frente a MAS y balance espacial. | Protocolo con umbral, vecindad, probabilidad de inclusión y presupuesto comparable. |
| P3 | Aplicar el protocolo de P2 sobre BCI y contrastar soportes. Dejar T-square como extensión con datos individuales. | Explicar qué se estima con intercepción, distancia al transecto y distancia al vecino. |
| P4 | Conectar los denominadores de epidemiología con seguimiento ecológico. | Línea temporal que explique por qué una recaptura ausente admite varios estados biológicos. |
| P5 | Evaluar disponibilidad, detección diferencial y explicaciones alternativas del solapamiento. | Defensa de una conclusión y de la observación necesaria para distinguir mecanismos. |

**Ruta A · Estimación de abundancia.** En 06, comparar remoción y captura cerrada, auditar incertidumbre y discutir qué cambia cuando hay entradas o salidas. Volver a la supervivencia aparente de 10.

**Ruta B · Monitoreo poblacional.** En 07 y 09, distinguir visitas, temporadas y sitios. Contrastar cambios de ocupación con tendencias por estación y justificar dónde invertir esfuerzo adicional. Conservar poblaciones y escalas separadas.

En la sesión 6 cada estudiante elegirá una ruta dentro de las cuatro horas autónomas de análisis previstas. Si no hay microdatos, se trabajará la interpretación de los resultados publicados con una aplicación reproducible del capítulo actual. Ambas rutas son formativas. Se conservan P1 diagnóstica, los cuatro talleres calificados y el parcial único.

## Integración computacional y validación de las ampliaciones

- **R y Python.** Derivar el estimador, comprobarlo en R y recuperar por rpy2 estimación, incertidumbre y diagnósticos relevantes. En Python interpretar una decisión o contrastar resultados. Identificar cuándo dos métodos usan distintas unidades, muestras o supuestos.
- **Diseño y espacio.** Mantener survey, srvyr, sampling, TeachingSampling y spsurvey. Valorar spatstat.data, spatstat.geom y spatstat.explore para A2. Usar sf y terra solo con geometría, escala y pregunta documentadas. Reservar spdep para vecindades justificadas.
- **Detección.** Conservar Distance, Rcapture y unmarked. Evaluar mrds para doble observador, marked para captura abierta y unmarked::colext para temporadas múltiples. Mantener secr como ilustración opcional cuando proceda. No atribuir identidad individual a eventos de cámaras.
- **Tendencias.** Evaluar lme4 para efectos mixtos, nlme para correlación residual, glmmTMB para respuestas no gaussianas, emmeans para contrastes y performance o DHARMa para diagnósticos pertinentes. Justificar cualquier simulación diagnóstica por el modelo y el objetivo. No crear bases sintéticas para incorporar una técnica.
- **Compatibilidad.** Antes de adoptar paquetes nuevos, verificar disponibilidad y versiones en el entorno renv del libro, el entorno separado de rpy2 y GitHub Actions. Las herramientas candidatas no forman parte de las dependencias aprobadas por este plan.
- **Alcance.** Aplicar la [matriz de validación](planificacion/ALCANCE_Y_VALIDACION.md). Con verdad conocida por censo o mecanismo declarado, evaluar sesgo, RMSE, cobertura, sesgo de varianza y error Monte Carlo según corresponda. En estudios observacionales, separar incertidumbre estimada, sensibilidad e influencia de cantidades verdaderas no observables. Documentar qué supuesto podría cambiar la decisión.

## Bibliografía de la próxima edición

Registrar a Bryan F. J. Manly y Jorge A. Navarro Alberto como editores de *Introduction to Ecological Sampling* (Chapman & Hall/CRC, 2015). Al ejecutar la edición, sustituir las citas genéricas donde corresponda por referencias a los capítulos y sus autores. Distinguir este volumen de la obra sobre selección de recursos del syllabus.

| Capítulo | Autoría para la ficha bibliográfica | Páginas impresas |
|---|---|---|
| 1. Introducción | Bryan Manly y Jorge Navarro | 1–6 |
| 2. Diseños estándar | Bryan Manly | 7–32 |
| 3. Diseños adaptativos | Jennifer Brown | 33–46 |
| 4. Transectos | Jorge Navarro y Raúl Díaz-Gamboa | 47–62 |
| 5. Remoción y cambio en razón | Lyman McDonald y Bryan Manly | 63–74 |
| 6. Muestreo sin parcelas | Jorge Navarro | 75–86 |
| 7. Captura cerrada | Jorge Navarro, Bryan Manly y Roberto Barrientos-Medina | 87–100 |
| 8. Captura abierta | Bryan Manly, Jorge Navarro y Trent McDonald | 101–122 |
| 9. Ocupación | Darryl MacKenzie | 123–144 |
| 10. Diseño del monitoreo | Trent McDonald | 145–166 |
| 11. Tendencias | Timothy Robinson y Jennifer Brown | 167–186 |
