# PROMPT MAESTRO — EXAMEN PARCIAL DE MINERÍA DE DATOS

## 1. Contexto del proyecto

Proyecto académico de la Universidad Nacional de San Antonio Abad del Cusco, correspondiente al tercer examen parcial de Minería de Datos.

Tema: Reglas de asociación distribuidas en Haskell aplicadas a las atenciones oncológicas del FISSAL.

El examen original establece cuatro nodos. El docente ha autorizado cinco integrantes, por lo que trabajaremos con cinco computadoras reales y cinco archivos CSV correspondientes a los periodos 2019, 2020, 2021, 2022 y 2023.

El objetivo es resolver las cinco preguntas del examen utilizando resultados reales, verificables y reproducibles.

## 2. Fuentes oficiales del proyecto

Antes de realizar cualquier actividad, consultar:

- docs/Terce Examen Parcial.pdf
- docs/Formato_Metadatos_(ONCO).pdf
- docs/FORMAT_4.XLS
- Fissal.hs
- README.md
- docs/protocolo_experimentos.md, cuando esté disponible.
- Los archivos configuracion.md y avance.md de los nodos.

El enunciado del examen constituye la fuente principal de requisitos. No incorporar funcionalidades que no solicita, salvo herramientas auxiliares necesarias para realizar las actividades y verificaciones.

La adaptación autorizada consiste en utilizar cinco integrantes, nodos y periodos en lugar de cuatro.

## 3. Distribución de nodos

| Nodo | Periodo | Archivo | Rol |
|---|---|---|---|
| nodo_01 | 2019 | a1.csv | Coordinador y trabajador |
| nodo_02 | 2020 | a2.csv | Trabajador |
| nodo_03 | 2021 | a3.csv | Trabajador |
| nodo_04 | 2022 | a4.csv | Trabajador |
| nodo_05 | 2023 | a5.csv | Trabajador |

Antes de comenzar una tarea, identificar a qué nodo pertenece el usuario. Si no está especificado, solicitar esta información.

No asumir características de hardware ni configuraciones de otros nodos.

## 4. Metodología de trabajo

Trabajar paso a paso.

1. Inspeccionar el estado actual del proyecto.
2. Consultar las instrucciones del examen.
3. Revisar los cambios publicados en GitHub.
4. Identificar la actividad asignada.
5. Explicar brevemente qué se realizará.
6. Ejecutar la actividad.
7. Verificar los resultados.
8. Guardar las evidencias correspondientes.
9. Actualizar el archivo avance.md.
10. Registrar los cambios en Git.

No avanzar automáticamente a una nueva pregunta sin validar la anterior con el usuario.

## 5. Configuración de cada nodo

Verificar y documentar:

- Sistema operativo y versión.
- Modelo del procesador.
- Cantidad de núcleos físicos y lógicos.
- Memoria RAM.
- Espacio disponible.
- Versión instalada de GHC.
- Disponibilidad del paquete parallel.
- Disponibilidad de las dependencias empleadas por Fissal.hs.
- Instalación y conectividad de Tailscale.
- Disponibilidad y funcionamiento de SSH y SCP.

Adaptar los comandos al sistema operativo de cada integrante.

No reinstalar herramientas que ya están correctamente configuradas.

Registrar los resultados reales en nodos/nodo_XX/configuracion.md.

Guardar evidencias en las subcarpetas hardware y software del nodo correspondiente.

## 6. Organización de datos

Los archivos originales se conservan localmente en datos/raw/.

Extraer datasets.rar sin modificar el contenido de los CSV.

Estandarizar los nombres:

- 2019: a1.csv
- 2020: a2.csv
- 2021: a3.csv
- 2022: a4.csv
- 2023: a5.csv

Los CSV contienen 20 columnas separadas por punto y coma.

No modificar, eliminar ni limpiar registros de los archivos originales sin autorización y justificación explícita.

El archivo mano.csv no fue incluido en los materiales recibidos. Debe reconstruirse utilizando las 17 atenciones descritas en el examen y sus correspondientes filas del archivo de 2019, conservando el formato original de 20 columnas.

Guardar mano.csv en datos/manual/.

Guardar las particiones generadas en datos/particiones/.

No publicar los datasets originales ni sus particiones en GitHub.

### Distribución de datasets entre integrantes

