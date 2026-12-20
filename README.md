# Minería de Datos — Tercer Examen Parcial

## Reglas de asociación distribuidas en Haskell

Universidad Nacional de San Antonio Abad del Cusco (UNSAAC).

Proyecto académico de minería de reglas de asociación sobre
registros de atenciones oncológicas del FISSAL, mediante
procesamiento secuencial, paralelo y distribuido.

## Integrantes

| Nodo | Integrante | Periodo | Dataset | Rol |
|---|---|---|---|---|
| 01 | Timoteo Quispe Merma | 2019 | a1.csv | Coordinador y trabajador |
| 02 | Richard Braulio Puma Condori | 2020 | a2.csv | Trabajador |
| 03 | Aracely Fiorela Corampa Palacios | 2021 | a3.csv | Trabajadora |
| 04 | Héctor | 2022 | a4.csv | Trabajador |
| 05 | Jhon William Huanca Alcca | 2023 | a5.csv | Trabajador |

## Objetivos

- Analizar los registros de atenciones oncológicas.
- Construir canastas agrupadas por paciente.
- Identificar ítems y pares frecuentes.
- Calcular soporte, confianza y lift.
- Implementar las funciones H1-H7 en Haskell.
- Comparar el procesamiento local, paralelo y distribuido.
- Evaluar la utilidad de las reglas obtenidas para FISSAL.

## Tecnologías

- Haskell y GHC.
- bytestring, containers, deepseq y parallel.
- Tailscale.
- OpenSSH y SCP.
- Git y GitHub.
- Linux, Windows, macOS y WSL2.

## Arquitectura distribuida

El proyecto utiliza cinco computadoras reales interconectadas
mediante Tailscale, con acceso SSH autenticado por clave pública.

El nodo 01 coordina la distribución, ejecución, recuperación
y consolidación de resultados.

### Escenario A

Cada nodo procesa el archivo correspondiente a su periodo.
Los conteos parciales se recuperan mediante SCP y se fusionan
en el nodo coordinador.

Un paciente presente en diferentes periodos puede contribuir
a varias canastas en este escenario.

### Escenario B

Cada archivo se divide en cinco particiones mediante una función
hash aplicada al identificador del paciente.

Las particiones se redistribuyen para garantizar que las
atenciones de un mismo paciente sean procesadas por un único nodo.

Posteriormente, los cinco conteos parciales se fusionan
en el coordinador.

## Estructura del repositorio

- AGENTS.md: instrucciones de trabajo.
- BITACORA.md: registro cronológico de actividades.
- Fissal.hs: implementación común de H1-H7.
- docs/: enunciado y materiales del examen.
- datos/: estructura local de datasets y particiones.
- scripts/: herramientas auxiliares.
- nodos/: configuraciones, avances y evidencias individuales.
- resultados/: resultados experimentales consolidados.
- informe/: espacio destinado al informe final.

## Compilación

Se requiere GHC con los paquetes bytestring, containers,
deepseq y parallel disponibles.

Desde la raíz del proyecto:

```bash
ghc -O2 -threaded -rtsopts \
    -package bytestring \
    -package containers \
    -package deepseq \
    -package parallel \
    -o Fissal Fissal.hs
```

## Modos de ejecución

### Procesamiento local secuencial

```bash
./Fissal local 0.01 0.30 datos/raw/a{1..5}.csv +RTS -N1 -s -RTS
```

### Procesamiento local paralelo

Ejemplo con ocho capacidades de ejecución:

```bash
./Fissal local 0.01 0.30 datos/raw/a{1..5}.csv +RTS -N8 -s -RTS
```

### Generación de conteos parciales

```bash
mkdir -p resultados/temporal

./Fissal contar resultados/temporal/nodo_01.cnt \
    datos/raw/a1.csv +RTS -N1 -s -RTS
```

### Particionamiento por paciente

```bash
mkdir -p datos/particiones
cp datos/raw/a1.csv datos/particiones/a1.csv

./Fissal particionar 5 datos/particiones/a1.csv +RTS -N1 -s -RTS
```

Se generan las particiones p0, p1, p2, p3 y p4.

### Reproducción del escenario A real

```bash
./Fissal fusionar 0.01 0.30 \
    resultados/escenario_A/real/nodo_0{1..5}.cnt \
    +RTS -N1 -s -RTS
```

### Reproducción del escenario B real

```bash
./Fissal fusionar 0.01 0.30 \
    resultados/escenario_B/real/nodoB_0{1..5}.cnt \
    +RTS -N1 -s -RTS
```

Estas dos últimas ejecuciones reproducen la fusión utilizando
los conteos conservados, sin requerir la conexión de los cinco nodos.

## Resultados definitivos

Los cinco archivos contienen 2 201 746 atenciones,
con un tamaño total de 662 026 430 bytes.

| Indicador | Escenario A | Escenario B |
|---|---:|---:|
| Computadoras participantes | 5 | 5 |
| Canastas | 226570 | 130973 |
| Ítems distintos | 24 | 24 |
| Reglas de asociación | 172 | 190 |
| Soporte mínimo | 0.01 | 0.01 |
| Confianza mínima | 0.30 | 0.30 |

El escenario A real coincide con las 172 reglas de referencia.
El escenario B real coincide con las 190 reglas obtenidas
mediante procesamiento local.

Se identificaron 50 542 pacientes presentes en más de un
periodo, equivalentes al 38.59 % de los pacientes únicos.

### Rendimiento local del nodo 01

| Configuración | Tiempo transcurrido |
|---|---:|
| N1 | 6.291 s |
| N8 | 2.946 s |

Aceleración observada: 2.1354 veces.

## Evidencias y reproducibilidad

- [Nodo 01 — Coordinación y experimentos globales](nodos/nodo_01/)
- [Nodo 02 — Periodo 2020](nodos/nodo_02/)
- [Nodo 03 — Periodo 2021](nodos/nodo_03/)
- [Nodo 04 — Periodo 2022](nodos/nodo_04/)
- [Nodo 05 — Periodo 2023](nodos/nodo_05/)
- [Conteos reales del escenario A](resultados/escenario_A/real/)
- [Conteos reales del escenario B](resultados/escenario_B/real/)
- [Recomendaciones para FISSAL](resultados/pregunta_05/01_recomendaciones_fissal.md)

Las simulaciones preliminares se conservan como resultados
de referencia y se distinguen de las ejecuciones distribuidas reales.

## Protección de datos

Los archivos CSV originales y sus particiones no se incluyen
en el repositorio.

Se conservan los conteos agregados, resultados, código fuente
y evidencias experimentales.

Las reglas de asociación describen relaciones estadísticas
y no demuestran causalidad ni constituyen indicaciones clínicas.

## Estado del proyecto

- Configuración de los cinco nodos completada.
- Implementación H1-H7 completada.
- Actividades experimentales de las preguntas 1-5 desarrolladas.
- Escenarios distribuidos A y B ejecutados en cinco computadoras.
- Resultados y evidencias conservados.
- Cinco ramas integradas sin conflictos.
- Informe académico final pendiente de consolidación.
