# Avance del nodo 01

Resumen vigente: **registro de configuración local finalizado**, véase el cierre del 19/12/2026, 15:55. Seleccionar únicamente resultados finales y cumplimiento del examen; los procedimientos, errores y diagnósticos del historial siguiente no son figuras del informe.

## 19/12/2026, 14:30 (UTC-05:00) — Etapa 1: inspección inicial

- Responsable: Timoteo Quispe Merma, coordinador.
- Estado de la actividad: completada; consulta remota pendiente por fallo de resolución de nombre.
- Estado de la preparación del nodo: en progreso.
- Commit de referencia: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Actividades y resultados verificados

- Lectura completa de AGENTS.md, BITACORA.md, README.md y Fissal.hs.
- Lectura de las cuatro páginas del examen, la página de metadatos y todas las celdas no vacías del diccionario FORMAT_4.XLS. Se utilizaron lectores existentes; no se instalaron paquetes.
- Revisión de configuracion.md y avance.md de los cinco nodos: estaban vacíos.
- Confirmación de la ruta `/home/timoteo/Desktop/MD_Parcial`, rama `nodo-01` y árbol inicialmente limpio.
- HEAD coincide con la referencia local `origin/nodo-01` (0/0); no se pudo verificar el estado remoto actual.
- Fissal.hs no presenta diferencias respecto de HEAD ni del índice.
- Identificación documental de dependencias: base, bytestring, containers, deepseq y parallel; no se comprobó todavía su instalación.

### Comandos y evidencias

- `pwd`, `git rev-parse --show-toplevel`, `git branch --show-current`, `git status --short --branch`, `git rev-parse HEAD`.
- `git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}'`, `git rev-list --left-right --count 'HEAD...@{upstream}'`.
- `git diff --exit-code -- Fissal.hs`, `git diff --cached --exit-code -- Fissal.hs`.
- `GIT_TERMINAL_PROMPT=0 git -c credential.helper= ls-remote --heads origin`.
- Salidas completas de las verificaciones y registro de las lecturas en [evidencias/software/01_inspeccion_entorno.txt](evidencias/software/01_inspeccion_entorno.txt).

### Archivos generados o modificados

- `nodos/nodo_01/evidencias/software/01_inspeccion_entorno.txt`.
- `nodos/nodo_01/configuracion.md`.
- `nodos/nodo_01/avance.md`.
- `BITACORA.md` (registro 002, conservando los registros anteriores).

### Incidencias, dependencias y recomendaciones

- GitHub no pudo consultarse: `Could not resolve host: github.com`. No se modificó la red; queda pendiente reintentar desde un entorno con acceso disponible.
- `docs/protocolo_experimentos.md` aún no existe; su definición será necesaria antes de los experimentos distribuidos.
- Los metadatos declaran cobertura 2024–2026, mientras que la asignación del proyecto es 2019–2023. Se conserva esta observación documental para la futura validación de los datos; no se analizaron CSV.
- Para los demás nodos: distinguir referencias remotas locales de una consulta efectiva a GitHub; registrar cada verificación con su salida y no deducir herramientas instaladas a partir del README.
- No se probaron conexiones con otros nodos. No hubo cambios en el código, procesamiento de datasets, instalaciones, commits ni publicaciones.

### Siguiente actividad

Esperar confirmación del responsable. Etapa 2 propuesta: comprobar sistema operativo, CPU, núcleos, RAM y almacenamiento, y guardar evidencia en `evidencias/hardware/`.

## 19/12/2026, 14:33 (UTC-05:00) — Etapa 2: sistema operativo y hardware

- Responsable: Timoteo Quispe Merma.
- Estado de la actividad: completada, con alcance de recursos visibles desde Codex.
- Autorización: el responsable confirmó expresamente continuar con la etapa 2.
- Estado de la preparación del nodo: en progreso; herramientas pendientes.
- Commit de referencia: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Actividades y resultados verificados

- Revisión de instrucciones, bitácora y registros existentes del nodo; rama `nodo-01` conservada. Los cambios locales de la etapa 1 se mantuvieron.
- Arch Linux rolling; kernel Linux `7.3.7-arch1-1`, arquitectura x86_64.
- Intel Core i5-1135G7 @ 2.40 GHz, 1 socket, 4 núcleos físicos visibles, 8 procesadores lógicos online y disponibles en la afinidad del proceso.
- Topología corroborada mediante lscpu y sysfs. `nproc` y `nproc --all` devuelven 8.
- RAM utilizable: 7 985 033 216 bytes (7,437 GiB); disponible al medir con free: 1 862 283 264 bytes (1,734 GiB). MemTotal contrastado con `/proc/meminfo`.
- Swap total: 3 992 449 024 bytes; usada: 2 241 859 584 bytes al medir.
- NVMe WDC PC SN530 de 512 110 190 592 bytes. Proyecto en ext4, `/dev/nvme0n1p2`; disponibles 386 348 421 120 bytes (359,815 GiB), 19 % de ocupación.
- No se verificaron herramientas de la etapa 3, ni conectividad entre nodos.

### Comandos y evidencia

`cat /etc/os-release`, `uname -srmo`, `lscpu`, `lscpu -p=CPU,CORE,SOCKET,ONLINE`, `nproc`, `nproc --all`, `free --bytes --wide`, `free --human --wide`, `lsblk --bytes --nodeps --output NAME,TYPE,SIZE,ROTA,MODEL`, `df --block-size=1 --print-type -- . / /home/timoteo`, `df --human-readable --print-type -- . / /home/timoteo`, `systemd-detect-virt` y un bloque Python para contrastar sysfs, afinidad y meminfo. El bloque completo, los comandos de Git y todas las salidas constan en [evidencias/hardware/01_hardware.txt](evidencias/hardware/01_hardware.txt).

### Archivos generados o modificados

- `nodos/nodo_01/evidencias/hardware/01_hardware.txt` (nuevo).
- `nodos/nodo_01/configuracion.md` (características verificadas y alcance).
- `nodos/nodo_01/avance.md` (este registro).
- `BITACORA.md` (registro 003 y estado general).

### Incidencias, soluciones y recomendaciones

- `systemd-detect-virt` devuelve `container-other`: se documentan los recursos expuestos al contenedor de Codex, sin certificar inventario físico exterior. No es un fallo del comando.
- `memory.max` y `cpu.max` no están disponibles en la raíz visible de cgroup; no se puede concluir ausencia de límites. Afinidad y cpuset visible incluyen CPU 0–7.
- Arch Linux no declara versión numérica en os-release; registrar rolling y kernel evita inventar una versión.
- Para los otros nodos: contar pares únicos socket/núcleo y distinguirlos de hilos; registrar bytes y unidades; no sumar los resultados de df cuando apuntan al mismo dispositivo ni sumar zram a la capacidad del disco.
- La RAM disponible es una instantánea; antes de experimentos posteriores conviene volver a medirla y cerrar aplicaciones innecesarias. No se cerraron aplicaciones ni se alteró swap.
- La consulta remota de GitHub sigue pendiente por la incidencia de la etapa 1; no se reintentó ni modificó la red en esta etapa.
- Sin instalaciones, cambios administrativos, modificaciones de Fissal.hs, procesamiento de datasets, commits ni publicaciones.

### Siguiente actividad

Esperar confirmación de Timoteo antes de la etapa 3: versión y funcionamiento de GHC y dependencias de Fissal.hs, especialmente parallel y deepseq.

## 19/12/2026, 14:38 (UTC-05:00) — Etapa 3: GHC y dependencias

- Responsable: Timoteo Quispe Merma.
- Estado: completada; preparación general en progreso.
- Autorización: confirmación expresa del responsable para la etapa 3.
- Commit de referencia: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Actividades y resultados verificados

- GHC, ghc-pkg y runghc reportan 9.10.3; GHC instalado mediante GHCup. cabal-install reporta 3.16.1.0.
- Dependencias instaladas: base 4.20.2.0, bytestring 0.12.2.0, containers 0.7, deepseq 1.5.0.0 y parallel 3.3.0.0.
- Localizados los doce módulos importados por Fissal.hs, incluyendo Control.Parallel.Strategies en la base del almacén Cabal.
- Dos programas auxiliares compilaron y enlazaron con optimización y soporte multihilo; ambos pasaron con 1 y 8 capacidades RTS.
- Se comprobaron ByteString estricto y lazy, Map, Set, funciones de base, evaluación profunda de estructuras y el resultado `[1,4,9,16]` de parMap rdeepseq.
- Estadísticas RTS conservadas; estas pruebas no son mediciones del examen ni verifican aceleración.

### Comandos y evidencias

`ghc --version`, `ghc --numeric-version`, `ghc --print-libdir`, `ghc-pkg --version`, `runghc --version`, `ghc-pkg list`, `ghc-pkg check`, `ghc-pkg field PAQUETE version,exposed`, `ghc-pkg find-module MODULO` y las mismas consultas de parallel con `--package-db=/home/timoteo/.cabal/store/ghc-9.10.3-415c/package.db`.

Se usó `ghc -O2 -threaded -rtsopts -package bytestring -package containers -package deepseq -package parallel`, con `-outputdir` y `-o` bajo `/tmp/`, para cada fuente auxiliar. Después se ejecutaron los binarios con argumento `1` o `8` y `+RTS -N1 -s -RTS` o `+RTS -N8 -s -RTS`, respectivamente. También se probó la compilación aislada con `-package-env -`. Comandos completos y salidas en:

- [02_ghc_paquetes.txt](evidencias/software/02_ghc_paquetes.txt).
- [04_pruebas_ghc.txt](evidencias/software/04_pruebas_ghc.txt).

### Archivos generados o modificados

- Evidencias nuevas: los dos archivos de texto anteriores y las fuentes `evidencias/software/03_prueba_dependencias.hs` y `evidencias/software/03_prueba_parallel.hs`.
- Actualizados: `nodos/nodo_01/configuracion.md`, este avance y `BITACORA.md` (registro 004).
- Binarios e intermediarios auxiliares en `/tmp/md_parcial_ghc_etapa3_bgs4lwh3/`; no se incorporan al proyecto.

### Incidencias, soluciones y recomendaciones

- El entorno predeterminado de GHC expone base, monad-par y parallel, y oculta bytestring, containers y deepseq. Las primeras compilaciones fallaron por paquetes ocultos. La solución comprobada fue añadir opciones `-package` por invocación, sin editar el entorno ni instalar paquetes.
- La consulta inicial de ghc-pkg no incluía la base de Cabal y no encontraba parallel. Al revisar el entorno y consultar la base correcta se confirmó que parallel 3.3.0.0 ya estaba instalado. No tratar el primer resultado como evidencia de ausencia global ni reinstalarlo.
- `-package-env -` permite probar paquetes globales, pero no incorpora por sí solo el almacén Cabal donde está parallel.
- `ghc-pkg check`: código 0 con advertencia por un include-dir inexistente de directory 1.3.8.5. No bloqueó las pruebas; se conserva sin reparaciones.
- Las pruebas de parallel generaron cuatro sparks con cero convertidos en cada ejecución; una prueba tan pequeña no acredita aceleración ni ejecución concurrente efectiva.
- Para otros nodos: verificar el GHC activo, sus bases y entorno de paquetes; no copiar rutas del almacén Cabal de este equipo. Conservar las fuentes auxiliares y las salidas, y no confundir versiones consultadas con herramientas ejecutadas funcionalmente (runghc solo se consultó por versión).
- Se mantuvieron los cambios previos. Fissal.hs sigue intacto y no se compiló ni ejecutó; no se procesaron datasets, realizaron instalaciones, cambios administrativos, commits ni publicaciones. La consulta GitHub continúa pendiente desde la etapa 1.

