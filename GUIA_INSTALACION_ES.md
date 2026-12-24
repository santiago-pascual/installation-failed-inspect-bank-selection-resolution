# Instalación desde cero en Windows

Esta guía cubre las BetaFPV VR04 HD **estándar (non-Pro)**. El Pro utiliza otra imagen. Si no podés confirmar el modelo, detené la instalación.

## Antes de empezar

- Gafas cargadas y cable USB-C de datos.
- PC con Windows, conexión a Internet y Python 3.10 o posterior. Durante la instalación de Python incluí pip. Para los visores incluí Tcl/Tk.
- Descargá la versión oficial [BlakMod v1.0.0-beta1](https://github.com/BlakMod/VR04-HD-BlakMod/releases/tag/v1.0.0-beta1) y conservá el firmware original de recuperación del fabricante.
- Si partís del firmware BetaFPV de fábrica, seguí primero el procedimiento oficial de recuperación de [fpvOS](https://github.com/gehee/fpvOS/releases) para VR04 HD estándar. Comprobá que fpvOS arranque antes de continuar.

## Error «installation failed; inspect bank selection»

Este mensaje puede aparecer tras una carga completa. La coincidencia del USB por sí sola no confirma el modelo. El Pro comparte identificadores USB con el estándar. También pueden influir la versión base, el estado de los bancos o el formato del paquete.

En nuestro equipo el paquete original con SHA256 indicado abajo pasó la verificación en RAM. Una reconstrucción local fue rechazada antes de instalar. No se debe asumir que el mismo paquete funcionará en todas las versiones.

## Instalación sencilla con la release de este fork

Descargá `BlakMod-Installation-Windows.zip` desde la sección Releases y extraé todo en una carpeta. Con fpvOS base funcionando y las gafas estándar conectadas por USB-C, ejecutá `Instalar_BlakMod.bat`. El instalador comprueba el SHA256, muestra la identidad y verifica en RAM antes de pedir confirmación para instalar. Mantené la alimentación y el USB conectados hasta `boot_verified: true`. Necesitás Python 3.10+ e Internet para instalar pyserial la primera vez.

## Instalación de BlakMod por consola

1. Descargá el archivo `fpvos-vr04-hd-2026.11.beta1-blakmod.fwu` de la publicación oficial y extraé el código de este fork en una carpeta.
2. Abrí PowerShell en esa carpeta. Comprobá el hash:

   ```powershell
   Get-FileHash .\fpvos-vr04-hd-2026.11.beta1-blakmod.fwu -Algorithm SHA256
   ```

   Debe coincidir con `FC5963AFB50E42AF44243B1A2F1A8742B9B205DC1BBAC4CA3E67DD5BC551371B`.
3. Encendé las gafas en fpvOS HD y conectá USB-C. En el Administrador de dispositivos debe aparecer la interfaz USB de fpvOS. Si aparece un error de descriptor, probá otro cable de datos y otro puerto.
4. Instalá la dependencia y consultá la identidad:

   ```powershell
   python -m pip install pyserial
   python tools/client_win.py --board p1-gnd info
   ```

   Para este modelo esperamos `hardware: P1_GND` y `unit_tree: betafpv,p1-goggle`. Estos valores se comprueban junto con el modelo físico.
5. Verificá sin escribir NAND. El dispositivo puede reiniciarse a modo RAM limpio:

   ```powershell
   python tools/client_win.py --board p1-gnd verify .\fpvos-vr04-hd-2026.11.beta1-blakmod.fwu
   ```

6. Solo si la verificación termina correctamente, instalá:

   ```powershell
   python tools/client_win.py --board p1-gnd install .\fpvos-vr04-hd-2026.11.beta1-blakmod.fwu
   ```

   El cliente vuelve a verificar antes de escribir. No desconectes USB ni alimentación durante la instalación. Esperá `installed: true` y `boot_verified: true`.
7. Si falla, guardá la salida de `info` y `verify`, el modelo y la versión base. No fuerces la selección de banco ni cambies límites de partición. Si la verificación falla, no sigas con la instalación.

## Streaming portátil

Extraé el ZIP portátil completo. En Windows abrí `PC_a_gafas.bat` o `Gafas_a_PC.bat` con las gafas en HD y USB conectado. El primer inicio crea un entorno Python en LocalAppData e instala las dependencias. Después puede funcionar sin Internet.

- PC a gafas usa HEVC 720p con captura de escritorio para reducir carga.
- Gafas a PC usa el servicio de pantalla de BlakMod en el puerto 8088. La captura analógica del firmware está limitada a unos 15 FPS. La salida HD puede contener solo la capa de interfaz, según la integración.
- Cerrá las ventanas para detener el streaming. Si no conecta, revisá el cable, el modo HD y el adaptador USB NCM. No actives USB Video simultáneamente durante esta prueba de red.
- El ZIP portátil contiene los lanzadores y sus scripts. Mantenelos juntos. Se necesita Python instalado en cada PC.

## Analógico

Para cambiar entre HD y analógico mantené BACK unos 2,5 segundos o usá AIR UNIT → RADIO → Receiver. Seleccioná el canal de tu VTX. La configuración opcional de `patches/analogascention.conf` se copia a `fpvos/analogascention.conf` en la microSD. Hacé una copia de cualquier configuración existente antes de reemplazarla.
