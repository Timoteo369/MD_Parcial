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
| Captura «Repositorio en rama nodo-03 y dataset a3.csv verificado» (registro de la ejecución de las 19:44) | `evidencias/software/01_entorno_git.png` | Confirmada ||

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
| Captura «Sistema operativo y hardware del nodo 03» (registro de la ejecución de las 19:46) | `evidencias/hardware/01_sistema_operativo_hardware.png` | Confirmada |

### Incidencias

- RAM libre baja al medir (2,79 GiB): cerrar aplicaciones antes de las ejecuciones con `+RTS -s`.

### Siguiente actividad

Etapa 3: GHC y dependencias de Fissal.hs.

## Registro 003 — 19/12/2026 19:51 (UTC-05:00)

- Actividad: etapa 3, GHC y dependencias de Fissal.hs.
- Estado: completada.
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
| Captura «Compilación y prueba de dependencias de Fissal.hs con -N1 y -N8» (registro de la ejecución de las 19:51) | `evidencias/software/02_ghc_dependencias.png` | Confirmada |

### Incidencias

- `ghc-pkg list` con varios paquetes produjo un error de sintaxis (acepta uno por llamada).
  Se repitió por paquete a las 19:53:25: base 4.20.2.0, bytestring 0.12.2.0, containers 0.7,
  deepseq 1.5.0.0; parallel 3.3.0.0 figura en el entorno de paquetes (cabal store).
  Versiones idénticas al nodo_01. Evidencia: `evidencias/software/03_versiones_paquetes.txt`.
- El entorno de GHC solo expone base, parallel y monad-par: compilar siempre con los cuatro `-package`.

### Siguiente actividad

Etapa 4: instalación de Tailscale y prueba SSH/SCP con el nodo_01.

## Registro 004 — 19/12/2026 20:15 (UTC-05:00)

- Actividad: Pregunta 1 (a), (b) y (c) sobre `a3.csv`.
- Estado: completada.
- Commit de referencia: `7074c42`; scripts comunes copiados de `origin/nodo-01` (`a98d877`) sin modificar.

### Comandos utilizados

`python scripts\analizar_csv.py datos\raw\a3.csv 2021`,
`python scripts\verificar_campos.py datos\raw\a3.csv`,
`ghc -O2 scripts\prueba_readfile.hs` (salida en `%TEMP%\md_nodo03`) y ejecución con la
página de códigos 850 y con `chcp 65001`. Python 3.12.0.

### Resultados verificados

**1.a**
- 401 459 filas de datos; 39 358 pacientes distintos.
- Fechas: 2013-03-25 12:58:00 a 2021-12-31 12:17:00.
- Dentro de 2021: 377 129; fuera: 24 330 (6,06 %): 2013: 1, 2018: 2, 2019: 328, 2020: 23 999.
- Columnas constantes: PERIODO = 2021, GRUPO_COBERTURA = ONCOLOGICAS, FECHA_CORTE = 2026-12-11.
  TIPO_SEGURO no es constante en este periodo.

**1.b**
- Primeros bytes: `ef bb bf` (BOM UTF-8).
- Página de códigos 850: codificación CP850, primer carácter 180, 401 460 líneas, código 0.
  No hay error porque CP850 asigna un carácter a cada byte, pero el BOM y las tildes se decodifican mal
  (la propia salida de `chcp` aparece como «Pßgina de c¾digos»).
- `chcp 65001`: codificación UTF-8, primer carácter 65279 (BOM), 401 460 líneas, código 0.
- Conclusión: el resultado de `readFile` depende del locale; ByteString lee bytes sin decodificar.

**1.c**
- Cabecera de 20 campos; 401 459 de 401 459 filas con 20 campos; 0 incorrectas.
- 14 642 filas con comillas dobles: TIPO_SEGURO 12 249, IPRESS 2 408.
- Ninguna comilla encierra un `;`: `B.split ';'` es seguro en este archivo.

### Evidencias

| Evidencia | Ruta | Estado |
|---|---|---|
| Salida 1.a | `evidencias/pregunta_01/01_analisis_csv.txt` | Verificada |
| Salida 1.b | `evidencias/pregunta_01/02_prueba_readfile.txt` | Verificada |
| Salida 1.c | `evidencias/pregunta_01/03_verificacion_campos.txt` | Verificada |
| Captura «Análisis del CSV 2021» (registro de la ejecución del 19/12/2026) | `evidencias/pregunta_01/01_analisis_csv.png` | Confirmada |
| Captura «readFile con CP850 y UTF-8 en Windows» (registro de la ejecución de las 20:15) | `evidencias/pregunta_01/02_prueba_readfile.png` | Confirmada |
| Captura «Verificación de 20 campos en a3.csv» (registro de la ejecución del 19/12/2026) | `evidencias/pregunta_01/03_verificacion_campos.png` | Confirmada |
### Incidencias

