#!/bin/sh
# Copia el .cnt y las particiones al espacio de fissal. Desde la raiz del repo: sudo sh nodos/nodo_04/scripts/copiar_a_fissal.sh
set -eu
D=/Users/fissal/MD_Parcial
[ "$(id -u)" = 0 ] || { echo "Ejecuta con sudo"; exit 1; }
install -o fissal -g staff -m 600 nodos/nodo_04/cnt/escenario_A/nodo_04.cnt "$D/resultados/"
for j in 0 1 2 3 4; do install -o fissal -g staff -m 600 "datos/particiones/a4.csv.p$j" "$D/datos/particiones/"; done
for f in datos/particiones/a4.csv.p[0-4]; do cmp "$f" "$D/datos/particiones/${f##*/}"; done
cmp nodos/nodo_04/cnt/escenario_A/nodo_04.cnt "$D/resultados/nodo_04.cnt"
chmod 700 "$D/datos" "$D/resultados"
ls -l "$D/resultados" "$D/datos/particiones"
echo "COPIA VERIFICADA"