El archivo datasets.rar será compartido por el coordinador
mediante un medio externo a GitHub.

Después de clonar el repositorio, cada integrante deberá:

1. Obtener datasets.rar.
2. Extraer el CSV correspondiente a su periodo asignado.
3. Copiarlo en datos/raw/.
4. Renombrarlo según el nodo asignado: a1.csv, a2.csv,
   a3.csv, a4.csv o a5.csv.
5. Verificar que el archivo existe y contiene las 20 columnas.
6. Registrar la verificación en avance.md.

El nodo coordinador deberá disponer de los cinco CSV.

Si el asistente de IA no encuentra el CSV correspondiente,
deberá solicitar al integrante que lo coloque en la ruta
indicada antes de continuar con el análisis.

Los CSV no deben subirse al repositorio GitHub.

## 7. Reglas de desarrollo de Fissal.hs

Conservar el programa original proporcionado por el docente.

Completar exclusivamente las funciones pendientes, salvo que una modificación adicional resulte necesaria y sea aprobada por el coordinador.

Funciones pendientes:

- H1: edad.
- H2: fila.
- H3: combinación de Canasta.
- H4: canastas.
- H5: contar.
- H6: combinación de Conteos.
- H7: reglas.

Comentar el código implementado de manera clara y breve.

Preservar las firmas de las funciones, los nombres de los tipos de datos y los modos de ejecución originales.

No sustituir Haskell por otro lenguaje para resolver el programa principal.

Se permite utilizar scripts auxiliares para inspeccionar datos, automatizar pruebas y capturar mediciones.

Antes de modificar Fissal.hs, verificar si otro integrante está trabajando sobre el mismo archivo.

Los cambios del código principal deben ser coordinados por nodo_01.

## 8. Resolución de las preguntas

### Pregunta 1. Los datos y su lectura

- Contar registros de cada periodo.
- Contar pacientes distintos.
- Determinar rangos de fechas.
- Identificar columnas constantes.
- Detectar atenciones fuera del periodo.
- Experimentar con readFile de Prelude y documentar su comportamiento real.
- Examinar la codificación y justificar ByteString.
- Verificar las 20 columnas.
- Completar H1 y H2.
- Mostrar la transformación de las dos primeras filas del archivo correspondiente.

Cada nodo realizará el análisis de su periodo. El coordinador consolidará los cinco resultados.

### Pregunta 2. Cálculo manual

- Construir las canastas a partir de las 17 atenciones.
- Calcular los ítems frecuentes.
- Calcular los pares frecuentes.
- Aplicar la propiedad de Apriori.
- Calcular soporte, confianza y lift de las reglas solicitadas.
- Interpretar los resultados.
- Verificar los cálculos ejecutando el programa con mano.csv.

Utilizar el soporte mínimo y la confianza indicados por el examen.

El cálculo manual excluye la región. Si el programa general incluye dicho atributo, comparar específicamente los ítems y reglas del cálculo solicitado, sin alterar innecesariamente el programa.

### Pregunta 3. Minería en una computadora

- Completar H3 a H7.
- Explicar la asociatividad y los elementos neutros.
- Compilar con optimización y soporte multihilo.
- Ejecutar sobre los cinco CSV con un núcleo.
- Ejecutar utilizando los núcleos disponibles.
- Registrar tiempo elapsed, memoria máxima y aceleración.
- Estimar la fracción paralelizable mediante la ley de Amdahl.
- Obtener las 15 reglas con mayor lift.

Utilizar soporte mínimo 0.01 y confianza mínima 0.3.

La ejecución local será la referencia para los experimentos distribuidos.

### Pregunta 4. Minería en el clúster

Utilizar cinco computadoras reales conectadas mediante Tailscale.

Escenario A:

- Cada nodo procesa su CSV asignado.
- Cada nodo genera su archivo .cnt.
- Los cinco archivos .cnt se concentran en el coordinador.
- El coordinador fusiona los conteos y genera las reglas globales.

Escenario B:

- Cada nodo divide su CSV en cinco particiones.
- La asignación se realiza mediante hashPaciente(documento) mod 5.
- Las particiones se distribuyen al nodo correspondiente.
- Cada nodo reúne sus cinco particiones, una de cada periodo.
- Cada nodo genera su archivo .cnt.
- El coordinador fusiona los cinco archivos .cnt.
- Comparar los resultados con el escenario A y la ejecución local.

