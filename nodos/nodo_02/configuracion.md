# Configuración del nodo 02

Responsable: Richard Braulio Puma Condori. Trabajador, periodo 2020 (`a2.csv`).
Actualización: 19/12/2026, 18:13 (UTC-05:00). Rama: `nodo-02`.
Commit base de referencia: `a652f1f948213257cc6980481c2ea86e32303931`.
Estado: **hardware, Haskell (GHC 9.10.3 + `parallel`), Tailscale y OpenSSH Server (`sshd`) configurados localmente**; `nodo-01` visible en Tailscale (`tesla369`, `100.70.28.76`); copia propuesta `nodos/nodo_02/Fissal.hs` (desde `origin/nodo-04@351d62e`) compilada y probada para actividad `1(d)` bajo `desktop-5ae5ug5\user`.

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

## Evidencias

- [Inspección inicial del entorno y Git](evidencias/software/01_inspeccion_entorno.txt)
- [Verificación de GHC, Cabal y dependencias](evidencias/software/02_ghc_paquetes.txt)
- [Instalación y estado de Tailscale](evidencias/software/04_conectividad.txt)
- [Instalación y verificación de OpenSSH Server (sshd)](evidencias/software/05_openssh_server.txt)
- [Restricción de firewall SSH a IPs de Tailscale](evidencias/software/06_firewall_ssh_tailscale.txt)
- [Pruebas H1 y H2 (actividad 1.d) sobre a2.csv](evidencias/pregunta_01/03_pruebas_h1_h2.txt)
- [Inventario de hardware y sistema operativo](evidencias/hardware/01_hardware.txt)
