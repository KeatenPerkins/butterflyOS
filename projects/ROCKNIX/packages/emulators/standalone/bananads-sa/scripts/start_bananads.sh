#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-2.0-or-later
"""Launch a DS title with BananaDS and preserve any existing battery save."""
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import zipfile


def migrate_save(rom):
    destination = rom.with_suffix('.sav')
    if destination.exists():
        return
    # The previous Flip default (RetroArch melonDS DS) writes beside the ROM.
    # Import once only. Never pair a nested ROM with another folder's save.
    for old in (rom.with_suffix('.srm'), rom.with_suffix('.dsv')):
        if not old.is_file():
            continue
        with old.open('rb') as stream:
            data = stream.read((8 << 20) + 123)
        valid_sizes = {512, 8192, 32768, 65536, 131072, 262144, 524288,
                       1048576, 2097152, 4194304, 8388608}
        if len(data) - 122 in valid_sizes and data.endswith(b'|-DESMUME SAVE-|'):
            data = data[:-122]
        if len(data) not in valid_sizes:
            raise ValueError(f'Unsupported DS save format: {old.name}')
        # Exclusive creation avoids replacing a save that already exists and works
        # on game cards with FAT filesystems as well.
        try:
            output = destination.open('xb')
        except FileExistsError:
            return
        try:
            with output:
                output.write(data)
                output.flush()
                os.fsync(output.fileno())
        except OSError:
            destination.unlink(missing_ok=True)
            raise
        return


def play(rom, content):
    layout = os.environ.get("BANANADS_LAYOUT", "0")
    if layout not in ("0", "1", "2", "3"):
        layout = "0"
    migrate_save(rom)
    config = Path('/storage/.config/bananads')
    config.mkdir(parents=True, exist_ok=True)
    mic = 'device' if os.environ.get('BANANADS_MIC') == 'device' else 'none'
    env = dict(os.environ, SDL_VIDEODRIVER='wayland', SDL_AUDIODRIVER='pulseaudio',
               PULSE_LATENCY_MSEC='65')
    return subprocess.call([
        '/usr/bin/bananads', '--frontend', 'sdl',
        '--set', f'save.dir={rom.parent}',
        '--set', 'save.per_game_folder=off',
        '--set', 'resume.on_start=off', '--set', 'resume.on_quit=off',
        '--set', 'wifi.local=off', '--set', 'wifi.dns=off',
        '--set', f'mic.source={mic}', '--set', 'render.gengis_threads=2',
        '--set', 'render.scale=1', '--set', 'sdl.fullscreen=on',
        '--set', 'sdl.dual=off', '--set', f'sdl.layout={layout}', str(content)
    ], cwd=config, env=env)


def main():
    rom = Path(sys.argv[1]).absolute()
    if rom.suffix.lower() == '.nds':
        return play(rom, rom)
    if rom.suffix.lower() != '.zip':
        raise ValueError('BananaDS needs an .nds file or a ZIP containing one DS game.')
    with zipfile.ZipFile(rom) as archive, tempfile.TemporaryDirectory(prefix='bananads-', dir='/storage/.config') as temp:
        members = [m for m in archive.infolist() if not m.is_dir() and Path(m.filename).suffix.lower() == '.nds']
        if len(members) != 1 or not 0 < members[0].file_size <= 512 << 20:
            raise ValueError('Choose a ZIP containing one DS game of up to 512 MiB.')
        content = Path(temp) / (rom.stem + '.nds')
        with archive.open(members[0]) as source, content.open('wb') as output:
            shutil.copyfileobj(source, output)
        return play(rom, content)


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except (OSError, ValueError, zipfile.BadZipFile) as error:
        print(f'BananaDS: {error}', file=sys.stderr)
        raise SystemExit(1)
