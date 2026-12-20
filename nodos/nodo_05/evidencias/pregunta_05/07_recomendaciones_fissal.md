# Pregunta 5 (5.b, 5.c) y recomendaciones para FISSAL — nodo_05 (William Huanca)

Datos: 5 periodos juntos (a1..a5), 130 973 canastas (una por paciente), 24 items, minsup 0.01, minconf 0.3, 190 reglas.
Código: commit 351d62e (SHA-256 Fissal.hs 00c15db3…99e8). Evidencia: `06_clasificacion_reglas.txt/.png`.

## 5.b Clasificación de reglas (resultados reales)

| Clase | Regla | Soporte | Confianza | Lift |
|---|---|---|---|---|
| Útil | G:LEUCEMIA → S:HOSP | 0.0404 | 0.4942 | 2.78 |
| Útil | S:CE_NOMED → S:EMERG | 0.0381 | 0.5126 | 2.60 |
| Útil | EDAD<18 → G:LEUCEMIA | 0.0304 | 0.7373 | 9.03 |
| Trivial | G:PROSTATA → SEXO:M | 0.1047 | 0.9993 | 3.35 |
| Trivial | G:CUELLO_UTERINO → SEXO:F | 0.2551 | 0.9999 | 1.42 |
| Trivial | S:CE_NOMED → S:CE | 0.0737 | 0.9906 | 1.23 |
| Negativa | EDAD<18 → SEXO:F | 0.0186 | 0.4505 | 0.64 |
| Negativa | G:LEUCEMIA → SEXO:F | 0.0387 | 0.4745 | 0.68 |

Notas de interpretación:
- Triviales: el consecuente casi está determinado por el antecedente (sexo del cáncer ginecológico o de próstata; el servicio CE_NOMED forma parte de la consulta externa). Confianza alta no implica información nueva.
- Reglas recíprocas (G:LEUCEMIA → EDAD<18, SEXO:M → G:PROSTATA) cumplen el criterio de "útil" pero repiten la información de su regla de ida; no se cuentan como hallazgos independientes.
- Negativas (lift < 0.8, 7 reglas con ese corte; 63 de 190 con lift < 1): el antecedente y el consecuente aparecen juntos menos de lo esperado por azar. Por ejemplo, entre menores de 18 años las mujeres son menos de lo esperado (0.45 frente al 0.5+ de base). Es una asociación negativa, no una prohibición.
- **G:PROSTATA → SEXO:M (conf 0.9993).** De 13 727 pacientes con grupo próstata, 13 717 figuran como masculino y 10 como femenino. Esas 10 excepciones (0.07 %) **no se asumen como error**: son una hipótesis a verificar. Posibles explicaciones: error de registro del sexo, error en la asignación del grupo de diagnóstico, o una inconsistencia del origen de datos. Se necesita revisar los registros con FISSAL antes de decidir (no se corrigen ni se eliminan).

## 5.c Consolidación con la comparación de 5 periodos

- Reglas por periodo (2019..2023): 136, 152, 171, 184, 184; con los 5 juntos: 190.
- Presentes en los 5 periodos: 112 de 195 reglas distintas (57 %). El resto aparece solo en algunos periodos.
- Estables (lift en los 5 periodos): EDAD<18 ↔ G:LEUCEMIA (10.75, 8.01, 7.99, 9.22, 9.67); SEXO:M → G:PROSTATA (3.25–3.68); G:PROSTATA → SEXO:M; EDAD<18 → SEXO:F (0.59–0.67); G:LEUCEMIA → SEXO:F (0.64–0.69).
- No estables: G:LEUCEMIA → S:HOSP falta en el tercer periodo (lifts 3.28, 2.61, —, 2.99, 3.10); S:CE_NOMED → S:EMERG falta en el primero (—, 1.98, 2.39, 2.82, 3.12; tendencia creciente); S:CE_NOMED → S:QX_AMB solo aparece en 2 periodos.
- G:MAMA → EDAD60+ tiene lift 0.71–0.82: se acerca a la independencia, no se toma como regla negativa firme.
- Criterio de consolidación: una regla se considera sólida si cumple los umbrales con los 5 periodos juntos **y** mantiene lift de signo constante en los periodos donde aparece; si falta en algún periodo se reporta con esa salvedad.
- Cautela: cada archivo es un "periodo" por nombre; las fechas reales se solapan (p. ej. a2 tiene 49.6 % de atenciones con fecha fuera de su periodo), y 38.6 % de los pacientes aparecen en más de un archivo.

## Recomendaciones para FISSAL

**1. Anticipar la hospitalización en leucemia y población pediátrica.**
Evidencia: EDAD<18 → G:LEUCEMIA (sop 0.0304, conf 0.7373, lift 9.03, estable en los 5 periodos) y G:LEUCEMIA → S:HOSP (sop 0.0404, conf 0.4942, lift 2.78, presente en 4 de 5 periodos). Cerca de la mitad de los pacientes con leucemia tiene hospitalización registrada, 2.8 veces más que en el conjunto. Se recomienda reservar presupuesto y simplificar la autorización de hospitalización para leucemia, con atención prioritaria a menores de 18 años, y monitorear esa regla cada periodo.
Asociación ≠ causalidad: estar en el grupo leucemia no "causa" hospitalizar; el tratamiento (p. ej. quimioterapia) suele requerir internamiento, y la edad no es la causa de la hospitalización sino un marcador del tipo de cáncer.

**2. Revisar la continuidad de atención en la categoría S:CE_NOMED (señal de alerta de emergencia).**
Evidencia: S:CE_NOMED → S:EMERG (sop 0.0381, conf 0.5126, lift 2.60, con lift creciente 1.98 → 3.12 entre 2020 y 2023) y S:CE_NOMED → S:QX_AMB (conf 0.3808, lift 2.62, solo en 2 periodos). Los pacientes de esta categoría pasan por emergencia con una frecuencia 2.6 veces mayor. Se recomienda auditar el flujo de atención de estos pacientes y evaluar un seguimiento temprano, empezando con una muestra.
Asociación ≠ causalidad: la regla no demuestra que la falta de atención produzca las emergencias; puede reflejar pacientes más graves que ya requerían ambas atenciones. Para confirmar causa haría falta un análisis adicional (por ejemplo, comparar grupos de gravedad similar).

Límites generales: las reglas describen coocurrencia por paciente en estos archivos, no efectos de intervenciones, y la confianza no depende de la causa. Antes de actuar hay que validar con personal clínico de FISSAL.