### Siguiente actividad

Esperar confirmación de Timoteo antes de revisar Tailscale y OpenSSH/SCP. La conectividad con otros nodos permanece sin verificar.

## 19/12/2026, 14:42 (UTC-05:00) — Protocolo obligatorio y capturas pendientes

- Responsable: Timoteo Quispe Merma, coordinador.
- Estado de la actualización documental: completada.
- Estado de las capturas de etapas 1 a 3: pendiente; no hay capturas realizadas ni confirmadas.
- Verificación del inventario: recorrido de `nodos/nodo_01/evidencias/` con `Path.rglob`, comprobando extensiones PNG sin distinguir mayúsculas/minúsculas: **0 archivos PNG**. Existen los cuatro TXT enlazados abajo y las dos fuentes Haskell auxiliares.
- Cambio realizado: sección 10 de AGENTS.md actualizada con el protocolo obligatorio para los cinco nodos, confirmación del integrante, comprobación del archivo y registro de figura/interpretación en avance.md.
- Las comprobaciones técnicas anteriores y sus TXT se conservan; su documentación visual está pendiente. No se generaron imágenes ni se repitieron mediciones para esta actualización.

### Fuentes textuales ya existentes

- T1: [Inspección de ruta y Git](evidencias/software/01_inspeccion_entorno.txt).
- T2: [Sistema operativo y hardware](evidencias/hardware/01_hardware.txt).
- T3: [GHC y consultas de paquetes](evidencias/software/02_ghc_paquetes.txt).
- T4: [Pruebas funcionales, diagnóstico y estadísticas RTS](evidencias/software/04_pruebas_ghc.txt).

### Inventario de capturas por obtener

Todas las rutas de la tabla son relativas a la raíz del repositorio. Todos los PNG indicados están **pendientes y no existen** a la fecha de este registro. Los títulos son propuestas para el informe; las interpretaciones se basan en los TXT, no en imágenes inexistentes.

| Actividad respaldada y TXT | Ruta PNG exacta prevista | Título sugerido de la figura | Interpretación del resultado documentado |
|---|---|---|---|
| Etapa 1: ubicación y Git (T1) | `nodos/nodo_01/evidencias/software/01_entorno_git.png` | Ubicación y rama de trabajo del nodo 01 | La raíz es MD_Parcial y la rama nodo-01; la referencia remota local no acredita sincronización actual con GitHub. |
| Etapa 2: sistema y entorno de ejecución (T2) | `nodos/nodo_01/evidencias/hardware/01_sistema_operativo.png` | Sistema operativo y entorno de inspección del nodo 01 | Arch Linux rolling, kernel 7.3.7-arch1-1; Codex reporta container-other y los resultados tienen ese alcance. |
| Etapa 2: CPU y topología (T2) | `nodos/nodo_01/evidencias/hardware/02_procesador_nucleos.png` | Procesador y núcleos disponibles del nodo 01 | i5-1135G7, 4 núcleos físicos visibles y 8 lógicos; topología contrastada con sysfs. |
| Etapa 2: RAM y swap (T2) | `nodos/nodo_01/evidencias/hardware/03_memoria_swap.png` | Memoria RAM y swap del nodo 01 | 7,437 GiB de RAM utilizable; la memoria disponible y el uso de swap son valores de la instantánea registrada. |
| Etapa 2: almacenamiento (T2) | `nodos/nodo_01/evidencias/hardware/04_almacenamiento.png` | Unidad NVMe y espacio disponible para el proyecto | NVMe de 512,110 GB; 359,815 GiB disponibles al medir; no sumar rutas del mismo sistema de archivos. |
| Etapa 3: versiones de herramientas (T3 y T4) | `nodos/nodo_01/evidencias/software/02_version_ghc.png` | Versiones de GHC y herramientas de Haskell | GHC, ghc-pkg y runghc reportan 9.10.3; cabal-install reporta 3.16.1.0. |
| Etapa 3: dependencias disponibles (T3 y T4) | `nodos/nodo_01/evidencias/software/03_dependencias.png` | Dependencias Haskell del nodo 01 | base, bytestring, containers y deepseq están en la base global; parallel 3.3.0.0 se localizó en el almacén Cabal. |
| Etapa 3: compilación correcta de pruebas (T4) | `nodos/nodo_01/evidencias/software/04_compilacion_pruebas.png` | Compilación con exposición explícita de paquetes | Las opciones -package resuelven los paquetes ocultos sin instalaciones ni cambios persistentes. |
| Etapa 3: prueba de dependencias con N1 (T4) | `nodos/nodo_01/evidencias/software/05_prueba_dependencias_n1.png` | Verificación de dependencias con una capacidad RTS | La prueba pasó y deepseq detectó el error interior esperado; conservar también las estadísticas RTS completas en TXT. |
| Etapa 3: prueba de dependencias multihilo (T4) | `nodos/nodo_01/evidencias/software/06_prueba_dependencias_multihilo.png` | Verificación de dependencias con ocho capacidades RTS | La prueba pasó con N8; es una prueba funcional, no una medición de aceleración. |
| Etapa 3: prueba de parallel con N1 (T4) | `nodos/nodo_01/evidencias/software/07_prueba_parallel_n1.png` | Funcionamiento de parMap rdeepseq con una capacidad RTS | El resultado coincidió con el esperado; cuatro sparks y cero convertidos en esta prueba pequeña. |
| Etapa 3: prueba de parallel multihilo (T4) | `nodos/nodo_01/evidencias/software/08_prueba_parallel_multihilo.png` | Funcionamiento de parMap rdeepseq con ocho capacidades RTS | El resultado coincidió con el esperado con N8; no acredita aceleración ni ejecución concurrente efectiva. |

### Procedimiento pendiente para obtenerlas

Después de la confirmación de Timoteo, guiar una captura a la vez: indicar actividad, comando exacto, resultado a observar, momento de captura y ruta PNG. Esperar su confirmación y verificar el archivo antes de continuar. Los nombres multihilo mantienen la misma convención entre nodos aunque el número de capacidades sea distinto en cada equipo.

Se puede mostrar el TXT original identificándolo claramente como registro de una ejecución anterior. Para las figuras de pruebas, seleccionar las compilaciones y ejecuciones correctas con paquetes explícitos; no incluir los intentos fallidos transitorios. No borrar esos intentos de los registros de diagnóstico ni alterar los resultados. Si no cabe una salida legible en una imagen, especificar antes de capturar los nombres con sufijos _01, _02, etc. y registrar cada archivo.

Si se vuelve a ejecutar un comando, guardar la nueva salida y fecha en un TXT distinto: no presentar los valores variables de RAM, espacio o estadísticas como si fueran los de la ejecución anterior. Para una captura actual de Git, mostrar su estado real con los cambios documentales, sin intentar reproducir artificialmente el árbol inicialmente limpio.

No hay capturas de Tailscale, OpenSSH/SCP ni conectividad entre nodos porque esas verificaciones todavía no se han realizado. No hay capturas de preguntas del examen ni de procesamiento de datasets.

### Archivos modificados y verificación

`AGENTS.md` (solo sección 10), este avance y `BITACORA.md` (registro 005). No se modificaron las evidencias originales, configuracion.md ni Fissal.hs. Sin instalaciones, commits ni publicaciones. Comprobaciones de cierre: `git diff --check` y diferencias de Fissal.hs respecto de HEAD y del índice.

### Siguiente actividad

Esperar confirmación de Timoteo. No continuar con la configuración ni iniciar las capturas hasta recibirla.

## 19/12/2026, 14:48 (UTC-05:00) — Captura del entorno Git verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 1, ubicación del proyecto, rama y estado local de Git.
- Estado: completada; guardado confirmado por Timoteo y archivo verificado por el asistente.
- Captura: [evidencias/software/01_entorno_git.png](evidencias/software/01_entorno_git.png).
- Salida textual original de esta ejecución: [evidencias/software/05_captura_entorno_git.txt](evidencias/software/05_captura_entorno_git.txt).
- Título sugerido de figura: **Ubicación y rama de trabajo del nodo 01**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 14:46:35 (UTC-05:00).
- Commit mostrado: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

Se comprobó la existencia del PNG (93 688 bytes), su formato real PNG RGB y sus dimensiones de 751 × 539 píxeles. Se abrió e inspeccionó: el comando y la salida son legibles, sin errores visibles ni credenciales. El TXT existe (640 bytes) y coincide con los resultados mostrados: fecha, ruta `/home/timoteo/Desktop/MD_Parcial`, rama `nodo-01`, estado con documentos modificados y evidencias nuevas, y commit actual.

La figura respalda la ubicación y la rama correctas, con cambios locales todavía sin commit. La referencia `origin/nodo-01` mostrada es local y no acredita sincronización actual con GitHub. La captura corresponde a una ejecución nueva; no pretende mostrar el árbol limpio de la inspección inicial.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  pwd
  git branch --show-current
  git status --short --branch
  git rev-parse HEAD
} 2>&1 | tee nodos/nodo_01/evidencias/software/05_captura_entorno_git.txt
```

Para comprobar los archivos se utilizaron `ls -l`, `file`, `cat` e inspección visual del PNG. Se actualizó este avance y se añadió el registro 006 de BITACORA.md. No se alteraron el PNG ni su TXT, ni Fissal.hs. Sin commits ni publicaciones.

### Estado actual y siguiente captura

**1 de las 12 capturas planificadas verificada; 11 pendientes.** Este registro actualiza el inventario histórico de las 14:42 sin borrar su estado original.

Siguiente actividad autorizada: guiar la captura de sistema operativo y entorno de ejecución, con PNG previsto `nodos/nodo_01/evidencias/hardware/01_sistema_operativo.png` y nuevo TXT `nodos/nodo_01/evidencias/hardware/02_captura_sistema_operativo.txt`. No existen resultados ni captura de esta nueva ejecución todavía. Si se ejecuta desde la terminal del integrante, el detector de virtualización puede diferir de `container-other` observado dentro de Codex; registrar el resultado real, sin forzar coincidencia. Esperar confirmación de guardado antes de verificarla o pasar a la siguiente.

## 19/12/2026, 14:50 (UTC-05:00) — Captura del sistema operativo verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 2, sistema operativo y entorno de ejecución desde la terminal del integrante.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados por el asistente.
- Captura: [evidencias/hardware/01_sistema_operativo.png](evidencias/hardware/01_sistema_operativo.png).
- TXT original: [evidencias/hardware/02_captura_sistema_operativo.txt](evidencias/hardware/02_captura_sistema_operativo.txt).
- Título sugerido de figura: **Sistema operativo y entorno de ejecución del nodo 01**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 14:49:20 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

Se comprobó el formato PNG RGB, tamaño de 77 929 bytes y dimensiones de 805 × 468 píxeles. Se abrió la imagen y se revisó el TXT (450 bytes): el comando y toda su salida son legibles y coinciden. Resultados: Arch Linux, BUILD_ID rolling, Linux 7.3.7-arch1-1, arquitectura x86_64 y detector de virtualización `none`. Sin errores visibles ni credenciales.

`none` indica que el detector no identificó virtualización en esa terminal; no es un error de configuración ni certifica por sí solo la ausencia de cualquier virtualización. Se distingue del resultado `container-other` obtenido por el asistente dentro de Codex; ambos registros se conservan con su contexto.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  cat /etc/os-release
  uname -srmo
  systemd-detect-virt
} 2>&1 | tee nodos/nodo_01/evidencias/hardware/02_captura_sistema_operativo.txt
```

