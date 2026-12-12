# Revisión de Muestreo ecológico

12 de diciembre de 2026 · Revisión local del contenido versionado y de las salidas disponibles.

## Extensiones espaciales

Se ejecutaron los laboratorios de las prácticas 2, 3 y 5 en R y en Python con rpy2. Se comprobó que cada notebook de Python produce una imagen y que la edición web enlaza las figuras. El PDF contiene los mapas en las páginas 312, 323, 341. Se repitió la comparación de diseños con 200 selecciones y se verificó el recorte oriental del paisaje simulado. El plan editorial documenta los resultados y criterios de interpretación.

## Edición con Python y R

El libro actualizado tiene 349 páginas en PDF. La ruta por ocho sesiones aparece en la guía de lectura. Se verificaron las 27 páginas HTML y 60 archivos descargables, repartidos entre QMD, IPYNB de R e IPYNB de Python. Los 20 laboratorios de Python se ejecutaron en Jupyter con rpy2. Se verificaron 234 celdas ejecutables y se excluyeron 47 ejercicios incompletos. Las versiones utilizadas y los resultados por capítulo están en PLAN_LIBRO.md.

El entorno de Python usa R 4.6.0 de CRAN en esta máquina. La variante local de Homebrew 4.5.2 falló al inicializar el puente y se conserva para el render con renv. Los paquetes de la biblioteca ampliada se instalan por separado y no están congelados en renv.lock. No se publicó la edición en línea.

## Estado después de las correcciones iniciales

Se corrigieron los hallazgos documentados más abajo. El diagnóstico original se conserva como registro de la revisión inicial.

- La planificación separa demanda y disponibilidad, informa la semiamplitud aproximada y marca los 11 escenarios inviables en promedio. Se mantienen las 24 respuestas y los 29 contactos del caso central. Se probaron entradas inválidas y los extremos de varianza y proporción. La práctica 1 y la solución docente local se actualizaron en paralelo.
- Las cinco prácticas ofrecen los mismos botones que los capítulos. Las descargas QMD incorporan las referencias citadas y prescinden de la extensión del libro. La guía explica el uso de datos didácticos y simulaciones.
- Se regeneraron los 20 pares de descargas. Los bloques R coinciden con las fuentes. Los 20 QMD produjeron HTML aislados, con la ejecución del código comprobada también en el libro. En Jupyter con IRkernel se ejecutaron 191 celdas en 20 notebooks. Se excluyeron 47 ejercicios incompletos previstos para el estudiante.
- Se reconstruyó el libro en una copia temporal con la biblioteca local de renv. Se verificaron 27 páginas, sus enlaces internos y los 20 juegos de descargas. El PDF tiene 336 páginas y se revisó visualmente la tabla corregida en la página 102.
- La publicación automática ahora regenera recursos, ejecuta pruebas de planificación y comprueba los enlaces antes del despliegue. Se probaron los pasos localmente, sin publicar en GitHub Pages ni simular una instalación nueva en Ubuntu.
- La propuesta curricular se encuentra en PLAN_LIBRO.md. El orden de la edición actual se conserva.

## Dictamen inicial

El libro tiene una estructura coherente para un curso aplicado. Conviene corregir primero la interpretación del esfuerzo de muestreo. En 11 de los 54 escenarios del análisis de sensibilidad, el marco disponible es insuficiente para alcanzar la meta en promedio bajo la tasa de respuesta supuesta. La tabla no identifica esos casos.

## Contenido y arquitectura

Los 15 capítulos se distribuyen en seis partes. El recorrido comienza con la definición del estimando, los diseños probabilísticos y la planificación. Continúa con métodos de campo, captura y recaptura, ocupación, comparaciones, epidemiología y seguimiento temporal. Termina con demografía, comunidades, interacciones y un proyecto integrador. Cinco prácticas permiten ensayar los métodos con código incompleto.

Quarto genera HTML y PDF. Los capítulos QMD son la fuente de las copias descargables y de los notebooks de R. El catálogo reúne 15 casos con fichas de metadatos. Los datos se obtienen principalmente de paquetes de R. El libro distingue los datos observados de las simulaciones y advierte sobre las limitaciones del diseño. La publicación en GitHub Pages se configura para cambios en main y ejecuciones manuales.

## Hallazgos y medidas recomendadas

### 1. Prioridad alta · El esfuerzo requerido queda oculto al limitarlo al marco

