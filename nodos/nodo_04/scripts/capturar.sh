#!/bin/sh
# Muestra cada evidencia guardada y la captura: tras el Enter, haz clic en la ventana de Terminal.
# Desde la raiz del repo: sh nodos/nodo_04/scripts/capturar.sh   (omite los PNG que ya existen)
cd "$(dirname "$0")/../evidencias" || exit 1
for t in hardware/01_hardware software/02_conectividad software/03_estado_actual \
  pregunta_01/01_analisis_csv pregunta_01/02_readfile_string pregunta_01/03_fila_dos_primeras pregunta_01/04_punto_y_coma \
  escenario_A/01_contar_nodo_04 escenario_B/01_particionar_nodo_04 escenario_B/02_verificacion_particiones pregunta_05/01_reglas_periodo_a4; do
  [ -f "$t.png" ] && continue
  sh ../scripts/mostrar.sh "$t"
  printf '\n[Enter y clic en esta ventana] '; read -r _
  screencapture -o -w "$t.png"
done
clear; find . -name '*.png' | sort