### Incidencia y solución

La captura estaba inicialmente en `nodos/nodo_01/evidencias/software/01_sistema_operativo.png`, mientras que el TXT ya estaba en hardware. Se inspeccionó el PNG y se trasladó a la ruta prevista en hardware, comprobando antes que no existiera un archivo destino y que el SHA-256 no cambiara. No se regeneró ni editó la imagen y no se sobrescribió ningún archivo. Comprobaciones mediante `ls -l`, `file`, `cat`, inspección visual y Python (Path.rename y hashlib).

Se actualizaron este avance, configuracion.md (contexto de la medición desde la terminal) y BITACORA.md (registro 007). Sin cambios en Fissal.hs, instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**2 de las 12 capturas planificadas verificadas; 10 pendientes.** Los inventarios de las entradas anteriores se conservan como registros históricos.

Siguiente captura: procesador y núcleos, PNG `nodos/nodo_01/evidencias/hardware/02_procesador_nucleos.png` y nuevo TXT `nodos/nodo_01/evidencias/hardware/03_captura_procesador_nucleos.txt`. Todavía pendiente de ejecución y guardado por el integrante. Esperar confirmación antes de verificarla o pasar a la siguiente.

## 19/12/2026, 14:52 (UTC-05:00) — Captura del procesador y núcleos verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 2, identificación del procesador y topología de CPU.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/hardware/02_procesador_nucleos.png](evidencias/hardware/02_procesador_nucleos.png).
- TXT original: [evidencias/hardware/03_captura_procesador_nucleos.txt](evidencias/hardware/03_captura_procesador_nucleos.txt).
- Título sugerido de figura: **Procesador y núcleos disponibles del nodo 01**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 14:51:37 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

El PNG existe en la ruta prevista: RGB, 903 × 603 píxeles, 85 029 bytes. El TXT existe y contiene 896 bytes. Se abrió la imagen y se cotejó con el texto: comando y resultados completos del resumen son legibles, sin errores visibles ni credenciales.

Se confirma arquitectura x86_64, Intel Core i5-1135G7 @ 2.40 GHz, un socket, cuatro núcleos por socket y dos hilos por núcleo: cuatro núcleos físicos y ocho procesadores lógicos. Las CPU 0–7 están online. `nproc` y `nproc --all` devuelven 8. El máximo de frecuencia reportado es 4200 MHz; no representa una frecuencia sostenida ni una medición de rendimiento.

La captura contiene las primeras 17 líneas de lscpu y las salidas de nproc, tal como indica el comando. Complementa la comprobación de topología completa y sysfs ya conservada en `evidencias/hardware/01_hardware.txt`; no se presenta como una salida completa de lscpu.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  LC_ALL=C lscpu | head -n 17
  nproc
  nproc --all
} 2>&1 | tee nodos/nodo_01/evidencias/hardware/03_captura_procesador_nucleos.txt
```

Comprobaciones del asistente: `ls -l`, `file`, `cat`, inspección visual del PNG y revisión de rama/estado de Git. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 008); no se modificaron el PNG, su TXT ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**3 de las 12 capturas planificadas verificadas; 9 pendientes.** Se mantienen los registros históricos anteriores.

Siguiente captura: RAM y swap; PNG previsto `nodos/nodo_01/evidencias/hardware/03_memoria_swap.png` y nuevo TXT `nodos/nodo_01/evidencias/hardware/04_captura_memoria_swap.txt`. Pendiente de ejecución y guardado por Timoteo. Los valores disponibles y usados pueden diferir de la instantánea anterior; registrar los nuevos valores con su fecha. Esperar confirmación de guardado antes de avanzar.

## 19/12/2026, 14:54 (UTC-05:00) — Captura de RAM y swap verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 2, memoria RAM y swap del nodo 01.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/hardware/03_memoria_swap.png](evidencias/hardware/03_memoria_swap.png).
- TXT original: [evidencias/hardware/04_captura_memoria_swap.txt](evidencias/hardware/04_captura_memoria_swap.txt).
- Título sugerido de figura: **Memoria RAM y swap del nodo 01**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 14:53:48 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente en la ruta prevista: RGB, 969 × 307 píxeles, 53 320 bytes. TXT existente de 488 bytes. Se inspeccionó la imagen y se cotejó con el texto: comando y ambas tablas completos, legibles y coincidentes, sin columnas recortadas, errores visibles ni credenciales.

Resultados de la tabla en bytes:

| Recurso | Total | Usado | Libre | Disponible |
|---|---|---|---|---|
| RAM | 7 985 033 216 | 6 643 519 488 | 333 447 168 | 1 341 513 728 |
| Swap | 3 992 449 024 | 2 297 020 416 | 1 695 428 608 | No aplica |

La tabla humana muestra 7,4 GiB de RAM total y 1,2 GiB disponible, con 3,7 GiB de swap total y 2,1 GiB usada. La RAM disponible incluye memoria recuperable; no equivale a la columna libre. Los valores usados y disponibles corresponden a esta nueva instantánea y no sustituyen la medición histórica de 01_hardware.txt. El uso de swap por sí solo no demuestra que una ejecución del examen esté limitada por memoria; todavía no se han realizado esos experimentos.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  LC_ALL=C free --bytes --wide
  LC_ALL=C free --human --wide
} 2>&1 | tee nodos/nodo_01/evidencias/hardware/04_captura_memoria_swap.txt
```

Comprobaciones del asistente: `ls -l`, `file`, `cat`, inspección visual del PNG y revisión de rama/estado de Git. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 009). No se modificaron el PNG, su TXT ni Fissal.hs; sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**4 de las 12 capturas planificadas verificadas; 8 pendientes.** Los estados anteriores se conservan como registros históricos.

Siguiente captura: almacenamiento y espacio disponible; PNG previsto `nodos/nodo_01/evidencias/hardware/04_almacenamiento.png` y nuevo TXT `nodos/nodo_01/evidencias/hardware/05_captura_almacenamiento.txt`. Pendiente de ejecución y guardado por Timoteo. Registrar la fecha y el espacio realmente disponible en esa ejecución, sin sumar zram a la capacidad del disco. Esperar confirmación de guardado antes de avanzar.

## 19/12/2026, 14:56 (UTC-05:00) — Captura de almacenamiento verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 2, unidad de almacenamiento y espacio disponible del proyecto.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/hardware/04_almacenamiento.png](evidencias/hardware/04_almacenamiento.png).
- TXT original: [evidencias/hardware/05_captura_almacenamiento.txt](evidencias/hardware/05_captura_almacenamiento.txt).
- Título sugerido de figura: **Unidad NVMe y espacio disponible para el proyecto**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 14:55:51 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente en la ruta prevista: RGB, 822 × 342 píxeles, 69 396 bytes. TXT existente de 395 bytes. La inspección visual y el cotejo con el TXT confirman comando y salida completos y legibles, sin errores visibles ni credenciales.

- Unidad física visible: nvme0n1, WDC PC SN530 SDBPNPZ-512G-1006, no rotativa; 512 110 190 592 bytes (512,110 GB).
- Sistema de archivos del proyecto: /dev/nvme0n1p2, ext4, montado en `/` desde la terminal del integrante.
- Tamaño del sistema de archivos: 500 807 262 208 bytes; usado: 88 953 823 232 bytes; disponible: 386 338 598 912 bytes; ocupación reportada: 19 %.
- La tabla humana muestra 467 GiB de tamaño, 83 GiB usados y 360 GiB disponibles, con redondeo.
- zram0 (3 992 453 120 bytes de capacidad lógica) es memoria comprimida y no se suma al disco físico.

La figura distingue capacidad de la unidad, tamaño del sistema de archivos y espacio disponible para el proyecto. Es una instantánea nueva: la disponibilidad puede variar, y no se reemplazan los datos iniciales de 01_hardware.txt. La ruta de montaje mostrada desde la terminal es `/`; la inspección de Codex mostraba una ruta del proyecto en su entorno. Ambas identifican el mismo dispositivo ext4, sin implicar volúmenes adicionales.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  LC_ALL=C lsblk --bytes --nodeps --output NAME,TYPE,SIZE,ROTA,MODEL
  LC_ALL=C df --block-size=1 --print-type -- .
  LC_ALL=C df --human-readable --print-type -- .
} 2>&1 | tee nodos/nodo_01/evidencias/hardware/05_captura_almacenamiento.txt
```

Comprobaciones del asistente: `ls -l`, `file`, `cat`, inspección visual del PNG y revisión de rama/estado de Git. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 010), conservando PNG y TXT sin cambios. Fissal.hs permanece intacto; sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**5 de las 12 capturas planificadas verificadas; 7 pendientes.** Las cuatro capturas de hardware previstas están verificadas; las entradas anteriores se conservan como historial.

Siguiente captura: versiones de GHC y herramientas Haskell; PNG previsto `nodos/nodo_01/evidencias/software/02_version_ghc.png` y nuevo TXT `nodos/nodo_01/evidencias/software/06_captura_version_ghc.txt`. Pendiente de ejecución y guardado por el integrante. Esperar confirmación antes de verificarla y avanzar.

## 19/12/2026, 14:58 (UTC-05:00) — Captura de versiones de Haskell verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 3, identificación de versiones de GHC y herramientas Haskell.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/software/02_version_ghc.png](evidencias/software/02_version_ghc.png).
- TXT original: [evidencias/software/06_captura_version_ghc.txt](evidencias/software/06_captura_version_ghc.txt).
- Título sugerido de figura: **Versiones de GHC y herramientas de Haskell**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 14:57:42 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente en la ruta prevista: RGB, 757 × 364 píxeles, 57 782 bytes. TXT existente de 263 bytes. Se abrió la imagen y se cotejó con el TXT: comando y salida completos, legibles y coincidentes; sin errores visibles ni credenciales.

GHC se localiza en `/home/timoteo/.ghcup/bin/ghc`. GHC, ghc-pkg y runghc reportan 9.10.3. cabal-install reporta 3.16.1.0, compilado con Cabal 3.16.1.0. La figura identifica las herramientas activas desde la terminal del integrante; la consulta de versiones no sustituye las pruebas funcionales de compilación y ejecución conservadas en 04_pruebas_ghc.txt.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  command -v ghc
  ghc --version
  ghc-pkg --version
  runghc --version
  cabal --version
} 2>&1 | tee nodos/nodo_01/evidencias/software/06_captura_version_ghc.txt
```

