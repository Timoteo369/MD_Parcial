# BITÁCORA GENERAL DEL PROYECTO

## Objetivo

Registrar cronológicamente las actividades, configuraciones, decisiones, modificaciones, pruebas y resultados obtenidos por los cinco nodos.

Esta bitácora será consultada por los asistentes de IA para mantener la continuidad del proyecto y servirá como fuente de referencia para el informe final.

## Estado general de los nodos

| Nodo | Periodo | Configuración | Desarrollo | Última actualización |
|---|---|---|---|---|
| nodo_01 | 2019 | Registro local finalizado; SCP local verificado; restricciones específicas e integración pendientes | En progreso | 19/12/2026 |
| nodo_02 | 2020 | Windows 11 Pro, GHC 9.10.3 + parallel, Tailscale y OpenSSH (`sshd`) configurados | Pregunta 1 (a, b, c, d) completada | 19/12/2026 |
| nodo_03 | 2021 | Pendiente | Pendiente | — |
| nodo_04 | 2022 | Pendiente | Pendiente | — |
| nodo_05 | 2023 | Pendiente | Pendiente | — |

## Estado de las preguntas

| Pregunta | Estado |
|---|---|
| 1. Datos y lectura | En progreso: nodo 01 completó 1.a, 1.b y 1.c |
| 2. Cálculo manual | Pendiente |
| 3. Minería local | Pendiente |
| 4. Minería distribuida | Pendiente |
| 5. Mediciones e interpretación | Pendiente |

## Historial de actividades

### Registro 001 — 19/12/2026

- Nodo responsable: nodo_01.
- Responsable: Timoteo Quispe Merma.
- Actividad: Preparación inicial del proyecto.
- Estado: Completado.

Actividades realizadas:

- Confirmación de la autorización del docente para cinco integrantes.
- Inspección de los materiales del examen.
- Identificación de los cinco periodos disponibles: 2019–2023.
- Organización de la estructura del proyecto.
- Creación de las carpetas correspondientes a los cinco nodos.
- Conservación de Fissal.hs original.
- Creación del prompt maestro AGENTS.md.

Resultados verificados:

- Estructura inicial de 52 directorios y 15 archivos, antes de incorporar AGENTS.md y esta bitácora.

Pendientes:

- Verificar las herramientas del nodo 01.
- Crear README.md.
- Crear .gitignore.
- Crear y publicar el repositorio GitHub.
- Configurar los cinco nodos.
- Desarrollar las preguntas del examen.

