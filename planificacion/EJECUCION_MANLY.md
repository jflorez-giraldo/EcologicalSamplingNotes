# Ejecución de la edición de muestreo ecológico

Esta revisión mantiene las ocho sesiones del syllabus. Los identificadores de la tabla remiten a las fuentes del proyecto. El índice de Quarto numera por orden de lectura. La [guía](../reading-guide.qmd) distribuye el trabajo presencial y autónomo y sitúa en la sexta sesión la elección entre abundancia y monitoreo. La extensión de cada ampliación se decidió por el argumento estadístico y los datos disponibles. Los rangos de páginas del [plan](../PLAN_LIBRO.md) eran orientativos.

## Decisiones que debe poder defender el estudiante

| Ampliación | Evidencia incorporada | Límite que condiciona la decisión |
|---|---|---|
| A1 · 02, 03, P2 y P3 | Patos y plantas de Castle Hill motivan la regla de búsqueda. En BCI, 15 parcelas iniciales conducen a 39 visitas. El costo esperado es 41,70. | Con igual costo esperado el MAS obtiene un RMSE menor. Interrumpir una red al agotar el presupuesto altera el diseño. |
| A2 · 03 y P3 | En Lansing se contrastan estimaciones por distancia con 929 robles censados. Los pinos japoneses permiten discutir orientación y trayectoria. | El error se calcula sobre 296 recorridos completos de 300. La ventana normalizada impide atribuir unidades físicas sin recuperar la escala. |
| A3 · 04 y 05 | Los nidos de aves acuáticas y los cachalotes complementan Montrave. Se examinan geometría, esfuerzo, tamaño de grupo y detección en el origen. | Los resultados por estrato permiten auditar la incertidumbre. Estimar la detección de dos observadores exige encuentros emparejados. |
| A4 · 06 | Seis remociones de arañas, cambio en razón en venados y heterogeneidad en liebres. | El máximo de 324 coincide con el publicado. El intervalo de perfil de 242 a 691 difiere del histórico de 240 a 532. En venados los dos tamaños de 400 son supuestos. |
| A5 · 10, 06 y P4 | Se recuperan 88,1, 95,9 y 101,3 polillas mediante Jolly–Seber corregido. El ajuste condicional mantiene el último intervalo de dos días. | La supervivencia aparente confunde mortalidad y emigración permanente. Condicionar en la primera captura cambia lo que se puede estimar. |
| A6 · 07 y P1 | Salamandras y pinzón mexicano introducen la observación imperfecta. El panel suizo de piquituertos permite ajustar la ocupación dinámica. | Las 536 visitas faltantes se distinguen de ausencias registradas. La trayectoria estimada depende del supuesto de tasas constantes. |
| A7 · 09 | El mercurio en peces motiva la descomposición de la varianza temporal. Spruce permite estimar pendientes y examinar residuos en 79 árboles. | Los árboles y las estaciones de monitoreo tienen escalas diferentes. Las estimaciones del panel forestal pertenecen a ese estudio. |

## Continuidad de la asignatura

El capítulo 01 y la planificación enlazan población, recursos y precisión. Los capítulos de diseño de estudios, NHANES y epidemiología recuperan el marco, la falta de información y el tiempo en riesgo. Los capítulos de comunidades e interacciones y P5 contrastan esfuerzo de cámaras, detección y coocurrencia. El proyecto de cierre pide justificar la siguiente campaña con el piloto de ácaros y delimitar la población a la que se aplicaría la conclusión.

Los suplementos del volumen requerían autenticación durante la revisión. Se usaron las tablas publicadas cuando sus cifras permitían calcular el resultado. Para los demás ajustes se identificaron conjuntos independientes en el [catálogo](../data-catalog.qmd). Se conservaron los ejercicios didácticos identificados como tales. Las nuevas repeticiones de muestreo usan poblaciones observadas.

## Verificación local

- Los 21 cuadernos de R y los 21 de Python se ejecutaron en núcleos nuevos, excluyendo las celdas de trabajo incompleto.
- La prueba [check-expansions.R](../scripts/check-expansions.R) ejecuta bloques de las descargas y comprueba los siete ejemplos. Se incorporó a la secuencia de integración continua.
- Se comprobaron los cálculos de planificación, la coherencia de los ejemplos, la generación del PDF y los vínculos de 28 páginas HTML con 21 juegos de descargas.
- La prueba local no acredita una ejecución remota en GitHub Actions ni un despliegue de GitHub Pages.
