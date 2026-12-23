# ButterflyOS installation and recovery

For **Miyoo Flip V1 and V2**. The Miyoo Mini Flip is a different device.

[Fresh install](#first-time-installation) · [Update or replace a card](#already-installed-butterflyos-before) · [Return to stock](#returning-to-stock-boot) · [Troubleshooting](#boot-troubleshooting-and-recovery)

## First-time installation

**Use the left slot for Setup, then the right slot to play.** Left and right
are as you face the screen. If this Flip already boots ButterflyOS, [skip Setup](#already-installed-butterflyos-before).

ButterflyOS runs from microSD. Setup changes the Flip’s internal startup
program (the preloader) so it can boot from the card. It keeps Miyoo’s
original OS installed and saves a backup for reversing the change.

### 1. Download and flash the card

1. Get the **`.img.gz`** file and matching **`.img.gz.sha256`** from the
   [latest stable release](https://github.com/KeatenPerkins/butterflyOS/releases/latest).
   The Flip image serves both V1 and V2, even when its filename includes V2.
   The `.tar` file is for updates.
2. [Verify the download](QUICK_START.md#verify-the-download). Back up anything
   you want to keep. **Flashing erases the entire selected card.** Leave any
   separate games card out of the reader.
3. In Raspberry Pi Imager or balenaEtcher, select the downloaded image,
   check the destination card’s capacity, then write and verify it.
   [More about writing the card](QUICK_START.md#write-the-card)
4. Cancel any prompts to format another partition. Safely eject the card.

### 2. Run Setup in the left slot

<img src="assets/sd-left.png" alt="Left slot for first-time Setup, viewed from the front" width="240">

1. Charge the Flip to at least 50%. Use the front charging port if needed.
   With the Flip fully powered off, insert the card in the **left slot**.
2. Start the original Miyoo OS and open **Apps → ButterflyOS Setup** once.
   This checks compatibility and saves a verified backup to the card without
   changing internal storage.
3. **Wait for the safety check to pass.** Let the message close and return to
   Apps. If Setup is missing, shows an error or closes without a clear result,
   [stop and check the troubleshooting steps](#boot-troubleshooting-and-recovery).
4. After a pass, open **ButterflyOS Setup** a **second time within five minutes**
   to install. If the window expires, start with the safety check again.
   **Leave power and the card connected until the Flip shuts itself off.**

### 3. Boot from the right slot

<img src="assets/sd-right.png" alt="Right slot for booting ButterflyOS, viewed from the front" width="240">

1. After automatic shutdown, move the same card to the **right slot** and power on.
2. Let ButterflyOS expand the storage partition. Complete **Welcome & Setup**
   or choose **Skip All** to go straight to the home screen.
3. Open **Tools → ButterflyOS Boot Check** to verify the installation.
   This check is read-only.

### 4. Save your recovery backup off the card

Open **Tools → Export Recovery Backup**, then use **Web File Transfer → All Storage**
to download the archive and its checksum to your computer.
[Follow the export steps below](#export-the-recovery-backup-before-reflashing).
Keep both files for this Flip, even if you plan to use ButterflyOS permanently.

Ready to play? [Add games and BIOS files](QUICK_START.md#add-games-and-bios-files)
or [set up a second card](QUICK_START.md#optional-second-game-card).

## Replace Setup on a prepared card

If you flashed v1.9.6 and Setup refused your preloader, you can update just
the installer. Skip this if ButterflyOS already boots or you flashed v1.9.7.

1. Download `ButterflyOS-Setup-v1.9.7.zip` and its matching checksum from
   [v1.9.7](https://github.com/KeatenPerkins/butterflyOS/releases/tag/v1.9.7).
   Verify the ZIP and extract it on your computer.
2. Power off the Flip and insert its OS card into your computer. Copy the old
   `App/ButterflyOS_Setup` folder to your computer, then replace that folder
   on the `BUTTERFLYOS` partition with the extracted one. Leave the
   `butterflyos-recovery` folder and all other files untouched.
3. Check that `App/ButterflyOS_Setup/launch.sh` is present. Safely eject the
   card and [run Setup from the left slot](#2-run-setup-in-the-left-slot).
   If the check still fails, [collect the logs](#collect-setup-logs-on-windows).

## Slot summary

| What you want to do | Card placement |
|---|---|
| Run Setup from Miyoo’s Apps menu | ButterflyOS card in the left slot |
| Boot ButterflyOS after installation | ButterflyOS card in the right slot |
| Use a second card for games or media | Games card in the left slot, OS card in the right |
| Boot Miyoo once without undoing Setup | Remove the ButterflyOS card |

**Fully power off before inserting, removing or moving cards.**

## Already installed ButterflyOS before?

- **Update your current installation.** Open **Start → System Settings → Update ButterflyOS**.
  Follow the [update guide](UPDATES.md#how-to-update). Leave the OS card in the right slot.
- **Replace or reflash the OS card.** [Export your recovery backup](#export-the-recovery-backup-before-reflashing)
  and separately copy games, saves, media and settings. [Flash the new card](#1-download-and-flash-the-card),
  put the recovery folder back as described below, then boot from the **right slot**.
  Replacing the card leaves the internal boot change in place.
- **Used Restore Stock Miyoo Boot?** Follow [first-time installation](#first-time-installation)
  again, starting with the left slot if the card is already prepared.

## Export the recovery backup before reflashing

<img src="assets/export-recovery.png" alt="Export Recovery Backup tool" width="96">

1. Open **Tools → Export Recovery Backup**. The tool checks the backup and
   creates an archive and checksum on the card.
2. Connect the Flip and computer to the same trusted network. Open
   **Tools → Web File Transfer**, set a device password if prompted, and turn
   the service on. Enter the displayed address in your browser.
3. Sign in with username `root` and your device password. Under **All Storage**,
   download both files to your computer.

   - `ButterflyOS-Recovery-<device-hash>.tar.gz`
   - `ButterflyOS-Recovery-<device-hash>.tar.gz.sha256`

4. Label the files with the Flip they came from. Keep them private and turn off
   Web File Transfer. [Back up your saves separately](SAVE_BACKUPS.md).

**After reflashing**, verify the archive against its checksum, extract it on
your computer and copy the entire `butterflyos-recovery` folder to the root
of the `BUTTERFLYOS` partition. Check that these two files are present.

```text
butterflyos-recovery/preloader-original.img
butterflyos-recovery/preloader-original.img.sha256
```

Never substitute another Flip’s backup. If you no longer have the original
card or archive, [check your recovery options](#neither-os-boots-or-the-original-preloader-backup-is-unavailable).

## Returning to stock boot

<img src="assets/restore-stock.png" alt="Restore Stock Miyoo Boot tool" width="96">

To use Miyoo temporarily, shut down and remove the ButterflyOS card.
To undo the startup change before switching operating systems, follow these steps.

1. Boot ButterflyOS with this Flip’s recovery files on the OS card.
2. Open **Tools → Restore Stock Miyoo Boot**. Look for **EXACT DEVICE BACKUP**
   and confirm only if you want to disable ButterflyOS SD boot.
3. Keep the device powered until the tool reports success. It checks the 2 MiB
   backup, its checksum and the installed patch, then verifies the restored
   data by reading it back. If a check fails, stop and save the error message.
4. Shut down, remove the card and power on to confirm Miyoo starts normally.

## Boot troubleshooting and recovery

### If the card or Setup app is not detected

Both qualification devices occasionally failed to detect a correctly prepared
card on the first stock-OS boot, or did not show **ButterflyOS Setup** during
the first Apps scan. This did not indicate a bad image. If it happens:

1. Shut down normally through the stock OS and wait until the device is fully
   off. Never remove or reseat the card while the device is powered on.
2. Remove and firmly reseat the card in the **left-hand slot**.
3. Power on again and reopen **Apps**.
4. If Setup remains absent, repeat one normal shutdown, reseat, and cold boot.

Do not proceed if the card remains intermittent after reseating. Test the card
and use a known-good microSD card before allowing Setup to write the preloader.

### Setup closes or reports an unknown preloader

A return to Apps is expected after a successful first check. If you never see
a pass message, **do not launch Setup again to see what happens**. A second
launch within five minutes of a pass confirms installation.

An unknown preloader means Setup could not match this Flip’s startup program
to a verified revision. The firmware version alone cannot identify it. A previous
OS installation may have changed it. The message by itself does not establish
what changed or mean the device needs recovery.

Keep the card as it is and [collect the logs](#collect-setup-logs-on-windows).
Do not bypass the check, reflash firmware or open a working Flip to resolve
this message.

### ButterflyOS does not boot, but Miyoo's stock operating system does

A device that still starts the stock operating system is not necessarily
bricked. Start with the card and installer checks:

1. Fully shut down before moving cards. The ButterflyOS OS card goes in the
   **right-hand slot**, viewed from the front. The left-hand slot is used for
   first-time Setup and, afterward, an optional games card.
2. If this device already ran ButterflyOS and its original bootloader has not
   been restored or replaced since, do not repeat bootloader installation just
   because you flashed a newer image. See
   [Already installed ButterflyOS before?](#already-installed-butterflyos-before).
3. If Setup stops or returns to Apps unexpectedly, collect its logs before
   restoring internal firmware or repeatedly reflashing the card. Back up the
   card's games, saves, and recovery files before any reflash.

### Collect Setup logs on Windows

If Setup already ran, **use the existing logs**. You can collect them
without running Setup again.

1. Once Setup has finished and it is safe to shut down, power off normally.
   Put the card in your PC.
2. Open **File Explorer → This PC → BUTTERFLYOS**. Cancel any prompt to
   format another partition.
3. Copy the following text files if present.

   - `App/ButterflyOS_Setup/setup-last.log`
   - `butterflyos-recovery/install-last.log`

Send whichever logs exist, or mention if neither file exists. Include the Flip
revision, firmware version and any previous OS installations you know about.
**Keep recovery images and archives private.**

If support requests a fresh read-only check, wait **more than five minutes**
after the last launch. With the Flip off, insert the card in the left slot.
Start Miyoo and open **Apps → ButterflyOS Setup** only once. Let the check
finish and collect the logs as above.

### Recovery if installation is interrupted

If Setup reports a write error, keep power connected and follow the on-screen
instructions. The installer retries the write and attempts to restore the
original if verification fails. If it cannot verify the restore, preserve the
card and ask for help before restarting. Include the [Setup logs](#collect-setup-logs-on-windows)
when you can safely access them.

### Neither OS boots, or the original preloader backup is unavailable

Losing the backup file does not itself damage the installed bootloader. If
ButterflyOS still boots, check whether **Tools → Export Recovery Backup** can
export the original pair still on the card. It cannot recreate an original
that is no longer available.

If the only problem is a missing backup, stop here and ask for help.

## Advanced recovery

Use this section only if your Flip cannot boot normally.

### Try Miyoo's official firmware recovery first

**Before opening the device or using low-level recovery, check Miyoo's own
firmware downloads and recovery instructions.** Reinstalling stock firmware
from an SD card may resolve a stock-system or boot-image problem without
disassembly, especially when the stock operating system still starts.

1. Save any available Setup logs and recovery backups to your PC. Use a spare
   card so the ButterflyOS card and its files can be kept intact.
2. Open [Miyoo's firmware downloads](https://lomiyoo.com/pages/firmware) and find
   the **Miyoo Flip** section. The **Miyoo Mini Flip is a different device**.
3. Choose the firmware/reinstallation package appropriate to your Flip
   revision. Miyoo lists regular firmware, a package for devices unable to boot,
   and a stock SD-card file package; these serve different purposes. If unsure,
   confirm the choice with Miyoo support before proceeding.
4. Follow Miyoo's current instructions and the tutorial included in the
   package. Its SD-card firmware procedure uses a FAT32 card with the extracted
   `miyoo355_fw.img` copied to the card's top level. Copying that update file is
   different from writing a ButterflyOS whole-card image with Rufus. Follow the
   package's power/button instructions and do not interrupt power once flashing
   has started.
5. Miyoo also provides [boot troubleshooting and firmware reinstallation
   guidance](https://lomiyoo.com/pages/technical-solutions). If the procedure
   does not start or finish as described, ask for help before moving to a
   different firmware package or low-level recovery.

**A stock firmware reinstall is not necessarily a stock-preloader restore.**
The SD-card recovery image inspected during ButterflyOS development rewrites
U-Boot, the boot image, and the stock root filesystem, but not the SPL
preloader. We have not qualified this external recovery procedure as a way to
undo GammaLoader or every other bootloader modification. If stock starts again
but ButterflyOS Setup still refuses installation, collect its logs and request
review; do not bypass the preloader check or repeatedly reflash firmware.

### Low-level recovery when the firmware route is insufficient

For cases that require low-level recovery, the Spruce team maintains:

**[Miyoo Flip recovery guide — SpruceOS](https://github.com/spruceUI/spruceOS/wiki/16.-Miyoo-Flip-Unbricking)**

Thank you to the Spruce team for maintaining this resource and allowing us to
link to it. This is the low-level recovery route, rather than a required first
step whenever ButterflyOS will not boot. Their guide covers Windows drivers, RKDevTool, opening the device,
and entering Rockchip MASKROM mode to restore internal firmware. This is a
full firmware recovery procedure, not an SD-card reflash or a splash reset.

**Before proceeding, confirm with the guide's maintainers that its recovery
files support your exact Flip hardware revision.** ButterflyOS has not
qualified that external package across its supported hardware. Preserve any
existing backups, follow the current external instructions, and do not
substitute another device's ButterflyOS preloader backup.

After restoring stock firmware, first verify that Miyoo's stock operating
system boots without the ButterflyOS card. Then follow
[First-time installation](#first-time-installation) again. ButterflyOS Setup
will repeat its checks; a firmware restore does not guarantee its preloader
revision is one ButterflyOS currently accepts. If it refuses, collect the logs
above and request review instead of repeating the restore.

## How Setup protects your Flip

Setup checks the hardware, power, flash layout and exact preloader checksum.
It validates both boot copies and their embedded hashes, then changes the
device tree while preserving the DDR firmware and SPL executable code.
It saves the original and its checksum before erasing anything and verifies
the result after writing. [Hardware test history](ALPHA2_ONBOARDING_QUALIFICATION.md)

The device-tree patch algorithm comes from apommel’s BaseOS implementation.
ButterflyOS retains its MIT copyright and permission notice and ships no
stock or prepatched Miyoo preloader image.