Comprobaciones del asistente: `ls -l`, `file`, `cat`, inspección visual del PNG y revisión de rama/estado de Git. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 011); se conservaron el PNG y su TXT. Sin modificaciones de Fissal.hs, instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**6 de las 12 capturas planificadas verificadas; 6 pendientes.** Se conservan los estados históricos anteriores.

Siguiente captura: dependencias de Fissal.hs, PNG previsto `nodos/nodo_01/evidencias/software/03_dependencias.png` y nuevo TXT `nodos/nodo_01/evidencias/software/07_captura_dependencias.txt`. Consultar parallel en su base Cabal explícita para no repetir el falso diagnóstico de ausencia de la primera consulta global. Esta nueva captura aún está pendiente de ejecución y guardado por el integrante; esperar su confirmación antes de avanzar.

## 19/12/2026, 15:00 (UTC-05:00) — Captura de dependencias verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 3, versiones disponibles de las dependencias de Fissal.hs.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/software/03_dependencias.png](evidencias/software/03_dependencias.png).
- TXT original: [evidencias/software/07_captura_dependencias.txt](evidencias/software/07_captura_dependencias.txt).
- Título sugerido de figura: **Dependencias Haskell del nodo 01**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 14:59:23 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente: RGB, 969 × 343 píxeles, 52 074 bytes. TXT existente de 108 bytes. La imagen se abrió y se cotejó con el TXT: comando y salida completos, legibles y coincidentes, sin errores visibles ni credenciales.

Se confirman base 4.20.2.0, bytestring 0.12.2.0, containers 0.7, deepseq 1.5.0.0 y parallel 3.3.0.0. parallel se consultó explícitamente en `/home/timoteo/.cabal/store/ghc-9.10.3-415c/package.db`, evitando confundir su ausencia en la consulta global con falta de instalación. La figura documenta versiones instaladas; la exposición de paquetes y su funcionamiento se acreditan con las pruebas auxiliares de compilación y ejecución, no con esta consulta sola.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  ghc-pkg latest base
  ghc-pkg latest bytestring
  ghc-pkg latest containers
  ghc-pkg latest deepseq
  ghc-pkg --package-db=/home/timoteo/.cabal/store/ghc-9.10.3-415c/package.db latest parallel
} 2>&1 | tee nodos/nodo_01/evidencias/software/07_captura_dependencias.txt
```

Comprobaciones del asistente: `ls -l`, `file`, `cat`, inspección visual del PNG y revisión de rama/estado de Git. También se leyeron las dos fuentes auxiliares para preparar el siguiente comando. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 012); no se alteraron las evidencias ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**7 de las 12 capturas planificadas verificadas; 5 pendientes.** Se mantienen los registros históricos.

Siguiente captura: compilación de `03_prueba_dependencias.hs` y `03_prueba_parallel.hs` con paquetes explícitos, optimización y soporte multihilo. PNG previsto `nodos/nodo_01/evidencias/software/04_compilacion_pruebas.png`, nuevo TXT `nodos/nodo_01/evidencias/software/08_captura_compilacion_pruebas.txt`. Los binarios se guardarán en una carpeta única creada con mktemp bajo `/tmp/`, cuya ruta quedará impresa en el TXT para las siguientes ejecuciones. No se compilará Fissal.hs ni se ejecutarán todavía las pruebas de las siguientes capturas. Esta nueva compilación y su captura siguen pendientes; esperar confirmación de guardado antes de avanzar.

## 19/12/2026, 15:02 (UTC-05:00) — Captura de compilación de pruebas verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 3, compilación y enlace de las dos pruebas auxiliares con dependencias explícitas.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/software/04_compilacion_pruebas.png](evidencias/software/04_compilacion_pruebas.png).
- TXT original: [evidencias/software/08_captura_compilacion_pruebas.txt](evidencias/software/08_captura_compilacion_pruebas.txt).
- Título sugerido de figura: **Compilación con exposición explícita de paquetes**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 15:01:19 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente: RGB, 991 × 627 píxeles, 143 296 bytes. TXT existente de 749 bytes. Se inspeccionó el PNG y se cotejó con el texto: comandos y resultados legibles y completos, con líneas largas ajustadas a la terminal; sin errores visibles ni credenciales.

Se observan las etapas Compiling y Linking de ambas fuentes, con carga del entorno predeterminado de GHC, y el cierre «Compilación de ambas pruebas: OK». Las opciones -package exponen bytestring, containers, deepseq y parallel sin cambiar la configuración persistente. Se compilaron únicamente las fuentes auxiliares, con -O2, -threaded y -rtsopts.

Carpeta temporal realmente generada: `/tmp/md_parcial_capturas_ghc_QklGBS/`. Se comprobó con `ls -l` y `file` que existen ambos ejecutables ELF x86-64 con permiso de ejecución:

- `prueba_dependencias`: 2 799 368 bytes.
- `prueba_parallel`: 1 514 536 bytes.

Esta figura acredita compilación y enlace, no ejecución de los binarios ni rendimiento. El asistente no ejecutó los nuevos binarios en esta verificación. Los artefactos son temporales y pueden desaparecer al reiniciar o limpiar /tmp; las fuentes y el registro de compilación permanecen en el proyecto.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  pruebas_dir=$(mktemp -d /tmp/md_parcial_capturas_ghc_XXXXXX) &&
  printf 'Directorio temporal: %s\n' "$pruebas_dir" &&
  ghc -O2 -threaded -rtsopts \
    -package bytestring -package containers -package deepseq -package parallel \
    -outputdir "$pruebas_dir/dependencias" \
    -o "$pruebas_dir/prueba_dependencias" \
    nodos/nodo_01/evidencias/software/03_prueba_dependencias.hs &&
  ghc -O2 -threaded -rtsopts \
    -package bytestring -package containers -package deepseq -package parallel \
    -outputdir "$pruebas_dir/parallel" \
    -o "$pruebas_dir/prueba_parallel" \
    nodos/nodo_01/evidencias/software/03_prueba_parallel.hs &&
  printf 'Compilación de ambas pruebas: OK\n'
} 2>&1 | tee nodos/nodo_01/evidencias/software/08_captura_compilacion_pruebas.txt
```

Comprobaciones del asistente: `ls -l`, `file`, `cat`, inspección visual del PNG y revisión de rama/estado de Git. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 013), sin alterar evidencias ni fuentes. Fissal.hs intacto; sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**8 de las 12 capturas planificadas verificadas; 4 pendientes.** Se conservan los estados históricos anteriores.

Siguiente captura: ejecución de `/tmp/md_parcial_capturas_ghc_QklGBS/prueba_dependencias` con argumento 1 y `+RTS -N1 -s -RTS`. PNG previsto `nodos/nodo_01/evidencias/software/05_prueba_dependencias_n1.png` y nuevo TXT `nodos/nodo_01/evidencias/software/09_captura_prueba_dependencias_n1.txt`. Conservar toda la salida RTS original; prueba funcional, no medición del examen. Esta nueva ejecución y captura están pendientes de realización por Timoteo. Esperar confirmación de guardado antes de avanzar.

## 19/12/2026, 15:04 (UTC-05:00) — Captura de prueba de dependencias con N1 verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 3, ejecución funcional de las dependencias con una capacidad RTS.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/software/05_prueba_dependencias_n1.png](evidencias/software/05_prueba_dependencias_n1.png).
- TXT original: [evidencias/software/09_captura_prueba_dependencias_n1.txt](evidencias/software/09_captura_prueba_dependencias_n1.txt).
- Título sugerido de figura: **Verificación de dependencias con una capacidad RTS**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 15:03:36 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente: RGB, 880 × 711 píxeles, 117 265 bytes. TXT existente de 1 078 bytes. Se inspeccionó la imagen y se cotejó con el texto: comando, mensajes funcionales y estadísticas RTS completos y legibles, sin errores visibles ni credenciales.

Se muestran «deepseq: evaluacion profunda comprobada», «Capacidades RTS: 1» y «OK: base, bytestring, containers y deepseq». El RTS confirma using -N1. La prueba auxiliar valida operaciones de las dependencias y evaluación profunda, incluida la detección controlada de la excepción interior prevista por su fuente; no se trata de un fallo de ejecución.

Estadísticas originales de esta prueba: 118 560 bytes asignados en heap, 55 944 bytes de maximum residency, 6 MiB de memoria total en uso y Total elapsed de 0,001 s según el redondeo del RTS. Cero sparks; esta prueba no usa parMap. El TXT conserva todas las demás líneas y no se ha reemplazado por un resumen. Son datos de una prueba funcional mínima, no mediciones del examen ni evidencia de aceleración.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  /tmp/md_parcial_capturas_ghc_QklGBS/prueba_dependencias 1 +RTS -N1 -s -RTS
} 2>&1 | tee nodos/nodo_01/evidencias/software/09_captura_prueba_dependencias_n1.txt
```

Comprobaciones del asistente: `ls -l`, `file`, `cat`, inspección visual del PNG, revisión de rama/estado de Git y `test -x` del binario para la siguiente captura. No se repitió la ejecución. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 014); no se modificaron evidencias ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**9 de las 12 capturas planificadas verificadas; 3 pendientes.** Se conservan los registros históricos anteriores.

Siguiente captura: el mismo binario prueba_dependencias, ahora con argumento 8 y `+RTS -N8 -s -RTS`. PNG previsto `nodos/nodo_01/evidencias/software/06_prueba_dependencias_multihilo.png` y nuevo TXT `nodos/nodo_01/evidencias/software/10_captura_prueba_dependencias_multihilo.txt`. Esta nueva ejecución y captura aún están pendientes; esperar confirmación de guardado antes de avanzar.

## 19/12/2026, 15:06 (UTC-05:00) — Captura de prueba de dependencias con N8 verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 3, ejecución funcional de dependencias con ocho capacidades RTS.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/software/06_prueba_dependencias_multihilo.png](evidencias/software/06_prueba_dependencias_multihilo.png).
- TXT original: [evidencias/software/10_captura_prueba_dependencias_multihilo.txt](evidencias/software/10_captura_prueba_dependencias_multihilo.txt).
- Título sugerido de figura: **Verificación de dependencias con ocho capacidades RTS**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 15:05:33 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente: RGB, 930 × 710 píxeles, 120 013 bytes. TXT existente de 1 082 bytes. Se abrió la imagen y se cotejó con el texto: comando, mensajes y estadísticas RTS completos y legibles, sin errores visibles ni credenciales.

Se confirman los mensajes «deepseq: evaluacion profunda comprobada», «Capacidades RTS: 8» y «OK: base, bytestring, containers y deepseq». El RTS indica using -N8. Esto verifica las operaciones y evaluación profunda del programa auxiliar con ocho capacidades configuradas; no implica que su trabajo se haya distribuido en paralelo, pues esta fuente no utiliza parMap.

Datos originales: 207 152 bytes asignados en heap, 122 896 bytes de maximum residency, 41 MiB de memoria total en uso, cero sparks y Total elapsed de 0,002 s según el redondeo del RTS. Todas las demás estadísticas permanecen en el TXT. Esta prueba mínima no es una medición del examen y no se utiliza para calcular aceleración respecto de N1.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  /tmp/md_parcial_capturas_ghc_QklGBS/prueba_dependencias 8 +RTS -N8 -s -RTS
} 2>&1 | tee nodos/nodo_01/evidencias/software/10_captura_prueba_dependencias_multihilo.txt
```

