# ButterflyOS Quick Start

For **Miyoo Flip V1/V2**. The Miyoo Mini Flip is unsupported.

**Installing for the first time?** Follow the [illustrated installation guide](BUTTERFLYOS_INSTALL_AND_RECOVERY.md#first-time-installation)
from download through recovery backup. Setup changes the internal preloader
and keeps Miyoo’s original OS installed.

Already running ButterflyOS? [Update your system](UPDATES.md#how-to-update)
or [replace the OS card](BUTTERFLYOS_INSTALL_AND_RECOVERY.md#already-installed-butterflyos-before).
If you’re ready to play, [add games and BIOS files](#add-games-and-bios-files).

## What you need

- A Miyoo Flip V1/V2
- A reliable microSD card and card reader
- The Miyoo Flip V1/V2 ButterflyOS `.img.gz` release file
- Its matching `.sha256` file
- A computer capable of writing disk images

ButterflyOS does not contain games or proprietary console BIOS files.

## Verify the download

Get the image and checksum from the [latest stable release](https://github.com/KeatenPerkins/butterflyOS/releases/latest).
Keep the downloaded image and its matching checksum file in the same directory.
Run this command from that directory on Linux:

```sh
sha256sum -c ButterflyOS-Miyoo-Flip-V2-*.img.gz.sha256
```

The result must say `OK`. If it does not, delete the download and obtain it
again. Windows users can compare the value reported by `Get-FileHash` in
PowerShell with the value inside the `.sha256` file.

## Write the card

Use a graphical image writer such as Raspberry Pi Imager, balenaEtcher, or
another tool that accepts compressed `.img.gz` images.

1. Insert the microSD card.
2. Select the ButterflyOS `.img.gz` image.
3. Select the microSD card as the destination.
4. Check the destination capacity and model carefully. Writing the image
   erases the selected drive completely.
5. Write and verify the image, then eject the card safely.

The card initially contains a 2 GiB `BUTTERFLYOS` partition and a small
`STORAGE` partition. The storage partition expands automatically on first boot.

`BUTTERFLYOS` is the FAT boot partition; `STORAGE` is ext4 user storage. Windows
and macOS do not normally mount ext4 without additional tools. Do not accept a
computer's prompt to format an unfamiliar partition. Use Web File Transfer
after booting the Flip, or mount the data partition on a Linux computer.

## First-time device setup

With the Flip powered off, insert the prepared card in the **left slot**.
[Continue with the illustrated Setup instructions](BUTTERFLYOS_INSTALL_AND_RECOVERY.md#2-run-setup-in-the-left-slot)
for both launches, the move to the right slot and your recovery backup.

On a fresh install with Welcome & Setup, the wizard appears after ButterflyOS
boots. It offers language, time zone (region, country, then location), Wi-Fi,
device name, SSH password, and RetroAchievements setup. Choose **Skip All**
to go straight to the menu. Finishing or skipping is remembered across updates.
Setting an SSH password leaves the SSH service disabled until you enable it.

## Add games and BIOS files

See [How to transfer games](TRANSFERRING_GAMES.md) for step-by-step web uploads,
SD-card copying, SMB, SFTP/SCP, rsync, and USB Gadget File Transfer instructions.

Copy legally obtained games into `STORAGE/roms/<system>` (shown on-device as
`/storage/roms/<system>`). Common aliases such
as `roms/FC` and `roms/SFC` are recognized alongside `roms/nes` and
`roms/snes`.

Place user-supplied BIOS files in `STORAGE/roms/bios`. Open **Tools → System
Manager** to see which systems are ready and which BIOS files are missing.

If files are copied while ButterflyOS is running, open the game settings and
choose **Update Gamelists**. Systems appear only when recognized games are
present.

Use a matching basename for ordinary game saves: for example,
`Pokemon - Gold Version (USA, Europe).gbc` and
`Pokemon - Gold Version (USA, Europe).srm`. Emulator save states are separate
from in-game/battery saves. See [Blink](BUTTERFLY_LINK.md) before
transferring Pokémon.

## Optional second game card

ButterflyOS can combine games stored on the OS card with games on a second SD
card. With ButterflyOS on the right, the game card goes in the left slot.
Power off before inserting or removing it. Open **Tools → Format 2nd SD
Card**. Despite its name, the tool can inspect a compatible card, keep existing
files and create the expected folders, or
format it as exFAT after two destructive-action confirmations.

Add games beneath `roms/<system>` on that card and choose **Update Gamelists**.
Games from both cards appear together. If both cards contain a file with the
same system and filename, the OS-card copy takes precedence. The second card is
also available as **Second Game Card** in Web File Transfer.

exFAT is the recommended second-card format. The mounting code also supports
FAT32, NTFS, ext4, and btrfs, but these alternatives have not all received the
same hardware testing. The OS card remains the image's FAT+ext4 layout.

## Add music and videos

<img src="assets/media.png" alt="ButterflyOS Media icon" width="96">

On the OS card, use `STORAGE/media/Music` and `STORAGE/media/Videos`.
The Music/Videos links in Web File Transfer select these folders for you.
On a second card, use `roms/music` and `roms/videos`; library refresh includes
those files under Media. Older OS-card `roms/music` and `roms/videos` files
are imported into the `media` folders during refresh.

Media remains available even when empty. Refresh after uploads if new files
are not yet listed. H.264/AAC at moderate 480p/720p bitrates is the recommended
video target; a `.mov` or `.mkv` extension alone does not guarantee smooth playback.

## Network transfer

Open **Settings → Network Settings**, enable Wi-Fi, choose **Select Wi-Fi Network**,
and enter the network password. Submit with the keyboard's on-screen Enter
button; B is a back/cancel control, not a substitute for submitting the value.

Open **Tools → Web File Transfer** to set a device password, turn on file
transfer, and find the web address. Enter that address on another device on
the same network. Sign in as **`root`** with your device password.
On older builds, use **Settings → Network Settings**. See the
[web transfer walkthrough](TRANSFERRING_GAMES.md#option-1-web-file-transfer)
for upload steps.

For SSH, use `ssh root@<device-IP>` with the IP shown in Network Settings.
The default hostname is `butterflyos`; two Flips can share that default, so use
their displayed IPs when connecting to more than one. Local hostname resolution
depends on your network. Bluetooth controllers are managed in
**Settings → Controller & Bluetooth Settings**.

## Safe shutdown

Use **Select → Shut Down System**, or **Start → Quit → Shut Down System**,
and wait for the device to power off
before removing the card. See [Controls and hotkeys](HOTKEYS.md) for in-game
exit and save-state shortcuts.

From v1.1.0, the device sleeps when the lid closes by default. To keep a game running
while using HDMI and a controller, disable **System Settings → Hardware →
Sleep When Lid Closed**. Closing then turns off only the built-in screen.

## Updating a test installation

Follow [How to update](UPDATES.md#how-to-update). Allow at least **3 GB free on
the OS card**, or more if the updater requests it. Connect Wi-Fi and front-port
power, and charge to at least 50%. Wait for **Update is ready / Reboot to apply**,
then choose **Start → Quit → Restart System** to install. After boot, compare
the installed version with the updater build identity in the
[latest release notes](https://github.com/KeatenPerkins/butterflyOS/releases/latest) and check your games
and saves. Original v0.2.1 installations need the migration fix explained in
the update guide before using online updates.

If you need to reflash instead, reflashing erases games, saves, settings, and
the recovery backup on that card. Export the
device recovery archive and separately back up all user files first. The SD-boot
change stays in the device's internal preloader; do not reinstall it merely
because you rewrote the OS card. Restore the correct device's recovery folder
to the new boot partition as described in the installation guide.

## Lid sleep (v1.1.0 and newer)

**System Settings → Hardware → Sleep When Lid Closed** controls lid behavior:

- **On** (default): suspend to RAM when closed; open the lid to wake and resume.
- **Off**: turn off the built-in screen while games, networking and HDMI audio
  keep running. Closing and opening the lid do not change the audio mute state.

The choice persists after reboot. If the suspend safety checks fail, lid sleep
is disabled until explicitly re-enabled. The previous lid shutdown timer and
save-before-lid-shutdown options are removed. Sleep keeps the running session
in memory; it does not create a save state. Save in-game before a long break
because losing power also loses the suspended session.

**v1.7.0** adds protection against an
accidental power-button wake with the lid still closed. With lid sleep enabled,
it waits about **12 seconds**, then tries to sleep again if inputs stay unchanged.
Opening the lid, changing charging/input state or turning lid sleep off cancels
that retry. Safety checks and retry limits can leave it awake; confirm it has
returned to sleep before putting it away. This does not save the game or shut
the device down.
