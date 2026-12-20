import sys
from collections import Counter
from pathlib import Path

archivo = Path(sys.argv[1])

distribucion = Counter()
columnas_comillas = Counter()
filas_comillas = 0

with archivo.open(encoding="utf-8-sig") as f:
    cabecera = f.readline().rstrip("\r\n").split(";")

    for linea in f:
        campos = linea.rstrip("\r\n").split(";")
        distribucion[len(campos)] += 1

        if '"' in linea:
            filas_comillas += 1

        for i, campo in enumerate(campos):
            if '"' in campo and i < len(cabecera):
                columnas_comillas[cabecera[i]] += 1

total = sum(distribucion.values())
correctas = distribucion[20]

print("=== PREGUNTA 1.c: VERIFICACION DE CAMPOS ===")
print(f"Archivo: {archivo.name}")
print(f"Separador: punto y coma (;)")
print(f"Campos de la cabecera: {len(cabecera)}")
print(f"Total de filas de datos: {total}")
print(f"Filas con exactamente 20 campos: {correctas}")
print(f"Filas con cantidad incorrecta de campos: {total - correctas}")
print(f"Filas que contienen comillas dobles: {filas_comillas}")

print("\nDISTRIBUCION DE CAMPOS")
for cantidad, frecuencia in sorted(distribucion.items()):
    print(f"{cantidad} campos: {frecuencia} filas")

print("\nCOLUMNAS QUE CONTIENEN COMILLAS")
for columna, cantidad in columnas_comillas.items():
    print(f"{columna}: {cantidad} filas")

if len(cabecera) == 20 and correctas == total:
    print("\nRESULTADO: Todas las filas tienen 20 campos.")
else:
    print("\nRESULTADO: Se encontraron inconsistencias.")
