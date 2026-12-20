
### Configuración del nodo — 19/12/2026
- Actividad: registro de hardware, software y conectividad.
- Evidencias: evidencias/hardware/01 a 03 y evidencias/software/01 a 04 (cada PNG con su TXT).
- Incidencia: bytestring oculto en el entorno de GHC; resuelto con "cabal install --lib bytestring".
- Pendiente: captura del Administrador de tareas de Windows y prueba de SCP con otro nodo.

### Pregunta 1(a) — a5.csv (2023) — 19/12/2026
- Filas: 661 925. Pacientes distintos: 63 086. Fechas: 2022-07-20 a 2023-12-28.
- Fuera del periodo: 45 306 atenciones de 2022 (6.8 %); 616 619 de 2023.
- Columnas constantes: PERIODO, GRUPO_COBERTURA, FECHA_CORTE.
- Evidencia: evidencias/pregunta_01/01_verificacion_dataset y 02_analisis_csv (.png y .txt).

## Pregunta 1 (nodo_05, periodo 2023, a5.csv)
- 1(a) Análisis del archivo: 661 925 atenciones, 63 086 pacientes distintos, fechas del 2022-07-20 al 2023-12-28 (45 306 atenciones fechadas en 2022). Columnas constantes: PERIODO, GRUPO_COBERTURA, FECHA_CORTE. Evidencia: pregunta_01/02_analisis_csv.(png|txt)
- 1(b) Prueba con readFile (String): funciona con locale C.UTF-8 (661 926 líneas, 2.2 s) y falla con LC_ALL=C (byte 239 = 0xEF, el BOM). Evidencia: pregunta_01/03_readfile_string.(png|txt)
- 1(c) Las 661 926 líneas tienen 20 campos. Comillas en 10 601 filas, solo en IPRESS y TIPO_SEGURO, ninguna con ';' interno, por eso B.split ';' es seguro. Evidencia: 04_campos_comillas y 05_donde_comillas.
- 1(d) H1 (edad) y H2 (fila) completados. fila devuelve Nothing para la cabecera y Just (paciente, canasta) para las dos primeras filas (mismo paciente, edad 59 -> EDAD40-59, G:MAMA, LIMA, SEXO:F, con S:CE y S:DX). Evidencia: 06_fila_dos_primeras.(png|txt)

## Pregunta 1 (nodo_05, periodo 2023, a5.csv)
- 1(a) Análisis del archivo: 661 925 atenciones, 63 086 pacientes distintos, fechas del 2022-07-20 al 2023-12-28 (45 306 atenciones fechadas en 2022). Columnas constantes: PERIODO, GRUPO_COBERTURA, FECHA_CORTE. Evidencia: pregunta_01/02_analisis_csv.(png|txt)
- 1(b) Prueba con readFile (String): funciona con locale C.UTF-8 (661 926 líneas, 2.2 s) y falla con LC_ALL=C (byte 239 = 0xEF, el BOM). Evidencia: pregunta_01/03_readfile_string.(png|txt)
- 1(c) Las 661 926 líneas tienen 20 campos. Comillas en 10 601 filas, solo en IPRESS y TIPO_SEGURO, ninguna con ';' interno, por eso B.split ';' es seguro. Evidencia: 04_campos_comillas y 05_donde_comillas.
- 1(d) H1 (edad) y H2 (fila) completados. fila devuelve Nothing para la cabecera y Just (paciente, canasta) para las dos primeras filas (mismo paciente, edad 59 -> EDAD40-59, G:MAMA, LIMA, SEXO:F, con S:CE y S:DX). Evidencia: 06_fila_dos_primeras.(png|txt)

## Pregunta 2 y 3 (nodo_05)
- P2: cálculo a mano de mano.csv (8 canastas, 6 ítems y 7 pares frecuentes a 3/8) verificado con `local 0.375 0 mano.csv` (8 canastas, 24 reglas) y con 0.125 para las dos reglas de bajo soporte. Evidencia: pregunta_02/.
- P3(b): local con 5 archivos (130 973 canastas, 190 reglas, minsup 0.01 minconf 0.3). Elapsed: N1 5.651 s, N2 3.015 s, N4 2.053 s, N8 2.312 s, N16 3.013 s. Mejor aceleración 2.75 con 4 núcleos. Evidencia: pregunta_03/.

## Preguntas 4 y 5 (nodo_05)
- P4: escenarios A y B simulados en una computadora (5 carpetas). A: 226 570 canastas, 172 reglas, .cnt 33 633 B en total. B: 130 973 canastas, 190 reglas, idéntico al modo local; 528 297 775 B por la red en un clúster real. 50 542 pacientes (38.6 %) están en más de un archivo. Evidencia: escenario_A/, escenario_B/, cnt/.
- P5: reglas por periodo, caso G:PROSTATA -> SEXO:M (13 717 hombres, 10 mujeres), reglas negativas (63 de 190). Evidencia: pregunta_05/.

## 20/12/2026 — Experimentos reales del nodo_05 (código común 351d62e)
- Código común: commit 351d62e (`nodos/nodo_04/Fissal.hs`), SHA-256 `00c15db340e709f84f75a52b211c83148c109096950a5bb4a3753785178699e8`; salida idéntica a mi versión con mano.csv (8 canastas / 16 items / 24 reglas).
- Cuenta dedicada `fissal`: a5.csv copiado con SHA-256 verificado contra el original (`353bacf3…8a1f`). En esa cuenta no hay GHC/Cabal; se usa el ejecutable compilado en `spark` a partir del commit 351d62e (SHA-256 del ejecutable `19cd4a82…6bfb`, ghc 9.10.3, `-O2 -threaded -rtsopts`). Evidencia: `software/12_preparacion_fissal*.txt`.
- Escenario A real (`contar`, `-N1 -s`): 63 086 canastas, 1.203 s elapsed, residencia máxima 124 105 296 B, `nodo_05.cnt` 6 783 B (SHA-256 `99b73f5d…02af9`), idéntico al .cnt de la simulación. Evidencia: `escenario_A/06_*`, `07_*`.
- Escenario B real (`particionar 5`): 1.015 s; partes p0..p4 = 40 320 906 / 39 101 112 / 39 897 602 / 40 094 634 / 39 462 055 B; 661 925 registros conservados; 63 086 pacientes, 0 repetidos entre partes; idénticas a la simulación. p4 reservada para el nodo_05. Evidencia: `escenario_B/08_*`, `09_*` (el intento 1 con errores de permisos se conserva como `…_intento1_permisos`).
- Pregunta 5: clasificación de reglas (útiles/triviales/negativas) y consolidación con 5 periodos en `pregunta_05/06_*` y `07_recomendaciones_fissal.md`.
- No se hizo una nueva fusión global; el nodo queda listo para recibir las cinco particiones p4. Los datos y particiones no se publican en el repositorio.
