# Configuración del nodo 03

Responsable: Aracely Fiorela Corampa Palacios. Trabajadora, periodo 2021 (`a3.csv`).
Actualización: 19/12/2026, 19:46 (UTC-05:00). Rama: `nodo-03`.
Commit de referencia: `a652f1f`.
Estado: **nodo operativo**; Fissal.hs común compilado; escenarios A y B locales completados; intercambio y fusión pendientes.

## Características verificadas

| Componente | Resultado |
|---|---|
| Sistema | Microsoft Windows 11 Pro, versión 10.0.26300 (build 26300), 64 bits |
| Procesador | 11th Gen Intel Core i7-1165G7 @ 2.80 GHz; 4 núcleos físicos, 8 lógicos |
| RAM total | 12 657 680 384 bytes (11,79 GiB) |
| RAM libre al medir | 2 995 716 096 bytes (2,79 GiB), 19/12/2026 19:46:46 |
| Almacenamiento | NVMe INTEL SSDPEKNW512GZL, SSD, 512 110 190 592 bytes |
| Unidad C: | 473 218 506 752 bytes usados; 37 601 652 736 bytes libres (35,02 GiB) |
| Núcleos para `+RTS -N` | 8 (`NUMBER_OF_PROCESSORS`) |
| GHC / Cabal | GHC 9.10.3; cabal-install 3.16.1.0; GHCup 0.2.7.0 (instalado con GHCup) |
| Dependencias | base 4.20.2.0; bytestring 0.12.2.0; containers 0.7; deepseq 1.5.0.0; parallel 3.3.0.0 (cabal store) |
| Tailscale | 1.106.6; tailnet `timoteo369.github`; `desktop-bgdbmjq`, 100.71.234.16 |
| OpenSSH | Cliente 9.5p2; Server activo (Automatic); firewall solo 100.70.28.76 → 100.71.234.16; huella ED25519 `SHA256:dmZ/08P8Q6X7EIV3BLHzyp0X53m9xSE3XmV5+zU8MEY` |
| Acceso SSH | Usuario estándar `fissal` con clave pública del nodo_01; sin contraseña compartida |
| Fissal.hs común | `nodos/nodo_03/Fissal.hs`, idéntico a `351d62e:nodos/nodo_04/Fissal.hs`; SHA-256 `00C15DB3…99E8` |
| Ejecutable | `Fissal.exe` (raíz, ignorado por Git), `-O2 -threaded -rtsopts`, RTS `rts_thr`; SHA-256 `06C4E411…5EF0` |

Fuente: [salida original del hardware](evidencias/hardware/01_hardware.txt).
En el entorno de GHC de este nodo solo están expuestos base, parallel y monad-par; la compilación
requiere `-package bytestring -package containers -package deepseq -package parallel`, igual que en el nodo_01.
Fuentes: [pruebas de dependencias](evidencias/software/02_ghc_dependencias.txt),
[versiones de paquetes](evidencias/software/03_versiones_paquetes.txt).

La RAM libre varía con el uso; se volverá a medir antes de las ejecuciones del examen.