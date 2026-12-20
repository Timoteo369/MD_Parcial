# Avance del nodo 02

Responsable: Richard Braulio Puma Condori (`nodo-02`, periodo 2020, `a2.csv`).

## 19/12/2026, 18:13 (UTC-05:00) — Etapas 1 y 2: clonación, organización de dataset e inspección de hardware/entorno

- Estado: **completada** (pendiente: instalación de GHC/Haskell y capturas PNG del integrante).
- Commit base: `a652f1f948213257cc6980481c2ea86e32303931`.

### Actividades y resultados verificados

- Clonación del repositorio en la rama `nodo-02` dentro de `c:\Users\user\Downloads\EXAMEN DE MINERIA\MD_Parcial`.
- Copia sin modificaciones del archivo del periodo 2020 a `datos/raw/a2.csv` (`141 341 884` bytes), verificado como ignorado por `.gitignore`.
- Medición real de sistema operativo, CPU (`i5-1135G7`, 4 núcleos físicos / 8 lógicos), RAM (`8 254 660 608` bytes) y disco (`130 843 365 376` bytes disponibles en `C:\`).
- Verificación de herramientas: `git`, `ssh`, `scp` y `python` disponibles; `ghc`, `cabal`, `ghcup` y `tailscale` pendientes.

### Archivos generados o modificados

- `nodos/nodo_02/evidencias/software/01_inspeccion_entorno.txt`
- `nodos/nodo_02/evidencias/hardware/01_hardware.txt`
- `nodos/nodo_02/configuracion.md`
- `nodos/nodo_02/avance.md`

### Siguiente actividad

Instalar Haskell (GHCup, GHC, Cabal y paquete `parallel`) y resolver los apartados a, b y c de la Pregunta 1 sobre `datos/raw/a2.csv`.

## 19/12/2026, 18:14 (UTC-05:00) — Pregunta 1 (apartados a, c e inspección inicial de b)

- Estado: **en progreso** (datos de 1a y 1c medidos sobre `a2.csv`; falta prueba de `readFile` en GHC para 1b).

### Resultados verificados en `datos/raw/a2.csv` (periodo 2020)

- **Filas de datos (atenciones):** `472 630` (`472 631` líneas contando la cabecera).
- **Pacientes distintos (`DOCUMENTO_ANONIMIZADO`):** `42 336`.
- **Rango de fechas (`FECHA_ATENCION`):** `2018-10-05 15:35:00` a `2020-12-30 12:01:00`.
- **Atenciones fuera del periodo 2020:** `234 236` (`38` en 2018 y `234 198` en 2019).
- **Columnas constantes en todo el archivo:** `PERIODO` (`2020`), `GRUPO_COBERTURA` (`ONCOLOGICAS`) y `FECHA_CORTE` (`2026-12-14`).
- **Codificación y primeros bytes:** BOM UTF-8 (`ef bb bf`) y `130 264` líneas con caracteres no-ASCII.
- **Verificación de 20 columnas (1c):** `0` filas con cantidad distinta de 20 campos al separar por `;`, y `0` punto y coma dentro de comillas dobles.

### Evidencias generadas

- `nodos/nodo_02/evidencias/pregunta_01/01_analisis_a2_csv.txt`

### Siguiente actividad

Completar H1–H2 (apartado 1d) cuando el grupo coordine la edición de `Fissal.hs`, y configurar Tailscale posteriormente.

## 20/12/2026, 00:08 (UTC-05:00) — Instalación de Haskell (GHC 9.10.3) y cierre de Pregunta 1(b)

- Estado: **completada** (instalación de GHC, Cabal, `parallel` y apartados `1a`, `1b` y `1c` resueltos sobre `a2.csv`).
- `Fissal.hs` permanece **intacto** (verificado con `ghc -fno-code` y `git status`).

### Resultados verificados

- **Haskell instalado vía GHCup:** GHC `9.10.3`, `cabal-install` `3.16.1.0`, `base-4.20.2.0`, `bytestring-0.12.2.0`, `containers-0.7`, `deepseq-1.5.0.0` y `parallel-3.3.0.0`.
- **Pregunta 1(b) (`Prelude.readFile`):** `length (lines s)` devuelve `472631`, con `localeEncoding: CP850`; los primeros bytes `ef bb bf` (BOM UTF-8) se decodifican erróneamente como `"\180\9559\9488"` y las tildes sufren mojibake, además del alto costo en memoria de `[Char]`.

### Evidencias generadas

- `nodos/nodo_02/evidencias/software/02_ghc_paquetes.txt`
- `nodos/nodo_02/evidencias/pregunta_01/02_prueba_readfile.txt`

## 19/12/2026, 20:03 (UTC-05:00) — Instalación y conexión a Tailscale

- Estado: **completada** (conectado a la tailnet `timoteo369.github`; verificación de pares/SSH/SCP entre computadoras pendiente).

### Resultados verificados

- **Tailscale `1.106.6`** instalado con `winget` (`Tailscale.Tailscale`) y conectado a `timoteo369.github`.
- **Dispositivo:** `desktop-5ae5ug5`, usuario `RichardPumaC@`, IPv4 `100.89.203.74`, IPv6 `fd7a:115c:a1e0::ad38:cb4c`.
- **Incidencia resuelta:** otra VPN activa (`polar`, `WireGuard Tunnel`) bloqueaba la conexión inicial hacia `controlplane.tailscale.com:443` por IPv6 (`socket access permissions`), impidiendo abrir el login desde la GUI; tras desconectarla se completó el inicio de sesión.
- **Pares visibles (`tailscale status`):** por ahora solo aparece `desktop-5ae5ug5`.

### Evidencias generadas

- `nodos/nodo_02/evidencias/software/04_conectividad.txt`

### Siguiente actividad

Coordinar con `nodo_01` y los demás integrantes la visibilidad de pares en Tailscale, pruebas SSH/SCP entre nodos y el apartado `1(d)` (`Fissal.hs`).

## 19/12/2026, 21:11 (UTC-05:00) — Instalación y verificación de OpenSSH Server (`sshd`)

- Estado: **completada** (`Tailscale` y `sshd` en `Running`, puerto TCP `22` en `Listen`, `127.0.0.1:22` verificado y `nodo-01` visible en Tailscale).

### Resultados verificados

- **OpenSSH Preview `10.4.0.0`** instalado vía `winget` (`Microsoft.OpenSSH.Preview`), tras no completarse el registro del servicio mediante `Add-WindowsCapability`.
- **Servicios:** `Tailscale` (`Running`) y `sshd` (`Running`, inicio `Automatic`).
- **Puerto `22`:** `Listen` en `::` y `0.0.0.0` (PID `22180`); `Test-NetConnection 127.0.0.1 -Port 22` -> `TcpTestSucceeded: True`.
- **Usuario Windows local:** `desktop-5ae5ug5\user`.
- **Pares en Tailscale:** `tesla369` (`100.70.28.76`, `Timoteo369@`, `linux`) ya visible junto a `desktop-5ae5ug5` (`100.89.203.74`).

### Evidencias generadas

- `nodos/nodo_02/evidencias/software/05_openssh_server.txt`

### Siguiente actividad

Coordinar con `nodo_01` la prueba de autenticación SSH/SCP entre equipos y el avance del apartado `1(d)` (`Fissal.hs`).

## 19/12/2026, 21:18 (UTC-05:00) — Restricción de firewall SSH a Tailscale

- Estado: **completada** (regla `OpenSSH-Server-In-TCP` restringida a `100.89.203.74` ← `100.70.28.76` y regla duplicada deshabilitada).

### Resultados verificados

- `OpenSSH-Server-In-TCP`: `Enabled = True`, `LocalAddress = 100.89.203.74`, `RemoteAddress = 100.70.28.76`.
- `{6E616368-04ED-4240-9352-8167D72ED5D2}` (`OpenSSH SSH Server Preview (sshd)`): `Enabled = False`.
- `sshd` (`Running`, `Automatic`) y `Tailscale` (`Running`, `Automatic`); TCP/22 en `Listen` en `::` y `0.0.0.0`.
- `whoami`: `desktop-5ae5ug5\user`.

### Evidencias generadas

- `nodos/nodo_02/evidencias/software/06_firewall_ssh_tailscale.txt`

### Siguiente actividad

Esperar prueba de conexión SSH/SCP desde `nodo-01` (`100.70.28.76`) hacia `user@100.89.203.74`.

## 19/12/2026, 23:55 (UTC-05:00) — Actividad 1.d: H1 y H2 sobre `a2.csv`

- Estado: **completada**.
- Fuente de `Fissal.hs`: recuperada de `origin/nodo-04:nodos/nodo_04/Fissal.hs` (commit `351d62e`) y guardada en `nodos/nodo_02/Fissal.hs` (sin modificar el `Fissal.hs` raíz).

### Resultados verificados (bajo `desktop-5ae5ug5\user`)

- **Dependencias GHC 9.10.3 verificadas:** `base-4.20.2.0`, `bytestring-0.12.2.0`, `containers-0.7`, `deepseq-1.5.0.0`, `parallel-3.3.0.0`.
- **Compilación:** `ghc -O2 -threaded -rtsopts` sobre `nodos/nodo_02/Fissal.hs` completó sin errores ni advertencias (`exit code 0`).
- **H1 (`edad`):** límites verificados correctamente: `0`/`17` -> `EDAD<18`, `18`/`39` -> `EDAD18-39`, `40`/`59` -> `EDAD40-59`, `60`/`120` -> `EDAD60+`.
- **H2 (`fila`) — rechazos:** cabecera -> `Nothing`; `19` campos -> `Nothing`; `21` campos -> `Nothing`; edad `'abc'` -> `Nothing`; edad `'40x'` -> `Nothing`; edad vacía -> `Nothing`; línea vacía -> `Nothing`.
- **H2 (`fila`) — dos primeras filas de `a2.csv` (documento redactado):**
  - Línea 2: `Just (<DOCUMENTO_REDACTADO>, Canasta 56 (item edad="EDAD40-59") ["G:MAMA","LIMA","S:CE","SEXO:F"])`
  - Línea 3: `Just (<DOCUMENTO_REDACTADO>, Canasta 67 (item edad="EDAD60+") ["G:MAMA","LIMA","S:CE","SEXO:F"])`
- **H2 (`fila`) — procesamiento completo de `a2.csv`:** `472 631` líneas leídas (`leerFilas`), `472 630` filas válidas (`Just`), `1` rechazada (`Nothing`, cabecera). Edades entre `0` y `120`. `SEXO`: `Femenino` (`338 905`), `Masculino` (`133 725`).

### Evidencias generadas

- `nodos/nodo_02/Fissal.hs`
- `nodos/nodo_02/evidencias/pregunta_01/03_pruebas_h1_h2.txt`

### Siguiente actividad

Esperar consolidación de la Pregunta 1 por parte de `nodo_01` e instrucciones para las siguientes preguntas.

## 20/12/2026, 00:55 (UTC-05:00) — Escenario A, Escenario B (partición), Pregunta 5.c y capturas PNG completas

- Estado: **completada** hasta la preparación de particiones (detenido antes de distribución/conteo recibido/fusión global, pendientes de coordinación con `nodo_01`).
- Verificación de código: `nodos/nodo_02/Fissal.hs` (`8 413` bytes, SHA-256 `00c15db340e709f84f75a52b211c83148c109096950a5bb4a3753785178699e8`) confirmado idéntico byte a byte a `origin/nodo-04:nodos/nodo_04/Fissal.hs` (`351d62e`).

### Resultados verificados

- **Escenario A (`Fissal.exe contar resultados/pregunta_04/escenario_A/nodo_02.cnt datos/raw/a2.csv +RTS -N1 -s`):**
  - `nodo_02.cnt`: `7 005` bytes, **`42 336` canastas** (coincidencia exacta con la referencia del coordinador).
  - Tiempo elapsed: `1.027s` (`MUT 0.918s`, `GC 0.108s`, productividad `89.4%`).
  - `maximum residency`: `112 221 040` bytes (`141 MiB` total memory in use).
- **Escenario B (`Fissal.exe particionar 5 datos/particiones/a2.csv +RTS -N1 -s`):**
  - Tiempo elapsed: `1.053s` (`MUT 1.042s`, `GC 0.010s`, productividad `98.9%`).
  - `maximum residency`: `151 008` bytes (`7 MiB` total memory in use).
  - `a2.csv.p0`: `90 826` filas / `27 086 925` bytes / `8 267` pacientes (`nodo_01`).
  - `a2.csv.p1`: `94 216` filas / `28 074 679` bytes / `8 615` pacientes (**`nodo_02`, conservada local**).
  - `a2.csv.p2`: `94 714` filas / `28 266 873` bytes / `8 433` pacientes (`nodo_03`).
  - `a2.csv.p3`: `97 519` filas / `29 038 639` bytes / `8 471` pacientes (`nodo_04`).
  - `a2.csv.p4`: `95 355` filas / `28 401 907` bytes / `8 550` pacientes (`nodo_05`).
  - Integridad: suma `472 630` filas (`0` registros válidos perdidos), `42 336` pacientes distintos totales, `0` pacientes repetidos entre partes.
- **Pregunta 5.c (`Fissal.exe local 0.01 0.3 datos/raw/a2.csv +RTS -N1 -s`):**
  - `42 336` canastas, `24` ítems distintos, **`152` reglas**.
  - Tiempo elapsed: `1.329s` (`MUT 1.201s`, `GC 0.127s`, productividad `90.3%`).
  - `maximum residency`: `113 104 936` bytes (`141 MiB` total memory in use).
  - Top 3 por lift: `EDAD<18 -> G:LEUCEMIA` (`sop=0.0448`, `conf=0.8251`, `lift=8.01`), `G:LEUCEMIA -> EDAD<18` (`sop=0.0448`, `conf=0.4347`, `lift=8.01`), `G:PROSTATA -> SEXO:M` (`sop=0.1025`, `conf=1.0000`, `lift=3.51`).

### Capturas PNG verificadas y asociadas a sus TXT

- `hardware/01_hardware.png` (registro previo `01_hardware.txt`).
- `software/02_ghc_paquetes.png` (registro previo `02_ghc_paquetes.txt`).
- `pregunta_01/01_analisis_a2_csv.png` (registro previo `01_analisis_a2_csv.txt` — 1.a y 1.c).
- `pregunta_01/02_prueba_readfile.png` (registro previo `02_prueba_readfile.txt` — 1.b).
- `pregunta_01/03_pruebas_h1_h2.png` (registro previo `03_pruebas_h1_h2.txt` — 1.d).
- `escenario_A/01_contar_real.png` (`01_contar_real.txt`).
- `escenario_B/01_particionar_real.png` (`01_particionar_real.txt`).
- `escenario_B/02_verificacion_particiones.png` (`02_verificacion_particiones.txt`).
- `pregunta_05/01_reglas_periodo_a2.png` (`01_reglas_periodo_a2.txt`).

### Siguiente actividad

Coordinar con Timoteo (`nodo_01`) la distribución de `p0, p2, p3, p4`, el conteo de las 5 particiones recibidas en `nodo_02` y la fusión global.