En `chapters/chapter02-planificacion.qmd`, líneas 171–189 y 233–243, ambas funciones limitan los contactos a N. El ejemplo central es correcto según las fórmulas del libro. Reproduje 24 respuestas y 29 contactos. El problema aparece al cambiar los supuestos.

En la fila 15, con N = 31, S = 22, d = 4, DEFF = 1,3 y respuesta del 75 %, se requieren 26 respuestas. La regla del capítulo exige redondear 26 / 0,75 hacia arriba, lo que da 35 contactos. La tabla muestra 31. Contactar a toda la población produciría en promedio 23,25 respuestas. La cifra esperada no constituye una garantía.

Conservar en columnas distintas los contactos requeridos y los disponibles. Añadir una marca de factibilidad y la precisión esperada con el esfuerzo disponible. Aplicar el mismo criterio en `chapters/practica01.qmd`, líneas 52–66. La prueba de regresión debe detectar los 11 escenarios con déficit y conservar el resultado del ejemplo central.

### 2. Prioridad media · Validación incompleta de los parámetros

En las mismas funciones, `n_proporcion(31, d = 0.12, respuesta = -0.5)` devuelve −44 contactos. Solo se valida P. Además, `n_media(31, 0, 4)` devuelve cero observaciones. Un piloto constante requiere una decisión metodológica explícita.

Validar que N sea entero mayor que uno, que los valores sean finitos, que d y DEFF sean positivos, que la confianza esté entre cero y uno y que la respuesta esté en (0, 1]. Documentar cómo proceder con varianza piloto nula o proporciones extremas.

### 3. Prioridad media · Descargas dependientes del proyecto

Al renderizar el QMD del primer capítulo de forma aislada con `quarto render chapter01.qmd --to html --no-execute`, Quarto informó que no encontró `chapter-actions` y dejó la etiqueta visible. El script copia el QMD directamente y elimina esa etiqueta solo al generar el IPYNB. El archivo individual tampoco incluye la bibliografía del proyecto.

Ofrecer el proyecto completo junto al QMD o generar una versión autónoma con sus dependencias. Indicar en la guía cuál es el procedimiento para cada descarga. Las cinco prácticas tienen archivos QMD e IPYNB generados, pero ninguna incorpora los botones de descarga de los capítulos.

### 4. Prioridad media · La publicación puede distribuir versiones desactualizadas

En `.github/workflows/publish.yml`, líneas 38–45, el flujo renderiza y publica sin ejecutar `scripts/build-notebooks.R` ni comparar las descargas con las fuentes. Las 20 copias QMD actuales sí coinciden con sus originales. El riesgo aparece en futuras ediciones.

Regenerar los recursos antes del render y comprobar que cada capítulo y práctica tenga ambos archivos. Validar el kernel y el contenido de las celdas, ignorando identificadores generados automáticamente.

### 5. Prioridad baja · La guía generaliza el uso de datos reales

La guía de lectura anuncia aplicaciones con datos reales en cada capítulo. El capítulo de interacciones identifica correctamente sus conteos de uso de hábitat como hipotéticos. Conviene mencionar en la guía que algunas aplicaciones utilizan datos didácticos y explicar su propósito.

## Comprobaciones y alcance de la revisión inicial

- R 4.5.2 y Quarto 1.9.38. La comprobación de renv indicó que el entorno local es consistente.
- Se encontraron 27 páginas HTML locales. No se detectaron destinos locales ni anclas rotas en los atributos href y src revisados.
- Se leyeron 20 IPYNB con kernel ir y 238 celdas de código. El número de celdas de código coincide por archivo con los bloques R de las fuentes. Las prácticas contienen 47 bloques excluidos deliberadamente de la ejecución.
- Se identificaron 54 claves bibliográficas únicas. No se detectaron claves de cita ausentes en la revisión estática.
- La revisión no abarca la ejecución interactiva en Jupyter, la disponibilidad de enlaces externos, la publicación remota ni una validación científica exhaustiva de todos los estimadores.
- La reconstrucción local con `quarto render --profile ci` en una copia temporal sin caché previa produjo el PDF y 27 páginas HTML. La segunda revisión de enlaces internos tampoco detectó fallos. Se reutilizó la biblioteca local de R y se limitaron los chequeos automáticos de renv en la copia temporal para reducir el tiempo de compilación. Esta prueba no verifica una instalación desde cero en Ubuntu.
