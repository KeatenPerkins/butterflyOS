# Build a Miyoo Flip V1/V2 Development OTA

Use these steps from the ButterflyOS Flip checkout. The commands below match the
local AArch64 build that produced the tested `20261219` image and the
`20261220` development candidate.

## 1. Verify the checkout and version

```sh
cd "$HOME/Documents/bosFlip/butterflyOS"
git status --short --branch
git log -5 --oneline
test -f .env
podman image exists 5d0f5f3cb6026c55919e2906e0dedde4410d8b30ac041ee0e12e5a2a2a571ca6
```

Review and commit the intended source changes first. Keep local credentials,
ROMs, saves, and staged emulator binaries out of Git. The Podman recipe loads
the checkout's `.env` file. Keep it local.

Pick an eight-digit build version greater than the installed and published
versions. The Flip updater compares these strings to decide whether an update
is newer. Check [published Development releases](https://github.com/KeatenPerkins/butterflyOS/releases).
The version below is an example for a later build.

If you want EasyCast and EasyPSP and the runtime is absent, stage the pinned
archives before building. The script verifies their hashes.

```sh
python3 tools/stage_easy_flip.py "$HOME/Documents/bosRGDS/builds/easy-ports"
```

Keep a copy of any generated archives you still need in a separate release
directory. The standard build prunes matching ROCKNIX outputs from `target/`
before writing the new files.

## 2. Build with the known container path

```sh
set -o pipefail
flip_version=20261221
make docker-RK3566-Miyoo-Flip-V2-aarch64 \
  DOCKER_WORK_DIR=/home/keaten/Documents/butterflyOS \
  DOCKER_IMAGE=5d0f5f3cb6026c55919e2906e0dedde4410d8b30ac041ee0e12e5a2a2a571ca6 \
  DOCKER_EXTRA_OPTS="--env CUSTOM_VERSION=$flip_version" \
  2>&1 | tee "../flip-development-$flip_version-build.log"
```

The host checkout is under `Documents/bosFlip`. The existing build cache was
created with the container path `/home/keaten/Documents/butterflyOS`. Keep that
container path when reusing this cache. The failed attempts stopped while
sourcing RK3566 options when the host checkout path was also used inside the
container. The successful build explicitly mounted the checkout at the original
container path. Use the **AArch64** target shown above for both Flip revisions. The target name retains the V2 suffix.

A successful run produces both files in `target/`.

- `ROCKNIX-RK3566.aarch64-<version>.tar` is the input for OTA packaging.
- `ROCKNIX-RK3566.aarch64-<version>-Miyoo_Flip_V2.img.gz` is the flash image.

If the build stops, read the log around the **first** failed command. A
failure before `Building ROCKNIX for RK3566` is a setup problem. An error after
`BUILD` or `APPLY PATCH` identifies the package to diagnose. Preserve the log
before retrying.

## 3. Package and validate the OTA

Run the following in the same shell from the checkout root. The resulting
archive uses the strict Flip updater layout and preserves the checksums created
by the build. The updater discovers `butterflyos-update.json` as a separate
release asset.

```sh
python3 - "$flip_version" <<'PY'
import hashlib
import io
import json
from pathlib import Path
import runpy
import sys
import tarfile

version = sys.argv[1]
build = f"ROCKNIX-RK3566.aarch64-{version}"
name = f"ButterflyOS-Miyoo-Flip-V2-{version}.tar"
directory = Path("..") / f"development-{version}-release"
directory.mkdir(exist_ok=True)
ota = directory / name
identity = dict(schema=1, os="ButterflyOS", arch="aarch64",
                device="Miyoo_Flip_V2", version=version)
identity_bytes = (json.dumps(identity, indent=2) + "\n").encode()
unpacked_size = len(identity_bytes)

with tarfile.open(Path("target") / f"{build}.tar") as source, tarfile.open(ota, "x") as output:
    metadata = tarfile.TarInfo(f"{version}/butterflyos-update.json")
    metadata.size = len(identity_bytes)
    output.addfile(metadata, io.BytesIO(identity_bytes))
    for filename in ("SYSTEM", "SYSTEM.md5", "KERNEL", "KERNEL.md5"):
        entry = source.getmember(f"{build}/target/{filename}")
        assert entry.isfile() and entry.size > 0
        item = tarfile.TarInfo(f"{version}/target/{filename}")
        item.size = entry.size
        unpacked_size += item.size
        with source.extractfile(entry) as payload:
            output.addfile(item, payload)

digest = hashlib.sha256()
with ota.open("rb") as payload:
    for block in iter(lambda: payload.read(1024 * 1024), b""):
        digest.update(block)
manifest = dict(identity, size=ota.stat().st_size, unpacked_size=unpacked_size,
                sha256=digest.hexdigest(),
                url=f"https://github.com/KeatenPerkins/butterflyOS/releases/download/development-{version}/{name}")

updater = runpy.run_path("projects/ROCKNIX/packages/rocknix/sources/scripts/butterflyos-update")
updater["validate_manifest"](manifest)
updater["validate_archive"](ota, manifest)
(directory / "butterflyos-update.json").write_text(json.dumps(manifest, indent=2) + "\n")
(directory / (name + ".sha256")).write_text(f"{manifest['sha256']}  {name}\n")
print(f"Verified OTA at {ota}")
PY
```

Before uploading, check the embedded version and device match the manifest.
`unsquashfs -cat` is available on some hosts. If yours does not support
it, extract just the two identity files with `unsquashfs -d`.

```sh
flip_check=$(mktemp -d)
tar xf "../development-$flip_version-release/ButterflyOS-Miyoo-Flip-V2-$flip_version.tar" \
  -C "$flip_check" "$flip_version/target/SYSTEM"
flip_system="$flip_check/$flip_version/target/SYSTEM"
unsquashfs -no-progress -d "$flip_check/image" "$flip_system" \
  usr/share/butterflyos/update-device usr/share/butterflyos/update-version
test "$(cat "$flip_check/image/usr/share/butterflyos/update-device")" = Miyoo_Flip_V2
test "$(cat "$flip_check/image/usr/share/butterflyos/update-version")" = "$flip_version"
```

## 4. Publish to Development

Use `gh auth status` to check your GitHub login. Push the source branch when
you're ready to share it. Then create a draft prerelease, upload the three
files, and compare the GitHub asset digest to the local SHA-256 before
publishing. A transient HTTP upload timeout can be retried against the draft.
Use `gh release view "$flip_tag" --json assets` first to see which assets
completed.

```sh
flip_tag="development-$flip_version"
flip_release="../development-$flip_version-release"
flip_ota="ButterflyOS-Miyoo-Flip-V2-$flip_version.tar"
git push origin HEAD:refs/heads/development
gh release create "$flip_tag" --draft --prerelease --target "$(git rev-parse HEAD)" \
  --title "ButterflyOS Flip Development · $flip_version" \
  --notes "Miyoo Flip V1/V2 development OTA for hardware testing."
gh release upload "$flip_tag" \
  "$flip_release/$flip_ota" "$flip_release/$flip_ota.sha256" \
  "$flip_release/butterflyos-update.json"
gh release view "$flip_tag" --json assets \
  --jq '.assets[] | [.name, .state, .digest] | @tsv'
cat "$flip_release/$flip_ota.sha256"
```

After checking that all three assets uploaded and the OTA digest matches,
publish and verify the prerelease.

```sh
gh release edit "$flip_tag" --draft=false --prerelease --latest=false
gh release view "$flip_tag" --json tagName,isDraft,isPrerelease,url
```

On the Flip, choose the **Development** update channel and select
**Update ButterflyOS**. After reboot, verify the version and test the features
included in that build before promoting it to Stable.