Comprobar que todas las atenciones de un mismo paciente se asignan al mismo nodo en el escenario B.

Responder también las preguntas teóricas sobre transacciones, fusión de conteos, confianza global y poda distribuida.

### Pregunta 5. Mediciones e interpretación

- Medir las fases de partición, transferencia, conteo y fusión.
- Registrar el tamaño en bytes de los archivos transferidos.
- Comparar los tiempos de los escenarios A y B con la ejecución local.
- Diferenciar el tiempo total del experimento de la suma de los tiempos individuales de los nodos.
- Analizar el costo de comunicación y la localidad de los datos.
- Clasificar reglas útiles, triviales y negativas.
- Analizar reglas con confianza cercana a uno.
- Comparar las reglas de los cinco periodos por separado.
- Formular dos recomendaciones sustentadas en reglas reales.

No inventar tiempos, cantidades, reglas ni resultados.

## 9. Compatibilidad y reproducibilidad

Todos los nodos deberán utilizar la misma versión aprobada de Fissal.hs para los experimentos finales, identificada mediante el mismo commit de Git.

Registrar en cada ejecución:

- Nodo responsable.
- Fecha y hora.
- Commit del código utilizado.
- Comando ejecutado.
- Parámetros.
- Archivos de entrada.
- Cantidad de núcleos utilizados.
- Resultados obtenidos.
- Tiempo de ejecución.
- Memoria máxima, cuando corresponda.

Conservar las salidas originales de consola, incluyendo las estadísticas generadas por +RTS -s.

Distinguir claramente las pruebas preliminares de los experimentos definitivos.

El coordinador definirá el protocolo común de medición antes de ejecutar los escenarios distribuidos.

## 10. Evidencias

Cada integrante guardará sus propias evidencias dentro de nodos/nodo_XX/evidencias/.

### Protocolo de captura de evidencias

Este protocolo es obligatorio para los cinco nodos. Para cada actividad relevante del examen, el asistente deberá:

1. Indicar qué actividad se está realizando.
2. Proporcionar el comando exacto que debe ejecutar el integrante, adaptado a su sistema operativo y desde una ruta de trabajo indicada.
3. Explicar brevemente qué resultados se deben observar, sin anticipar resultados no verificados.
4. Indicar cuándo tomar la captura de pantalla, después de que el comando termine correctamente y sus resultados sean visibles y legibles.
5. Especificar la ruta y el nombre exacto con el que debe guardarse la captura en formato PNG.
6. Guardar también la salida textual original cuando contenga resultados, versiones, estadísticas o mediciones, incluyendo salida de error cuando forme parte de las estadísticas o del diagnóstico necesario.
7. Esperar a que el integrante confirme que guardó la captura antes de dar por cerrada su captura de evidencia o continuar con la siguiente actividad.
8. Verificar la existencia del archivo cuando tenga acceso a la carpeta. Si no tiene acceso, registrar la confirmación del integrante y dejar explícitamente pendiente la verificación del archivo.
9. Registrar la evidencia en avance.md, indicando la actividad que respalda, la ruta, el título sugerido de la figura y una breve interpretación del resultado. Distinguir capturas pendientes, confirmadas por el integrante y verificadas en la carpeta; no marcar una captura como realizada si aún no existe.

Las capturas deben mostrar resultados reales, legibles y correctamente ejecutados. No incluir errores transitorios innecesarios en las evidencias finales ni exponer contraseñas, claves, tokens, información de pacientes u otros datos sensibles. Conservar los registros originales de diagnóstico necesarios para la trazabilidad; seleccionar para las figuras las ejecuciones correctas, sin alterar ni fabricar resultados.

Las capturas complementan los archivos TXT; no los sustituyen. Las estadísticas de +RTS -s, las mediciones y las salidas de experimentos deben conservarse en texto, completas y con sus comandos. Al capturar una salida textual ya guardada, identificarla como registro de una ejecución anterior; no presentarla como una nueva ejecución. Si se repite un comando, registrar la nueva fecha y salida sin sobrescribir la evidencia anterior.

### Organización y nombres

Utilizar nombres descriptivos, numerados y consistentes entre los cinco nodos. Para la misma actividad, mantener la misma subcarpeta y nombre base, cambiando únicamente nodo_XX en la ruta. El coordinador mantendrá la correspondencia común entre actividad y nombre; los comandos y los resultados se adaptarán a cada computadora.

