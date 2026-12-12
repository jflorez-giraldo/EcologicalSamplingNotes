# Inspección editorial de Muestreo en poblaciones biológicas

## Dictamen para el docente

El recorrido permite volver sobre una misma pregunta a medida que cambia el objeto de estudio. ¿Qué población, periodo y mecanismo de observación hacen defendible la cifra que se comunica? La primera unidad permite comprobar los procedimientos contra un marco completo. Al avanzar hacia poblaciones abiertas, detección imperfecta y comunidades, el lector pierde esa posibilidad y debe justificar cada supuesto adicional. Conviene usar esa diferencia para organizar las discusiones en clase.

La revisión contrastó las preguntas iniciales, los pasajes teóricos, los cálculos, las interpretaciones y las actividades de los quince capítulos, el laboratorio transversal y las cinco prácticas. Se verificaron resultados seleccionados contra los datos y las salidas ejecutadas. El dictamen es editorial y estadístico. La comprensión efectiva requiere observar el trabajo de estudiantes.

## Lectura por unidad

| Lectura | Qué debe poder explicar el estudiante | Resultado de la inspección |
|---|---|---|
| [Problema y diseño](../chapters/chapter01.qmd) | Por qué un sorteo puede errar aunque el estimador sea insesgado. | Se cuantificó el error Monte Carlo. La diferencia de 0,35 puntos respecto de la cobertura nominal es menor que su error de simulación de 0,47 puntos. La estratificación de ToothGrowth queda para una segunda entrega. |
| [Diseños](../chapters/chapter02.qmd) | Qué se pierde al observar un solo arranque. | Se corrigió la interpretación de la aproximación MAS. Su EE de 162,55 equivale a 2,42 veces el de 67,06 obtenido enumerando el marco. El ejercicio permite identificar qué incertidumbre falta. |
| [Planificación](../chapters/chapter02-planificacion.qmd) | Cómo condicionan el diseño la precisión, el presupuesto y el marco. | Se hizo explícita la restricción de seis unidades primarias frente a cinco filas y diez columnas. Se exige justificar la disponibilidad del auxiliar antes de calibrar. |
| [Parcelas](../chapters/chapter03.qmd) | Cómo cambian frecuencia y cobertura al incluir ceros. | Se reservó el estudio de orientación para la cuadrícula BCI. El ejercicio de vegetación usa cobertura y suelo, sin deducir vecindad del orden de las filas. |
| [Distancias](../chapters/chapter04.qmd) | Por qué el esfuerzo figura en el denominador. | La densidad por puntos incluye las visitas sin detecciones. Con detección perfecta se recupera el total dividido por el área de un círculo y por el número de visitas equivalentes. |
| [Censos](../chapters/chapter05.qmd) | Qué diferencia hay entre elegir un día de operación y elegir una estación. | Se justificaron los dos promedios según su ponderación. La influencia de B2 orienta la revisión del protocolo. |
| [Intervenciones](../chapters/chapter08.qmd) | Cómo puede mejorar la precisión sin cambiar la estimación. | En NPK, el contraste de nitrógeno permanece en 5,62 y el EE baja de 2,21 a 1,63 al incorporar bloques. |
| [Laboratorio transversal](../chapters/chapter08-transversal.qmd) | Qué denominador representa la prevalencia. | Se diferenció la población examinada de quienes aportan indicador. La transición distingue población inicial, tiempo en riesgo y selección por desenlace. |
| [Epidemiología](../chapters/chapter08-epidemiologia.qmd) | Cómo se interpreta una curva con censura. | Se incorporó la tabla en riesgo a 180 y 365 días. La diferencia absoluta al año y la razón de tasas instantáneas responden preguntas distintas. |
| [Demografía](../chapters/chapter10.qmd) | Qué componente de la matriz se puede contrastar. | Se separaron destinos y reclutas. Los 13 individuos del corte final se distribuyen en diez destinos vivos y tres muertes. Sin plantas en flor, este corte deja la fecundidad sin validar. |
| [Monitoreo](../chapters/chapter09.qmd) | Qué depende de los años observados. | Se sustituyó la reordenación de bloques por omisiones que conservan el calendario. La pendiente anual varía entre 0,29 % y 1,28 % al omitir tramos de diez años. Ese rango mide influencia. |
| [Captura](../chapters/chapter06.qmd) | Por qué un punto vacío no equivale a un ave nunca registrada. | Se separaron el registro del esfuerzo y la inferencia sobre individuos disponibles durante una visita. |
| [Ocupación](../chapters/chapter07.qmd) | Cuándo condicionar en tres ceros. | Entre 1276 sitios sin registro, el modelo estima unos 166,5 con uso y unas 27,7 detecciones nuevas si se repite una visita en condiciones equivalentes. |
| [Comunidades](../chapters/chapter11.qmd) | Qué aporta tratar una escala ordinal como cuantitativa. | Se contrastó Bray–Curtis antes y después de comprimir los códigos altos. En 190 pares, el cambio mediano es 0,049. La presencia permanece igual. |
| [Interacciones](../chapters/chapter11-interacciones.qmd) | Cómo distinguir un mecanismo supuesto de evidencia de campo. | Se alineó la orientación de la matriz con el flujo de energía. La actividad usa las trayectorias existentes para separar sensibilidad numérica y biológica. |
| [Proyecto final](../chapters/chapter12.qmd) | Qué conclusión resiste la dependencia espacial. | La diferencia de riqueza de 3,49 se mantiene positiva al retirar franjas. La semejanza residual entre vecinos a 1,2 y 1,6 m cuestiona la independencia de los intervalos de referencia. |

## Prácticas y carga de lectura

- En [P1](../chapters/practica01.qmd) se especificó qué dispersión entra en cada corrección finita. En [P2](../chapters/practica02.qmd) conviene pedir al estudiante que distinga el radio de cobertura espacial de la frecuencia con que un intervalo contiene el parámetro.
- En [P3](../chapters/practica03.qmd) la ubicación real de las parcelas sostiene el análisis de vecindad. Los transectos didácticos tienen otro origen y deben mantenerse separados.
- En [P4](../chapters/practica04.qmd) los 96 y 138 participantes sin evento aportarían por sí solos más de 94,5 y 137,2 persona-años con seguimiento completo. Se separaron los dos resúmenes para evitar una interpretación imposible.
- En [P5](../chapters/practica05.qmd) se unificó el sentido del vínculo trófico. Las simulaciones didácticas preexistentes permiten estudiar supuestos. No aportan evidencia empírica de competencia.
- La carga se concentra en diseños probabilísticos y parcelas. Para una primera lectura, conviene seguir un estimando de principio a fin y reservar las variaciones de asignación, orientación y estimación auxiliar para el trabajo autónomo. En la sesión 6, pedir que cada estudiante identifique la unidad seguida antes de pasar de planta a serie, ave y sitio.

## Comprobación del aprendizaje

Una defensa breve puede pedir al estudiante que elija un resultado, reconstruya su denominador, identifique qué se repetiría para estimar su incertidumbre y nombre una observación que cambiaría su interpretación. Si solo reproduce el código, queda pendiente el objetivo de inferencia. Las pruebas automáticas omiten deliberadamente los ejercicios que debe completar el estudiante.
