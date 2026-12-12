# De la pregunta a la conclusión
## Revisión de coherencia de los quince capítulos antes de la reescritura

Este documento reúne decisiones para la siguiente edición. Los enlaces llevan a las fuentes revisadas. Las propuestas de redacción son muestras del nivel esperado. El [plan general](../PLAN_LIBRO.md) fija la secuencia de ocho sesiones y el [protocolo de validación](ALCANCE_Y_VALIDACION.md) desarrolla los criterios estadísticos.

## Decisión sobre profundidad y voz docente

El lector ya conoce probabilidad, inferencia básica, regresión y programación. Podemos comenzar preguntando qué hace aleatoria una estimación cuando los valores del marco están fijos. Esa pregunta permite recuperar la esperanza y la varianza en el momento en que se necesitan, sin anteponer un repaso general de estadística. La dificultad propia del curso reside en determinar sobre qué mecanismo se toma esa esperanza y qué queda fuera de ella.

**La extensión dependerá del razonamiento que haya que construir.** Dedicar el espacio necesario a una derivación, a reconstruir un protocolo o a explicar un resultado que contradice una expectativa razonable. Si una lectura se vuelve larga, dividirla en secciones con preguntas y resultados identificables. La carga presencial se organiza por objetivos de sesión. El libro completo puede incluir demostraciones, ejercicios resueltos, diagnósticos y alternativas que se consulten durante el trabajo independiente.

Escribir como un docente que presenta una decisión a colegas en formación. Una pregunta explícita, seguida de una predicción razonada y una comprobación, suele explicar mejor un método que una colección de instrucciones de software. Evitar expresiones como «es evidente», «simplemente» o «el paquete demuestra». Nombrar el supuesto que permite cada paso. Usar la primera persona plural para el razonamiento compartido y reservar los imperativos para las actividades.

### Qué debe permanecer conectado en una sección larga

1. **Pregunta y cantidad de interés.** Formular una decisión que pueda cambiar con el resultado. Identificar población, unidad, periodo, denominador y escala.
2. **Mecanismo y teoría.** Explicar qué se mantiene fijo, qué varía y de dónde procede la información. Derivar las relaciones indispensables y precisar dónde intervienen los supuestos.
3. **Lectura de los datos.** Explicar qué representa una fila y qué unidad aporta una réplica. Comprobar que las variables permiten calcular la cantidad definida antes de ajustar el modelo.
4. **Resolución e implementación.** Resolver primero la parte que revela el mecanismo estadístico. Distinguir el cálculo manual de la implementación del paquete, indicar qué objeto conserva el diseño y qué se devuelve a Python mediante rpy2.
5. **Lectura del resultado.** Interpretar signo, unidad y escala. Examinar una explicación alternativa, el origen de la incertidumbre y una decisión que dependa de ella. Evitar que una tabla o una gráfica sea la última palabra de la sección.
6. **Transferencia.** El ejercicio cambia una condición reconocible. Si cambia la geometría, la familia de respuesta o la unidad de inferencia, introducir antes el fundamento necesario. El solucionario debe valorar la justificación cuando varias respuestas sean razonables.

En las versiones R y Python deben coincidir filas, factores de referencia, transformaciones, pesos y unidades. Si se obtiene un error estándar distinto, explicar primero qué varianza calcula cada procedimiento. En la edición impresa debe poder seguirse el argumento y leerse su resultado central sin abrir el notebook.

## Prioridades antes de desarrollar el texto

| Prioridad | Capítulos | Decisión que condiciona la escritura |
|---|---|---|
| Resolver primero | 02-planificación, 03, 04, 09, 10 y 11 | Alinear las convenciones de varianza, la naturaleza de la respuesta, la geometría, el remuestreo y la cantidad que se valida. |
| Reorganizar la enseñanza | 01, 02, 08 y 08-epidemiología | Ordenar prerrequisitos, distinguir teoría de diseño y comparación retrospectiva, y dar autonomía a las tres sesiones de epidemiología. |
| Profundizar la interpretación | 05, 06, 07, 11-interacciones y 12 | Hacer visible el denominador, separar estado y observación, y cerrar con el alcance que admite la evidencia. |

## Sesión 1. Qué podemos aprender por el diseño

### 01. Del problema ecológico al diseño

