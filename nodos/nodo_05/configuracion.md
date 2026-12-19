
## Registro del nodo_05 (periodo 2023) — Jhon William Huanca Alcca — 19/12/2026

### Hardware
- Sistema: Ubuntu 22.04.5 LTS (jammy) sobre WSL2, kernel 6.18.58.1-microsoft-standard-WSL2
- Procesador: AMD Ryzen 7 260 w/ Radeon 780M
- Núcleos: 8 físicos, 2 hilos por núcleo, 16 lógicos (nproc = 16), 1 socket
- RAM visible en WSL: 11 GiB (swap 3 GiB)
- Disco: 1007 GB, 946 GB disponibles
- Evidencias: evidencias/hardware/01 a 03 (.png y .txt)

### Software
- Git 2.34.1, rama nodo-05, commit base a652f1f
- GHC 9.10.3, Cabal 3.16.1.0
- Paquetes: parallel 3.3.0.0, deepseq 1.5.0.0, containers 0.8.1, bytestring 0.12.2.0
- Fissal.hs (original) compila con ghc -O2 -threaded -rtsopts
- Incidencia: bytestring estaba oculto en el entorno de GHC; se resolvió con "cabal install --lib bytestring"
- Tailscale 1.106.6 (IP 100.85.121.68), SSH activo
- Evidencias: evidencias/software/01 a 04 (03_dependencias_intento1_error.txt conserva el diagnóstico)