Comprobaciones del asistente: ls -l, file, cat, inspección visual del PNG, revisión de rama/estado de Git y test -x del binario prueba_parallel para la siguiente captura. No se ejecutaron pruebas adicionales. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 015), sin alterar evidencias ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**10 de las 12 capturas planificadas verificadas; 2 pendientes.** Se mantienen los registros históricos anteriores.

Siguiente captura: `/tmp/md_parcial_capturas_ghc_QklGBS/prueba_parallel` con argumento 1 y `+RTS -N1 -s -RTS`. PNG previsto `nodos/nodo_01/evidencias/software/07_prueba_parallel_n1.png`, nuevo TXT `nodos/nodo_01/evidencias/software/11_captura_prueba_parallel_n1.txt`. El programa comprueba internamente el resultado de parMap rdeepseq; esta nueva ejecución y captura siguen pendientes de realización por Timoteo. Esperar confirmación de guardado antes de avanzar.

## 19/12/2026, 15:08 (UTC-05:00) — Captura de prueba de parallel con N1 verificada

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 3, funcionamiento de parMap rdeepseq con una capacidad RTS.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/software/07_prueba_parallel_n1.png](evidencias/software/07_prueba_parallel_n1.png).
- TXT original: [evidencias/software/11_captura_prueba_parallel_n1.txt](evidencias/software/11_captura_prueba_parallel_n1.txt).
- Título sugerido de figura: **Funcionamiento de parMap rdeepseq con una capacidad RTS**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 15:07:26 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación

PNG existente: RGB, 844 × 676 píxeles, 112 110 bytes. TXT existente de 1 019 bytes. Se inspeccionó el PNG y se cotejó con el TXT: comando, mensaje funcional y estadísticas RTS completos, legibles y coincidentes, sin errores visibles ni credenciales.

Se confirma «OK: parallel y deepseq; capacidades RTS: 1» y using -N1. La fuente auxiliar comprueba internamente que parMap rdeepseq devuelve `[1,4,9,16]`. El mensaje OK acredita que esa comprobación se cumplió; el vector no se imprime en la salida.

El RTS registra cuatro sparks: cero converted y cuatro fizzled; no hubo overflow, dud ni GC'd. Esto no indica fallo de la prueba y no acredita trabajo paralelo efectivo. Estadísticas originales adicionales: 108 528 bytes asignados en heap, 55 864 bytes de maximum residency, 6 MiB de memoria total en uso y Total elapsed de 0,001 s según el redondeo del RTS. El TXT conserva la salida completa. Es una prueba funcional mínima, no una medición de minería ni base para calcular aceleración.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  /tmp/md_parcial_capturas_ghc_QklGBS/prueba_parallel 1 +RTS -N1 -s -RTS
} 2>&1 | tee nodos/nodo_01/evidencias/software/11_captura_prueba_parallel_n1.txt
```

Comprobaciones del asistente: ls -l, file, cat, inspección visual del PNG, revisión de rama/estado de Git y test -x del binario para la siguiente captura. Sin repetir la ejecución. Sin incidencias. Se actualizaron este avance y BITACORA.md (registro 016), sin alterar evidencias ni Fissal.hs. Sin instalaciones, commits ni publicaciones.

### Estado actual y siguiente captura

**11 de las 12 capturas planificadas verificadas; 1 pendiente.** Se conservan los registros históricos anteriores.

Última captura del inventario de etapas 1 a 3: el mismo binario prueba_parallel con argumento 8 y `+RTS -N8 -s -RTS`. PNG previsto `nodos/nodo_01/evidencias/software/08_prueba_parallel_multihilo.png`, nuevo TXT `nodos/nodo_01/evidencias/software/12_captura_prueba_parallel_multihilo.txt`. Esta nueva ejecución y captura siguen pendientes de realización por Timoteo. Esperar confirmación del guardado antes de verificarlas. Tailscale y OpenSSH/SCP continúan pendientes de una etapa posterior autorizada.

## 19/12/2026, 15:10 (UTC-05:00) — Última captura verificada y cierre del inventario de etapas 1 a 3

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 3, funcionamiento de parMap rdeepseq con ocho capacidades RTS; comprobación del inventario completo de capturas.
- Estado: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Captura: [evidencias/software/08_prueba_parallel_multihilo.png](evidencias/software/08_prueba_parallel_multihilo.png).
- TXT original: [evidencias/software/12_captura_prueba_parallel_multihilo.txt](evidencias/software/12_captura_prueba_parallel_multihilo.txt).
- Título sugerido de figura: **Funcionamiento de parMap rdeepseq con ocho capacidades RTS**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 15:09:12 (UTC-05:00).
- Commit de referencia de la sesión: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación e interpretación de la última captura

PNG existente: RGB, 925 × 682 píxeles, 114 723 bytes. TXT existente de 1 023 bytes. Se abrió la imagen y se cotejó con el TXT: comando, mensaje funcional y estadísticas RTS completos, legibles y coincidentes, sin errores visibles ni credenciales.

Se confirma «OK: parallel y deepseq; capacidades RTS: 8» y using -N8. El programa comprobó internamente el resultado esperado `[1,4,9,16]` de parMap rdeepseq; el vector no se imprime, pero el mensaje OK depende de esa comprobación.

Estadísticas originales: cuatro sparks, cero converted y cuatro fizzled; 196 848 bytes asignados en heap, 122 816 bytes de maximum residency, 41 MiB de memoria total en uso y Total elapsed de 0,002 s según el redondeo del RTS. No es un fallo funcional que los sparks figuren fizzled; esta ejecución no acredita trabajo paralelo efectivo ni aceleración. Se conserva la salida RTS completa en TXT como prueba de herramientas, sin tratarla como medición del examen.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  /tmp/md_parcial_capturas_ghc_QklGBS/prueba_parallel 8 +RTS -N8 -s -RTS
} 2>&1 | tee nodos/nodo_01/evidencias/software/12_captura_prueba_parallel_multihilo.txt
```

### Inventario final verificado

**12 de 12 capturas previstas completas y verificadas; 0 pendientes en el inventario de etapas 1 a 3.** Cada una fue confirmada por Timoteo, inspeccionada visualmente y cotejada con su TXT durante esta sesión. El cierre volvió a comprobar los doce pares de rutas mediante Python pathlib y struct: archivos PNG con firma válida y dimensiones positivas y TXT no vacíos. El recorrido encontró exactamente doce PNG dentro de las evidencias del nodo_01, sin archivos previstos faltantes.

Las rutas siguientes son relativas a `nodos/nodo_01/evidencias/`. Los títulos de figura e interpretaciones individuales están en los registros de verificación anteriores y en este cierre.

| Actividad | PNG verificado | TXT asociado verificado |
|---|---|---|
| Entorno Git | `software/01_entorno_git.png` | `software/05_captura_entorno_git.txt` |
| Sistema operativo | `hardware/01_sistema_operativo.png` | `hardware/02_captura_sistema_operativo.txt` |
| Procesador y núcleos | `hardware/02_procesador_nucleos.png` | `hardware/03_captura_procesador_nucleos.txt` |
| RAM y swap | `hardware/03_memoria_swap.png` | `hardware/04_captura_memoria_swap.txt` |
| Almacenamiento | `hardware/04_almacenamiento.png` | `hardware/05_captura_almacenamiento.txt` |
| Versiones Haskell | `software/02_version_ghc.png` | `software/06_captura_version_ghc.txt` |
| Dependencias | `software/03_dependencias.png` | `software/07_captura_dependencias.txt` |
| Compilación de pruebas | `software/04_compilacion_pruebas.png` | `software/08_captura_compilacion_pruebas.txt` |
| Dependencias N1 | `software/05_prueba_dependencias_n1.png` | `software/09_captura_prueba_dependencias_n1.txt` |
| Dependencias N8 | `software/06_prueba_dependencias_multihilo.png` | `software/10_captura_prueba_dependencias_multihilo.txt` |
| Parallel N1 | `software/07_prueba_parallel_n1.png` | `software/11_captura_prueba_parallel_n1.txt` |
| Parallel N8 | `software/08_prueba_parallel_multihilo.png` | `software/12_captura_prueba_parallel_multihilo.txt` |

Los cuatro TXT originales de las inspecciones iniciales y las dos fuentes auxiliares permanecen conservados junto con estas doce salidas textuales nuevas. El estado de cero PNG o de capturas pendientes de los registros anteriores es histórico y queda actualizado por este cierre.

### Comprobaciones, cambios e incidencias

Se utilizaron ls -l, file, cat, inspección visual y un bloque Python de inventario con comprobación de firma PNG, dimensiones y contenido no vacío de los TXT. Se revisaron rama nodo-01 y estado de Git. Sin nuevas ejecuciones de prueba ni mediciones. Se actualizaron este avance y BITACORA.md (registro 017); no se editaron imágenes, salidas textuales, fuentes auxiliares ni Fissal.hs. Sin nuevas incidencias, instalaciones, commits ni publicaciones.

### Siguiente actividad

Esperar confirmación de Timoteo antes de continuar con Tailscale y OpenSSH/SCP. El cierre corresponde solamente a las doce capturas de las etapas 1 a 3; no implica que la configuración completa del nodo o la conectividad entre nodos estén verificadas. La consulta remota GitHub sigue pendiente desde la etapa 1.

## 19/12/2026, 15:12 (UTC-05:00) — Inicio de etapa 4 en el sistema anfitrión

- Responsable: Timoteo Quispe Merma.
- Estado: en progreso; pendiente la primera ejecución de diagnóstico en la terminal del anfitrión y su captura.
- Autorización: Timoteo autorizó continuar con la etapa 4, requiriendo aprobación previa para instalar herramientas o habilitar servicios.
- Confirmación de cierre previo: etapa 2, cuatro capturas de hardware verificadas; etapa 3, siete capturas de versiones, dependencias, compilación y pruebas verificadas. Junto con la captura Git de etapa 1, el inventario anterior está completo: doce PNG y sus doce TXT asociados. Véase el cierre de las 15:10.
- Commit de referencia: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; rama nodo-01 conservada.

### Alcance y procedimiento

La terminal de herramientas del asistente está contenida. Las comprobaciones de Tailscale, systemd y OpenSSH/SCP se ejecutarán mediante comandos proporcionados a Timoteo para su terminal habitual del Arch Linux anfitrión. El asistente verificará los TXT y PNG compartidos en el proyecto. No se presentarán pruebas del contenedor como configuración verificada del anfitrión.

Orden previsto: diagnosticar instalación y estado de Tailscale; verificar su estado local sin exponer cuentas ni otros equipos; diagnosticar OpenSSH/SCP; solicitar autorización concreta si hace falta instalar, iniciar o habilitar servicios o modificar configuración; realizar las pruebas locales pertinentes con evidencia propia. Se seguirá una actividad/captura a la vez, esperando confirmación del guardado y verificación antes de avanzar.

