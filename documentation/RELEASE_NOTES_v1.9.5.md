# ButterflyOS v1.9.5 for Miyoo Flip V1/V2

The Miyoo Mini Flip is unsupported. Both supported revisions use the same image,
whose filename retains the V2 suffix.

Stable build `20261225` uses the image and OTA payload tested on the
Development channel. The firmware source is commit `30db09ef51`.

- Dreamcast and PSP use EasyCast and EasyPSP when emulator selection is set
  to Auto. Explicit system and game overrides still take precedence. Press
  M + Start to exit either Easy emulator and return to the game list.
- The volume rocker adjusts sound, or brightness while holding M, without
  opening Configure Input. The built-in button mapping restores X for Options
  and Y for Search, and L/R move the home menu one item at a time.
- Startup retries Wi-Fi radio unblock, and Wi-Fi recovery can retry a stalled
  connection after sleep. Downloaded Blink, Bdex, and Bslap launchers are
  restored before EmulationStation scans Tools.
- OTA downloads display progress and show when the file is being flushed to
  the SD card. Deferred boot messages go to the system journal, so stale
  “Starting services…” text stays off screen during emulator transitions.
- RetroArch keeps its shader preset when there is no ButterflyOS override.
- Updated Blink builds can preserve shininess and offer valid nature and
  ability choices when copying Gen 1 or 2 Pokémon into Gen 3.

Choose **Stable** and run **Update ButterflyOS**. If you already have
Development build `20261225`, switch to Stable for future updates. For a fresh
installation, download the flash image and its SHA-256 checksum and follow the
[installation and recovery guide](BUTTERFLYOS_INSTALL_AND_RECOVERY.md).

EasyCast and EasyPSP are based on the pinned upstream releases
[EasyCast v0.3.2](https://github.com/artmanul7/easycast/tree/v0.3.2) and
[EasyPSP v0.0.4](https://github.com/artmanul7/easypsp/tree/v0.0.4).
The image includes their license and source notices. The
[Flip build guide](../docs/FLIP_DEV_BUILD.md) documents runtime staging and packaging.