- Tailscale instalado, pero la sesión quedó en la tailnet `unsaac.edu.pe` («Needs admin approval")
  en lugar de `timoteo369.github`. Pendiente de corregir la cuenta.

### Siguiente actividad

## Registro 005 — 19/12/2026 22:11 (UTC-05:00)

- Actividad: etapa 4, Tailscale e instalación de OpenSSH Server.
- Estado: completada con alcance local; prueba de conectividad (ping) y configuración de acceso SSH pendientes.
- Commit de referencia: `2042593`.

### Actividades y resultados verificados

**Tailscale**
- Tailscale 1.106.6 para Windows (misma versión que el nodo_01).
- Primer inicio de sesión con la cuenta institucional: el equipo quedó en la tailnet `unsaac.edu.pe`
  («Needs admin approval»). Se cerró sesión y se conectó con la cuenta `Aracely271004@github`
  a la tailnet `timoteo369.github`.
- Equipo `desktop-bgdbmjq`, IP Tailscale 100.71.234.16.
- 20:41:55: `tailscale status` mostraba solo este equipo. 21:10:33: ya aparece `tesla369`
  (nodo_01, 100.70.28.76, linux).

**OpenSSH Server**
- 21:10:33: no existía el servicio `sshd` ni escucha en el puerto 22 (solo cliente OpenSSH 9.5p2).
- Intento 1 (21:15): sin privilegios de administrador; «La operación solicitada requiere elevación».
- Intento 2 (21:19, administrador): `Add-WindowsCapability` falló con «The source files could not be found»;
  el componente quedó en estado `Staged`.
- Se descartó la falta de espacio: 29,38 GiB libres en C:.
- Tras reiniciar el equipo, intento 3 (22:08, administrador): OpenSSH.Server `Installed`, sin reinicio adicional.
- Verificación (22:11:36): Client y Server `Installed`; `sshd` Stopped, inicio Manual (no iniciado,
  por indicación del coordinador); regla `OpenSSH-Server-In-TCP` habilitada, Inbound, Allow,
  perfil Private, RemoteAddress Any; ningún proceso escucha en el puerto 22.

### Evidencias

| Evidencia | Ruta | Estado |
|---|---|---|
| Tailscale, primer estado | `evidencias/software/04_tailscale.txt` | Verificada |
| Tailscale con nodo_01 y ausencia de sshd | `evidencias/software/05_tailscale_sshd.txt` | Verificada |
| Intento 1 (sin elevación) | `evidencias/software/07_instalacion_openssh_server.txt`, `08_verificacion_openssh_server.txt` | Verificada |
| Intento 2 (error de origen) | `evidencias/software/07_instalacion_openssh_server_02.txt`, `08_verificacion_openssh_server_02.txt` | Verificada |
| Intento 3 (instalación correcta) | `evidencias/software/07_instalacion_openssh_server_03.txt` | Verificada |
| Verificación final y firewall | `evidencias/software/08_verificacion_openssh_server_03.txt` | Verificada |
| Captura «Tailscale conectado a timoteo369.github con el nodo_01 visible» (registro de la ejecución de las 21:10) | `evidencias/software/05_tailscale_sshd.png` | Confirmada |
| Captura «OpenSSH Server instalado y regla de firewall en el nodo 03» (2 partes) | `evidencias/software/08_verificacion_openssh_server_01.png`, `08_verificacion_openssh_server_02.png` | Confirmada |
| Captura «App de Tailscale conectada a timoteo369.github» | `evidencias/software/05_tailscale_app_conectado.png` | Confirmada |
| Espacio en disco | evidencias/software/09_espacio_disco.txt | Verificada |

### Incidencias

- La instalación de OpenSSH Server requirió administrador y un reinicio para completar el estado `Staged`.
- La regla de firewall admite cualquier dirección remota y solo el perfil Private; el coordinador
  definirá la restricción de acceso. No se modificó el firewall ni se inició `sshd`.

### Siguiente actividad


## Registro 006 — 19/12/2026 22:26 (UTC-05:00)

- Actividad: activación de OpenSSH Server con acceso restringido y prueba de conectividad con el nodo_01.
- Estado: completada; autenticación SSH y transferencia SCP pendientes (las realizará el coordinador).
- Commit de referencia: `820cedc`.

### Actividades y resultados verificados

**Corrección de evidencia**
- El archivo `07_insta` (nombre truncado) se renombró a
  `07_instalacion_openssh_server_03_sin_elevacion.txt`. Contiene un intento de las 22:05:45, posterior al
  reinicio, ejecutado sin privilegios de administrador («requiere elevación»). Contenido sin modificar.

**Configuración de sshd y firewall** (22:22:40, administrador, según instrucciones del coordinador)
- Regla `OpenSSH-Server-In-TCP`: habilitada, Allow, perfil Any, LocalAddress 100.71.234.16,
  RemoteAddress 100.70.28.76 (solo `tesla369`, nodo_01, por Tailscale).
- `sshd`: Running, inicio Automatic; escucha en el puerto 22 (`0.0.0.0` y `::`); el acceso lo limita la regla.
- Huella de la clave de host: `256 SHA256:dmZ/08P8Q6X7EIV3BLHzyp0X53m9xSE3XmV5+zU8MEY (ED25519)`,
  entregada al coordinador para verificar la primera conexión.

**Conectividad Tailscale**
- Intento 1 (22:08:00): Tailscale aún iniciando tras el reinicio («unexpected state: NoState»); sin ping.
- Intento 2 (22:26:35): `tailscale ping -c 5 tesla369`: 5/5 respuestas. Cuatro vía relé DERP (mia),
  233–288 ms; la quinta por conexión directa, 189 ms.

### Evidencias

| Evidencia | Ruta | Estado |
|---|---|---|
| Intento sin elevación tras reinicio | `evidencias/software/07_instalacion_openssh_server_03_sin_elevacion.txt` | Verificada |
| Configuración sshd, firewall y huella | `evidencias/software/10_configuracion_sshd_firewall.txt` | Verificada |
| Ping, intento 1 | `evidencias/software/06_tailscale_ping.txt` | Verificada |
| Ping, intento 2 | `evidencias/software/06_tailscale_ping_02.txt` | Verificada |
| Captura «sshd activo con acceso restringido al nodo_01» (2 partes) | `evidencias/software/10_configuracion_sshd_firewall_01.png`, `10_configuracion_sshd_firewall_02.png` | Confirmada |
| Captura «Conectividad Tailscale con el nodo_01» | `evidencias/software/06_tailscale_ping.png` | Confirmada |
### Incidencias

- Los primeros paquetes usaron el relé DERP de Miami antes de establecer conexión directa;
  considerar la latencia al medir transferencias (pregunta 5).
- La regla admite solo al nodo_01; si otros nodos deben conectarse en el escenario B, el coordinador
  deberá ampliar RemoteAddress.

### Siguiente actividad


## Registro 007 — 19/12/2026 22:48 (UTC-05:00)

- Actividad: usuario estándar `fissal` para el acceso SSH del coordinador y registro de su clave pública.
- Estado: completada; primera conexión del coordinador pendiente.
- Commit de referencia: `820cedc` (o el commit del registro 006).

### Actividades y resultados verificados

- 22:36:17: creado el usuario local `fissal`, habilitado, miembro solo de Usuarios (S-1-5-32-545).
  Contraseña definida por la responsable del nodo; no se registra ni se comparte.
- Clave pública del nodo_01 (`ssh-ed25519 ... FISSAL-nodo-01`) registrada en
  `C:\Users\fissal\.ssh\authorized_keys` (22:48:28): dueño `DESKTOP-BGDBMJQ\fissal`; permisos sin herencia,
  solo SYSTEM, Administradores y fissal con control total.

### Incidencias y soluciones

- `Start-Process -Credential` falló tres veces con «usuario o contraseña incorrectos»: probable error al teclear
  la contraseña en `Read-Host` (no pide confirmación). Se redefinió con `net user fissal *` (con confirmación).
- Luego falló con «El nombre del directorio no es válido»: `fissal` no puede acceder a la carpeta del proyecto;
  se resolvió con `-WorkingDirectory C:\Windows\System32`, lo que creó el perfil `C:\Users\fissal`.
- La clave se registró por error una vez en `C:\Users\aracely\.ssh\authorized_keys` (comandos ejecutados en la
  ventana propia). El archivo contenía solo esa línea y se eliminó; verificado `False`.
- La consola de `fissal` no admitió el pegado de varias líneas, y `-EncodedCommand` superó el límite de 1024
  caracteres de la línea de comandos al ejecutar como otro usuario. La clave se registró desde la sesión de
  administrador, asignando dueño y permisos a `fissal` con `icacls`.

### Evidencias

| Evidencia | Ruta | Estado |
|---|---|---|
| Creación del usuario | `evidencias/software/11_usuario_fissal.txt` | Verificada |
| Clave, permisos y corrección | `evidencias/software/12_authorized_keys_fissal.txt` | Verificada |
| Captura «Clave del nodo_01 registrada para el usuario fissal» | `evidencias/software/12_authorized_keys_fissal.png` | Confirmada |

### Siguiente actividad

Primera conexión SSH del coordinador (`ssh fissal@100.71.234.16`) con verificación de la huella ED25519.