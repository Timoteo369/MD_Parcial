# Configuración del nodo 01

Responsable: Timoteo Quispe Merma. Coordinador y trabajador, periodo 2019.
Actualización: 19/12/2026, 15:55 (UTC-05:00). Rama: `nodo-01`.
Commit de referencia: `e998bdebc8b859d1d89da3865c4c728ddc3b435a`.
Estado: **registro de configuración local finalizado**, con el alcance verificado y los pendientes de integración indicados abajo.

## Características verificadas

| Componente | Resultado |
|---|---|
| Sistema | Arch Linux rolling, Linux 7.3.7-arch1-1, x86_64 |
| Procesador | Intel Core i5-1135G7; 4 núcleos físicos, 8 lógicos |
| RAM utilizable | 7 985 033 216 bytes, 7,437 GiB |
| Almacenamiento | NVMe WDC PC SN530, 512,110 GB |
| Espacio del proyecto | ext4; 386 338 598 912 bytes disponibles en la medición del 19/12/2026, 14:55:51 |
| GHC / Cabal | GHC 9.10.3; cabal-install 3.16.1.0 |
| Dependencias | base 4.20.2.0; bytestring 0.12.2.0; containers 0.7; deepseq 1.5.0.0; parallel 3.3.0.0 |

En el entorno actual de GHC, la compilación requiere exponer los paquetes con `-package bytestring -package containers -package deepseq -package parallel`. Las fuentes y TXT de comprobación se conservan en evidencias; Fissal.hs está intacto.

## Resultados locales de Tailscale, SSH y SCP

| Componente | Resultado final comprobado |
|---|---|
| Tailscale 1.106.6 | Servicio activo y habilitado; estado Running y online |
| OpenSSH 10.6p2 | Servicio sshd principal activo y habilitado |
| SSH autenticado | Correcto en prueba local aislada con servidor temporal en 127.0.0.1 |
| SCP sobre SSH/SFTP | Transferencia local correcta, salida 0; 142 bytes enviados y recibidos |
| Integridad | SHA-256 y comparación de bytes coincidentes |

SHA-256 de origen y recibido:

```text
cfeaa00482c7737fa8bb7e1916a55c3390cff5aabcd6e1bb0536da5015139da0
```

La transferencia se verificó a las 15:43:54 del 19/12/2026. Se utilizó un servidor temporal limitado a loopback, sin modificar el servicio SSH principal ni sus reglas. La autenticación del sshd principal (puerto 22) permanece pendiente; la prueba aislada no la sustituye. No se instalaron paquetes ni se habilitaron servicios por el asistente en esta comprobación.

Fuentes: [estado de servicios](evidencias/software/17_resultado_configuracion_local.txt), [transferencia y huellas originales](evidencias/software/18_transferencia_scp_local.txt), [resumen para captura final](evidencias/software/19_resumen_final_tailscale_ssh_scp.txt). El TXT 17 corresponde a una consulta anterior a la transferencia; el resumen final incorpora el resultado posterior del TXT 18.

## Evidencias seleccionadas para el informe

Una [captura final verificada](evidencias/software/11_resultado_final_tailscale_ssh_scp.png), confirmada por Timoteo y cotejada con el TXT 19: **Configuración local de Tailscale, SSH y transferencia SCP con integridad verificada**. La figura incluye expresamente el alcance local y aislado de la transferencia. Las capturas de instalaciones, activación, reinicios, claves, errores y diagnósticos quedan fuera del informe; el historial técnico se conserva sin eliminarlo. Evitar figuras redundantes y mantener los TXT originales.

## Revisión de restricciones SSH/Tailscale

Revisión directa de solo lectura en el anfitrión del 19/12/2026, 15:48, conservada en [TXT 20](evidencias/software/20_restricciones_ssh_tailscale.txt):

- TCP/22 escucha en todas las direcciones IPv4 e IPv6; la escucha no está limitada a la dirección Tailscale. Esto no determina por sí solo accesibilidad desde Internet o desde otros equipos.
- Tailscale: RunSSH=False y ShieldsUp=False. Se utiliza OpenSSH convencional; la función Tailscale SSH no está activa.
- En los archivos accesibles se observaron KbdInteractiveAuthentication=no y UsePAM=yes. La configuración efectiva completa requiere consulta administrativa.
- Las reglas activas del firewall no se han verificado con privilegios. Que nftables.service esté inactivo no permite concluir que no existan reglas en el kernel.

Timoteo confirmó desde Access controls que la política contiene el grant `src: ["*"]`, `dst: ["*"]`, `ip: ["*"]`. Este permiso general de red incluye TCP/22. La fuente es la revisión comunicada por el coordinador, no una exportación ni una consulta directa de la consola por el asistente: [registro del grant declarado](evidencias/software/21_politica_tailnet_declarada.txt). El permiso no demuestra autenticación SSH ni conectividad efectiva entre equipos.

Por decisión de Timoteo, la restricción específica se deja pendiente hasta incorporar los cinco nodos. No se modifica ahora la política ni el firewall. La configuración efectiva, reglas del firewall y autenticación del servidor principal se revisarán durante la integración; cualquier modificación requiere autorización.

## Pendientes

- Definir y aplicar, con autorización, restricciones específicas al incorporar los cinco nodos; grant general actual documentado.
- Verificar autenticación del sshd principal y completar lectura administrativa de su configuración y firewall.
- Conectividad entre computadoras: pendiente, no verificada.
- Consulta remota GitHub pendiente de la etapa inicial; sin commits ni publicaciones autorizados.

## Configuracion de la infraestructura distribuida

- Coordinador: nodo_01.
- Trabajadores: nodo_02, nodo_03, nodo_04 y nodo_05.
- Topologia logica: estrella.
- Red privada: Tailscale.
- Ejecucion remota: SSH.
- Transferencia de archivos: SCP.
- Puerto autorizado por la politica Tailscale: TCP/22.
- Autenticacion: clave publica ED25519.
- Usuario remoto: fissal, sin privilegios administrativos.
- Integridad: SHA-256.
- Conexiones individuales verificadas: 4 de 4.

Las restricciones adicionales de autenticacion pendientes se
completaran antes del procesamiento distribuido definitivo.
