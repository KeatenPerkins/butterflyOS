# ButterflyOS roadmap

Reviewed **November 6, 2026**. Prepared release candidate: build **20261106**, tested on local test devices; publication pending.
This page describes direction, not release dates or commitments. Future work
requires implementation and testing before it becomes a supported feature.
The Flip release supports **Miyoo Flip V1/V2**. The **Miyoo Mini Flip** is unsupported.

## Released

- **Console interface and customization:** controller-operated menus, readable
  save-state selection, themes and instructions for creating custom themes.
- **Emulation and controls:** tested emulator defaults, gpSP as the normal GBA
  default, saved system/game overrides and Bluetooth hotkey improvements.
- **Power and display:** tested deep lid sleep, charging indication, lower
  minimum brightness and a screen-only lid option for HDMI use. Battery readings
  and sleep/peripheral edge cases still have documented limitations.
- **Storage and recovery:** device-local preloader backup/export and restore,
  game-transfer documentation including USB Gadget File Transfer, SD Card Info,
  and optional second-card ordinary-save backups with restore instructions.
- **Updates and diagnostics:** online full-image updates, retained user data
  during normal updates, checksummed downloads and bounded persistent logs.
- **Blink:** supported Gen 1–3 save trades/copies, compatible forward-generation
  copies, gifts and qualified Gen 3 island-event enable/replay options.
- **Bdex:** Gen 1–3 collections, duplicate protection, filters, compatible copy
  exports, sprite refresh and an optional read-only local web viewer.
- **Bslap, introduced in v1.4.0:** live same-generation local-network trades and
  battles for supported English Gen 1, Gen 2 and Gen 3 games, with session save
  safeguards and a dedicated Gen 3 backend isolated from normal game launches.

These are summaries, not universal compatibility guarantees. See
[Features](../documentation/FEATURES.md),
[release notes](../documentation/RELEASE_NOTES_v1.8.0.md),
[previous release notes](../documentation/RELEASE_NOTES_v1.7.0.md) and
[current build status](../documentation/CURRENT_BUILD_STATUS.md) for scope and
recorded validation.

## Completed for the 20261106 candidate

Adaptive Grid and styled Video views in both themes, advanced-only Grid Size
Override, qualified GB/GBC ZIP support and cached Bslap library scans, Crystal
ZIP recognition in Blink, suspend card-probe filtering, and animated updater
installation stages. The local image passed its targeted tests and user
validation; publication is pending. See the [candidate release notes](../documentation/RELEASE_NOTES_v1.8.0.md).

## Current priorities

**Display recovery report (November 1, 2026):** personal device .20 remained
connected to HDMI for roughly a day. HDMI was unplugged with the lid closed
(suspend state unknown). Opening the lid produced no image; repeated lid cycles
did not recover it. With the lid open, reconnecting and disconnecting HDMI
restored the image without reboot. Gameplay continued, then menu sluggishness
was noticed. Inspection found a display commit worker blocked in
`drm_atomic_helper_wait_for_vblanks` for over three days, historical
`POST_BUF_EMPTY` errors, healthy available RAM and temperatures, and no CPU
saturation. A subsequent reboot restored responsiveness. The blocked-worker
age may predate the reported HDMI event: causation is not established.
Reproduce HDMI disconnect with lid closed both awake and suspended, including
long attachment, and inspect output routing, panel enable state and blocked
DRM workers before/after recovery. Preserve the working sleep behavior; do not
assume the lid sensor itself is at fault or treat hotplug recovery as a fix.

**Completed for v1.7.0 (November 4, 2026):** independent Wi-Fi
control while Bluetooth stays enabled, confirmed NetworkManager radio state in
the menu, faster Bslap discovery/preparation, verified Gen 3 ZIP support, native
Gen 1 ↔ Gen 2 Time Capsule trades, and a 12-second closed-lid power-wake guard.
Live and full-image user tests passed.  See the
[consolidated validation notes](../documentation/DEVELOPMENT_FIXES_20261101.md).
Silver Time Capsule and the historical long-uptime HDMI issue remain follow-ups.

**Completed for v1.6.0:** Gen 1/2 Bslap now runs one emulated Game Boy per
device, with a tested first-connection clock tie-break and local save protection.
User testing found smoother, more responsive gameplay. The SameBoy fallback is
retained; Gen 3 is unchanged and passed regression testing. See the
[implementation and validation record](../documentation/BSLAP_SINGLE_INSTANCE_PLAN.md).
Bdex now also provides offline Gen 1–3 acquisition/evolution guidance.

1. **Maintain release reliability.** Investigate reproducible reports, protect
   saves and recovery paths, and validate installation, updates, normal game
   launches, sleep/resume, storage and HDMI when related code changes.
2. **Follow up on Bslap limitations.** Track the intermittent Gen 3 room-exit
   communication error, broaden game-pair testing as needed and qualify Gen 1/2
   real-time-clock persistence across cores. Letting one player initiate room
   exit is the current Gen 3 workaround, not a confirmed fix.
3. **Improve everyday guidance.** Keep installation, transfers, backups,
   emulator choices and the three Pokémon tools understandable to new users.
   Update documentation alongside behavior changes.
4. **Tune from evidence.** Continue targeted emulator, controller, battery and
   charging investigations when useful data or reproducible problems are
   available. Avoid replacing working defaults solely because a component is
   newer or another system uses it.

These are maintenance priorities, not a claim that each item has an active
implementation or a scheduled release. Open hardware and software limitations
remain in [Known issues](../documentation/KNOWN_ISSUES.md).

## Possible future work

- **Background music during games (maybe):** play the user's Media music while
  optionally muting game audio, with controller controls for pause/resume,
  previous/next track and separate music volume. Investigate audio sharing,
  hotkey conflicts, sleep/output changes and performance before committing to
  implementation. No work or release is scheduled.
- **Additional Miyoo devices:** assess hardware samples and documentation,
  then establish device-specific builds, safe recovery and physical validation.
  No additional model is promised or supported by this roadmap.
- **Broader Bslap linking:** Time Capsule trading is available from v1.7.0
  described above; evaluate other link activities separately. Internet play and external link adapters
  are outside the current released scope.
- **More guided management:** consider clearer BIOS status, diagnostic export
  and recovery workflows where they reduce the need for terminal access.
- **Further interface polish:** improve translations, accessibility, navigation
  and customization based on user feedback and device testing.
- **Measured emulator alternatives:** evaluate specific cores or settings when
  there is a plausible compatibility, performance or battery benefit. Do not
  assume a newer emulator is faster or promote experiments without testing.

The named Battery Saver/Balanced/Performance policy layer from the original
vision is not a released unified feature. Current CPU/GPU governor and emulator
choices are documented in [Emulators and performance tuning](../documentation/EMULATORS_AND_PERFORMANCE.md).
This roadmap also makes no LTS support-period commitment.

## Development history

The [October 2 roadmap](history/ROADMAP_20261002.md) preserves the alpha milestones
and early crash investigations as historical records. Its disabled-suspend
instructions and unimplemented-feature descriptions are superseded by current
release documentation. Detailed implementation plans are supporting development
records, not promises of future work.
