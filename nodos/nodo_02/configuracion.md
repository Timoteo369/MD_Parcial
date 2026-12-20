# Configuración del nodo 02

Responsable: Richard Braulio Puma Condori. Trabajador, periodo 2020 (`a2.csv`).
Actualización: 19/12/2026, 18:13 (UTC-05:00). Rama: `nodo-02`.
Commit base de referencia: `a652f1f948213257cc6980481c2ea86e32303931`.
Estado: **configuración local, Pregunta 1 (a–d), Escenario A (`nodo_02.cnt`), partición Escenario B (`p0..p4`, `p1` conservada) y Pregunta 5.c completados con TXT y PNG verificados**; distribución coordinada de particiones, conteo recibido y fusión global pendientes con `nodo_01`.

## Características verificadas

| Componente | Resultado |
|---|---|
| Sistema | Microsoft Windows 11 Pro, versión `10.0.26300` (Build `26300`), 64 bits |
| Procesador | 11th Gen Intel(R) Core(TM) i5-1135G7 @ 2.40GHz; 4 núcleos físicos, 8 lógicos |
| RAM utilizable | 8 254 660 608 bytes (~7,69 GiB); libre al medir: 785 464 KB |
| Almacenamiento | WDC PC SN530 SDBPNPZ-512G-1006 (512 105 932 800 bytes) |
| Espacio del proyecto (`C:\`) | 357 483 769 856 bytes totales; 130 843 365 376 bytes disponibles (~121,86 GiB) |
| Git | `git version 2.52.0.windows.1` |
| OpenSSH | Cliente (`ssh.exe`, `scp.exe`) y servidor **`sshd`** (OpenSSH Preview `10.4.0.0`, `Running`, inicio automático, TCP/22 `Listen` en `0.0.0.0` y `::`, `127.0.0.1:22` `TcpTestSucceeded: True`). Regla firewall `OpenSSH-Server-In-TCP` habilitada y restringida a `LocalAddress 100.89.203.74` ← `RemoteAddress 100.70.28.76`; regla duplicada `OpenSSH SSH Server Preview (sshd)` deshabilitada (`Enabled: False`). Usuario Windows: `desktop-5ae5ug5\user`. |
| Python | `python.exe` (Python 3.11) |
| GHC / Cabal | GHC 9.10.3; cabal-install 3.16.1.0 (instalado vía GHCup en `C:\ghcup`) |
| Dependencias | `base-4.20.2.0`; `bytestring-0.12.2.0`; `containers-0.7`; `deepseq-1.5.0.0`; `parallel-3.3.0.0` |
| Tailscale | Tailscale `1.106.6` conectado a `timoteo369.github` (`desktop-5ae5ug5`, IPv4 `100.89.203.74`, IPv6 `fd7a:115c:a1e0::ad38:cb4c`, cuenta `RichardPumaC@`) |

## Evidencias (TXT + PNG verificados)

- Hardware: [01_hardware.txt](evidencias/hardware/01_hardware.txt) | [01_hardware.png](evidencias/hardware/01_hardware.png)
- Software: [01_inspeccion_entorno.txt](evidencias/software/01_inspeccion_entorno.txt) | [02_ghc_paquetes.txt](evidencias/software/02_ghc_paquetes.txt) | [02_ghc_paquetes.png](evidencias/software/02_ghc_paquetes.png) | [04_conectividad.txt](evidencias/software/04_conectividad.txt) | [05_openssh_server.txt](evidencias/software/05_openssh_server.txt) | [06_firewall_ssh_tailscale.txt](evidencias/software/06_firewall_ssh_tailscale.txt)
- Pregunta 1 (a–d): [01_analisis_a2_csv.txt](evidencias/pregunta_01/01_analisis_a2_csv.txt) | [01_analisis_a2_csv.png](evidencias/pregunta_01/01_analisis_a2_csv.png) | [02_prueba_readfile.txt](evidencias/pregunta_01/02_prueba_readfile.txt) | [02_prueba_readfile.png](evidencias/pregunta_01/02_prueba_readfile.png) | [03_pruebas_h1_h2.txt](evidencias/pregunta_01/03_pruebas_h1_h2.txt) | [03_pruebas_h1_h2.png](evidencias/pregunta_01/03_pruebas_h1_h2.png)
- Escenario A: [01_contar_real.txt](evidencias/escenario_A/01_contar_real.txt) | [01_contar_real.png](evidencias/escenario_A/01_contar_real.png) | [nodo_02.cnt](../../resultados/pregunta_04/escenario_A/nodo_02.cnt)
- Escenario B (partición): [01_particionar_real.txt](evidencias/escenario_B/01_particionar_real.txt) | [01_particionar_real.png](evidencias/escenario_B/01_particionar_real.png) | [02_verificacion_particiones.txt](evidencias/escenario_B/02_verificacion_particiones.txt) | [02_verificacion_particiones.png](evidencias/escenario_B/02_verificacion_particiones.png)
- Pregunta 5.c (periodo 2020): [01_reglas_periodo_a2.txt](evidencias/pregunta_05/01_reglas_periodo_a2.txt) | [01_reglas_periodo_a2.png](evidencias/pregunta_05/01_reglas_periodo_a2.png)
