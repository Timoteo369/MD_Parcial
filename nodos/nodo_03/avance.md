# Avance del nodo 03

Responsable: Aracely Fiorela Corampa Palacios. Trabajadora, periodo 2021 (`a3.csv`).
Rama: `nodo-03`.

## Registro 001 — 19/12/2026 19:44 (UTC-05:00)

- Actividad: clonación del repositorio, rama de trabajo y ubicación del dataset.
- Estado: completada.
- Commit de referencia: `a652f1f`.

### Comandos utilizados

`git clone https://github.com/Timoteo369/MD_Parcial.git`, `git checkout nodo-03`,
`git branch --show-current`, `git status --short --branch`, `git log --oneline -1`,
`Get-Item datos\raw\a3.csv` y conteo de líneas con `[System.IO.File]::ReadLines`.

### Resultados verificados

- Rama `nodo-03`, sincronizada con `origin/nodo-03`, árbol limpio.
- `datos\raw\a3.csv` (CSV del periodo 2021 extraído de datasets.rar sin modificar):
  121 013 387 bytes, igual al tamaño registrado en el .rar.
- 401 460 líneas: 1 cabecera + 401 459 atenciones.
- El CSV queda excluido de Git por `.gitignore`.

### Evidencias

| Evidencia | Ruta | Estado |
|---|---|---|
| Salida original | `evidencias/software/01_inspeccion_entorno.txt` | Verificada |
| Captura «Repositorio en rama nodo-03 y dataset a3.csv verificado» | `evidencias/software/01_entorno_git.png` | Pendiente |

### Siguiente actividad

Etapa 2: sistema operativo y hardware.


## Registro 002 — 19/12/2026 19:46 (UTC-05:00)

- Actividad: etapa 2, sistema operativo y hardware.
- Estado: completada.
- Commit de referencia: `a652f1f`.

### Comandos utilizados

PowerShell sin privilegios de administrador: `Get-CimInstance Win32_OperatingSystem`,
`Get-CimInstance Win32_Processor`, `Get-CimInstance Win32_ComputerSystem`,
`Get-PhysicalDisk`, `Get-PSDrive C` y `$env:NUMBER_OF_PROCESSORS`.

### Resultados verificados

- Windows 11 Pro 10.0.26300, 64 bits.
- Intel Core i7-1165G7 @ 2.80 GHz: 4 núcleos físicos, 8 lógicos.
- RAM total 12 657 680 384 bytes; libre 2 995 716 096 bytes en la medición.
- SSD NVMe INTEL SSDPEKNW512GZL de 512 110 190 592 bytes; C: con 37 601 652 736 bytes libres.

### Evidencias

| Evidencia | Ruta | Estado |
|---|---|---|
| Salida original | `evidencias/hardware/01_hardware.txt` | Verificada |
| Captura «Sistema operativo y hardware del nodo 03» | `evidencias/hardware/01_sistema_operativo_hardware.png` | Pendiente |

### Incidencias

- RAM libre baja al medir (2,79 GiB): cerrar aplicaciones antes de las ejecuciones con `+RTS -s`.

### Siguiente actividad

Etapa 3: GHC y dependencias de Fissal.hs.

## Registro 003 — 19/12/2026 19:51 (UTC-05:00)

- Actividad: etapa 3, GHC y dependencias de Fissal.hs.
- Estado: completada (versiones de paquetes en registro aparte).
- Commit de referencia: `a652f1f`.

### Comandos utilizados

`ghc --version`, `cabal --version`, `ghcup --version` y compilación de las pruebas auxiliares
del nodo_01 (`03_prueba_dependencias.hs`, `03_prueba_parallel.hs`) con
`ghc -O2 -threaded -rtsopts -package bytestring -package containers -package deepseq -package parallel`,
salida en `%TEMP%\md_nodo03` para no dejar binarios en el repositorio.
Ejecución con `+RTS -N1` y `+RTS -N8`.

### Resultados verificados

- GHC 9.10.3, cabal-install 3.16.1.0, GHCup 0.2.7.0: misma versión de GHC que el nodo_01.
- GHC cargó el entorno de paquetes `%APPDATA%\ghc\x86_64-mingw32-9.10.3\environments\default`.
- Ambas pruebas compilan con código de salida 0.
- Con -N1 y -N8: base, bytestring, containers, deepseq y parallel funcionan;
  capacidades RTS 1 y 8 respectivamente; evaluación profunda de deepseq comprobada.
- No fue necesario instalar paquetes.

### Evidencias

| Evidencia | Ruta | Estado |
|---|---|---|
| Salida original | `evidencias/software/02_ghc_dependencias.txt` | Verificada |
| Captura «Compilación y prueba de dependencias de Fissal.hs con -N1 y -N8» | `evidencias/software/02_ghc_dependencias.png` | Pendiente |

### Incidencias

- `ghc-pkg list` con varios paquetes produjo un error de sintaxis (acepta uno por llamada).
  No afecta las pruebas; versiones registradas aparte en `03_versiones_paquetes.txt`.

### Siguiente actividad

Etapa 4: instalación de Tailscale y prueba SSH/SCP con el nodo_01.

### Incidencias

- `ghc-pkg list` con varios paquetes produjo un error de sintaxis (acepta uno por llamada).
  Se repitió por paquete a las 19:53:25: base 4.20.2.0, bytestring 0.12.2.0, containers 0.7,
  deepseq 1.5.0.0; parallel 3.3.0.0 figura en el entorno de paquetes (cabal store).
  Versiones idénticas al nodo_01. Evidencia: `evidencias/software/03_versiones_paquetes.txt`.
- El entorno de GHC solo expone base, parallel y monad-par: compilar siempre con los cuatro `-package`.