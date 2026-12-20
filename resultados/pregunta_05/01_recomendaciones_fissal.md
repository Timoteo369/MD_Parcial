# Pregunta 5.d — Recomendaciones para FISSAL

## Base experimental

Escenario B distribuido en cinco computadoras reales.
130973 canastas, 24 items y 190 reglas de asociacion.
Soporte minimo: 0.01.
Confianza minima: 0.30.

## Recomendacion 1: Planificacion de cobertura hospitalaria

Regla: G:LEUCEMIA -> S:HOSP

- Soporte: 0.040352
- Confianza: 0.494249
- Lift: 2.778727
- Pacientes con leucemia: 10693
- Pacientes con leucemia y hospitalizacion: 5285

Se recomienda evaluar la demanda de cobertura hospitalaria
asociada a la leucemia e incorporar esta informacion en la
planificacion de recursos y servicios financiados.

La asociacion no demuestra causalidad ni constituye una
indicacion clinica individual.

## Recomendacion 2: Evaluacion de la continuidad de atencion

Regla: S:CE_NOMED -> S:EMERG

- Soporte: 0.038138
- Confianza: 0.512571
- Lift: 2.599532
- Conteo del antecedente: 9745
- Conteo conjunto: 4995

Se recomienda analizar los procesos de atencion de los pacientes
de esta categoria y evaluar su relacion con los servicios de
emergencia.

El lift aumento de 1.98 en 2020 a 3.12 en 2023 entre los archivos
correspondientes a dichos periodos.

La regla describe coocurrencias y no demuestra causalidad
ni secuencia temporal. Las recomendaciones requieren validacion
adicional con los responsables tecnicos y asistenciales de FISSAL.

## Evidencias

- nodos/nodo_01/evidencias/escenario_B/13_fusionar_real.txt
- nodos/nodo_01/evidencias/pregunta_05/04_clasificacion_reglas_haskell.txt
- nodos/nodo_01/evidencias/pregunta_05/05_comparacion_periodos_haskell.txt
- Aportes de nodo_05 sobre interpretacion y recomendaciones.
