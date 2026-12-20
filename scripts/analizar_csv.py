import sys
from datetime import datetime
from collections import Counter
from pathlib import Path

archivo = Path(sys.argv[1])
periodo = int(sys.argv[2])

pacientes = set()
atenciones_anio = Counter()
filas = 0
fecha_min = datetime.max
fecha_max = datetime.min

with archivo.open(encoding="utf-8-sig") as f:
    columnas = f.readline().rstrip("\r\n").split(";")

    idx_paciente = columnas.index("DOCUMENTO_ANONIMIZADO")
    idx_fecha = columnas.index("FECHA_ATENCION")

    referencia = None
    constantes = [True] * len(columnas)

    for numero, linea in enumerate(f, start=2):
        campos = linea.rstrip("\r\n").split(";")

        if len(campos) != len(columnas):
            raise ValueError(f"Campos incorrectos en fila {numero}")

        filas += 1
        pacientes.add(campos[idx_paciente])

        fecha = datetime.fromisoformat(campos[idx_fecha])
        fecha_min = min(fecha_min, fecha)
        fecha_max = max(fecha_max, fecha)

        atenciones_anio[fecha.year] += 1

        if referencia is None:
            referencia = campos
        else:
            for i, valor in enumerate(campos):
                if valor != referencia[i]:
                    constantes[i] = False

dentro = atenciones_anio[periodo]
fuera = filas - dentro

print("=== PREGUNTA 1.a: ANALISIS DEL CSV ===")
print(f"Archivo: {archivo.name}")
print(f"Periodo: {periodo}")
print(f"Tamano en bytes: {archivo.stat().st_size}")
print(f"Filas de datos: {filas}")
print(f"Pacientes distintos: {len(pacientes)}")
print(f"Fecha minima: {fecha_min}")
print(f"Fecha maxima: {fecha_max}")
print(f"Atenciones dentro del periodo: {dentro}")
print(f"Atenciones fuera del periodo: {fuera}")
print(f"Porcentaje fuera del periodo: {100 * fuera / filas:.2f}%")

print("\nATENCIONES POR ANIO")
for anio, cantidad in sorted(atenciones_anio.items()):
    print(f"{anio}: {cantidad}")

print("\nCOLUMNAS CONSTANTES")
for i, es_constante in enumerate(constantes):
    if es_constante and i != idx_paciente:
        print(f"{columnas[i]} = {referencia[i]}")
