# fpvOS · BlakMod Edition — BetaFPV VR04 HD

## Windows installation guide

[Download the installation release](https://github.com/santiago-pascual/installation-failed-inspect-bank-selection-resolution/releases/tag/v1.0.0-install1) · [English guide](INSTALLATION_GUIDE_EN.md)

This guide covers the **standard BetaFPV VR04 HD (non-Pro)**. The Pro requires a different image. Stop if you cannot confirm the model.

### Before you start

- Charged goggles and a USB-C data cable.
- Windows PC, Internet access and Python 3.10 or newer with pip. Include Tcl/Tk for the viewer.
- Keep the manufacturer's original recovery firmware available.
- If starting from stock BetaFPV firmware, follow the official [fpvOS recovery procedure](https://github.com/gehee/fpvOS/releases) for the standard VR04 HD first. Confirm that fpvOS boots.

### Installation

1. Download [BlakMod-Installation-Windows.zip](https://github.com/santiago-pascual/installation-failed-inspect-bank-selection-resolution/releases/tag/v1.0.0-install1) from the release and extract the entire archive.
2. Power on the standard VR04 HD goggles in fpvOS HD mode and connect a USB-C data cable.
3. Run `Instalar_BlakMod.bat`. Confirm the physical model and check the displayed identity. The expected values are `P1_GND` and `betafpv,p1-goggle`.
4. The installer checks the firmware SHA256 and verifies the package in RAM. The goggles may reboot during verification. Installation requires a separate confirmation and writes internal flash.
5. Keep USB and power connected until the tool reports `installed: true` and `boot_verified: true`.

### Troubleshooting “installation failed; inspect bank selection”

The USB identity alone cannot distinguish the Pro from the standard model. Base firmware, bank state and package format can also affect verification. The original package passed verification on our P1_GND running fpvOS 2026.12.alpha11. A locally rebuilt package failed verification. Other versions remain unverified.

If verification fails, stop. Save the output of `info` and `verify` with the model and base version. Do not force a bank or change partition limits. For USB descriptor errors, try another data cable and USB port.

The included firmware SHA256 is `FC5963AFB50E42AF44243B1A2F1A8742B9B205DC1BBAC4CA3E67DD5BC551371B`.

### Streaming and analog

Run `PC_a_gafas.bat` for PC → goggles or `Gafas_a_PC.bat` for goggles → PC. Connect in HD mode over USB. The first run installs Python dependencies. The PC sender uses 720p HEVC to reduce load. Analog screen capture is limited to roughly 15 FPS by the firmware. HD capture may contain only the interface layer.

Hold BACK for about 2.5 seconds to switch between HD and analog, or use AIR UNIT → RADIO → Receiver. Select the VTX channel. The optional `patches/analogascention.conf` goes in `fpvos/analogascention.conf` on the microSD card. Back up any existing configuration first.

### Command-line installation

From the extracted folder, with Python installed, run the following in PowerShell.

```powershell
python -m pip install pyserial
python tools/client_win.py --board p1-gnd info
python tools/client_win.py --board p1-gnd verify .\fpvos-vr04-hd-2026.11.beta1-blakmod.fwu
```

Only after successful verification, run

```powershell
python tools/client_win.py --board p1-gnd install .\fpvos-vr04-hd-2026.11.beta1-blakmod.fwu
```

The client verifies again before writing. Keep the goggles powered and connected through boot verification.

---

## Guía de instalación desde cero en Windows

[Descargar la release de instalación](https://github.com/santiago-pascual/installation-failed-inspect-bank-selection-resolution/releases/tag/v1.0.0-install1) · [Guía en español](GUIA_INSTALACION_ES.md)

Esta guía cubre las BetaFPV VR04 HD **estándar (non-Pro)**. El Pro utiliza otra imagen. Si no podés confirmar el modelo, detené la instalación.

### Antes de empezar

- Gafas cargadas y cable USB-C de datos.
- PC con Windows, conexión a Internet y Python 3.10 o posterior. Durante la instalación de Python incluí pip. Para los visores incluí Tcl/Tk.
- Descargá la versión oficial [BlakMod v1.0.0-beta1](https://github.com/BlakMod/VR04-HD-BlakMod/releases/tag/v1.0.0-beta1) y conservá el firmware original de recuperación del fabricante.
- Si partís del firmware BetaFPV de fábrica, seguí primero el procedimiento oficial de recuperación de [fpvOS](https://github.com/gehee/fpvOS/releases) para VR04 HD estándar. Comprobá que fpvOS arranque antes de continuar.

### Error «installation failed; inspect bank selection»

Este mensaje puede aparecer tras una carga completa. La coincidencia del USB por sí sola no confirma el modelo. El Pro comparte identificadores USB con el estándar. También pueden influir la versión base, el estado de los bancos o el formato del paquete.

En nuestro equipo el paquete original con SHA256 indicado abajo pasó la verificación en RAM. Una reconstrucción local fue rechazada antes de instalar. No se debe asumir que el mismo paquete funcionará en todas las versiones.

### Instalación sencilla con la release de este fork

Descargá `BlakMod-Installation-Windows.zip` desde la sección Releases y extraé todo en una carpeta. Con fpvOS base funcionando y las gafas estándar conectadas por USB-C, ejecutá `Instalar_BlakMod.bat`. El instalador comprueba el SHA256, muestra la identidad y verifica en RAM antes de pedir confirmación para instalar. Mantené la alimentación y el USB conectados hasta `boot_verified: true`. Necesitás Python 3.10+ e Internet para instalar pyserial la primera vez.

### Instalación de BlakMod por consola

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

### Streaming portátil

Extraé el ZIP portátil completo. En Windows abrí `PC_a_gafas.bat` o `Gafas_a_PC.bat` con las gafas en HD y USB conectado. El primer inicio crea un entorno Python en LocalAppData e instala las dependencias. Después puede funcionar sin Internet.

- PC a gafas usa HEVC 720p con captura de escritorio para reducir carga.
- Gafas a PC usa el servicio de pantalla de BlakMod en el puerto 8088. La captura analógica del firmware está limitada a unos 15 FPS. La salida HD puede contener solo la capa de interfaz, según la integración.
- Cerrá las ventanas para detener el streaming. Si no conecta, revisá el cable, el modo HD y el adaptador USB NCM. No actives USB Video simultáneamente durante esta prueba de red.
- El ZIP portátil contiene los lanzadores y sus scripts. Mantenelos juntos. Se necesita Python instalado en cada PC.

### Analógico

Para cambiar entre HD y analógico mantené BACK unos 2,5 segundos o usá AIR UNIT → RADIO → Receiver. Seleccioná el canal de tu VTX. La configuración opcional de `patches/analogascention.conf` se copia a `fpvos/analogascention.conf` en la microSD. Hacé una copia de cualquier configuración existente antes de reemplazarla.

---

**Standalone Dual-Mode Custom Firmware (Digital HD + 5.8 GHz Analog + Hardware Wave5 DVR + 1080p60 PC Screen Stream)** for **BetaFPV VR04 HD** *(non-Pro, Artosyn AR9311 + AR8030 SDIO)*.

[![Watch Presentation on YouTube](assets/banner_blakmod_vr04.jpg)](https://youtu.be/gDYycnnQeLA)

> **▶ Watch the full 1080p60 hardware presentation on YouTube:** https://youtu.be/gDYycnnQeLA

---

## 💬 Testing & Feedback / Prośba o testy i opinie

> **🇬🇧 EN:** This firmware is an active community beta tested on real BetaFPV VR04 HD hardware. **Please test it on your goggles and share your feedback, bug reports, VTX/camera compatibility, and feature ideas!**
> - Open an issue or discussion right here on GitHub: **[GitHub Issues](https://github.com/BlakMod/VR04-HD-BlakMod/issues)**
> - Or leave a comment directly under the presentation video on YouTube: **https://youtu.be/gDYycnnQeLA**
>
> **🇵🇱 PL:** To wydanie beta przetestowane na prawdziwych goglach BetaFPV VR04 HD. **Będę ogromnie wdzięczny za testy na Waszych goglach, opinie, raporty z działania różnych nadajników VTX/kamer oraz pomysły na kolejne funkcje!**
> - Zgłaszaj uwagi i opinie w zakładce **[GitHub Issues](https://github.com/BlakMod/VR04-HD-BlakMod/issues)**
> - Albo zostaw komentarz bezpośrednio pod filmem prezentacyjnym na YouTube: **https://youtu.be/gDYycnnQeLA**

---

## ✨ Key Features / Główne funkcje

| Feature | Details |
| :--- | :--- |
| **Digital HD (`fpvOS`)** | Full `fpvOS` ground-unit interface with custom **BlakMod** theme (`1920×1080`). |
| **5.8 GHz Analog PAL/NTSC** | Built-in `AnalogAscention` running over AR8030 SDIO — **50 fps PAL colour, 0 dropped frames**, CPU0/CPU1 isolated, real-time SDIO reader (`SCHED_FIFO`), half-res PAL NEON optimization. |
| **Standalone Switching (No PC needed)** | Switch **HD ↔ Analog** directly from the menu (`AIR UNIT → RADIO → Receiver`) **OR** by holding the physical **`BACK` button for 2.5 seconds** (`vr04-mode-switch`). |
| **Hardware Analog DVR (Wave5 VPU)** | Hardware H.264 `640×480 @ 50 fps` (`6 Mbit/s`) encoding via `/dev/video1` + hardware decoding/playback via `/dev/video0` directly inside the goggles (stored cleanly in `/mnt/sd/fpvos/analog-dvr/`, isolated from HD HEVC recordings). |
| **PC → VR04 HD Screen Stream (1080p60)** | Stream your Windows desktop, simulators, or movies directly to the goggles over USB-C at **1920×1080 @ 60 fps HEVC** via hardware Wave5 decoder (`TCP :8089`, zero idle overhead). |
| **USB Screen Recorder (`TCP :8088`)** | Continuous 1080p MP4 screen capture tool over USB (`tools/vr04_screen_rec.py`). |
| **Safe Dual-Bank Install** | The fpvOS updater checks the goggles and selects the install bank. The stock firmware bank, `factory`, and stock bootloaders are preserved. |

---

## ⚠️ Hardware Compatibility / Kompatybilność

- ✅ **Supported:** **BetaFPV VR04 HD (non-Pro)** (`AR9311` dual-core Cortex-A53 + `AR8030` over SDIO, `1920×1080 @ 60 Hz` panel)
- ❌ **NOT for:** BetaFPV VR04 HD **Pro** (`p1-hd-vrx` / `vr04-hd-pro` require their own builds)

---

## Windows portable streaming

Download [BlakModPortable-Windows.zip](BlakModPortable-Windows.zip), extract the entire archive and run either `PC_a_gafas.bat` or `Gafas_a_PC.bat`. Python 3.10+ is required. The first run installs dependencies. See the [Spanish installation guide](GUIA_INSTALACION_ES.md).

## Installation resources

- [Windows installation release](https://github.com/santiago-pascual/installation-failed-inspect-bank-selection-resolution/releases/tag/v1.0.0-install1)
- [Guía completa en español](GUIA_INSTALACION_ES.md)
- [English upstream guide](INSTALL_EN.md)
- [Polish upstream guide](INSTALL_PL.md)

---

## 🎮 Controls & Usage / Sterowanie i funkcje

### Switching HD ↔ Analog
- **Hardware shortcut (works anywhere):** Hold **`BACK` for 2.5 seconds** to toggle between Digital HD (`fpvOS`) and 5.8 GHz Analog (`AnalogAscention`).
- **From HD menu:** `AIR UNIT → RADIO → Receiver: HD → ANALOG`
- **From Analog menu:** `SYSTEM → Back to HD`

### Analog Hardware DVR (Recording & In-Goggle Playback)
1. Switch to **Analog** mode.
2. Press **`REC`** to start/stop hardware H.264 recording (`640×480 @ 50 fps`, saved to `/mnt/sd/fpvos/analog-dvr/`).
3. To watch recordings inside the goggles, stay in **Analog** mode and open **`DVR → Recordings` → `OK`**. *(HD mode's player only decodes `1920×1080 HEVC` in `/mnt/sd/fpvos/recordings/`.)*

### PC Screen → VR04 HD (1080p @ 60 fps HEVC over USB)
1. Keep goggles in **HD (`fpvOS`)** mode and connect via USB-C (`192.168.3.1`).
2. Install Python dependencies once: `pip install imageio-ffmpeg`
3. Double-click **`tools/ekran_na_gogle.bat`** (or run `python tools/pc_to_vr04.py`).
   - Supports hardware HEVC encoding on **AMD AMF**, **NVIDIA NVENC**, **Intel QSV** (with automatic `libx265` fallback).
   - Press `Ctrl+C` to stop — goggles instantly return to `fpvOS`.

---

## 📂 Repository Contents

- `README.md` — Project overview (EN + PL)
- `INSTALL_PL.md` / `INSTALL_EN.md` — Full installation, SD config, PC Stream & rollback guides
- `SHA256SUMS.txt` — Verified SHA256 checksum of the release `.fwu`
- `tools/` — Windows/CLI dual-bank flasher (`client_win.py`, `flash_vr04_blakmod.bat`), PC Screen Streamer (`pc_to_vr04.py`, `ekran_na_gogle.bat`), USB Screen Recorder (`vr04_screen_rec.py`, `nagraj_ekran.bat`)
- `patches/` — Custom BlakMod components (`vr04_pcstream.h`, `vr04_screentap.h`, `vr04-mode-switch.c`, `vr04-analog-ctl`, `analogascention.conf`)
- `assets/` — Interface preview images

---

## 🙏 Credits & Upstream Projects

Built on top of the incredible open-source FPV ecosystem:
- **[fpvOS (`gehee/fpvOS`)](https://github.com/gehee/fpvOS)** — Open-source operating system & ground-unit UI for Artosyn AR9311/AR8030 hardware
- **[AnalogAscention (`abdukir/AnalogAscention`)](https://github.com/abdukir/AnalogAscention)** — Software-defined 5.8 GHz analog receiver for AR8030
- **[Open8030 (`gehee/Open8030`)](https://github.com/gehee/Open8030)** — Open-source AR8030 SDIO radio firmware

*Use at your own risk. Always verify SHA256 checksums before flashing.*
