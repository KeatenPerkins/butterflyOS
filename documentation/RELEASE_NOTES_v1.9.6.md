# ButterflyOS v1.9.6 for Miyoo Flip V1/V2

**New installation:** Download the [flash image](https://github.com/KeatenPerkins/butterflyOS/releases/download/v1.9.6/ButterflyOS-Miyoo-Flip-V2-20261226.img.gz)
and [SHA-256 checksum](https://github.com/KeatenPerkins/butterflyOS/releases/download/v1.9.6/ButterflyOS-Miyoo-Flip-V2-20261226.img.gz.sha256).
Both revisions use the V2-labeled file. The Miyoo Mini Flip is unsupported.
Follow the [installation guide](BUTTERFLYOS_INSTALL_AND_RECOVERY.md).

**Existing installation:** Choose **Stable → Update ButterflyOS**. If you
already installed Development build `20261226`, switch to Stable for future
updates. You already have the same build.

## Nintendo DS on one screen

BananaDS is now the default for Nintendo DS games on Auto. Explicit game and
system overrides still take priority. Press **R2** to cycle layouts, **L2** to
swap panels and **M** to open the menu. Move the right stick and click it
to tap. Hold **M** and press **Start** once to exit.

The [DS controls guide](HOTKEYS.md#nintendo-ds-controls) covers save states,
fast-forward, the FPS counter and simulated microphone input. Physical
microphone capture is off by default.

Back up saves before switching. BananaDS uses a matching `.sav` next to the
game. If absent, it imports a compatible `.srm` or `.dsv` once. Later progress
stays in the `.sav`. RetroArch save states do not transfer. See
[known issues](KNOWN_ISSUES.md#bananads-on-the-flip) for the earlier Platinum crash report.

## Manage Tools

Interrupted downloads retry up to three times. Verification errors still
stop installation. The Flip skips Bdraw and PokéDaisy, which require the RG DS+.

This build uses [BananaDS](https://github.com/JorreFog/SuperDrastic/tree/5ecd2f7be5014dfbd7e134b6feed11d956c3adfc/bananads)
and [melonDS](https://github.com/melonDS-emu/melonDS/tree/906e9ebb27da8c6a715cd7abab4abfe8a8d29427).
The image includes their license notices. Firmware source commit: `4126294582`.
