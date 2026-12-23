# ButterflyOS v1.9.7 for Miyoo Flip V1/V2

**Fresh install** — [Download the SD image](https://github.com/KeatenPerkins/butterflyOS/releases/download/v1.9.7/ButterflyOS-Miyoo-Flip-V2-20261226-v1.9.7.img.gz) and [image checksum](https://github.com/KeatenPerkins/butterflyOS/releases/download/v1.9.7/ButterflyOS-Miyoo-Flip-V2-20261226-v1.9.7.img.gz.sha256). Follow the [illustrated installation guide](https://github.com/KeatenPerkins/butterflyOS/blob/v1.9.7/documentation/BUTTERFLYOS_INSTALL_AND_RECOVERY.md). The Miyoo Mini Flip is unsupported.

**Already running v1.9.6?** No action is needed. The installed OS and Stable OTA remain build `20261226`. Older installations can still update from System Settings. Do not reinstall your bootloader to get this release.

## What changed

ButterflyOS Setup now recognizes one additional preloader revision with a December 12, 2024 SPL. We tested installation, ButterflyOS boot, restoration and stock boot on a Flip V2 with that preloader. The original supported revision remains supported. Setup checks the expected December patch result and stops if the card contains a different recovery backup.

## Already flashed v1.9.6 but Setup rejected your preloader?

You can [download just Setup](https://github.com/KeatenPerkins/butterflyOS/releases/download/v1.9.7/ButterflyOS-Setup-v1.9.7.zip) and its [checksum](https://github.com/KeatenPerkins/butterflyOS/releases/download/v1.9.7/ButterflyOS-Setup-v1.9.7.zip.sha256). Follow the [Setup replacement instructions](https://github.com/KeatenPerkins/butterflyOS/blob/v1.9.7/documentation/BUTTERFLYOS_INSTALL_AND_RECOVERY.md#replace-setup-on-a-prepared-card). The ZIP contains no firmware or preloader images.

An unknown preloader can still fail the safety check. Firmware version alone cannot identify the preloader. If Setup refuses, keep your logs and ask for help before attempting firmware recovery.