**[Fuente revisada](../chapters/chapter01.qmd).** La definición de población finita se materializa bien en iris. El punto delicado llega cuando se pasa de los 150 registros al modelo descriptivo y, después, a una actividad que exige estratificación antes de estudiarla. El archivo tiene tres dominios de especie. Que el analista conozca esos dominios no implica que haya controlado su tamaño al seleccionar la muestra.

**Desarrollo.** Introducir los indicadores de inclusión para mostrar por qué la media del MAS es insesgada. Escribir la esperanza con subíndice de diseño y distinguirla de la esperanza condicional de una regresión. Antes de ejecutar el código, preguntar qué cambiaría si el archivo se ordenara por especie y se eligieran filas consecutivas. Recuperar esa pregunta al comparar la selección contigua y el MAS. Presentar el modelo como descripción de heterogeneidad y explicitar su variable respuesta.

**Texto de referencia.** «Conocemos las 150 longitudes y, por tanto, su media. ¿Para qué extraer 30 registros? El censo nos permite ver algo que una encuesta ordinaria oculta. Podemos situar cada estimación respecto a la cantidad que se quería conocer. Esta vez obtuvimos 5,73 cm frente a 5,8433 cm. La diferencia de −0,1133 cm pertenece a esta selección. Para hablar de sesgo tendríamos que promediar las diferencias que produciría el procedimiento al repetirlo. Esa es la razón estadística para conservar el marco completo durante el ejercicio».

**Actividad y comprobación.** Dividir ToothGrowth en dos entregas. Primero, media del archivo y precisión del MAS. Después de 02, estratificar por suplemento y comparar con igual esfuerzo. Hay diez registros por combinación de suplemento y dosis en el archivo original. Pedir que expliquen por qué ese balance no queda asegurado en una submuestra aleatoria y por qué el nuevo sorteo no reproduce la asignación experimental.

### 02. Diseños probabilísticos para poblaciones biológicas

**[Fuente revisada](../chapters/chapter02.qmd).** La progresión de árboles a parcelas permite pasar de una unidad a dos etapas. En el sistemático se distingue correctamente la distribución de todos los arranques de la información de una sola secuencia. Sin embargo, un comentario del código presenta tratar la secuencia como MAS como única salida operativa y la actividad pide EE e intervalo para todo método. Ambas formulaciones pueden inducir al estudiante a reportar una precisión injustificada.

**Desarrollo.** Organizar el capítulo en tres recorridos internos. Primero, MAS, estratos y asignación con trees. Segundo, orden del marco y sistemático. Tercero, conglomerados y dos etapas con BCI. Antes de cambiar de población, cerrar una comparación con el mismo estimando. Al cambiar a BCI, volver a identificar parcela, unidad primaria y selección condicionada. Para cada diseño, mostrar qué probabilidades de primer orden sostienen el total y qué información de segundo orden requiere la varianza.

**Pasaje que merece una demostración.** Dos diseños pueden dar a cada unidad la misma probabilidad de inclusión y producir varianzas muy diferentes. El término de covarianza depende de qué unidades pueden entrar juntas. En el sistemático, enumerar los 31 arranques revela la distribución de diseño porque se dispone de todos los valores. Pedir al estudiante que oculte los árboles no seleccionados y señale qué término deja de poder calcular. Distinguir el EE exacto de la enumeración del intervalo aproximado construido con 1,96. Conocer la varianza no garantiza normalidad.

**Actividad y comprobación.** En attitude aceptar «no estimable con la información disponible» para una varianza de diseño si la explicación identifica la pieza faltante. Una aproximación tipo MAS debe rotularse y evaluarse contra la distribución de arranques. Para la desviación estándar, separar el estimador de la varianza del de su raíz. En P2, distinguir el radio de cobertura espacial de la probabilidad de cobertura de un intervalo.

### 02-planificación. Tamaño, costo e información auxiliar

**[Fuente revisada](../chapters/chapter02-planificacion.qmd).** El texto reconoce dos convenciones de varianza, pero la función común recibe una desviación piloto calculada con sd() y aplica también a la media la fórmula de planificación expresada con denominador poblacional N. La diferencia merece una derivación completa porque el resultado se redondea y pasa al presupuesto.

**Derivación que debe preceder al código.** Sea $S^2=\sum_i(y_i-\bar Y)^2/(N-1)$. Si $D$ es el efecto de diseño supuesto y $d$ la semiamplitud admisible, la condición aproximada de precisión es

