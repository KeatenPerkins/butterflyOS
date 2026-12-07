# ButterflyOS v1.9.3 for Miyoo Flip V1/V2

Build `20261208` improves Wi-Fi recovery, speeds up Network Settings, and tightens default network access.

- Network Settings opens without waiting on the previous Wi-Fi probes. The Flip also attempts to recover a stalled Wi-Fi connection after inactivity.
- Updating Bdex through Manage Tools pauses the web viewer and restores it afterward if it was running.
- Samba is off by default. The update replaces the previous stock guest-share configuration with authenticated game shares and turns Samba off until you opt in again. Custom configurations are preserved.
- SSH and Web File Transfer require a custom device password. Web File Transfer uses plain HTTP and is intended for trusted local networks.
- The RPC port mapper no longer starts at boot, so TCP and UDP port 111 are closed by default.

## Install or update

Select **Stable** in the Flip update settings, then check for updates. If you already installed Development build `20261208`, switch to Stable for future updates. Your device already has the same build.

For a fresh installation, download the flash image and its matching SHA-256 checksum from the [v1.9.3 release](https://github.com/KeatenPerkins/butterflyOS/releases/tag/v1.9.3). Follow the [installation and recovery guide](BUTTERFLYOS_INSTALL_AND_RECOVERY.md). See [online updates](UPDATES.md#how-to-update) and [transferring games](TRANSFERRING_GAMES.md) for details.
