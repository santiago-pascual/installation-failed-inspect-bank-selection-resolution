# VR04 HD P1_GND build integration

This folder contains an experimental fpvOS 2026.11.beta1 integration for the standard (non-Pro) BetaFPV VR04 HD and the AnalogAscention Linux input-event key patch.

The HUD stays on the normal fpvOS interface. The BlakMod theme is not part of this port.

## Contents

- `patches/fpvos-blakmod-p1gnd.patch` adds AnalogAscention and the BlakMod mode switch to the P1_GND Buildroot tree, selects the P1 goggle SDIO radio profile, and adjusts the updater component limit to 20 MiB while retaining the 24 MiB total bundle limit.
- `patches/analogascention-vr04-keys.patch` adds Linux input-event keys and the VR04 board profile to AnalogAscention.

The generated standard VR04 firmware package is about 23.3 MB and includes the AnalogAscention app, radio images, and mode-switch components. PC-to-goggles and goggles-to-PC streaming still need Kestrel integration. Do not treat this as the complete BlakMod feature set until those paths are implemented and validated.