No se autoriza por este registro ninguna instalación ni cambio de servicios. La conectividad con otros nodos seguirá sin verificar porque todavía no están configurados. No se guardarán credenciales, claves privadas, tokens ni listados innecesarios de cuentas/equipos.

### Primera actividad pendiente: diagnóstico de Tailscale en el anfitrión

- Comandos que se proporcionan al integrante: date, systemd-detect-virt, pacman -Q tailscale, localización y versión de tailscale si existe, y systemctl show del servicio tailscaled (LoadState, ActiveState, SubState y UnitFileState).
- PNG previsto: `nodos/nodo_01/evidencias/software/09_tailscale_anfitrion.png`.
- TXT previsto: `nodos/nodo_01/evidencias/software/13_captura_tailscale_anfitrion.txt`.
- Título sugerido: **Instalación y estado del servicio Tailscale en Arch Linux anfitrión**.
- Interpretación pendiente de resultados: distinguir instalación del paquete, disponibilidad del ejecutable, servicio cargado, activo y habilitado. Ninguno de estos estados por sí solo acredita comunicación con otros nodos.
- Estado de ambos archivos y de la comprobación: pendiente de ejecución y guardado por Timoteo; no se marcan como existentes o verificados.

### Archivos actualizados y comprobaciones

Se consultaron la sección 10 de AGENTS.md, bitácora, avance y configuración del nodo, y se comprobaron rama, estado de Git y fecha. Se actualizaron este avance, configuracion.md (etapa 4 en progreso) y BITACORA.md (registro 018). Fissal.hs intacto; sin instalaciones, cambios administrativos, commits ni publicaciones.

### Siguiente actividad

Esperar confirmación de guardado del PNG y TXT del primer diagnóstico del anfitrión. Revisarlos antes de concluir si hace falta una instalación o habilitación y antes de avanzar con OpenSSH/SCP.

## 19/12/2026, 15:16 (UTC-05:00) — Diagnóstico de Tailscale del anfitrión verificado

- Responsable: Timoteo Quispe Merma.
- Actividad respaldada: etapa 4, instalación, versión y estado del servicio Tailscale en Arch Linux anfitrión.
- Estado de la evidencia: completada; guardado confirmado por Timoteo, PNG y TXT verificados.
- Estado funcional de Tailscale: pendiente de resolver un servicio en estado failed; no se declara operativo.
- Captura: [evidencias/software/09_tailscale_anfitrion.png](evidencias/software/09_tailscale_anfitrion.png).
- TXT original: [evidencias/software/13_captura_tailscale_anfitrion.txt](evidencias/software/13_captura_tailscale_anfitrion.txt).
- Título sugerido de figura: **Instalación y estado del servicio Tailscale en Arch Linux anfitrión**.
- Fecha de ejecución mostrada en PNG y TXT: 19/12/2026, 15:16:03 (UTC-05:00).
- Commit de referencia del proyecto: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Verificación y resultados

PNG existente: RGB, 873 × 561 píxeles, 78 132 bytes. TXT existente de 277 bytes. Se abrió la imagen y se cotejó con el TXT: comando y salida completos y legibles, sin credenciales ni datos de pacientes. El diagnóstico se ejecutó en la terminal del integrante, donde systemd-detect-virt reporta none.

| Componente | Resultado real |
|---|---|
| Paquete Arch instalado | tailscale 1.106.6-1 |
| Ejecutable | /usr/bin/tailscale |
| Versión CLI | 1.106.6 |
| Servicio | tailscaled.service |
| LoadState | loaded |
| ActiveState / SubState | failed / failed |
| UnitFileState | enabled |

Interpretación: paquete y CLI disponibles, unidad cargada y habilitada para arranque, pero el servicio ha fallado y no está acreditado su funcionamiento. Enabled no equivale a active. No hay fundamento para reinstalar ni volver a habilitar; tampoco se conoce aún la causa del fallo. Este PNG es evidencia de un diagnóstico y una incidencia real, no de una configuración operativa. No se verificaron autenticación, túnel ni comunicación con otros nodos.

### Comando ejecutado por el integrante

```bash
cd /home/timoteo/Desktop/MD_Parcial && {
  date --iso-8601=seconds
  systemd-detect-virt
  pacman -Q tailscale
  if command -v tailscale; then
    tailscale version
  else
    printf 'Ejecutable tailscale no disponible\n'
  fi
  systemctl show tailscaled.service \
    --property=LoadState,ActiveState,SubState,UnitFileState
} 2>&1 | tee nodos/nodo_01/evidencias/software/13_captura_tailscale_anfitrion.txt
```

### Incidencia, archivos y siguiente actividad

Incidencia abierta: tailscaled.service failed, causa todavía desconocida. Se actualizaron este avance, configuracion.md y BITACORA.md (registro 019), conservando evidencias y Fissal.hs sin alteraciones. Se revisaron rama nodo-01, estado Git y fecha. Sin instalaciones, cambios de servicios, commits ni publicaciones.

Siguiente comprobación de lectura en el anfitrión: consultar Result, ExecMainCode, ExecMainStatus, StatusErrno, NRestarts, ConditionResult y AssertResult, y comprobar la existencia de /dev/net/tun como dispositivo de caracteres. La existencia de ese dispositivo por sí sola no demuestra funcionamiento del túnel.

- PNG previsto: `nodos/nodo_01/evidencias/software/10_diagnostico_tailscaled.png`.
- TXT previsto: `nodos/nodo_01/evidencias/software/14_diagnostico_tailscaled.txt`.
- Título sugerido: **Diagnóstico del fallo de tailscaled en el anfitrión**.
- Estado: pendiente de ejecución y guardado por Timoteo; interpretación por completar tras recibir resultados.

Esperar confirmación de guardado antes de avanzar. Cualquier instalación, reinicio, habilitación o reparación requerirá autorización concreta previa. OpenSSH/SCP y conectividad con otros nodos continúan sin verificar.

## 19/12/2026, 15:28 (UTC-05:00) — Recuperación de Tailscale constatada en el anfitrión

- Responsable del nodo: Timoteo Quispe Merma.
- Actividad: diagnóstico actualizado y comprobación directa del servicio y estado local de Tailscale.
- Estado técnico: comprobación local completada; documentación visual de la recuperación pendiente.
- Autorización y modalidad: Timoteo indicó que el asistente se encargue del diagnóstico y reparación y que él tome las capturas. La comprobación actual se realizó directamente en el anfitrión mediante ejecución fuera del entorno aislado, solo lectura.
- Commit de referencia: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.

### Resultados y trazabilidad

El TXT `14_diagnostico_tailscaled.txt` disponible ahora corresponde a la ejecución del integrante del 19/12/2026 a las 15:27:30: Result=success, NRestarts=0, ExecMainCode=0, ExecMainStatus=0, condiciones y aserciones yes y /dev/net/tun presente. Se conserva tal como se recibió. No existe todavía el PNG de diagnóstico previsto en el registro anterior.

En el intento anterior, el asistente alcanzó a comprobar directamente el estado failed/start-limit-hit, cinco reinicios y TUN presente; la posterior lectura del journal fue interrumpida. No se aplicó reparación ni se estableció causa. No se reconstruye un log de diagnóstico ausente ni se atribuye una solución no observada.

Nueva comprobación del asistente en el anfitrión a las 15:28:17:

- systemd-detect-virt: none (código 1 normal para ausencia de virtualización detectada).
- tailscaled.service: LoadState=loaded, ActiveState=active, SubState=running, UnitFileState=enabled, Result=success, NRestarts=0, ExecMainStatus=0.
- tailscale status --json, mostrando únicamente BackendState y Self.Online: Running y True. Consulta finalizada con código 0.

Interpretación: el servicio ya estaba recuperado en el momento de esta consulta y su estado local es online. El asistente no reinstaló, reinició ni habilitó servicios y no modificó configuración. Se cierra la incidencia de servicio caído por el estado actual verificado; la causa y el procedimiento que lo recuperó siguen sin determinar. No se certifica estabilidad prolongada ni transporte de datos hacia otros nodos. OpenSSH/SCP y conectividad entre nodos permanecen pendientes.

### Evidencia y captura pendiente

- TXT del integrante: [evidencias/software/14_diagnostico_tailscaled.txt](evidencias/software/14_diagnostico_tailscaled.txt).
- Nueva evidencia: [evidencias/software/15_verificacion_tailscale_anfitrion.txt](evidencias/software/15_verificacion_tailscale_anfitrion.txt), transcripción de la consulta real del asistente con fecha, comandos, códigos y resultados.
- No se guardó el listado de tailscale status pegado en el chat, ni el JSON íntegro de estado, por contener información innecesaria de cuentas/direcciones. Solo se conservó la proyección de dos campos de estado.
- PNG previsto actualizado: `nodos/nodo_01/evidencias/software/10_tailscale_operativo.png`. Sustituye el nombre de captura pendiente 10_diagnostico_tailscaled.png, que no existe; no se renombra ni sobrescribe ninguna imagen.
- Título sugerido: **Servicio Tailscale activo y estado local online en el anfitrión**.
- Interpretación de la futura figura: servicio active/running y estado local Running/True en la consulta fechada, sin acreditar conectividad con los otros nodos.
- Estado del PNG: pendiente de guardado y confirmación de Timoteo; no se marca como realizado.

Para que Timoteo solo tome la captura, mostrar el registro ya guardado, identificado como consulta anterior:

```bash
cd /home/timoteo/Desktop/MD_Parcial && cat nodos/nodo_01/evidencias/software/15_verificacion_tailscale_anfitrion.txt
```

### Archivos modificados y siguiente actividad

Se creó el TXT 15 y se actualizaron este avance, configuracion.md y BITACORA.md (registro 020). Se conservaron todas las evidencias previas. Fissal.hs intacto; sin instalaciones, cambios de servicios, commits ni publicaciones. Esperar confirmación y verificar el nuevo PNG antes de avanzar al diagnóstico de OpenSSH/SCP en el anfitrión.

## 19/12/2026, 15:32 (UTC-05:00) — Captura Tailscale recibida y diagnóstico OpenSSH/SCP del anfitrión

