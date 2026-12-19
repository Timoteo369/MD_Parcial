# Minería de Datos — Tercer Examen Parcial

## Reglas de asociación distribuidas en Haskell

Universidad Nacional de San Antonio Abad del Cusco.

Proyecto académico orientado a la minería de reglas de asociación sobre registros de atenciones oncológicas del FISSAL, utilizando procesamiento local, paralelo y distribuido.

## Objetivos

- Analizar registros de atenciones oncológicas.
- Construir canastas por paciente.
- Identificar ítems y pares frecuentes.
- Calcular soporte, confianza y lift.
- Implementar el procesamiento mediante cinco nodos reales.
- Comparar el rendimiento de los escenarios local y distribuido.

## Integrantes y nodos

| Nodo | Integrante | Periodo | Rol |
|---|---|---|---|
| nodo_01 | Timoteo Quispe Merma | 2019 | Coordinador y trabajador |
| nodo_02 | Pendiente | 2020 | Trabajador |
| nodo_03 | Pendiente | 2021 | Trabajador |
| nodo_04 | Pendiente | 2022 | Trabajador |
| nodo_05 | Pendiente | 2023 | Trabajador |

## Tecnologías

- Haskell y GHC.
- Paquete parallel.
- Tailscale.
- OpenSSH y SCP.
- Git y GitHub.

## Estructura del proyecto

- AGENTS.md: instrucciones para los asistentes de IA.
- BITACORA.md: registro general de avances.
- Fissal.hs: programa principal.
- docs/: materiales del examen.
- datos/: datasets locales y particiones.
- scripts/: herramientas auxiliares.
- nodos/: configuraciones, avances y evidencias individuales.
- resultados/: resultados consolidados por pregunta.
- informe/: informe final.

## Metodología de colaboración

Cada integrante trabajará en su propia rama y documentará sus actividades dentro de la carpeta de su nodo.

Antes de comenzar, consultar AGENTS.md, BITACORA.md y los avances de los demás integrantes.

El coordinador será responsable de integrar los cambios y mantener la versión común del programa.

## Compilación

Desde la raíz del proyecto:

```bash
ghc -O2 -threaded -rtsopts Fissal.hs
```

## Datos

Los archivos CSV originales no se incluyen en el repositorio.

Cada integrante deberá obtener los materiales originales del examen y colocar su archivo asignado en datos/raw/.

## Estado

Proyecto en desarrollo. Los resultados definitivos serán incorporados después de realizar las ejecuciones y verificaciones correspondientes.