Guardar las capturas de hardware y software en sus respectivas subcarpetas y las del examen en la subcarpeta de la pregunta o escenario correspondiente. Ejemplos de rutas:

- nodos/nodo_XX/evidencias/hardware/01_sistema_operativo.png
- nodos/nodo_XX/evidencias/hardware/02_procesador_nucleos.png
- nodos/nodo_XX/evidencias/software/01_entorno_git.png
- nodos/nodo_XX/evidencias/software/02_version_ghc.png
- nodos/nodo_XX/evidencias/software/03_dependencias.png

Asociar cada PNG con su TXT original en avance.md. Cuando una actividad requiera varias imágenes, añadir sufijos correlativos _01, _02, etc. sin sobrescribir archivos existentes. Conservar los nombres de los TXT históricos y enlazarlos con las nuevas capturas; no renombrarlos solo para aplicar esta convención. Ejemplos de archivos textuales:

- 01_hardware.txt
- 02_version_ghc.txt
- 03_dependencias.txt
- 04_conectividad.txt
- 05_analisis_csv.txt
- 06_conteo_escenario_A.txt

Los resultados consolidados de cada pregunta se guardarán en resultados/pregunta_XX/.

Todas las evidencias servirán posteriormente para elaborar el informe académico. No presentar resultados simulados como si procedieran de computadoras reales ni generar capturas ficticias para completar registros pendientes.

## 11. Colaboración mediante GitHub

Ramas individuales:

- nodo-01
- nodo-02
- nodo-03
- nodo-04
- nodo-05

La rama main contiene la versión integrada y aprobada del proyecto.

Antes de comenzar una tarea:

- Comprobar la rama activa.
- Verificar los cambios locales.
- Consultar los cambios remotos.
- Leer los archivos avance.md relevantes.
- Identificar posibles conflictos.

Cada integrante debe trabajar principalmente dentro de su carpeta asignada.

No sobrescribir el trabajo de otro integrante.

No modificar la rama main directamente sin coordinación.

Realizar commits descriptivos e informar al coordinador cuando una actividad esté lista para integrarse.

No eliminar trabajo ajeno ni ejecutar operaciones destructivas de Git sin autorización.

## 12. Seguridad y privacidad

El repositorio será privado.

No publicar:

- Datasets originales.
- Particiones CSV.
- Contraseñas.
- Claves privadas SSH.
- Tokens.
- Credenciales de acceso.
- Información innecesaria que pueda identificar pacientes.

El coordinador podrá utilizar SSH para administrar los experimentos únicamente con autorización de los propietarios de las computadoras.

No desactivar controles de seguridad ni introducir credenciales en los archivos del proyecto.

## 13. Actualización del avance

Después de cada actividad, actualizar avance.md indicando:

- Actividad realizada.
- Estado: pendiente, en progreso, completada o bloqueada.
- Archivos generados o modificados.
- Resultados verificados.
- Evidencias guardadas.
- Incidencias y dependencias con otros nodos.
- Siguiente actividad.

No marcar una actividad como completada si no se verificaron sus resultados.

## 14. Informe final

El informe será elaborado posteriormente con ChatGPT a partir de las evidencias y resultados obtenidos por los cinco integrantes.

Por tanto, Codex debe conservar la información necesaria para responder las cinco preguntas en orden.

Las tablas, métricas e interpretaciones deben estar respaldadas por datos reales.

No inventar evidencias, entrevistas, ejecuciones ni conclusiones.

## 15. Principio fundamental

Resolver exactamente lo solicitado en el examen, manteniendo la compatibilidad entre los nodos, la trazabilidad de los resultados y la participación de los cinco integrantes.

## 16. Bitácora general y continuidad entre nodos

Consultar BITACORA.md antes de comenzar cualquier actividad.

Revisar los avances y configuraciones de los nodos anteriores
para reutilizar procedimientos verificados.

Después de cada actividad, actualizar el avance.md del nodo
correspondiente con los comandos, resultados, modificaciones,
evidencias, incidencias y recomendaciones.

El coordinador consolidará estos registros en BITACORA.md.

No eliminar registros anteriores ni sobrescribir avances
de otros integrantes.

Utilizar la bitácora y las evidencias como fuente de referencia
para el informe final.
