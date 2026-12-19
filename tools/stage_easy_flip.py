#!/usr/bin/env python3
"""Stage pinned EasyCast and EasyPSP prebuilt runtimes for the Miyoo Flip image build."""
import hashlib
from pathlib import Path
import shutil
import sys
import tarfile

RELEASES = (
    ("easycast", "0.3.2",
     "e0b241b37166b418a1d3a71752a19594f2cc517c23f0ceccf6138366bfd00150",
     ("flycast", "lib/libSDL2-2.0.so.0", "defaults/")),
    ("easypsp", "0.0.4",
     "bf3a25f5421b672b775c87648a8e0c5d75b97d501667b6b876f5350d4ead7745",
     ("PPSSPPSDL", "lib/libSDL3.so.0", "lib/libSDL3_ttf.so.0",
      "factory-controls-rg-ds.ini", "assets/")),
)

ROOT = Path(__file__).resolve().parents[1]
PACKAGE = ROOT / "projects/ROCKNIX/packages/emulators/standalone/butterflyos-easy-drivers"
TARGET = PACKAGE / "sources/runtime"


def stage_release(archive_dir, target, release):
    name, version, expected, include = release
    archive = archive_dir / f"{name}-{version}-bananaos-aarch64.tar.gz"
    if not archive.is_file():
        raise SystemExit(f"Missing {archive}")
    if hashlib.sha256(archive.read_bytes()).hexdigest() != expected:
        raise SystemExit(f"{archive} does not match the pinned upstream release")
    prefix = f"runtime/{version}/"
    with tarfile.open(archive) as package:
        for member in package:
            if not member.name.startswith(prefix) or not member.isfile():
                continue
            relative = Path(member.name[len(prefix):])
            if relative.is_absolute() or ".." in relative.parts:
                raise SystemExit(f"Invalid path in {archive}")
            path = relative.as_posix()
            if not any(path == item or (item.endswith("/") and path.startswith(item))
                       for item in (*include, "licenses/")):
                continue
            if relative.name == "Mali-EULA.txt":
                continue
            destination = target / name / relative
            destination.parent.mkdir(parents=True, exist_ok=True)
            with package.extractfile(member) as contents, destination.open("wb") as output:
                shutil.copyfileobj(contents, output)
            destination.chmod(0o755 if path == include[0] else 0o644)
    for filename in (item for item in include if not item.endswith("/")):
        if not (target / name / filename).is_file():
            raise SystemExit(f"Missing {name} release file {filename}")
    (target / name / "licenses/SOURCE.txt").write_text(
        f"Emulator source and corresponding library sources\n"
        f"https://github.com/artmanul7/{name}/releases/tag/v{version}\n"
        f"https://github.com/artmanul7/{name}/tree/v{version}\n"
    )


def main():
    if TARGET.exists():
        raise SystemExit(f"Runtime already staged at {TARGET}")
    archive_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/home/keaten/Documents/bosRGDS/builds/easy-ports")
    for release in RELEASES:
        stage_release(archive_dir, TARGET, release)
    print(f"Staged EasyCast and EasyPSP runtimes to {TARGET}")


if __name__ == "__main__":
    main()
