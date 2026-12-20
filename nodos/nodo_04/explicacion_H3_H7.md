# H3 a H7

- **H3, unir canastas:** edad mínima (`min`) y unión de ítems (`S.union`).
- **H4, una canasta por paciente:** `fila` sobre cada línea, descarta `Nothing` y `M.fromListWith (<>)` une las del mismo documento.
- **H5, contar:** por canasta suma 1 a N, a cada ítem y a cada par (x, y) con x < y (los ítems salen ordenados). Sin poda.
- **H6, unir conteos:** suma N y suma mapas con `M.unionWith (+)`.
- **H7, reglas:** ítems frecuentes (soporte ≥ minsup); solo pares de ítems frecuentes (Apriori) con soporte ≥ minsup; en ambos sentidos, confianza ≥ minconf; orden por lift descendente.

## Asociatividad y neutros
`min`, unión de conjuntos, suma y `unionWith (+)` son asociativas y conmutativas, así que el orden y la agrupación no cambian el resultado.
Neutro de Canasta: `(maxBound, vacío)` (no se declara `Monoid` porque el programa no lo necesita). Neutro de Conteos: `(0, vacío, vacío)`, declarado como `mempty`.

## Medidas (N canastas, n = conteo)
- soporte(X→Y) = n(X,Y) / N
- confianza(X→Y) = n(X,Y) / n(X)
- lift(X→Y) = confianza / (n(Y) / N). Mayor que 1: asociación positiva; 1: independencia; menor que 1: negativa.