- Responsable: Timoteo Quispe Merma.
- Estado: captura Tailscale verificada con alcance corregido; diagnóstico técnico OpenSSH/SCP completado; servidor y pruebas autenticadas pendientes.
- Autorización: Timoteo confirmó el guardado y autorizó continuar directamente en el anfitrión; él se encarga de las capturas. No se ha autorizado todavía habilitar/iniciar sshd.
- Commit de referencia: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`; rama nodo-01 conservada.

### Captura Tailscale: verificación y alcance real

- PNG existente: [evidencias/software/10_tailscale_operativo.png](evidencias/software/10_tailscale_operativo.png), RGB, 1036 × 447 píxeles, 67 890 bytes. Guardado confirmado por Timoteo; imagen abierta e inspeccionada.
- Título ajustado al contenido: **Resultado del servicio tailscaled y disponibilidad del dispositivo TUN**.
- TXT realmente asociado: [evidencias/software/14_diagnostico_tailscaled.txt](evidencias/software/14_diagnostico_tailscaled.txt), ahora con ejecución del 19/12/2026 a las 15:30:48 (UTC-05:00), coincidente con la imagen. Se conserva la nueva versión disponible; el asistente no sobrescribió el archivo.
- Resultados visibles: Result=success, NRestarts=0, ExecMainCode/Status=0, condiciones y aserciones yes, /dev/net/tun presente. Comando y salida legibles, sin errores visibles ni credenciales.

La imagen recibida no muestra el TXT 15 solicitado: muestra una nueva ejecución del comando de diagnóstico. Por eso no se presenta como figura que muestre active/running y online, aunque su nombre sea 10_tailscale_operativo.png. Esa comprobación técnica está respaldada por el TXT 15 de la consulta directa del anfitrión de las 15:28:17. Su figura específica sigue pendiente si se necesita para el informe. Se conserva el nombre del PNG recibido y se registra su alcance con exactitud.

### OpenSSH/SCP: comprobación directa del anfitrión

Consulta de solo lectura del asistente, fuera del entorno aislado, el 19/12/2026 a las 15:32:30. Evidencia original: [evidencias/software/16_openssh_anfitrion.txt](evidencias/software/16_openssh_anfitrion.txt).

| Componente | Resultado |
|---|---|
| Entorno detectado | none |
| Paquete | openssh 10.6p2-1 |
| Cliente y servidor | OpenSSH_10.6p2, OpenSSL 4.1.1 |
| Ejecutables encontrados | /usr/bin/ssh, /usr/bin/sshd, /usr/bin/scp, /usr/bin/sftp |
| Propietario de /usr/bin/scp | paquete openssh 10.6p2-1 |
| sshd.service | loaded, inactive/dead, disabled, Result=success, ExecMainStatus=0 |
| TCP local 127.0.0.1:22 | ConnectionRefusedError, errno 111 |

Interpretación: herramientas instaladas; no hace falta reinstalarlas. El servidor no está iniciado ni habilitado, por lo que no se puede afirmar funcionamiento de acceso SSH ni transferencia SCP sobre SSH. El rechazo TCP local concuerda con servicio inactivo. No se probaron autenticación ni transferencia; tampoco otros nodos. No se consultaron claves privadas ni se modificaron servicios o configuración.

Comandos reales conservados en el TXT 16: systemd-detect-virt, pacman -Q openssh, ssh -V, sshd -V, systemctl show sshd.service con propiedades de estado, localización de ejecutables con shutil.which y pacman -Qo /usr/bin/scp. La conexión local se intentó con Python socket.create_connection(('127.0.0.1',22), timeout=3), solo para leer un saludo, sin autenticación.

### Cambio propuesto pendiente de autorización

Validar primero la configuración del servidor y, solo si es correcta, iniciar sshd y habilitar su arranque automático:

```bash
sudo /usr/bin/sshd -t && sudo systemctl enable --now sshd.service
```

No ejecutado. Se solicitará autorización concreta de Timoteo antes de este cambio administrativo, conforme a su instrucción de etapa 4. El comando inicia el servidor SSH y lo deja habilitado al arrancar; no instala paquetes ni modifica por sí mismo sshd_config. Si la validación falla, no se ejecutará enable --now y se diagnosticará la causa. No se alterarán autenticación ni claves sin una decisión justificada y autorizada.

### Captura de OpenSSH pendiente y siguiente actividad

- PNG previsto: `nodos/nodo_01/evidencias/software/11_openssh_anfitrion.png`.
- TXT asociado: `nodos/nodo_01/evidencias/software/16_openssh_anfitrion.txt`.
- Título sugerido: **Instalación de OpenSSH/SCP y estado inicial del servidor en el anfitrión**.
- Interpretación prevista: paquete y ejecutables disponibles, servidor inactivo y deshabilitado; no representa SSH/SCP operativo.
- Estado: pendiente de captura, confirmación y verificación.
- Comando para mostrar el registro anterior, sin repetir pruebas: `cat nodos/nodo_01/evidencias/software/16_openssh_anfitrion.txt` desde la raíz del proyecto.

Se actualizaron este avance, configuracion.md y BITACORA.md (registro 021). Fissal.hs intacto; sin instalaciones, cambios administrativos, commits ni publicaciones. Esperar confirmación de captura y autorización del cambio antes de avanzar con el servidor y las pruebas locales autenticadas.

## 19/12/2026, 15:44 (UTC-05:00) — Resultados finales locales y selección de evidencias

- Responsable: Timoteo Quispe Merma. Commit: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.
- Estado: servicios locales y transferencia de prueba verificados; autenticación del sshd principal, restricciones SSH/Tailscale, conectividad entre computadoras y captura final pendientes.
- Instrucción editorial: para el informe conservar solo figuras de resultados finales y cumplimiento de las preguntas. Excluir instalaciones, activaciones, errores, reinicios, claves y diagnósticos; evitar redundancias. El historial técnico se conserva y no se elimina ni se presenta como evidencia final.

### Resultados comprobados en el anfitrión

| Comprobación | Resultado |
|---|---|
| Tailscale | 1.106.6; servicio activo/habilitado, Running y online |
| SSH principal | OpenSSH 10.6p2; sshd activo/habilitado |
| SSH autenticado de prueba | Correcto en servidor temporal restringido a 127.0.0.1 |
| SCP sobre SSH/SFTP | Correcto, salida 0, 142 bytes enviados y recibidos |
| Integridad | SHA-256 de origen y recibido iguales; bytes comparados iguales |

Huellas originales de la prueba del 19/12/2026, 15:43:54:

```text
Origen:   cfeaa00482c7737fa8bb7e1916a55c3390cff5aabcd6e1bb0536da5015139da0
Recibido: cfeaa00482c7737fa8bb7e1916a55c3390cff5aabcd6e1bb0536da5015139da0
```

La transferencia fue real, dentro de la misma computadora, en un servidor temporal de prueba. No acredita autenticación en el sshd principal del puerto 22 ni conectividad entre computadoras. No se cambiaron la configuración, reglas ni authorized_keys del usuario del servidor principal. Se detuvo el servidor temporal y se eliminaron sus materiales temporales; no se guardaron claves privadas en el proyecto. No hubo instalaciones, habilitación de servicios, modificaciones de Fissal.hs, commits ni publicaciones por el asistente.

### Evidencias originales y figura final

- [17_resultado_configuracion_local.txt](evidencias/software/17_resultado_configuracion_local.txt): consulta directa del estado de los servicios, 15:42:16.
- [18_transferencia_scp_local.txt](evidencias/software/18_transferencia_scp_local.txt): comandos SSH/SCP, salidas originales, códigos 0 y huellas. No incluye generación de claves ni errores transitorios. La identidad del servidor de prueba se verificó con StrictHostKeyChecking=yes.
- [19_resumen_final_tailscale_ssh_scp.txt](evidencias/software/19_resumen_final_tailscale_ssh_scp.txt): resumen breve de ambos resultados para una sola captura final.
- PNG previsto: `nodos/nodo_01/evidencias/software/11_resultado_final_tailscale_ssh_scp.png`, pendiente de captura y confirmación. Título: **Configuración local de Tailscale, SSH y transferencia SCP con integridad verificada**.
- Interpretación: servicios activos y prueba local de transferencia con integridad comprobada; no equivale a un clúster conectado.

Para mostrar el registro ya guardado: `cat nodos/nodo_01/evidencias/software/19_resumen_final_tailscale_ssh_scp.txt` desde la raíz del proyecto. Capturar el resumen legible una vez visible completo y esperar confirmación para verificar el PNG. La captura antes propuesta del diagnóstico inicial de OpenSSH se descarta para el informe; no hace falta tomarla. Las imágenes de diagnóstico 09_tailscale_anfitrion.png y 10_tailscale_operativo.png no se seleccionan como figuras finales. Tampoco se seleccionan capturas redundantes de las pruebas auxiliares o su compilación como mediciones del examen. Los TXT originales se conservan.

### Continuidad

Se resumió configuracion.md y se actualizó BITACORA.md (registro 022). La conectividad entre computadoras continúa pendiente. Antes de incorporar los demás nodos se revisarán las restricciones de acceso SSH a través de Tailscale y se verificará la autenticación del servidor principal. No se inició aún esa revisión.

## 19/12/2026, 15:50 (UTC-05:00) — Captura final verificada y revisión de acceso iniciada

- Responsable: Timoteo Quispe Merma; commit de referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.
- Captura final: [11_resultado_final_tailscale_ssh_scp.png](evidencias/software/11_resultado_final_tailscale_ssh_scp.png), RGB, 1158 × 435 píxeles, 97 977 bytes. Guardado confirmado; imagen inspeccionada y cotejada con el [TXT 19](evidencias/software/19_resumen_final_tailscale_ssh_scp.txt).
- Estado de la evidencia: completada. Título: **Configuración local de Tailscale, SSH y transferencia SCP con integridad verificada**.
- Interpretación: servicios activos y prueba local de 142 bytes con SHA-256 coincidentes; la figura conserva el alcance aislado de la transferencia y los pendientes del servidor principal y otros equipos.

### Restricciones observadas en el anfitrión

Revisión de solo lectura a las 15:48:34, con continuación de lectura de directivas accesibles. [TXT 20](evidencias/software/20_restricciones_ssh_tailscale.txt) conserva los comandos y resultados: ss de TCP/22, proyección de tailscale debug prefs, estado de servicios de firewall, intento de consulta no interactiva de nft y lectura de directivas de acceso, sin cuentas, claves ni direcciones innecesarias.

- SSH escucha en todas las direcciones IPv4 e IPv6, no exclusivamente en la dirección Tailscale. No se deduce accesibilidad desde Internet ni desde otros equipos.
- RunSSH=False: no está activa la función Tailscale SSH. ShieldsUp=False: no está seleccionado el bloqueo general de conexiones entrantes de Tailscale; esto no sustituye la política de acceso del tailnet.
- Directivas explícitas accesibles: KbdInteractiveAuthentication no y UsePAM yes. No se detectaron bloques Match en sshd_config y los *.conf inspeccionados de sshd_config.d; no se presenta como una comprobación administrativa completa.
- La consulta efectiva sshd -T y la lectura del ruleset nft no estuvieron disponibles con los privilegios no interactivos actuales. No se infieren sus resultados a partir de los valores predeterminados. El estado inactivo de nftables.service no demuestra ausencia de reglas activas.
- ACL/grants central no consultada; se solicitó la ubicación del archivo o una sesión disponible de la consola de administración. No se pidieron credenciales ni tokens.

Estado: **revisión parcial**, no restricción exclusiva a Tailscale verificada. Sin cambios en reglas, servicios, autenticación o Fissal.hs; sin commits ni publicaciones. Esta revisión técnica no añade capturas de diagnóstico al informe.

### Criterio propuesto para cerrar la revisión

Completar primero la lectura administrativa de configuración y firewall y revisar la política central. Después acordar TCP/22 limitado a Tailscale y loopback y a los usuarios/equipos autorizados del proyecto. Verificar autenticación del servidor principal antes de cambiar métodos de acceso. No se aplicó ninguna propuesta ni se deshabilitaron controles. La conectividad entre computadoras sigue pendiente.

Referencia conceptual: [OpenSSH sobre Tailscale](https://tailscale.com/docs/reference/ssh-over-tailscale) distingue el servidor convencional del servidor Tailscale SSH; [preferencias de conexiones entrantes](https://tailscale.com/docs/features/client/manage-preferences) y [grants](https://tailscale.com/docs/features/access-control/grants/grants-explained) describen controles separados. No se ha supuesto que la política del tailnet sea la predeterminada.

Actualizados configuracion.md, este avance y BITACORA.md (registro 023). No hace falta otra captura hasta obtener un resultado final de las restricciones. Esperar la información de política central y completar el acceso administrativo de lectura antes de incorporar otros nodos.

## 19/12/2026 — Revisión guiada de Access controls

Timoteo confirmó que la política ACL/grants está en la consola de Tailscale, sección Access controls; no dispone de archivo local. Se guía su consulta mediante el editor JSON sin editar, guardar, convertir ni eliminar reglas. Pendiente recibir los bloques grants/acls y sus referencias a grupos o etiquetas para identificar quién puede acceder a TCP/22. Las identidades innecesarias se sustituirán por alias consistentes, preservando puertos y selectores.

Estado: en progreso, contenido de política aún no verificado. No se modifica el firewall ni ninguna regla sin autorización. No se pide captura de diagnóstico; se seleccionará evidencia del resultado final cuando corresponda. Fuente de interfaz: [documentación oficial](https://tailscale.com/docs/features/tailnet-policy-file/manage-tailnet-policies).

## 19/12/2026, 15:55 (UTC-05:00) — Cierre del registro de configuración local del nodo 01

- Responsable: Timoteo Quispe Merma; rama nodo-01, commit de referencia `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.
- Estado: **registro local finalizado con el alcance comprobado**. Hardware, Haskell y servicios locales documentados; prueba SSH/SCP local aislada correcta, 142 bytes y SHA-256 coincidentes. La captura final 11 está verificada y seleccionada para el informe.
- Política de Tailscale comunicada por Timoteo desde Access controls: `src: ["*"]`, `dst: ["*"]`, `ip: ["*"]`. El grant general permite tráfico de red incluido TCP/22; no restringe ese permiso específicamente a los cinco nodos. La fuente es la declaración del coordinador, sin exportación completa o lectura directa por el asistente.
- Decisión: no cambiar política ni firewall; dejar la restricción específica pendiente hasta incorporar los cinco nodos. Se actualiza la planificación anterior sin borrar sus registros históricos.
- Evidencia añadida: [21_politica_tailnet_declarada.txt](evidencias/software/21_politica_tailnet_declarada.txt). No se solicita otra captura de diagnóstico ni se altera la captura final existente.
- Pendientes de integración: conectividad entre computadoras, autenticación del sshd principal del puerto 22, lectura administrativa de configuración/firewall y restricciones específicas autorizadas. El grant de red no sustituye ninguna de esas comprobaciones.
- Actualizados configuracion.md, este avance y BITACORA.md (registro 025). Fissal.hs intacto; sin modificaciones de política o firewall, commits ni publicaciones. No se procesaron datasets ni se iniciaron preguntas del examen. Se detiene aquí la etapa local, conforme a la solicitud de Timoteo.

