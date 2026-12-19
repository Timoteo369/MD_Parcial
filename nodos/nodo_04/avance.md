# Avance nodo_04 — 2026-12-19

`Fissal.hs` de la raíz no se modificó. Las ejecuciones usaron `nodos/nodo_04/Fissal.hs` (H1–H7 completos), **propuesta pendiente de que nodo_01 la apruebe** como versión común.

Compilación desde la raíz: `ghc -O2 -threaded -rtsopts nodos/nodo_04/Fissal.hs -o Fissal`

| Actividad | Estado | Resultado | Evidencia (en evidencias/) |
|---|---|---|---|
| P1a análisis de a4.csv | completada | 513 130 filas, 52 600 pacientes, 2021-07-14 a 2022-12-30, 37 135 fuera de 2022 | pregunta_01/01_analisis_csv.txt |
| P1b readFile | completada | 513 131 líneas, sin error en ambas configuraciones | pregunta_01/02_readfile_string.txt |
| P1c 20 campos | completada | las 513 130 filas tienen 20 | pregunta_01/01_analisis_csv.txt |
| P1d fila | completada | cabecera Nothing; dos filas válidas | pregunta_01/03_fila_dos_primeras.txt |
| Escenario A, contar | completada | 52 600 canastas, 0,79 s; `cnt/escenario_A/nodo_04.cnt` idéntico al simulado por nodo_05 | escenario_A/01_contar_nodo_04.txt |
| Escenario B, particionar 5 | completada | 0,61 s; partes en datos/particiones/ (locales) | escenario_B/01_particionar_nodo_04.txt |
| Escenario B, transferir y contar | bloqueada | falta Tailscale/SSH y las partes de los otros nodos | — |

## Pendiente
- Capturas PNG: ninguna tomada todavía.
- Instalar Tailscale y activar Sesión remota.
- Enviar a4.csv.p0→nodo_01, p1→nodo_02, p2→nodo_03, p4→nodo_05; p3 se queda aquí.
- Con las 5 partes `.p3`: `./Fissal contar nodos/nodo_04/cnt/escenario_B/nodoB_04.cnt <5 partes>`