$$
z^2D S^2\left(\frac{1}{n}-\frac{1}{N}\right)\le d^2.
$$

Con $n_0=z^2DS^2/d^2$, dividir por $z^2DS^2$ y despejar da $n\ge Nn_0/(N+n_0)$. Si se parametriza con $\sigma_N^2=(N-1)S^2/N$, definir $n_0'=z^2D\sigma_N^2/d^2$ lleva a $n\ge Nn_0'/(N-1+n_0')$. Al sustituir la relación entre las varianzas se recupera la misma cota. Para una variable binaria, $P(1-P)$ corresponde al denominador N.

**Decisión para la edición.** Usar la primera expresión para la desviación piloto que estime S y la segunda para proporciones. Calcular el margen con la misma convención. Antes de redondear, comprobar que ambas expresiones coinciden cuando se convierte la varianza. Si se conserva el mismo número y se cambia solo el denominador de la fórmula, cambian 12 de los 54 tamaños enteros de la tabla del libro. En ambos cálculos quedan 11 casos inviables. La comparación muestra la consecuencia de omitir la conversión. No hay dos tamaños teóricos distintos para una misma varianza bien parametrizada.

**Actividad y comprobación.** Separar el piloto prospectivo de la evaluación retrospectiva con BCI. Si se exigen seis unidades primarias, explicar que la orientación con cinco filas no puede cumplirlo, mientras que diez columnas permiten considerarlo. Declarar qué auxiliares se conocerían de antemano y cuánto costaría obtenerlos. Presentar la calibración como respuesta a esa información concreta. Mantener la multiplicidad en una sección diferenciada sobre marcos indirectos, con el ejemplo ya disponible. Sincronizar P1, su solución, la prueba automática y el notebook cuando se modifiquen las fórmulas.

## Sesión 2. Del soporte espacial al proceso de detección

### 03. Parcelas, cuadrantes e intercepción

**[Fuente revisada](../chapters/chapter03.qmd).** El censo de BCI sirve para comparar densidad, frecuencia, orientación y dependencia. La actividad final pasa a varespec y varechem, que registran coberturas estimadas y variables edáficas de 24 parcelas. No aportan conteos de individuos ni una geometría para recomponer parcelas contiguas. La cercanía química no equivale a proximidad en el espacio físico.

**Desarrollo.** Conservar BCI para cambiar el soporte. Partir de dos hectáreas contiguas y preguntar qué se agrega en cada caso. Sumar tallos y dividir por el área conserva la escala de densidad. Para presencia, la unión se registra como ocupada si al menos una de las dos celdas tiene la especie. El promedio de los dos indicadores responde a otra pregunta. Esta diferencia justifica estudiar tamaño y orientación antes de discutir autocorrelación.

**Aplicación.** Pedir una predicción sobre cómo cambia la frecuencia cuando aumenta la superficie. Confrontarla con la agregación de parcelas. Interpretar Moran global y las bandas del semivariograma como evidencia sobre conteos de hectáreas. Explicar por qué un patrón agregado no determina la posición de los árboles dentro de cada una.

**Actividad y comprobación.** Con varespec elegir cobertura media registrada o frecuencia de registros positivos de una especie. Justificar el umbral y distinguir un cero observado de ausencia biológica. Con varechem comprobar la identidad de filas y si una variable química sería conocida antes de seleccionar. Trasladar todos los ejercicios de orientación y origen a BCI. El mapa de P3 debe sostener una recomendación sobre la localización de visitas.

### 04. Transectos y muestreo por distancias

**[Fuente revisada](../chapters/chapter04.qmd).** La aplicación con wren_lt trabaja con líneas y distancias perpendiculares. La actividad con amakihi utiliza puntos, distancias radiales y esfuerzo en visitas. En el archivo hay 1487 filas, 1485 detecciones y dos filas sin objeto. Area vale cero en todas las filas. Exigir una abundancia regional a partir de este archivo carece de un área de expansión documentada.

**Puente teórico.** En una línea, una franja adicional de ancho $dx$ a ambos lados aporta $2L\,dx$. Alrededor de un punto, el anillo entre $r$ y $r+dr$ aporta aproximadamente $2\pi r\,dr$. Aunque la detectabilidad fuese constante, las categorías de distancia radial cubrirían áreas distintas. Bajo los supuestos geométricos convencionales, con truncamiento $w$,

$$
P_{\mathrm{línea}}=\frac{1}{w}\int_0^w g(x)\,dx,
\qquad
P_{\mathrm{punto}}=\frac{2}{w^2}\int_0^w r g(r)\,dr.
$$

**Texto de referencia.** «Supongamos que dos intervalos radiales de igual ancho contienen el mismo número de detecciones. El anillo exterior representa mayor superficie. Para interpretar esa igualdad necesitamos separar cuánta superficie se observó y con qué probabilidad se detectaron los objetos presentes. Esa separación explica por qué la forma de un histograma radial no se lee como si fuese la curva de detección».

**Actividad y comprobación.** Enseñar el ajuste puntual antes de pedirlo. Reconstruir los siete estratos y auditar las 267 combinaciones de estrato y etiqueta, sin equipararlas automáticamente a puntos independientes. Conservar el esfuerzo sin detecciones, verificar visitas y unidades. Pedir función de detección y, si el esfuerzo lo permite, densidad. Para calcular abundancia, solicitar al alumno que identifique el dato externo faltante. Conservar la expansión a 33,2 ha en el caso lineal que sí documenta esa superficie.

### 05. Métodos de censo por organismos y hábitats

**[Fuente revisada](../chapters/chapter05.qmd).** La introducción abarca organismos móviles y sésiles. El caso resuelto se concentra en estaciones de cámara. Recuperar la medición de plantas mediante una referencia concreta al capítulo 03 y utilizar el resto del desarrollo para explicar cuándo un registro puede contarse como evento.

**Desarrollo.** Contrastar dos estimandos calculables con las mismas estaciones. Para conteos $C_i$, esfuerzos positivos $E_i$ y tasas $r_i=100 C_i/E_i$, la tasa agregada $100\sum_i C_i/\sum_i E_i$ es $\sum_i [E_i/\sum_j E_j]r_i$. El promedio simple de tasas asigna a cada estación el mismo peso. Pedir al lector que elija entre describir la experiencia de una unidad de esfuerzo o la de una estación típica antes de mirar los resultados.

**Aplicación y cierre.** Seguir una fila del archivo hasta la tabla de estaciones. Aclarar cómo los intervalos de dos segundos definen el esfuerzo y por qué los registros repetidos pueden pertenecer al mismo animal. Al remuestrear, conservar el conteo y su denominador. Una gran dispersión exige examinar la heterogeneidad, la exposición y la concentración de registros.

**Actividad y comprobación.** Hay cuatro identificadores A y seis C. Antes del contraste, exigir evidencia de que los prefijos representan zonas. Si falta, tratarlos como grupos de etiquetas. Comparar resultados al omitir cada estación y discutir la fragilidad del intervalo con cuatro unidades. Cerrar identificando qué protocolo permitiría pasar de registros a eventos independientes.

## Sesiones 3 a 5. Selección, intervención y tiempo

### 08. Estudios comparativos, intervenciones y sesgos

**[Fuente revisada](../chapters/chapter08.qmd).** El capítulo distingue ensayo, cuasiexperimento y estudio observacional. La aplicación de guisantes permite estudiar el bloqueo y la respuesta a nutrientes. Hace falta una explicación intermedia para que el lector reconozca qué propiedades de esa comparación se trasladan a un ensayo clínico y cuáles dependen del protocolo.

**Desarrollo.** Dibujar por separado la entrada de parcelas al estudio y la asignación de tratamientos dentro de bloques. Identificar el contraste de nitrógeno que se va a comunicar. Escribir el modelo aditivo, explicar cómo codifica la referencia y qué interpretación se perdería si el efecto dependiera de otro nutriente. Revisar la distribución de las combinaciones dentro de cada bloque antes de ampliar el modelo. Recuperar esta disciplina al discutir confusión en la sesión siguiente.

**Texto de referencia.** «En ambos ajustes, la diferencia estimada al incorporar nitrógeno es 5,62 libras por parcela. ¿Qué se ganó entonces al registrar los bloques? El error estándar del coeficiente pasó de 2,21 a 1,63 libras. Para entenderlo conviene mirar el diseño antes de volver a la tabla de coeficientes. Cada bloque contiene parcelas con y sin nitrógeno. Al comparar dentro del bloque podemos separar parte de la heterogeneidad entre bloques de la variación que queda para estimar el error. La igualdad de los dos coeficientes en este ensayo es informativa sobre su balance. En un diseño con pérdidas o con tratamientos distribuidos de otra manera, habría que volver a estudiar esa igualdad».

**Transferencia.** El ejercicio con InsectSprays cambia de respuesta continua a conteo. Introducir antes la relación entre media, dispersión y elección de enlace. Si se ajusta un modelo logarítmico y se solicita una diferencia de medias, calcular las dos medias predichas en escala de respuesta y su diferencia. Exponenciar un coeficiente produce una razón. Pedir al estudiante que declare qué comparación preespecificó y cómo trataría varias comparaciones. Reservar un ejercicio conceptual independiente para el supuesto de tendencias paralelas.

### 08-epidemiología. Estudios observacionales y seguimiento

**[Fuente revisada](../chapters/chapter08-epidemiologia.qmd).** El capítulo desarrolla esoph y lung. El caso transversal NHANES aparece en el laboratorio Python asociado. La ruta de lectura le asigna una sesión propia, pero el lector que estudia solo con el QMD o el PDF no recibe un desarrollo equivalente. Resolver esta asimetría antes de separar archivos o cambiar la numeración.

**Sesión 4.** Abrir con la población fuente y la diferencia entre las personas seleccionadas y aquellas con medición utilizable. Reconstruir el extracto de 8591 registros, sus 745 indicadores ausentes, las unidades primarias, los estratos y los pesos de examen. Derivar la media ponderada de una variable binaria como razón de dos totales. Anticipar qué significa el denominador después de excluir faltantes. Exponer la estimación cruda de 10,03 % y la ponderada de 11,21 %, con el EE de diseño y el método del intervalo. Discutir qué mecanismo de ausencia limitaría incluso la estimación ponderada.

**Sesión 5.** Para cada estudio, dibujar el momento de entrada, la regla de inclusión y el tiempo en riesgo. En esoph se condiciona la selección al estado de caso o control. Justificar por qué el archivo permite comparar odds de exposición y bajo qué condiciones se interpreta el OR. En lung, reconstruir un conjunto de riesgo antes de calcular Kaplan–Meier. Interpretar el HR condicional y comparar con diferencias absolutas de supervivencia a 180 y 365 días. El OR de una exposición en esoph y el HR de sexo en lung responden a preguntas distintas.

**Actividad y comprobación.** Mantener P4. Sustituir en el ejercicio de riesgos la creación de otra tabla hipotética por una lectura de los denominadores ya disponibles en la práctica. Si estos no permiten identificar una incidencia poblacional, pedir la justificación y los datos que faltan. El ejercicio de ECOG ya aparece resuelto en la aplicación. Convertir la repetición en una descomposición de tres estimaciones, separando el cambio de muestra del ajuste adicional.

## Sesión 6. Estado biológico, observación y dinámica

### 06. Remoción, captura y recaptura e índices

**[Fuente revisada](../chapters/chapter06.qmd).** La pregunta del laboratorio menciona densidad, mientras que la aplicación estima aves disponibles durante una visita. Conviene abrir con «¿cuántas aves disponibles pudieron quedar sin registrar durante estos quince minutos?» y recuperar la densidad al final como límite de la inferencia.

**Desarrollo.** Distinguir punto, visita, intervalo e individuo seguido. Una visita consta de tres intervalos de cinco minutos y las tres visitas de la campaña corresponden a otra escala temporal. Reconstruir una historia observada. Explicar por qué el punto sin detecciones permanece en el marco y por qué la historia individual 000 no aparece como ave observada. Mostrar en la verosimilitud dónde se introduce el término de individuos no vistos y cómo se perfila la probabilidad de detección para cada valor entero candidato de N.

**Aplicación y cierre.** Contrastar 50 individuos por perfil y 50,36 por el ajuste loglineal con las mismas historias. Explicar el origen de las dos escalas y comparar la incertidumbre antes de interpretar la pequeña discrepancia. Un límite de búsqueda computacional no debe presentarse como límite de confianza. Revisar si el máximo o la región de soporte tocan ese límite. Mantener remoción e índices como alternativas de protocolo. El modelo preajustado de secr permanece como consulta opcional y separada.

**Actividad.** En la segunda visita, comparar usar tres intervalos con usar dos. Al retirar puntos por la hora, identificar también cómo cambió la población observada. No atribuir automáticamente todo cambio de abundancia a la variación de la detectabilidad.

### 07. Ocupación y detección imperfecta

**[Fuente revisada](../chapters/chapter07.qmd).** La formulación introduce probabilidades de detección específicas de visita. La expresión para 000 y el cálculo por historias emplean una probabilidad constante dentro de cada sitio. El lector debe reconocer exactamente dónde se hace esa simplificación. Bajo el modelo sin falsos positivos, con una visita la probabilidad marginal de detectar es exactamente $\psi_i p_{i1}$.

**Desarrollo.** Con independencia condicional de las observaciones y estado cerrado durante las visitas,

$$
P(000)=(1-\psi_i)+\psi_i\prod_{j=1}^3(1-p_{ij}).
$$

Si la covariable de detección es una característica fija del sitio, el producto se reduce a $(1-p_i)^3$. Usar esta igualdad para explicar por qué sumar probabilidades calculadas por sitio conserva la heterogeneidad y elevar al cubo una probabilidad promedio generalmente produce otro resultado.

**Texto de referencia.** «Podemos preguntar cuántos sitios ocupados esperamos dejar sin registro antes de comenzar el muestreo. También podemos preguntar qué probabilidad de ocupación asignaríamos a un sitio concreto después de observar 000. La segunda pregunta ya incorpora información. Su respuesta exige dividir la probabilidad conjunta de ocupación y tres fallos por la probabilidad total de 000. Si omitimos ese denominador, estamos respondiendo la primera pregunta para un sitio, aunque el lenguaje de la conclusión sugiera la segunda».

**Actividad y comprobación.** Con las 1437 historias de coyote y tres visitas, identificar qué covariable pertenece al proceso de observación y cuál al estado. Para una cuarta visita, expresar la ganancia esperada bajo un protocolo explícito. Evaluar la suma de frecuencias de las ocho historias y distinguir el diagnóstico de ajuste de una prueba formal de bondad de ajuste.

### 09. Monitoreo y tendencias

**[Fuente revisada](../chapters/chapter09.qmd).** El objetivo es una pendiente logarítmica sobre años reales con errores AR(1). El bloque de remuestreo circular reordena tramos de la serie original y ajusta una regresión ordinaria frente a un nuevo índice temporal. Conserva parte de la dependencia local, pero altera el vínculo entre nivel y fecha y cambia de estimador.

**Decisión.** Usar el ajuste AR(1), su incertidumbre y la sensibilidad al periodo como eje. Retirar la lectura de los cuantiles del remuestreo actual como incertidumbre de la tendencia original. Si se conserva la demostración, explicar primero qué orden temporal destruye. Para una futura extensión sobre incertidumbre por bloques, justificar la estabilidad del proceso residual y mantener fijos los años y el estimador objetivo. Si la serie cíclica no permite defender ese procedimiento, basta con el contraste de ventanas ya disponible.

**Texto de referencia.** «La pendiente estimada equivale a un aumento medio del índice de 0,62 % por año. El intervalo, de −1,27 % a 2,54 %, admite también un descenso sostenido. En una serie con oscilaciones marcadas, comenzar en un máximo y terminar en un mínimo puede alterar el resumen lineal. Antes de interpretar el signo, examinemos si persiste cuando desplazamos los extremos del periodo. Aun si persistiera, seguiríamos hablando de capturas registradas. Para inferir el cambio en abundancia necesitaríamos saber cómo evolucionó el esfuerzo de captura».

**Actividad.** En Nile, separar la hipótesis de tendencia gradual de la comparación entre dos periodos. Solicitar la razón documental para elegir el corte antes de mirar el contraste. Evaluar la coherencia entre la escala de ajuste y la unidad de cambio comunicada.

### 10. Demografía y dinámica poblacional

**[Fuente revisada](../chapters/chapter10.qmd).** Las tablas de vida, las transiciones por estadio y la proyección matricial expresan procesos relacionados pero no idénticos. La sección de diagnóstico reconoce que la matriz incluye reclutamiento y los destinos observados corresponden a individuos ya censados. La nueva edición debe resolver esa diferencia dentro del análisis.

**Desarrollo.** Formular dos preguntas. ¿Qué les ocurre a las plantas presentes en el censo inicial? ¿Cuántas plantas habrá por estadio en el censo siguiente, incluidas las entradas? Descomponer $A=T+F$, donde T representa supervivencia y cambio de estadio y F la incorporación estimada. Especificar la orientación de filas y columnas y reconstruir una columna de T. Comprobar que la suma de probabilidades de supervivencia no exceda uno. Esa restricción no se aplica de la misma forma a una columna de A que incluye descendencia.

**Hallazgo al revisar los datos.** En aq.trans no hay destinos recruit. En el corte final de 2003 hay tres reclutas, seis plantas pequeñas, cuatro grandes y ninguna en flor al inicio. Como el código coloca la fecundidad en la columna de plantas en flor, su aporte a esa proyección concreta es cero. Por tanto, la discrepancia conceptual no implica que el resultado numérico de ese corte esté inflado. Tampoco permite validar fecundidad.

**Aplicación y comprobación.** Comparar los destinos de individuos seguidos con la proyección de T y comprobar el balance con las muertes. Para validar A, localizar un censo posterior compatible que identifique entradas. Si no existe para ese corte, declarar el componente sin validar. El intervalo por remuestreo de diez parcelas informa sensibilidad a la composición de parcelas. Separarlo de variación ambiental entre años y error de clasificación. Cerrar con un ejercicio que explique por qué un valor propio dominante inferior a uno no determina el cambio observado en el primer paso desde cualquier estructura inicial.

## Sesiones 7 y 8. De la comunidad observada a la interpretación ecológica

### 11. Riqueza, diversidad y composición de comunidades

**[Fuente revisada](../chapters/chapter11.qmd).** La teoría introduce proporciones a partir de conteos y la aplicación llama abundancias a los valores de dune. La ayuda del paquete describe clases de cobertura de vegetación. La matriz tiene 20 sitios y 30 especies, con valores de 0 a 9. El significado de la escala debe quedar fijado antes de calcular diversidad.

**Desarrollo.** Separar presencia registrada, magnitud de cobertura codificada y número de individuos. La riqueza observada depende de qué especies tienen un registro positivo. Jaccard sobre presencia y ausencia conserva esa interpretación. Al normalizar las clases para obtener Shannon o aplicar Bray–Curtis, se está dando sentido cuantitativo a sus valores. Explicar que duplicar un código no garantiza duplicar cobertura física. No interpretar las proporciones obtenidas como probabilidades de extraer individuos.

**Aplicación.** Resolver primero riqueza y composición binaria. Introducir después el resumen ponderado por códigos y examinar qué cambia al transformar la escala. Separar cuidadosamente las ponderaciones dentro de un sitio de los pesos de sitio usados en WeightedCluster. Comparar 9,85 y 10,025 especies por sitio explicando qué manejo recibe mayor peso en cada resumen. El 6,3 % corresponde a pares cuya pertenencia conjunta cambia, no al porcentaje de sitios reclasificados.

**Actividad y comprobación.** Conservar el cálculo manual con los vectores del ejercicio como contraste matemático ya existente. Antes de trasladarlo a dune, pedir que se identifique la interpretación que se pierde al cambiar de conteos a clases. No exigir rarefacción por individuos ni completitud basada en individuos a esta tabla. Si la completitud figura como objetivo del programa, explicar qué datos adicionales requeriría.

### 11-interacciones. Uso de recursos e interacciones ecológicas

**[Fuente revisada](../chapters/chapter11-interacciones.qmd).** El texto reconoce los casos didácticos y separa coocurrencia de competencia. Para facilitar dos sesiones, cerrar la primera con una inferencia sobre disponibilidad y abrir la segunda con la evidencia necesaria para defender un mecanismo. Evitar que una serie de simulaciones se lea como corroboración de una interacción observada.

**Sesión 7.** Separar la unidad individuo de las localizaciones repetidas. Cuando cada individuo tiene 30 registros, el promedio de proporciones individuales coincide con la proporción agregada. Demostrar esa igualdad y explicar por qué se pierde al variar el esfuerzo individual. Interpretar las razones de selección condicionadas a la disponibilidad. En P5, pedir una defensa del denominador. El paisaje previo es opcional y no sustituye información sobre desplazamientos reales.

**Sesión 8.** Usar la comparación de modelos ya disponibles para distinguir una predicción de una observación. Antes de interpretar una red, dibujar el sentido del flujo de energía desde el recurso hacia el consumidor. Explicar que la matriz almacena consumidores en filas, de modo que una suma de fila cuenta sus recursos. La expresión «halcón → insecto» del ejercicio puede leerse como consumo o como flujo. Reescribirla como «el halcón consume al insecto» y pedir la celda correspondiente y la flecha de flujo.

**Actividad y comprobación.** Pedir dos explicaciones compatibles con el mismo solapamiento y una observación que permita distinguirlas. No exigir nuevos escenarios sintéticos. Evaluar que el estudiante pueda identificar el supuesto del modelo responsable de una predicción y la evidencia de campo que falta.

### 12. Proyecto completo de muestreo ecológico

**[Fuente revisada](../chapters/chapter12.qmd).** El capítulo distingue marco y muestra realizada. Después introduce la fórmula del MAS y trabaja con 70 sitios sin un diseño probabilístico regional documentado. Incorporar un párrafo de decisión que explique por qué esa fórmula no se activa automáticamente. Para la media de los 70 sitios como conjunto fijo se conoce el resumen exacto de los registros disponibles. Cualquier intervalo requiere especificar qué proceso se imagina repetido.

**Desarrollo.** Formular la diferencia Hummock menos Blanket antes del ajuste. Mostrar cómo una inversión del orden cambia el signo. Interpretar el intervalo de Welch como referencia bajo independencia, explicando que permite varianzas distintas y que no incorpora autocorrelación. Comparar la retirada de un sitio con la retirada de una franja de dos metros, usando las coordenadas locales de mite.xy. La segunda sensibilidad modifica también la composición de los grupos. Evitar atribuir automáticamente el cambio a la distancia.

**Texto de referencia.** «La diferencia observada fue de 3,49 especies por sitio a favor de Hummock. Al omitir una franja cada vez, la menor diferencia fue 2,01 y la mayor 4,59. Podemos defender dos afirmaciones de distinta fuerza. La dirección se conservó en las cinco omisiones. La magnitud, en cambio, depende del sector que se incluya. El intervalo entre esos extremos resume cinco decisiones de exclusión y carece de un nivel de confianza asociado. La pregunta que queda abierta es si obtendríamos una diferencia parecida al visitar otros sectores seleccionados mediante un diseño territorial explícito».

**Producto final.** En el ejercicio 5, contrastar las dos unidades de influencia. En el 6, pedir una conclusión con evidencia numérica, supuesto decisivo, límite de generalización y decisión de muestreo futuro. Incluir en la defensa una afirmación tentadora que el archivo no permite sostener. La rúbrica debe valorar tanto un cálculo correcto como una renuncia bien justificada a calcular una cantidad no identificable.

## Criterios para aceptar una futura reescritura

- La pregunta inicial, el parámetro de la fórmula, la variable calculada y la unidad de la frase final se corresponden. Si cambia alguno, el texto anuncia el cambio y explica su propósito.
- Cada objeto decisivo del código tiene una lectura estadística. Cada símbolo necesario para interpretar una salida está definido antes de aparecer. La ruta en Python conserva el objeto de R hasta completar la inferencia.
- Una tabla de estimaciones tiene una explicación sobre la magnitud, la incertidumbre y el límite de la comparación. Una gráfica lleva a una decisión explícita o se retira.
- La actividad puede resolverse con los datos y el método enseñado. Si su objetivo es detectar información insuficiente, la consigna lo anuncia y la solución acepta esa conclusión.
- Las soluciones, las prácticas, los resultados breves y las salidas de R y Python emplean la misma convención. Las discrepancias legítimas entre métodos están explicadas.
- La profundidad se evalúa por las decisiones que el lector puede justificar. La extensión no se usa como criterio de aceptación. La guía distingue lectura previa, trabajo acompañado y consulta posterior.

## Alcance de esta revisión

Se revisaron los 15 QMD de capítulos, sus actividades, los apartados de interpretación y las conexiones con el plan y los laboratorios. Se contrastaron casos específicos con la ayuda de los paquetes instalados y con los datos originales disponibles. El [script de comprobaciones editoriales](comprobar-coherencia.R) permite repetir las comprobaciones numéricas seleccionadas desde la raíz del proyecto. Las pruebas de alcance e influencia se documentan en el [protocolo de validación](ALCANCE_Y_VALIDACION.md). Esta revisión no certifica cada solución numérica ni sustituye la ejecución completa de los capítulos después de reescribirlos.