## 19/12/2026 — Preparación de datos y pregunta 1.a, 1.b y 1.c

Estado: completado.

### Resultados

- Cinco CSV extraídos y organizados como a1.csv a a5.csv.
- Tamaño total de los CSV: 662026430 bytes.
- Archivo asignado: a1.csv (2019).
- Atenciones: 152602.
- Pacientes distintos: 29190.
- Fecha mínima: 2018-01-02 07:02:00.
- Fecha máxima: 2019-12-31 11:00:00.
- Atenciones fuera del periodo: 9613 (6.30%).
- Columnas constantes: PERIODO, GRUPO_COBERTURA,
  TIPO_SEGURO y FECHA_CORTE.
- Codificación: UTF-8 con BOM.
- readFile con UTF-8: 152603 líneas, ejecución correcta.
- readFile con ASCII: error de decodificación del byte 239.
- Las 152602 filas contienen exactamente 20 campos.
- 3057 filas contienen comillas dobles en IPRESS.

### Scripts generados

- scripts/analizar_csv.py
- scripts/prueba_readfile.hs
- scripts/verificar_campos.py

### Evidencias

Carpeta: evidencias/pregunta_01/

- 00_datasets_organizados.txt y .png
- 01_analisis_csv.txt y .png
- 02_prueba_readfile.txt y .png
- 03_verificacion_campos.txt y .png

Capturas confirmadas por el responsable del nodo.
Los resultados coinciden con el análisis del nodo 05.

### Siguiente actividad

Publicar los avances, coordinar la conectividad real de los
cinco nodos y revisar la implementación común de Fissal.hs.
Pregunta 1.d pendiente.


## Conectividad distribuida - 19/12/2026

| Nodo | Sistema operativo | SSH | SCP | SHA-256 |
|---|---|---|---|---|
| 02 | Windows | Correcto | Correcto | Coincidente |
| 03 | Windows | Correcto | Correcto | Coincidente |
| 04 | macOS | Correcto | Correcto | Coincidente |
| 05 | Linux / WSL2 | Correcto | Correcto | Coincidente |

Las pruebas emplearon archivos de 46 bytes.

Evidencias TXT y PNG:
- evidencias/software/22_conectividad_nodo02
- evidencias/software/23_conectividad_nodo05
- evidencias/software/24_conectividad_nodo03
- evidencias/software/25_conectividad_nodo04

El resultado verifica la infraestructura de comunicacion,
no la ejecucion computacional distribuida del examen.

## 20/12/2026 — Desarrollo y validación experimental

### Pregunta 1.d
- H1 y H2 validados sobre a1.csv.
- Rangos de edad, rechazo de cabecera y filas incompletas verificados.
- Evidencia: pregunta_01/04_validacion_h1_h2.

### Pregunta 2
- mano.csv reconstruido a partir del enunciado.
- 17 atenciones, 8 pacientes y 20 columnas.
- Soporte mínimo: 0.375.
- 24 reglas incluyendo región y 14 excluyendo región.
- Resultados experimentales coherentes con el cálculo manual.
- Evidencias: evidencias/pregunta_02/.

### Pregunta 3
- Procesamiento local de los cinco CSV: 2 201 746 atenciones.
- 130 973 canastas, 24 ítems distintos y 190 reglas.
- N1: 6.291 s; maximum residency: 527560064 bytes.
- N8: 2.946 s; maximum residency: 605097200 bytes.
- Aceleración: 2.1354.
- Fracción paralelizable estimada mediante Amdahl: 60.77 %.
- Las 190 reglas coinciden en ambas ejecuciones.
- Evidencias: evidencias/pregunta_03/.

### Código común
- Incorporada en Fissal.hs la implementación H1-H7 del nodo 04.
- Referencia de origen: commit 351d62e.
- Código idéntico al utilizado en las pruebas verificadas.
- Sin funciones undefined pendientes.

### Pregunta 4 — Escenario A
- Conteo real del nodo 01: 29 190 canastas.
- Tiempo elapsed: 0.327 s.
- Conteo remoto real del nodo 02: 42 336 canastas, 1.750 s.
- Fusión de los conteos de referencia de William:
  226 570 canastas y 172 reglas.
- Tiempo de fusión de referencia: 0.015 s.
- Pendiente: completar y reunir los cinco conteos reales.

### Pregunta 4 — Escenario B
- Fusión de conteos simulados de William:
  130 973 canastas y 190 reglas.
- Coincidencia exacta con las reglas de la pregunta 3.
- Tiempo de fusión de referencia: 0.013 s.
- Particionamiento preliminar real de a1.csv en cinco partes.
- Tiempo elapsed: 0.296 s.
- 152 602 atenciones y 29 190 pacientes conservados.
- Tamaño total de las particiones: 45 758 830 bytes.
- Asignaciones hash incorrectas: 0.
- Cruces de pacientes entre particiones: 0.
- Pendiente: intercambio y procesamiento distribuido definitivo.

### Pregunta 5.c — Periodo 2019
- 29 190 canastas, 24 ítems y 136 reglas.
- Tiempo elapsed: 0.452 s.
- Maximum residency: 43426264 bytes.
- Regla de mayor lift: EDAD<18 -> G:LEUCEMIA.
- Soporte: 0.0247; confianza: 0.7382; lift: 10.75.

### Siguiente actividad
- Revisar los avances publicados por los cuatro integrantes.
- Coordinar la ejecución definitiva en cinco computadoras físicas.
- Medir partición, transferencia, conteo y fusión.
- Consolidar las respuestas y el informe final.

## 20/12/2026 — Ejecución definitiva del clúster

### Pregunta 4 — Escenario A
- Ejecución real en cinco computadoras físicas.
- Recepción de cuatro conteos mediante SCP: 27617 bytes.
- Fusión global: 226570 canastas, 24 items y 172 reglas.
- Tiempo elapsed de fusión: 0.024 s.
- Coincidencia exacta de las 172 reglas impresas con la referencia.

### Pregunta 4 — Escenario B
- Distribución real de las 25 particiones.
- Transferencias de particiones: 897842770 bytes.
- Integridad SHA-256 verificada.
- Conteo concurrente en cinco computadoras: 10.828 s con coordinación SSH.
- Recepción de conteos: 27601 bytes.
- Fusión global: 130973 canastas, 24 items y 190 reglas.
- Tiempo elapsed de fusión: 0.014 s.
- Coincidencia exacta de las 190 reglas impresas con la pregunta 3.

### Pregunta 4 — Análisis
- Pacientes presentes en varios periodos: 50542 (38.59%).
- Confianza media individual: 0.793808.
- Confianza global: 0.799826.
- Poda local: 38 pares afectados y 8 pares frecuentes perdidos.

### Pregunta 5.a
- Volumen original: 662026430 bytes.
- Total de atenciones: 2201746.
- Comunicación del escenario B: 897870371 bytes.
- Un tiempo SCP de recepción presenta formato incorrecto;
  se conserva el registro original y se informa la suma parcial.
- Evidencias y conteos conservados tras un apagado inesperado.

### Pendiente
- Consolidación de las preguntas 5.b, 5.c y 5.d.
- Integración de ramas e informe final.

## 20/12/2026 — Finalizacion de la pregunta 5

### Pregunta 5.b
- Se verificaron en Haskell dos reglas utiles, dos triviales
  y dos negativas utilizando los conteos reales del escenario B.
- Regla prostata -> sexo masculino: 10 excepciones.
- Regla cuello uterino -> sexo femenino: 3 excepciones.
- Las excepciones requieren revision y no se consideran
  automaticamente errores de registro.

### Pregunta 5.c
- Reglas por periodo: 136, 152, 171, 184 y 184.
- 195 reglas distintas entre los cinco periodos.
- 112 reglas presentes en todos los periodos.
- Comparacion temporal del lift verificada en Haskell.

### Pregunta 5.d
- Dos recomendaciones fundamentadas para FISSAL.
- Documento: resultados/pregunta_05/01_recomendaciones_fissal.md.

### Estado final
- Desarrollo experimental y analitico completado.
- Pendiente auditoria, integracion de ramas e informe final.
