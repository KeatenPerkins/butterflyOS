# ButterflyOS v1.9.1 for Miyoo Flip V1/V2

Build `20261203`. The development OTA passed hardware testing before promotion to Stable.

- Press **X** while highlighting a console in **Games** to open its system-wide options, including emulator and core selection where available.
- Fixed a startup dependency cycle that could keep EmulationStation from opening. Tool syncing runs in the background, and the second game card refresh reuses valid links.
- Refreshed the Blink, Bdex, Bslap, and Web File Transfer artwork. Tool launch and exit output stays off the screen. The Flip's Manage Tools list excludes the dual-screen PokéDaisy package.
- Blink offers local save-to-save transfers. Use Bslap for supported live multiplayer between devices.
- Updated the optional SwanStation PlayStation core. Added the RK3566 Vulkan allocation fix and experimental PanVK when Panfrost is selected. PS1 and graphics defaults are unchanged.
- The Flip image ships ButterflyOS, ButterflyOS White, and butterfly-clean. ScummVM and Wine are excluded from the bundled emulators.

Existing users can select **Stable** and check for updates in System Settings. For a fresh install, download the full image and matching checksum from the release.

See [installation and recovery](BUTTERFLYOS_INSTALL_AND_RECOVERY.md) and [online updates](UPDATES.md#how-to-update).
