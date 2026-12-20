#!/bin/sh
# Muestra una evidencia guardada, identificada como registro anterior. Uso: sh mostrar.sh pregunta_01/01_analisis_csv
cd "$(dirname "$0")/../evidencias" || exit 1
t=$1
clear; printf '\033[3J'
echo "== Registro de una ejecucion anterior: evidencias/$t.txt =="
case $t in
  pregunta_05/*) head -20 "$t.txt"; grep -E 'maximum residency|Total +time' "$t.txt" ;;
  *) grep -vE '^ *$|SPARKS|TASKS|Gen |Alloc|Productivity|Tot time' "$t.txt" | cut -c1-160 ;;
esac