### Registro 002 — 19/12/2026 14:30 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: preparación del nodo, etapa 1 — lectura de fuentes e inspección del entorno.
- Estado: inspección local completada; preparación en progreso; consulta remota pendiente.
- Commit asociado: referencia inspeccionada `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo por instrucción del responsable.

#### Actividades realizadas

Lectura completa de AGENTS.md, esta bitácora, README.md, Fissal.hs y los tres documentos de docs/. Revisión de los archivos de configuración y avance de los cinco nodos, inicialmente vacíos. Inspección de ruta, rama, estado de Git y referencias locales; intento de consulta de ramas en GitHub sin modificar ni publicar cambios.

#### Comandos utilizados

`pwd`, `git rev-parse --show-toplevel`, `git branch --show-current`, `git status --short --branch`, `git rev-parse HEAD`, `git rev-list --left-right --count 'HEAD...@{upstream}'`, `git diff --exit-code -- Fissal.hs`, `git diff --cached --exit-code -- Fissal.hs` y `GIT_TERMINAL_PROMPT=0 git -c credential.helper= ls-remote --heads origin`. Lecturas con cat, pypdf, pdftoppm y zipfile/ElementTree; detalles en la evidencia.

#### Resultados obtenidos

- Ruta y raíz Git: `/home/timoteo/Desktop/MD_Parcial`.
- Rama: `nodo-01`; árbol limpio al inicio.
- HEAD y referencia local `origin/nodo-01`: 0 commits de diferencia en ambos sentidos.
- Fissal.hs sin modificaciones. Dependencias identificadas al leer imports: base, bytestring, containers, deepseq y parallel; comprobación de instalación pendiente.
- README.md y repositorio Git ya existen, actualizando los pendientes históricos del registro 001 sin borrarlos. La publicación y privacidad actuales en GitHub no se comprobaron.
- Hardware, GHC, Tailscale, SSH y SCP aún pendientes. Arch Linux es información declarada por el responsable, todavía no contrastada mediante comandos.

#### Archivos creados o modificados

`nodos/nodo_01/configuracion.md`, `nodos/nodo_01/avance.md`, `nodos/nodo_01/evidencias/software/01_inspeccion_entorno.txt` y esta bitácora.

#### Evidencias

[Comandos y salidas originales de la inspección inicial](nodos/nodo_01/evidencias/software/01_inspeccion_entorno.txt).

#### Incidencias y soluciones

- Consulta GitHub fallida: `Could not resolve host: github.com`. Sin cambios de red ni solución aplicada; queda pendiente la consulta remota. Las referencias locales no acreditan sincronización actual.
- Lectores PDF no disponibles en el Python del sistema; se empleó el runtime ya incluido con Codex, sin instalaciones.
- Protocolo de experimentos todavía no disponible.
- Discrepancia documental: los metadatos indican cobertura 2024–2026 y el proyecto asigna 2019–2023. Queda registrada para revisión en la etapa de datos; no se procesaron datasets.

#### Recomendaciones para los siguientes nodos

Comprobar rama y árbol antes de editar, leer los registros existentes y distinguir lo declarado de lo medido. Registrar fallos de acceso remoto sin presentar las referencias locales como una comprobación de GitHub. Adaptar las futuras pruebas al sistema de cada integrante y solicitar aprobación antes de instalaciones administrativas.

#### Próxima actividad

Esperar confirmación de Timoteo para iniciar la etapa 2: hardware y sistema operativo. La conectividad con otros nodos seguirá pendiente hasta que estén configurados. No se realizaron commits ni publicaciones.

### Registro 003 — 19/12/2026 14:33 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: preparación del nodo, etapa 2 — sistema operativo y hardware.
- Estado: completada, con alcance de recursos visibles desde el contenedor de Codex; preparación general en progreso.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas

Tras la confirmación expresa del responsable, se revisaron los registros y el estado de Git y se midieron sistema operativo, CPU, topología, memoria y almacenamiento con comandos de lectura. Se contrastaron los núcleos con sysfs, la RAM total con meminfo y la disponibilidad de CPU con nproc y afinidad del proceso. Se conservaron los cambios de la etapa anterior.

#### Comandos utilizados

`cat /etc/os-release`, `uname -srmo`, `lscpu`, `lscpu -p=CPU,CORE,SOCKET,ONLINE`, `nproc`, `nproc --all`, `free --bytes --wide`, `free --human --wide`, `lsblk --bytes --nodeps --output NAME,TYPE,SIZE,ROTA,MODEL`, `df --block-size=1 --print-type -- . / /home/timoteo`, `df --human-readable --print-type -- . / /home/timoteo`, `systemd-detect-virt` y Python para leer topología sysfs, afinidad, meminfo y límites visibles de cgroup. Comandos completos, salidas y códigos de retorno en la evidencia.

#### Resultados obtenidos

- Arch Linux rolling, Linux `7.3.7-arch1-1`, x86_64.
- Intel Core i5-1135G7 @ 2.40 GHz: 1 socket, 4 núcleos físicos visibles y 8 procesadores lógicos; afinidad CPU 0–7.
- RAM utilizable: 7 985 033 216 bytes (7,437 GiB); disponible: 1 862 283 264 bytes (1,734 GiB), según la instantánea de free.
- Swap total: 3 992 449 024 bytes; usada: 2 241 859 584 bytes al medir.
- NVMe WDC PC SN530 de 512 110 190 592 bytes. Sistema de archivos del proyecto: ext4, `/dev/nvme0n1p2`, 500 807 262 208 bytes; disponibles 386 348 421 120 bytes (359,815 GiB); ocupación: 19 %.
- Rama `nodo-01`; Fissal.hs sin diferencias respecto de HEAD ni del índice.

#### Archivos creados o modificados

`nodos/nodo_01/evidencias/hardware/01_hardware.txt`, `nodos/nodo_01/configuracion.md`, `nodos/nodo_01/avance.md` y esta bitácora.

#### Evidencias

[Comandos, salidas originales y comprobación independiente del hardware](nodos/nodo_01/evidencias/hardware/01_hardware.txt).

#### Incidencias y soluciones

- El detector de virtualización reporta `container-other`. Se documentó el alcance: recursos visibles desde el entorno de Codex, sin certificar un inventario físico exterior.
- Los archivos memory.max y cpu.max no están disponibles en la raíz visible de cgroup; no se infiere ausencia de límites. La CPU efectiva visible incluye 0–7.
- Memoria y espacio disponible varían con el uso. RAM utilizable no equivale necesariamente a capacidad nominal instalada.
- Proyecto, raíz y directorio personal reportan el mismo dispositivo; se evita sumar su espacio. zram no es un disco físico adicional.
- Consulta GitHub pendiente desde la etapa anterior; no se modificó la red ni se reintentó en esta etapa.

#### Recomendaciones para los siguientes nodos

Registrar os-release y kernel, especialmente en distribuciones rolling. Distinguir núcleos físicos e hilos mediante socket/core y conservar los valores en bytes junto con sus unidades. Documentar contenedores o restricciones cuando aparezcan. Volver a medir RAM disponible antes de las futuras ejecuciones; no extrapolar estos recursos a otros nodos.

#### Próxima actividad

Esperar confirmación de Timoteo antes de verificar GHC y dependencias. No se realizaron instalaciones, cambios administrativos, pruebas entre nodos, procesamiento de datasets, commits ni publicaciones.

### Registro 004 — 19/12/2026 14:38 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: preparación del nodo, etapa 3 — GHC y dependencias de Fissal.hs.
- Estado: completada; preparación general en progreso.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas

Con autorización expresa para la etapa 3 se revisaron los registros y el estado de Git, se identificaron las versiones y bases de paquetes de GHC y se probaron las dependencias mediante dos programas auxiliares. No se modificó, compiló ni ejecutó Fissal.hs y no se procesaron datasets.

#### Comandos utilizados

`ghc --version`, `ghc --numeric-version`, `ghc --print-libdir`, `ghc-pkg --version`, `runghc --version`, `ghc-pkg list`, `ghc-pkg check`, consultas `field` y `find-module` globales y con la base explícita del almacén Cabal, lectura del entorno de paquetes y `cabal --version`.

Las pruebas definitivas de esta etapa usaron `ghc -O2 -threaded -rtsopts -package bytestring -package containers -package deepseq -package parallel`, con salidas de compilación bajo `/tmp/`, y ejecuciones con `+RTS -N1 -s` y `+RTS -N8 -s`. También se conservaron los intentos fallidos y la prueba aislada con `-package-env -`. Comandos completos en las evidencias.

#### Resultados obtenidos

- GHC/ghc-pkg/runghc 9.10.3; cabal-install 3.16.1.0. GHC instalado mediante GHCup.
- Paquetes: base 4.20.2.0, bytestring 0.12.2.0, containers 0.7, deepseq 1.5.0.0 y parallel 3.3.0.0.
- Se localizaron los doce módulos de los imports de Fissal.hs. parallel se encuentra en el almacén Cabal del GHC activo.
- Compilación, enlace y ejecución de las dos pruebas correctos con 1 y 8 capacidades RTS. Evaluación profunda verificada mediante detección de un error interior; parMap rdeepseq devolvió el resultado esperado.
- Estadísticas RTS conservadas como pruebas funcionales, sin usarlas como mediciones del examen. Cuatro sparks y cero convertidos en cada ejecución de parallel; no se afirma aceleración.

#### Archivos creados o modificados

Nuevos: `nodos/nodo_01/evidencias/software/02_ghc_paquetes.txt`, `03_prueba_dependencias.hs`, `03_prueba_parallel.hs` y `04_pruebas_ghc.txt` en el mismo directorio. Actualizados: configuración y avance del nodo_01 y esta bitácora. Binarios e intermediarios únicamente bajo `/tmp/`.

#### Evidencias

[Versiones y consultas de paquetes](nodos/nodo_01/evidencias/software/02_ghc_paquetes.txt) y [compilaciones, diagnóstico y salidas RTS](nodos/nodo_01/evidencias/software/04_pruebas_ghc.txt). Las fuentes auxiliares están conservadas junto a estas evidencias.

#### Incidencias y soluciones

- La consulta global inicial no encontraba parallel porque no incluía el almacén Cabal. La revisión de `/home/timoteo/.ghc/x86_64-linux-9.10.3/environments/default` y la consulta de su base confirmaron parallel ya instalado; se descartó la necesidad de instalación.
- Ese entorno deja ocultos bytestring, containers y deepseq. Las pruebas iniciales fallaron al importarlos. Solución verificada: opciones `-package` explícitas por comando, sin cambios persistentes.
- `-package-env -` verificó las dependencias globales aisladamente, pero no resuelve por sí solo el acceso al almacén Cabal de parallel.
- `ghc-pkg check` terminó con código 0 y advirtió de un include-dir inexistente en directory 1.3.8.5. No impidió estas pruebas y no se alteró la instalación.
- No hubo instalaciones, cambios administrativos, modificaciones de código principal, commits ni publicaciones. Consulta remota GitHub aún pendiente desde la etapa 1.

#### Recomendaciones para los siguientes nodos

Verificar GHC activo y entorno de paquetes antes de concluir que falta una dependencia. Consultar la base del almacén Cabal si el entorno la referencia; adaptar las rutas al equipo. Probar compilación y ejecución con opciones explícitas antes de reinstalar herramientas. No interpretar una prueba pequeña de parMap como medición de rendimiento. Conservar fuentes y salidas originales.

#### Próxima actividad

Esperar confirmación de Timoteo para revisar Tailscale y OpenSSH/SCP. No se ha comprobado conectividad con otros nodos.

### Registro 005 — 19/12/2026 14:42 (UTC-05:00)

- Nodo responsable: nodo_01 (coordinación de los cinco nodos).
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: actualización del protocolo de evidencias e inventario de capturas pendientes.
- Estado: actualización documental completada; capturas pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas

Se actualizó exclusivamente la sección 10 de AGENTS.md con el protocolo solicitado: actividad, comando exacto, resultado a observar, momento de captura, ruta PNG, TXT original, espera de confirmación, verificación del archivo y registro en avance.md con título e interpretación. Se definieron nombres consistentes para los cinco nodos y se mantuvo la conservación de estadísticas y mediciones en texto.

#### Comandos utilizados

Lectura de AGENTS.md, BITACORA.md y avance del nodo_01; `rg --files nodos/nodo_01/evidencias`, `git branch --show-current`, `git status --short --branch`, `date --iso-8601=seconds` y recorrido Python con `Path.rglob` para enumerar PNG y TXT. Verificación de cierre con `git diff --check` y diferencias de Fissal.hs respecto de HEAD y del índice.

#### Resultados obtenidos

Rama nodo-01 conservada. El inventario encontró cero PNG y cuatro TXT de evidencias, además de las dos fuentes auxiliares. En avance.md se registraron doce capturas pendientes de las etapas 1 a 3, cada una con actividad, ruta exacta, título de figura, interpretación basada en los TXT y fuente textual asociada. Ninguna se marcó como realizada o confirmada. La documentación visual de las verificaciones previas sigue pendiente.

#### Archivos creados o modificados

AGENTS.md (sección 10), nodos/nodo_01/avance.md y esta bitácora. No se modificaron los registros originales de evidencia ni Fissal.hs. Sin nuevas imágenes, mediciones, instalaciones, commits ni publicaciones.

#### Evidencias

Inventario y rutas planificadas en la entrada «Protocolo obligatorio y capturas pendientes» de [avance del nodo 01](nodos/nodo_01/avance.md). Los cuatro TXT originales siguen siendo el respaldo existente; esta actualización documental no constituye una captura de pantalla.

#### Incidencias y soluciones

Las etapas anteriores disponen de respaldo textual pero carecen de PNG. Se deja el complemento visual pendiente sin fabricar imágenes ni borrar diagnósticos. Las figuras futuras mostrarán salidas correctas y legibles, identificando los registros históricos como tales. Si se repite una ejecución, su fecha y salida se conservarán aparte.

#### Recomendaciones para los siguientes nodos

Aplicar los nueve pasos de la sección 10 en cada actividad relevante. Usar las mismas subcarpetas y nombres base para la misma actividad, adaptando los comandos al sistema y al número de capacidades disponible. Esperar confirmación de guardado y verificar el archivo cuando sea accesible. Las capturas no sustituyen salidas TXT ni estadísticas RTS.

#### Próxima actividad

Esperar confirmación de Timoteo antes de continuar con la configuración o iniciar la obtención de las capturas pendientes. Tailscale y OpenSSH/SCP siguen sin verificar.

### Registro 006 — 19/12/2026 14:48 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: confirmación y verificación de la captura del entorno Git.
- Estado: completada; 1 de 12 capturas planificadas verificada, 11 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación de Timoteo se verificaron PNG y TXT mediante `ls -l`, `file`, `cat` e inspección visual. El comando del integrante (`date --iso-8601=seconds`, `pwd`, `git branch --show-current`, `git status --short --branch` y `git rev-parse HEAD`, con tee) está registrado íntegramente en avance.md. Se revisaron rama y estado actual de Git.

#### Resultados obtenidos

PNG existente de 93 688 bytes, RGB, 751 × 539 píxeles; comando y resultados legibles. TXT original existente de 640 bytes. Ambos muestran la ejecución del 19/12/2026 a las 14:46:35 (UTC-05:00), ruta correcta, rama nodo-01, documentos modificados y evidencias nuevas sin commit, y el commit de referencia. Sin errores visibles ni credenciales. No acredita sincronización actual con GitHub.

#### Archivos creados o modificados

El integrante creó el PNG y el TXT enlazados abajo. El asistente actualizó `nodos/nodo_01/avance.md` y esta bitácora; no alteró los archivos originales ni Fissal.hs. Sin commits ni publicaciones.

#### Evidencias

[Captura del entorno Git](nodos/nodo_01/evidencias/software/01_entorno_git.png) y [salida textual de la ejecución](nodos/nodo_01/evidencias/software/05_captura_entorno_git.txt). Título sugerido: «Ubicación y rama de trabajo del nodo 01». Interpretación: confirma la ruta y rama del nodo con cambios locales pendientes de commit.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias en esta captura. Contrastar PNG con su TXT y conservar fechas de cada ejecución; no confundir referencias remotas locales con una consulta a GitHub. El inventario de cero PNG del registro 005 es histórico y queda actualizado por esta verificación.

#### Próxima actividad

Guiar la captura del sistema operativo y entorno de ejecución solicitada por Timoteo. Esperar confirmación del guardado antes de avanzar. El detector de virtualización desde la terminal del integrante puede diferir del resultado observado dentro de Codex; conservar el resultado real de cada entorno.

### Registro 007 — 19/12/2026 14:50 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT del sistema operativo.
- Estado: completada; 2 de 12 capturas verificadas, 10 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación de Timoteo se revisaron PNG y TXT con `ls -l`, `file`, `cat` e inspección visual. El integrante ejecutó `date --iso-8601=seconds`, `cat /etc/os-release`, `uname -srmo` y `systemd-detect-virt` con tee; el bloque completo se conserva en avance.md. Se revisaron la rama nodo-01 y el estado actual de Git.

#### Resultados obtenidos

PNG real, RGB, 805 × 468 píxeles, 77 929 bytes; TXT de 450 bytes. Fecha coincidente: 19/12/2026 14:49:20 (UTC-05:00). Comando y resultados legibles: Arch Linux rolling, kernel 7.3.7-arch1-1, x86_64 y virtualización `none` desde la terminal del integrante. No es el mismo entorno que la inspección inicial de Codex (`container-other`); ambos resultados quedan contextualizados.

#### Archivos creados o modificados

El asistente trasladó el PNG desde software a hardware y actualizó avance.md, configuracion.md del nodo_01 y esta bitácora. No se editaron la imagen ni el TXT ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura del sistema operativo](nodos/nodo_01/evidencias/hardware/01_sistema_operativo.png) y [salida textual original](nodos/nodo_01/evidencias/hardware/02_captura_sistema_operativo.txt). Título sugerido: «Sistema operativo y entorno de ejecución del nodo 01». Interpretación: confirma distribución, kernel y arquitectura y documenta la detección de virtualización desde la terminal del integrante.

#### Incidencias y soluciones

El PNG estaba guardado en software en lugar de hardware. Se trasladó a la ruta prevista tras comprobar que el destino no existía; SHA-256 idéntico antes y después. Sin sobrescrituras ni regeneración de evidencias.

#### Recomendaciones para los siguientes nodos

Comprobar la subcarpeta al guardar capturas, cotejar PNG y TXT y distinguir la terminal del integrante del entorno del asistente. `none` es un resultado normal del detector, no un fallo que deba corregirse.

#### Próxima actividad

Guiar la captura del procesador y núcleos. Esperar confirmación de guardado antes de verificarla y avanzar.

### Registro 008 — 19/12/2026 14:52 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT del procesador y núcleos.
- Estado: completada; 3 de 12 capturas verificadas, 9 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación del integrante se comprobaron los archivos con `ls -l`, `file`, `cat` e inspección visual y se revisó Git en la rama nodo-01. El integrante ejecutó `date --iso-8601=seconds`, `LC_ALL=C lscpu | head -n 17`, `nproc` y `nproc --all`, con tee; bloque completo registrado en avance.md.

#### Resultados obtenidos

PNG RGB, 903 × 603 píxeles, 85 029 bytes, en la ruta prevista. TXT de 896 bytes, coincidente con el PNG. Fecha de ejecución: 19/12/2026 14:51:37 (UTC-05:00). Resultados legibles: i5-1135G7, un socket, cuatro núcleos por socket y dos hilos por núcleo; ocho CPU online (0–7). nproc y nproc --all devuelven 8.

#### Archivos creados o modificados

PNG y TXT creados por el integrante. El asistente actualizó avance.md del nodo_01 y esta bitácora, conservando las evidencias sin alteraciones. Sin cambios en Fissal.hs, instalaciones, commits ni publicaciones.

#### Evidencias

[Captura del procesador y núcleos](nodos/nodo_01/evidencias/hardware/02_procesador_nucleos.png) y [TXT original](nodos/nodo_01/evidencias/hardware/03_captura_procesador_nucleos.txt). Título: «Procesador y núcleos disponibles del nodo 01». Interpretación: confirma cuatro núcleos físicos y ocho procesadores lógicos; el resumen visual complementa la topología completa guardada en 01_hardware.txt.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. Diferenciar núcleos físicos de hilos y disponibilidad lógica; indicar si una figura muestra solo un resumen del comando. La frecuencia máxima reportada no es una medición de rendimiento ni una frecuencia sostenida.

#### Próxima actividad

Guiar la captura de RAM y swap, conservando la nueva salida con su fecha y esperando confirmación de guardado antes de avanzar.

### Registro 009 — 19/12/2026 14:54 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de RAM y swap.
- Estado: completada; 4 de 12 capturas verificadas, 8 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación de Timoteo se comprobaron los archivos mediante `ls -l`, `file`, `cat` e inspección visual y se revisaron la rama nodo-01 y el estado de Git. El integrante ejecutó `date --iso-8601=seconds`, `LC_ALL=C free --bytes --wide` y `LC_ALL=C free --human --wide`, con tee; comando completo registrado en avance.md.

#### Resultados obtenidos

PNG RGB, 969 × 307 píxeles, 53 320 bytes; TXT de 488 bytes. Fecha coincidente: 19/12/2026 14:53:48 (UTC-05:00). Ambas tablas legibles y completas. RAM total: 7 985 033 216 bytes; usada: 6 643 519 488; disponible: 1 341 513 728. Swap total: 3 992 449 024 bytes; usada: 2 297 020 416; libre: 1 695 428 608. En formato humano: 7,4 GiB de RAM total y 1,2 GiB disponible; swap de 3,7 GiB, con 2,1 GiB usada. Es una nueva instantánea; los registros anteriores no se sobrescribieron.

#### Archivos creados o modificados

PNG y TXT creados por el integrante. El asistente actualizó el avance del nodo_01 y esta bitácora, conservando los originales. Sin cambios en Fissal.hs, instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de RAM y swap](nodos/nodo_01/evidencias/hardware/03_memoria_swap.png) y [TXT original](nodos/nodo_01/evidencias/hardware/04_captura_memoria_swap.txt). Título: «Memoria RAM y swap del nodo 01». Interpretación: documenta memoria utilizable, disponibilidad y uso de swap en el momento indicado, sin constituir una medición del rendimiento del examen.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. Mostrar todas las columnas, conservar los valores en bytes y distinguir memoria libre de disponible. No atribuir el uso de swap a experimentos todavía no realizados ni comparar instantáneas como si fueran mediciones de una misma ejecución.

#### Próxima actividad

Guiar la captura de almacenamiento y espacio disponible, con TXT nuevo y fecha propia. Esperar confirmación de guardado antes de avanzar.

### Registro 010 — 19/12/2026 14:56 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de almacenamiento.
- Estado: completada; 5 de 12 capturas verificadas, 7 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Se verificaron PNG y TXT con `ls -l`, `file`, `cat` e inspección visual tras la confirmación del integrante. Se revisaron rama nodo-01 y estado de Git. El integrante ejecutó date, lsblk en bytes sin números de serie y df del directorio del proyecto en bytes y unidades humanas, con tee. Bloque completo en avance.md.

#### Resultados obtenidos

PNG RGB, 822 × 342 píxeles, 69 396 bytes; TXT de 395 bytes. Fecha coincidente: 19/12/2026 14:55:51 (UTC-05:00). Unidad NVMe WDC PC SN530 de 512 110 190 592 bytes. Proyecto sobre /dev/nvme0n1p2, ext4, montado en `/` desde la terminal del integrante: tamaño de sistema de archivos 500 807 262 208 bytes, usados 88 953 823 232, disponibles 386 338 598 912; ocupación 19 %. La tabla humana redondea la disponibilidad a 360 GiB. zram0 no se suma al almacenamiento físico.

#### Archivos creados o modificados

PNG y TXT creados por el integrante. El asistente actualizó el avance del nodo_01 y esta bitácora, sin alterar las evidencias. Fissal.hs intacto; sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de almacenamiento](nodos/nodo_01/evidencias/hardware/04_almacenamiento.png) y [TXT original](nodos/nodo_01/evidencias/hardware/05_captura_almacenamiento.txt). Título: «Unidad NVMe y espacio disponible para el proyecto». Interpretación: distingue capacidad física, tamaño del sistema de archivos y espacio disponible en el momento de la captura.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. Conservar bytes y unidades; no sumar zram al disco ni tomar rutas de montaje diferentes del mismo dispositivo como discos adicionales. No sustituir mediciones anteriores por instantáneas nuevas.

#### Próxima actividad

Guiar la captura de versiones de GHC, ghc-pkg, runghc y Cabal. Esperar confirmación del guardado antes de avanzar.

### Registro 011 — 19/12/2026 14:58 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de versiones de herramientas Haskell.
- Estado: completada; 6 de 12 capturas verificadas, 6 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación del integrante se revisaron PNG y TXT con `ls -l`, `file`, `cat` e inspección visual y se comprobaron rama nodo-01 y estado de Git. El integrante ejecutó date, command -v ghc y consultas --version de ghc, ghc-pkg, runghc y cabal, con tee. Bloque exacto conservado en avance.md.

#### Resultados obtenidos

PNG RGB, 757 × 364 píxeles, 57 782 bytes; TXT de 263 bytes. Fecha coincidente: 19/12/2026 14:57:42 (UTC-05:00). Ruta activa de GHC: /home/timoteo/.ghcup/bin/ghc. GHC, ghc-pkg y runghc: 9.10.3. cabal-install: 3.16.1.0, compilado con Cabal 3.16.1.0. Comandos y salida legibles y completos.

#### Archivos creados o modificados

PNG y TXT creados por Timoteo. El asistente actualizó avance.md del nodo_01 y esta bitácora, sin alterar las evidencias. Fissal.hs permanece intacto; sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de versiones](nodos/nodo_01/evidencias/software/02_version_ghc.png) y [TXT original](nodos/nodo_01/evidencias/software/06_captura_version_ghc.txt). Título: «Versiones de GHC y herramientas de Haskell». Interpretación: documenta las versiones activas desde la terminal del integrante; no sustituye las pruebas funcionales.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. Diferenciar versión de cabal-install y versión de la biblioteca Cabal indicada en su salida. No concluir funcionamiento de compilación o ejecución solo a partir de --version.

#### Próxima actividad

Guiar la captura de dependencias; consultar parallel en el almacén Cabal del GHC activo. Esperar confirmación del guardado antes de avanzar.

### Registro 012 — 19/12/2026 15:00 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de dependencias Haskell.
- Estado: completada; 7 de 12 capturas verificadas, 5 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Confirmación del integrante seguida de `ls -l`, `file`, `cat` e inspección visual del PNG y cotejo con su TXT. Se revisaron rama nodo-01, estado de Git y fuentes auxiliares para preparar la siguiente captura. El integrante ejecutó date y ghc-pkg latest para base, bytestring, containers, deepseq y parallel, este último con la base Cabal explícita. Bloque completo en avance.md.

#### Resultados obtenidos

PNG RGB, 969 × 343 píxeles, 52 074 bytes; TXT de 108 bytes. Fecha coincidente: 19/12/2026 14:59:23 (UTC-05:00). Comando y salida legibles: base 4.20.2.0, bytestring 0.12.2.0, containers 0.7, deepseq 1.5.0.0 y parallel 3.3.0.0.

#### Archivos creados o modificados

PNG y TXT creados por el integrante. El asistente actualizó avance.md del nodo_01 y esta bitácora, sin alterar las evidencias, fuentes auxiliares ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de dependencias](nodos/nodo_01/evidencias/software/03_dependencias.png) y [TXT original](nodos/nodo_01/evidencias/software/07_captura_dependencias.txt). Título: «Dependencias Haskell del nodo 01». Interpretación: confirma las versiones instaladas, incluyendo parallel en el almacén Cabal del GHC activo; no sustituye las pruebas funcionales.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. Consultar la base correcta antes de reinstalar paquetes y adaptar la ruta al GHC activo de cada equipo. Distinguir disponibilidad del paquete, exposición al compilador y funcionamiento real.

#### Próxima actividad

Guiar la captura de compilación de las dos pruebas auxiliares con opciones -package explícitas y binarios bajo una carpeta temporal única. Esperar confirmación de guardado antes de ejecutar las pruebas de las siguientes capturas.

### Registro 013 — 19/12/2026 15:02 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de compilación de pruebas auxiliares.
- Estado: completada; 8 de 12 capturas verificadas, 4 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación del integrante se revisaron los archivos con ls -l, file, cat e inspección visual. Se comprobaron Git y la existencia y permisos de los dos binarios temporales, sin ejecutarlos. El integrante usó mktemp y ghc -O2 -threaded -rtsopts con -package bytestring, containers, deepseq y parallel y directorios de salida separados. Comando exacto en avance.md y en la imagen.

#### Resultados obtenidos

PNG RGB, 991 × 627 píxeles, 143 296 bytes; TXT de 749 bytes. Fecha coincidente: 19/12/2026 15:01:19 (UTC-05:00). Ambas fuentes muestran Compiling y Linking y el mensaje final de compilación correcta. Carpeta generada: `/tmp/md_parcial_capturas_ghc_QklGBS/`. Existen prueba_dependencias (2 799 368 bytes) y prueba_parallel (1 514 536 bytes), ELF x86-64 con permiso de ejecución. No se afirma ejecución funcional a partir de la compilación.

#### Archivos creados o modificados

El integrante creó PNG, TXT y artefactos de compilación bajo /tmp. El asistente actualizó avance.md del nodo_01 y esta bitácora, sin modificar evidencias, fuentes auxiliares ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de compilación](nodos/nodo_01/evidencias/software/04_compilacion_pruebas.png) y [TXT original](nodos/nodo_01/evidencias/software/08_captura_compilacion_pruebas.txt). Título: «Compilación con exposición explícita de paquetes». Interpretación: acredita compilación y enlace con paquetes explícitos, optimización y soporte RTS multihilo, sin cambios persistentes del entorno.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. Separar directorios de salida de las dos fuentes Main y conservar la ruta temporal realmente generada. Los artefactos bajo /tmp pueden desaparecer; las fuentes y comandos permiten reproducir la compilación sin incorporarlos a Git.

#### Próxima actividad

Guiar la ejecución de prueba_dependencias con una capacidad RTS y conservación de estadísticas completas en TXT. Esperar confirmación del guardado antes de avanzar a N8 o a la prueba de parallel.

### Registro 014 — 19/12/2026 15:04 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de prueba de dependencias con N1.
- Estado: completada; 9 de 12 capturas verificadas, 3 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación del integrante se revisaron PNG y TXT mediante ls -l, file, cat e inspección visual, además de rama y estado de Git. Se comprobó con test -x que el binario permanece disponible para la siguiente captura, sin ejecutarlo. El integrante ejecutó date y `/tmp/md_parcial_capturas_ghc_QklGBS/prueba_dependencias 1 +RTS -N1 -s -RTS`, con tee. Bloque completo en avance.md.

#### Resultados obtenidos

PNG RGB, 880 × 711 píxeles, 117 265 bytes; TXT de 1 078 bytes. Fecha coincidente: 19/12/2026 15:03:36 (UTC-05:00). Mensajes funcionales correctos de deepseq y dependencias, una capacidad RTS y confirmación using -N1. Estadísticas completas conservadas: heap asignado 118 560 bytes, maximum residency 55 944 bytes, memoria total 6 MiB y Total elapsed 0,001 s. Prueba funcional mínima; no es medición del examen ni evidencia de aceleración.

#### Archivos creados o modificados

PNG y TXT creados por Timoteo. El asistente actualizó avance.md del nodo_01 y esta bitácora, sin modificar los originales ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de dependencias con N1](nodos/nodo_01/evidencias/software/05_prueba_dependencias_n1.png) y [TXT original con RTS](nodos/nodo_01/evidencias/software/09_captura_prueba_dependencias_n1.txt). Título: «Verificación de dependencias con una capacidad RTS». Interpretación: verifica las operaciones de las dependencias y la evaluación profunda en el binario compilado, con RTS configurado en N1.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. La excepción interior que detecta la prueba de deepseq está controlada por el programa y forma parte de su validación. Conservar estadísticas completas y separar estas pruebas de las mediciones de minería.

#### Próxima actividad

Guiar la ejecución del mismo binario con argumento 8 y RTS N8. Esperar confirmación de guardado antes de avanzar a parallel.

### Registro 015 — 19/12/2026 15:06 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de prueba de dependencias con N8.
- Estado: completada; 10 de 12 capturas verificadas, 2 pendientes.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación de Timoteo se comprobaron PNG y TXT con ls -l, file, cat e inspección visual y se revisaron rama y estado de Git. Se comprobó test -x del binario de parallel sin ejecutarlo. El integrante ejecutó date y `/tmp/md_parcial_capturas_ghc_QklGBS/prueba_dependencias 8 +RTS -N8 -s -RTS`, con tee. Bloque exacto en avance.md.

#### Resultados obtenidos

PNG RGB, 930 × 710 píxeles, 120 013 bytes; TXT de 1 082 bytes. Fecha coincidente: 19/12/2026 15:05:33 (UTC-05:00). Mensajes funcionales correctos de deepseq y dependencias, ocho capacidades RTS y using -N8. Heap asignado: 207 152 bytes; maximum residency: 122 896 bytes; memoria total: 41 MiB; Total elapsed: 0,002 s. Cero sparks. Estadísticas completas conservadas como prueba funcional, sin calcular aceleración ni tratarlas como mediciones del examen.

#### Archivos creados o modificados

PNG y TXT creados por el integrante. El asistente actualizó avance.md del nodo_01 y esta bitácora, sin alterar originales ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de dependencias con N8](nodos/nodo_01/evidencias/software/06_prueba_dependencias_multihilo.png) y [TXT original con RTS](nodos/nodo_01/evidencias/software/10_captura_prueba_dependencias_multihilo.txt). Título: «Verificación de dependencias con ocho capacidades RTS». Interpretación: confirma funcionamiento con RTS configurado en N8; esta fuente no utiliza parMap y no demuestra distribución efectiva del trabajo.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. Diferenciar capacidades RTS configuradas de trabajo realmente paralelo y conservar las salidas de N1 y N8 por separado. Las pruebas pequeñas no acreditan aceleración.

#### Próxima actividad

Guiar la captura de prueba_parallel con argumento 1 y RTS N1; esperar confirmación de guardado antes de avanzar a N8.

### Registro 016 — 19/12/2026 15:08 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura y TXT de prueba de parallel con N1.
- Estado: completada; 11 de 12 capturas verificadas, 1 pendiente.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación de Timoteo se revisaron PNG y TXT con ls -l, file, cat e inspección visual; se comprobaron rama nodo-01, estado de Git y test -x del binario, sin ejecutar pruebas adicionales. El integrante ejecutó date y `/tmp/md_parcial_capturas_ghc_QklGBS/prueba_parallel 1 +RTS -N1 -s -RTS`, con tee. Bloque exacto conservado en avance.md.

#### Resultados obtenidos

PNG RGB, 844 × 676 píxeles, 112 110 bytes; TXT de 1 019 bytes. Fecha coincidente: 19/12/2026 15:07:26 (UTC-05:00). Mensaje OK de parallel y deepseq, una capacidad RTS y using -N1. Cuatro sparks, cero converted y cuatro fizzled. Heap asignado: 108 528 bytes; maximum residency: 55 864 bytes; memoria total: 6 MiB; Total elapsed: 0,001 s. Estadísticas completas conservadas como prueba funcional, no como medición del examen ni evidencia de aceleración.

#### Archivos creados o modificados

PNG y TXT creados por el integrante. El asistente actualizó avance.md del nodo_01 y esta bitácora. Evidencias y Fissal.hs sin alteraciones; sin instalaciones, commits ni publicaciones.

#### Evidencias

[Captura de parallel con N1](nodos/nodo_01/evidencias/software/07_prueba_parallel_n1.png) y [TXT original con RTS](nodos/nodo_01/evidencias/software/11_captura_prueba_parallel_n1.txt). Título: «Funcionamiento de parMap rdeepseq con una capacidad RTS». Interpretación: el mensaje OK confirma la comprobación interna del resultado esperado; los sparks registrados no acreditan ejecución paralela efectiva.

#### Incidencias y recomendaciones para los siguientes nodos

Sin incidencias. No interpretar sparks fizzled como fallo funcional de esta prueba pequeña ni confundirlos con sparks convertidos. Separar resultado correcto de rendimiento o aceleración.

#### Próxima actividad

Guiar la última captura planificada de las etapas 1 a 3: prueba_parallel con argumento 8 y RTS N8. Esperar confirmación de guardado antes de verificarla. No avanzar automáticamente a Tailscale u OpenSSH/SCP.

### Registro 017 — 19/12/2026 15:10 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de parallel con N8 y cierre de las doce capturas de etapas 1 a 3.
- Estado: completada; 12 de 12 capturas verificadas, 0 pendientes de ese inventario. Preparación general del nodo aún en progreso.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la confirmación de Timoteo se revisaron PNG y TXT con ls -l, file, cat e inspección visual, además de rama nodo-01 y estado de Git. El integrante ejecutó date y `/tmp/md_parcial_capturas_ghc_QklGBS/prueba_parallel 8 +RTS -N8 -s -RTS`, con tee. Se comprobó el inventario completo con Python pathlib y struct: doce rutas PNG previstas, firma PNG y dimensiones positivas y doce TXT asociados no vacíos. Comando del integrante y tabla de correspondencias en avance.md.

#### Resultados obtenidos

Último PNG: RGB, 925 × 682 píxeles, 114 723 bytes; TXT de 1 023 bytes. Fecha coincidente: 19/12/2026 15:09:12 (UTC-05:00). Mensaje OK de parallel y deepseq con ocho capacidades RTS y using -N8. Cuatro sparks, cero converted y cuatro fizzled. Heap asignado: 196 848 bytes; maximum residency: 122 816 bytes; memoria total: 41 MiB; Total elapsed: 0,002 s. Se conserva la salida completa como prueba funcional, sin afirmar aceleración ni ejecución paralela efectiva.

Inventario final: las doce capturas previstas existen, con sus doce TXT nuevos asociados; todas fueron confirmadas por el integrante y cotejadas visualmente con su texto a lo largo de la sesión. La comprobación de cierre encontró exactamente doce PNG y ningún par previsto faltante. También permanecen los cuatro TXT iniciales y las dos fuentes auxiliares.

#### Archivos creados o modificados

El integrante creó el último PNG y TXT. El asistente actualizó avance.md del nodo_01 y esta bitácora. Evidencias, fuentes y Fissal.hs sin alteraciones; sin instalaciones, commits ni publicaciones.

#### Evidencias

[Última captura de parallel con N8](nodos/nodo_01/evidencias/software/08_prueba_parallel_multihilo.png) y [TXT original con RTS](nodos/nodo_01/evidencias/software/12_captura_prueba_parallel_multihilo.txt). Título: «Funcionamiento de parMap rdeepseq con ocho capacidades RTS». Interpretación: confirma la comprobación interna del resultado esperado con N8, sin demostrar aceleración. El inventario final y los otros once pares se detallan en [avance del nodo_01](nodos/nodo_01/avance.md).

#### Incidencias y recomendaciones para los siguientes nodos

Sin nuevas incidencias. Conservar el inventario final y los estados históricos, mantener el vínculo PNG/TXT y distinguir pruebas de herramientas de experimentos del examen. No tratar este cierre visual como configuración completa de red o servicios.

#### Próxima actividad

Esperar confirmación de Timoteo antes de continuar con Tailscale y OpenSSH/SCP. Conectividad entre nodos sin verificar y consulta GitHub pendiente desde la etapa 1.

### Registro 018 — 19/12/2026 15:12 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: inicio autorizado de etapa 4, Tailscale y OpenSSH/SCP en el anfitrión.
- Estado: en progreso; diagnóstico del anfitrión pendiente de ejecución por el integrante.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Se revisaron el protocolo de evidencias, los cierres de avance y bitácora y la configuración del nodo; se comprobaron rama nodo-01, estado de Git y fecha. Se confirmó el cierre de las capturas pendientes: cuatro de etapa 2 y siete de etapa 3, más una de Git de etapa 1, doce en total verificadas con TXT.

Se preparó el primer diagnóstico de Tailscale para la terminal habitual de Arch Linux anfitrión: date, systemd-detect-virt, pacman -Q tailscale, command -v tailscale, tailscale version si existe y systemctl show tailscaled.service con propiedades de estado. No se ejecutaron estos diagnósticos desde el contenedor para afirmar resultados del anfitrión.

#### Resultados obtenidos

Solo se registra la autorización e inicio de la etapa. Aún no se conocen instalación, versión o estado de Tailscale y OpenSSH/SCP del anfitrión. La conectividad con los otros nodos continúa sin verificar. Las doce capturas anteriores están completas; la nueva captura de etapa 4 está pendiente.

#### Archivos creados o modificados

Actualizados avance.md y configuracion.md del nodo_01 y esta bitácora. No se generaron evidencias de servicios ni se realizaron instalaciones o cambios administrativos. Fissal.hs intacto; sin commits ni publicaciones.

#### Evidencias

Plan pendiente: PNG `nodos/nodo_01/evidencias/software/09_tailscale_anfitrion.png` y TXT `nodos/nodo_01/evidencias/software/13_captura_tailscale_anfitrion.txt`. Título previsto: «Instalación y estado del servicio Tailscale en Arch Linux anfitrión». Interpretación por completar cuando se reciban resultados reales; no constan como archivos verificados.

#### Incidencias y recomendaciones para los siguientes nodos

El asistente dispone de una terminal contenida; las comprobaciones del anfitrión se ejecutarán por el integrante y se verificarán en sus TXT/PNG. No inferir servicios del anfitrión desde el contenedor. Diagnosticar antes de proponer instalaciones; solicitar autorización concreta antes de instalar, iniciar o habilitar servicios. No registrar credenciales ni listados innecesarios de equipos.

#### Próxima actividad

Esperar confirmación del guardado de la primera captura de Tailscale y verificarla antes de continuar. OpenSSH/SCP se revisará después, siguiendo el mismo protocolo.

### Registro 019 — 19/12/2026 15:16 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación del diagnóstico de Tailscale en el anfitrión.
- Estado: evidencia verificada; incidencia de servicio failed abierta; etapa 4 en progreso.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Confirmación del integrante seguida de ls -l, file, cat e inspección visual del PNG y cotejo con el TXT. Se revisaron rama nodo-01 y estado Git. El integrante ejecutó date, systemd-detect-virt, pacman -Q tailscale, command -v tailscale, tailscale version y systemctl show con las cuatro propiedades de estado. Bloque exacto en avance.md.

#### Resultados obtenidos

PNG RGB, 873 × 561 píxeles, 78 132 bytes; TXT de 277 bytes. Fecha coincidente: 19/12/2026 15:16:03 (UTC-05:00). Anfitrión con detección de virtualización none. Paquete tailscale 1.106.6-1; CLI /usr/bin/tailscale, versión 1.106.6. tailscaled.service: LoadState loaded, ActiveState failed, SubState failed, UnitFileState enabled. No se conoce todavía la causa del fallo y no se declara funcionamiento de Tailscale ni conectividad entre nodos.

#### Archivos creados o modificados

PNG y TXT creados por Timoteo. El asistente actualizó avance.md y configuracion.md del nodo_01 y esta bitácora. Evidencias y Fissal.hs sin alteraciones; sin instalaciones, cambios de servicios, commits ni publicaciones.

#### Evidencias

[Diagnóstico de Tailscale del anfitrión](nodos/nodo_01/evidencias/software/09_tailscale_anfitrion.png) y [TXT original](nodos/nodo_01/evidencias/software/13_captura_tailscale_anfitrion.txt). Título: «Instalación y estado del servicio Tailscale en Arch Linux anfitrión». Interpretación: instalación y habilitación verificadas, servicio en fallo; no es evidencia de servicio operativo.

#### Incidencias y recomendaciones para los siguientes nodos

Incidencia: tailscaled failed. No se ha aplicado solución ni determinado causa. Enabled no implica active. No reinstalar ni volver a habilitar una herramienta presente; consultar primero las propiedades del fallo y la disponibilidad de TUN sin modificar el sistema. La evidencia de un fallo real se conserva como diagnóstico.

#### Próxima actividad

Diagnóstico de lectura desde el anfitrión, con PNG previsto `nodos/nodo_01/evidencias/software/10_diagnostico_tailscaled.png` y TXT `nodos/nodo_01/evidencias/software/14_diagnostico_tailscaled.txt`. Esperar confirmación de guardado. Solicitar autorización concreta antes de reinicios, reparaciones, instalaciones o habilitaciones. OpenSSH/SCP pendiente; conectividad con otros nodos sin verificar.

### Registro 020 — 19/12/2026 15:28 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: comprobación directa de recuperación de Tailscale en el anfitrión.
- Estado: servicio y estado local verificados; captura pendiente; etapa 4 en progreso.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Tras la indicación de Timoteo de que el asistente se encargue del diagnóstico y reparación y él de las capturas, se verificó el anfitrión mediante ejecución fuera del entorno aislado. Consultas de lectura: systemd-detect-virt, systemctl show tailscaled.service y tailscale status --json con proyección exclusiva de BackendState y Self.Online. Se revisaron el TXT nuevo del integrante, registros previos, rama nodo-01 y estado de Git.

#### Resultados obtenidos

El TXT 14 del integrante, fechado 15:27:30, registra Result=success, NRestarts=0, ExecMainCode/Status=0 y TUN presente. A las 15:28:17 el asistente confirmó en el anfitrión: detector none, servicio loaded, active/running y enabled, Result=success, NRestarts=0, ExecMainStatus=0; BackendState=Running y Self.Online=True. No se realizaron comunicaciones con otros nodos.

En el intento anterior se había observado failed/start-limit-hit, cinco reinicios y TUN presente; la lectura posterior del journal se interrumpió. No se estableció causa ni se aplicó reparación. En la nueva comprobación el servicio ya estaba recuperado. Se documenta recuperación constatada, sin atribuir al asistente cambios que no realizó.

#### Archivos creados o modificados

Creado `nodos/nodo_01/evidencias/software/15_verificacion_tailscale_anfitrion.txt`, transcripción fechada de la consulta real. Actualizados avance.md y configuracion.md del nodo_01 y esta bitácora. No se editaron las evidencias previas ni Fissal.hs. Sin instalaciones, cambios de servicios, commits ni publicaciones.

#### Evidencias

[Diagnóstico del integrante](nodos/nodo_01/evidencias/software/14_diagnostico_tailscaled.txt) y [verificación directa del anfitrión](nodos/nodo_01/evidencias/software/15_verificacion_tailscale_anfitrion.txt). PNG pendiente actualizado: `nodos/nodo_01/evidencias/software/10_tailscale_operativo.png`; el PNG de diagnóstico antes previsto no existe y no se sobrescribió ninguno. Título sugerido: «Servicio Tailscale activo y estado local online en el anfitrión».

#### Incidencias y recomendaciones para los siguientes nodos

La incidencia de servicio caído se cierra por el estado actual verificado, con causa y procedimiento de recuperación aún sin determinar. Evitar reparaciones redundantes cuando el servicio ya funciona. No guardar listados de cuentas/equipos o JSON completo cuando bastan campos de estado. No inferir comunicación entre nodos del estado local online.

#### Próxima actividad

Timoteo toma la captura del registro guardado; esperar su confirmación y verificar el PNG antes de continuar con OpenSSH/SCP en el anfitrión.

### Registro 021 — 19/12/2026 15:32 (UTC-05:00)

- Nodo responsable: nodo_01.
- Integrante: Timoteo Quispe Merma.
- Pregunta o actividad: verificación de captura Tailscale y diagnóstico directo de OpenSSH/SCP en el anfitrión.
- Estado: diagnóstico completado; habilitación del servidor pendiente de autorización; etapa 4 en progreso.
- Commit asociado: referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Actividades realizadas y comandos utilizados

Se confirmó e inspeccionó la captura enviada y se cotejó con el TXT 14 actualizado. Por solicitud de Timoteo se comprobó directamente el anfitrión: systemd-detect-virt, pacman -Q openssh, ssh -V, sshd -V, systemctl show sshd.service, shutil.which de binarios, pacman -Qo /usr/bin/scp y una conexión TCP de lectura a 127.0.0.1:22, sin autenticación. Comandos y resultados originales conservados en el TXT 16. Rama nodo-01 y cambios previos conservados.

#### Resultados obtenidos

Captura Tailscale existente, RGB, 1036 × 447, 67 890 bytes: muestra el diagnóstico de las 15:30:48 del TXT 14, no el registro 15 solicitado. Se registra como «Resultado del servicio tailscaled y disponibilidad del dispositivo TUN»: Result=success, cero reinicios y TUN presente. No muestra active/running u online; esos resultados están en el TXT 15.

OpenSSH/SCP del anfitrión, consulta de las 15:32:30: paquete openssh 10.6p2-1, ssh y sshd OpenSSH_10.6p2 con OpenSSL 4.1.1; ssh, sshd, scp y sftp presentes. Unidad sshd loaded pero inactive/dead y disabled. TCP 127.0.0.1:22 rechazado, errno 111. Sin autenticación ni transferencia realizadas. No se probaron otros nodos.

#### Archivos creados o modificados

Creado `nodos/nodo_01/evidencias/software/16_openssh_anfitrion.txt` con salidas reales directas del anfitrión. Actualizados avance.md, configuracion.md del nodo_01 y esta bitácora. Evidencias previas y Fissal.hs sin alteraciones; sin instalaciones, cambios de servicios, commits ni publicaciones.

#### Evidencias

[Captura Tailscale recibida](nodos/nodo_01/evidencias/software/10_tailscale_operativo.png) vinculada al TXT 14 con alcance explícito en avance.md. [Diagnóstico OpenSSH/SCP](nodos/nodo_01/evidencias/software/16_openssh_anfitrion.txt). PNG pendiente: `nodos/nodo_01/evidencias/software/11_openssh_anfitrion.png`; título: «Instalación de OpenSSH/SCP y estado inicial del servidor en el anfitrión».

#### Incidencias y recomendaciones para los siguientes nodos

La captura recibida tiene contenido distinto del solicitado; se conserva y describe lo que realmente muestra, sin declarar una figura de online inexistente. OpenSSH está instalado pero el servidor no está iniciado ni habilitado: no reinstalar. Propuesta concreta pendiente de autorización: `sudo /usr/bin/sshd -t && sudo systemctl enable --now sshd.service`. Si falla la validación no se habilitará el servicio. Ninguna acción administrativa realizada.

#### Próxima actividad

Esperar confirmación de la captura del diagnóstico y autorización expresa para validar e iniciar/habilitar sshd. Después comprobar servicio y pruebas locales de SSH/SCP sin conectar a otros nodos.

### Registro 022 — 19/12/2026 15:44 (UTC-05:00)

- Nodo responsable: nodo_01; integrante: Timoteo Quispe Merma.
- Actividad: resultados finales locales de Tailscale, SSH y SCP y selección de figuras del informe.
- Estado: pruebas locales completadas con alcance indicado; captura final, autenticación del sshd principal y revisión de acceso pendientes.
- Commit: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

#### Resultados verificados

Consulta directa del anfitrión a las 15:42:16: Tailscale 1.106.6 y OpenSSH 10.6p2, servicios activos y habilitados; Tailscale Running/online. Transferencia real SCP sobre SSH/SFTP a las 15:43:54 en un servidor temporal restringido a loopback: autenticación SSH y transferencia con salida 0, 142 bytes enviados y recibidos. SHA-256 origen y recibido coinciden:

```text
cfeaa00482c7737fa8bb7e1916a55c3390cff5aabcd6e1bb0536da5015139da0
```

La comparación de bytes también coincidió. La prueba aislada no acredita autenticación en el servidor principal del puerto 22 ni conectividad entre computadoras. No se modificaron los servicios o sus reglas ni se guardaron claves privadas en el proyecto; servidor y materiales temporales eliminados al terminar.

#### Evidencias y archivos

Fuentes originales en `nodos/nodo_01/evidencias/software/`: TXT 17_resultado_configuracion_local, 18_transferencia_scp_local y 19_resumen_final_tailscale_ssh_scp. Los comandos y códigos de SSH, SCP y sha256sum se conservan en TXT 18. Actualizados configuracion.md (resumen breve), avance.md y esta bitácora. Fissal.hs intacto; sin instalaciones, habilitación de servicios, commits ni publicaciones por el asistente.

Figura final propuesta: `nodos/nodo_01/evidencias/software/11_resultado_final_tailscale_ssh_scp.png`, pendiente. Título: «Configuración local de Tailscale, SSH y transferencia SCP con integridad verificada». Una sola figura de resultados; no tomar la captura de diagnóstico de OpenSSH antes propuesta.

#### Criterio del informe y siguiente actividad

Por indicación de Timoteo, excluir del informe capturas de instalaciones, activaciones, errores transitorios, reinicios, claves, diagnósticos y pruebas redundantes. El historial técnico y TXT se conservan sin borrarlos. Mostrar únicamente resultados finales y cumplimiento de las preguntas. La conectividad entre computadoras sigue pendiente; antes de incorporar nodos se revisarán restricciones SSH por Tailscale y autenticación del servidor principal. Esperar confirmación de la captura final.

### Registro 023 — 19/12/2026 15:50 (UTC-05:00)

- Nodo responsable: nodo_01; integrante: Timoteo Quispe Merma.
- Actividad: verificación de figura final e inicio de revisión de restricciones SSH/Tailscale.
- Estado: figura verificada; revisión de acceso parcial, sin modificaciones.
- Commit: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; sin commit nuevo.

La captura final `11_resultado_final_tailscale_ssh_scp.png` existe, es legible y coincide con el TXT 19: RGB, 1158 × 435, 97 977 bytes. Título: «Configuración local de Tailscale, SSH y transferencia SCP con integridad verificada». Documenta servicios activos y transferencia local aislada de 142 bytes con huellas coincidentes, sin certificar autenticación del servidor principal ni conectividad entre equipos.

Revisión directa del anfitrión a las 15:48:34: TCP/22 escucha en todas las direcciones IPv4/IPv6; Tailscale RunSSH=False y ShieldsUp=False. Directivas accesibles: KbdInteractiveAuthentication=no y UsePAM=yes. La lectura administrativa de configuración efectiva y reglas del firewall sigue pendiente; no se interpreta nftables.service inactivo como ausencia de reglas. Política ACL/grants central aún no obtenida. No se declara acceso exclusivo por Tailscale ni exposición a Internet.

Evidencia técnica original: `nodos/nodo_01/evidencias/software/20_restricciones_ssh_tailscale.txt`. Se actualizaron configuración y avance del nodo y esta bitácora. Sin cambios de reglas, servicios, Fissal.hs, commits ni publicaciones. No se solicitan capturas de diagnóstico para el informe.

Siguiente paso: completar lectura administrativa y obtener política ACL/grants (archivo o consola disponible); acordar restricciones de TCP/22 y usuarios/equipos autorizados y verificar autenticación del sshd principal antes de aplicar cambios. Conectividad entre computadoras e incorporación de nodos pendientes.

### Registro 024 — 19/12/2026

Nodo_01, Timoteo Quispe Merma. Estado: revisión de acceso en progreso. La política se encuentra en Access controls de la consola Tailscale, sin archivo local disponible. Se guía lectura del editor JSON sin modificar ni guardar, para revisar grants/acls y referencias de grupos/etiquetas. Contenido aún pendiente de recibir y verificar; no se presume la política predeterminada. Sin cambios de reglas, firewall, Fissal.hs, commits ni publicaciones. No se solicitan capturas de diagnóstico para el informe.

### Registro 025 — 19/12/2026 15:55 (UTC-05:00)

Nodo_01, Timoteo Quispe Merma. **Registro de configuración local finalizado** con hardware, GHC/dependencias, Tailscale y sshd activos, y prueba SSH/SCP local aislada de 142 bytes con SHA-256 coincidentes. Captura final 11 verificada; solo resultados finales seleccionados para el informe.

Timoteo confirmó en Access controls el grant general `src: ["*"]`, `dst: ["*"]`, `ip: ["*"]`, que incluye permiso de red para TCP/22. Se documenta como información comunicada por el coordinador, no como exportación completa ni acceso directo del asistente a la consola. Evidencia: `nodos/nodo_01/evidencias/software/21_politica_tailnet_declarada.txt`.

Por instrucción del coordinador, política y firewall permanecen sin cambios y la restricción específica se pospone hasta incorporar los cinco nodos. Conectividad entre computadoras, autenticación del sshd principal y lectura administrativa de configuración/firewall pendientes de integración; no quedan certificadas por el permiso de red o la prueba aislada.

Actualizados configuracion.md y avance.md del nodo_01 y esta bitácora, preservando el historial. Fissal.hs intacto; sin commits, publicaciones, procesamiento de datasets ni desarrollo de preguntas. Cierre de la actividad local; sin nuevas acciones de configuración.


### Registro 026 — 19/12/2026

- Nodo responsable: nodo_01.
- Actividad: preparación de datasets y pregunta 1.a, 1.b y 1.c.
- Estado: completada.
- Resultados: 152602 atenciones, 29190 pacientes distintos,
  9613 atenciones fuera de 2019 y 20 campos en todas las filas.
- Lectura UTF-8 correcta; ASCII produce error de decodificación.
- Scripts reutilizables preparados en scripts/.
- Evidencias TXT y PNG registradas en el avance del nodo 01.
- Pendiente: pregunta 1.d y conectividad real del clúster.
- Asistencia de IA: ChatGPT.


## Formato obligatorio para nuevos registros

### Registro 026 — 19/12/2026 23:55 (UTC-05:00)

- Nodo responsable: nodo_02.
- Integrante: Richard Braulio Puma Condori.
- Pregunta o actividad: Pregunta 1, apartado 1.d (H1 y H2 sobre `a2.csv`).
- Estado: completada.
- Commit asociado: `origin/nodo-04@351d62e` (fuente de `Fissal.hs` propuesto); commit propio de publicación en `nodo-02`.

#### Actividades realizadas

Se ejecutó `git fetch origin`, se recuperó `origin/nodo-04:nodos/nodo_04/Fissal.hs` en `nodos/nodo_02/Fissal.hs` (sin modificar el `Fissal.hs` raíz), se verificaron dependencias bajo `desktop-5ae5ug5\user`, se compiló con GHC 9.10.3 (`-O2 -threaded -rtsopts`) y se ejecutaron pruebas de H1 y H2 sobre `datos/raw/a2.csv` (periodo 2020) redactando los documentos de identidad de pacientes.

#### Resultados obtenidos

- Compilación correcta sin errores ni advertencias.
- H1 (`edad`): límites `0, 17 -> EDAD<18`, `18, 39 -> EDAD18-39`, `40, 59 -> EDAD40-59`, `60, 120 -> EDAD60+`.
- H2 (`fila`): rechazo correcto de cabecera, 19 campos, 21 campos, edad no numérica (`'abc'`, `'40x'`), edad vacía y línea vacía.
- Procesamiento completo de `a2.csv`: `472 631` líneas leídas, `472 630` válidas (`Just`), `1` rechazada (`Nothing`, cabecera). Rango de edad `0–120`; `SEXO`: `Femenino` (`338 905`), `Masculino` (`133 725`).

#### Archivos creados o modificados

`nodos/nodo_02/Fissal.hs`, `nodos/nodo_02/evidencias/pregunta_01/03_pruebas_h1_h2.txt`, `nodos/nodo_02/avance.md`, `nodos/nodo_02/configuracion.md` y `BITACORA.md`.

#### Evidencias

`nodos/nodo_02/evidencias/pregunta_01/03_pruebas_h1_h2.txt`.

#### Próxima actividad

Consolidación grupal de la Pregunta 1 por parte de `nodo_01`.

### Registro XXX — DD/MM/AAAA HH:MM

- Nodo responsable:
- Integrante:
- Pregunta o actividad:
- Estado:
- Commit asociado, si existe:

#### Actividades realizadas

Describir las acciones ejecutadas.

#### Comandos utilizados

Registrar los comandos reales que permitieron realizar la actividad.

#### Resultados obtenidos

Registrar resultados verificables, versiones, métricas y salidas relevantes.

#### Archivos creados o modificados

Indicar las rutas dentro del proyecto.

#### Evidencias

Indicar las rutas de los archivos de evidencia.

#### Incidencias y soluciones

Registrar problemas encontrados y cómo se resolvieron.

#### Recomendaciones para los siguientes nodos

Indicar pasos reutilizables, requisitos y aspectos que deben adaptarse.

#### Próxima actividad

Indicar el siguiente paso.

## Reglas de mantenimiento

- No eliminar registros anteriores.
- No inventar actividades ni resultados.
- Mantener el orden cronológico.
- Referenciar las evidencias originales.
- Evitar almacenar credenciales


## 19/12/2026 - Infraestructura distribuida

Responsable: nodo_01.

- Cinco equipos registrados en Tailscale.
- Cuatro conexiones SSH remotas autenticadas mediante clave publica.
- Cuatro pruebas SCP bidireccionales exitosas.
- Cuatro archivos recuperados identicos a sus originales.
- Integridad verificada mediante SHA-256.
- Ocho evidencias generadas por el coordinador: cuatro TXT y cuatro PNG.

Pendiente: consolidar las restricciones de seguridad, preparar los
directorios de trabajo, unificar Fissal.hs y ejecutar las preguntas 4 y 5.

## 20/12/2026 — Validación experimental del nodo 01

- Conectividad SSH/SCP previamente verificada con los cuatro nodos.
- Preguntas 1.d, 2 y 3 validadas en el nodo coordinador.
- Implementación común H1-H7 incorporada desde nodo_04, commit 351d62e.
- Minería local: 130 973 canastas y 190 reglas.
- N1: 6.291 s; N8: 2.946 s; aceleración: 2.1354.
- Escenario A de referencia: 226 570 canastas y 172 reglas.
- Escenario B de referencia: 130 973 canastas y 190 reglas.
- Los resultados A/B de referencia corresponden a la simulación de William.
- Conteo real del nodo 01: 29 190 canastas.
- Particionamiento preliminar de a1.csv: 152 602 atenciones,
  29 190 pacientes y cero cruces entre particiones.
- Pregunta 5.c, periodo 2019: 136 reglas.
- Entorno Haskell preparado y compilación verificada en los cinco equipos.
- La desconexión del nodo 03 impidió completar su conteo remoto.
- Pendiente: sesión distribuida definitiva con los cinco integrantes.
- Cada integrante completará sus actividades individuales y evidencias.

## 20/12/2026 — Ejecución distribuida definitiva

- Nodo 01 coordinó la ejecución real en cinco computadoras.
- Escenario A: 226570 canastas y 172 reglas.
- Escenario B: 130973 canastas y 190 reglas.
- Coincidencia exacta del escenario B con el procesamiento local.
- Completadas las actividades experimentales de la pregunta 4.
- Registradas las mediciones de la pregunta 5.a.
- Pendiente consolidar 5.b, 5.c, 5.d y el informe final.

## 20/12/2026 — Cierre del desarrollo del examen

- Completadas las preguntas 5.b, 5.c y 5.d.
- Clasificacion y comparacion temporal verificadas en Haskell.
- Recomendaciones sustentadas en los conteos reales del escenario B.
- Pendiente integracion de las cinco ramas e informe final.

## 20/12/2026 — Integración de los cinco nodos

- Creación de la rama integracion-final.
- Integración de las cinco ramas de trabajo sin conflictos.
- Verificación del historial de contribuciones de los cinco integrantes.
- Comprobación de integridad de los archivos individuales.
- Código Haskell principal y diez conteos distribuidos definitivos intactos.
- Compilación satisfactoria con GHC 9.10.3.
- Implementación H1-H7 sin funciones undefined.
- No se detectaron eliminaciones de archivos respecto a main.
- No se detectaron datasets CSV, particiones ni archivos comprimidos
  rastreados por Git mediante la verificación realizada.

Pendiente: actualizar README.md, validar la reproducción de los
resultados, publicar la integración y elaborar el informe final.

## 20/12/2026 — Validación del proyecto integrado

- Compilación satisfactoria de Fissal.hs.
- Reproducción del escenario A: 226570 canastas y 172 reglas.
- Reproducción del escenario B: 130973 canastas y 190 reglas.
- Coincidencia exacta de las reglas reproducidas con las
  evidencias de las ejecuciones distribuidas reales.
- README.md actualizado con arquitectura, integrantes,
  instrucciones de ejecución y resultados experimentales.
