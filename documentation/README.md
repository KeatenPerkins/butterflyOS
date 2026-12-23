# ButterflyOS documentation

<img src="assets/butterflyos-logo.png" alt="ButterflyOS logo" width="280">

ButterflyOS for the Miyoo Flip supports V1 and V2. Download the latest installation
image and its matching checksum from the
[latest stable release](https://github.com/KeatenPerkins/butterflyOS/releases/latest).
A stable release includes both a fresh-install image and an online update
package for installations with the corrected updater. Read [How to update](UPDATES.md#how-to-update) for
version requirements, download instructions, and the older-build migration.

## For users and testers

- [Nintendo DS controls](HOTKEYS.md#nintendo-ds-controls) covers screen switching, stylus input, microphone options and saves.
- [What changed in v1.9.7](RELEASE_NOTES_v1.9.7.md)
- [What changed in v1.9.6](RELEASE_NOTES_v1.9.6.md)

- [Quick Start](QUICK_START.md): download verification, card writing, first
  setup, adding files, and shutdown.
- [SD Card Info](SD_CARD_INFO.md): fast space and mount-status checks for both
  cards, available starting with v1.0.2.
- [How to transfer games](TRANSFERRING_GAMES.md): web uploads, SD-card copying,
  SMB, SFTP/SCP, rsync, device password setup, and USB Gadget File Transfer instructions.
- [Save backup and restore](SAVE_BACKUPS.md): automatic backups,
  supported saves, storage requirements, and manual restore instructions.
- [Installation and recovery](BUTTERFLYOS_INSTALL_AND_RECOVERY.md): the
  device-specific SD-boot change, backup export, reflashing, and exact restore.
- [ButterflyOS will not boot](BUTTERFLYOS_INSTALL_AND_RECOVERY.md#boot-troubleshooting-and-recovery):
  card and slot checks, Setup logs, unknown preloaders and recovery options
  if neither system boots.
- [Features](FEATURES.md): current capabilities and their limits.
- [How to update](UPDATES.md#how-to-update): free SD-card space, downloading,
  verification, restarting to install, and checking the new version.
- [Controls and hotkeys](HOTKEYS.md): built-in controls, Bluetooth differences,
  and media playback.
- [Emulators and performance tuning](EMULATORS_AND_PERFORMANCE.md): defaults,
  saved system/game choices, CPU/GPU settings, and battery tradeoffs.
- [Themes and customization](THEMES.md): theme switching, custom copies, image
  sizes, colors, fonts, installation and testing.
- [Install and manage Btools](BTOOLS.md): download, update, or remove Blink, Bdex,
  and Bslap and keep your collection when upgrading from bundled tools.
- [Bdex](BDEX.md): Gen 1–3 collections, imports, copy exports, Trash,
  database backup/recovery, graphical stat inspector, Gen 1–3 encounter lookup,
  sprite refresh and the read-only web viewer;
  setup and limitations.
- [Blink](BUTTERFLY_LINK.md): local/remote save transfers and supported
  generation directions.
- [Bslap](BSLAP.md): live same-generation Pokémon trades and battles, Host/Join
  setup, save backups/recovery, and the Gen 3 room-exit limitation; included in
  v1.4.0 and newer.
- [Known issues](KNOWN_ISSUES.md): incomplete testing and reported failures.
- [Compatibility matrix](BUTTERFLYOS_ALPHA_COMPATIBILITY_MATRIX.md): tested
  systems, sample titles, emulator choices, and exceptions.
- [Current build status](CURRENT_BUILD_STATUS.md): existing image versus
  changes staged for the next build.
- [Latest release notes](https://github.com/KeatenPerkins/butterflyOS/releases/latest): release scope and
  publication status.

## For builders and maintainers

- [Release procedure](RELEASE_PROCEDURE.md)
- [Building](BUILDING.md)
- [Source and license compliance](SOURCE_AND_LICENSE_COMPLIANCE.md)
- [Third-party notices](../THIRD_PARTY_NOTICES.md)
- [Release audit](PUBLIC_RELEASE_AUDIT.md)
- [Legal release checklist](LEGAL_RELEASE_CHECKLIST.md)
- [Onboarding qualification](ALPHA2_ONBOARDING_QUALIFICATION.md)
- [Roadmap](../docs/ROADMAP.md)

Package manifests, dated test reports, and older link-cable design documents
are historical development records. They do not establish that a newer image
passed the same checks. In particular, the older netplay/USB Blink
plans do not describe the current save-transfer app.

Inherited `PER_DEVICE_DOCUMENTATION` directories for other chipsets describe
upstream ROCKNIX, not ButterflyOS support for those devices. The current Flip image supports **Miyoo Flip V1/V2**. The **Miyoo Mini Flip** is unsupported.
