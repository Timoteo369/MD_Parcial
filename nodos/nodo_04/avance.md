# Avance nodo_04 — actualizado 2026-12-20

Código: `nodos/nodo_04/Fissal.hs` (commit 351d62e); nodo_01 lo adoptó como `Fissal.hs` raíz.

| Actividad | Estado | Resultado | Evidencia (en evidencias/) |
|---|---|---|---|
| P1a análisis | completada | 513 130 filas, 52 600 pacientes, 2021-07-14 a 2022-12-30, 37 135 fuera de 2022 | pregunta_01/01 |
| P1b readFile | completada | 513 131 líneas, sin error | pregunta_01/02 |
| P1c campos y `;` | completada | 20 campos; 0 líneas con `;` entre comillas | pregunta_01/04 |
| P1d fila | completada | cabecera Nothing y dos filas (documento ocultado) | pregunta_01/03 |
| H3–H7 | completada | ver explicacion_H3_H7.md | — |
| Escenario A | completada | 52 600 canastas, 0,786 s, 133 374 832 bytes de residency; .cnt recalculado e idéntico | escenario_A/01 |
| Escenario B, particionar 5 | completada | 0,610 s, 157 816 bytes de residency; p3 reservada para este nodo | escenario_B/01 |
| Escenario B, verificación | completada | unión = original, 0 pacientes repetidos | escenario_B/02 |
| P5c periodo 2022 | completada | 184 reglas, 52 600 canastas, 0,850 s (-N8), 116 594 992 bytes | pregunta_05/01 |
| Tailscale, SSH, SCP | completada | conexión probada por nodo_01 | software/02, 03 |
| Copia a cuenta fissal | completada | `.cnt` en `~/MD_Parcial/resultados/` y p0–p4 en `~/MD_Parcial/datos/particiones/`, comparados con `cmp`; acceso solo para fissal | `scripts/copiar_a_fissal.sh` |
| Capturas PNG | completada | 11 PNG, verificados legibles; cada uno muestra un registro de ejecución anterior y lleva el nombre de su TXT | hardware, software, pregunta_01, escenario_A, escenario_B, pregunta_05 |
| Escenario B, transferir y contar | pendiente (sesión conjunta) | esperar a1, a2, a3 y a5 `.p3` | — |

| Parte (datos/particiones/) | Bytes | Filas | Destino |
|---|---|---|---|
| a4.csv.p0 | 30 989 599 | 103 562 | nodo_01 |
| a4.csv.p1 | 30 612 524 | 102 234 | nodo_02 |
| a4.csv.p2 | 30 492 803 | 101 679 | nodo_03 |
| a4.csv.p3 | 30 648 703 | 102 163 | se queda (nodo_04) |
| a4.csv.p4 | 30 964 041 | 103 492 | nodo_05 |

Cuando lleguen las partes, como `fissal` en `~/MD_Parcial`:
`./Fissal contar resultados/nodoB_04.cnt datos/particiones/a{1,2,3,4,5}.csv.p3`
