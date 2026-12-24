# Windows installation guide

This guide covers the **standard BetaFPV VR04 HD (non-Pro)**. The Pro requires a different image. Stop if you cannot confirm the model.

## Before you start

- Charged goggles and a USB-C data cable.
- Windows PC, Internet access and Python 3.10 or newer with pip. Include Tcl/Tk for the viewer.
- Keep the manufacturer's original recovery firmware available.
- If starting from stock BetaFPV firmware, follow the official [fpvOS recovery procedure](https://github.com/gehee/fpvOS/releases) for the standard VR04 HD first. Confirm that fpvOS boots.

## Installation

1. Download [BlakMod-Installation-Windows.zip](https://github.com/santiago-pascual/installation-failed-inspect-bank-selection-resolution/releases/tag/v1.0.0-install1) from the release and extract the entire archive.
2. Power on the standard VR04 HD goggles in fpvOS HD mode and connect a USB-C data cable.
3. Run `Instalar_BlakMod.bat`. Confirm the physical model and check the displayed identity. The expected values are `P1_GND` and `betafpv,p1-goggle`.
4. The installer checks the firmware SHA256 and verifies the package in RAM. The goggles may reboot during verification. Installation requires a separate confirmation and writes internal flash.
5. Keep USB and power connected until the tool reports `installed: true` and `boot_verified: true`.

## Troubleshooting “installation failed; inspect bank selection”

The USB identity alone cannot distinguish the Pro from the standard model. Base firmware, bank state and package format can also affect verification. The original package passed verification on our P1_GND running fpvOS 2026.12.alpha11. A locally rebuilt package failed verification. Other versions remain unverified.

If verification fails, stop. Save the output of `info` and `verify` with the model and base version. Do not force a bank or change partition limits. For USB descriptor errors, try another data cable and USB port.

The included firmware SHA256 is `FC5963AFB50E42AF44243B1A2F1A8742B9B205DC1BBAC4CA3E67DD5BC551371B`.

## Streaming and analog

Run `PC_a_gafas.bat` for PC → goggles or `Gafas_a_PC.bat` for goggles → PC. Connect in HD mode over USB. The first run installs Python dependencies. The PC sender uses 720p HEVC to reduce load. Analog screen capture is limited to roughly 15 FPS by the firmware. HD capture may contain only the interface layer.

Hold BACK for about 2.5 seconds to switch between HD and analog, or use AIR UNIT → RADIO → Receiver. Select the VTX channel. The optional `patches/analogascention.conf` goes in `fpvos/analogascention.conf` on the microSD card. Back up any existing configuration first.

## Command-line installation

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
