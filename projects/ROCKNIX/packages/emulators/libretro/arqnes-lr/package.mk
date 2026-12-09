# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="arqnes-lr"
PKG_VERSION="d409a1819ccfe6ffa940bd72c28ac13367629eb9"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/Arqulation/arqNES"
PKG_URL="${PKG_SITE}.git"
PKG_ARCH="aarch64"
PKG_DEPENDS_TARGET="toolchain"
PKG_TOOLCHAIN="cmake"
PKG_LONGDESC="arqNES libretro core for NES."
PKG_MAKE_OPTS_TARGET="arq_nes_libretro"

makeinstall_target() {
  local notices="${INSTALL}/usr/share/licenses/arqnes-lr"
  install -Dm755 "${PKG_BUILD}/.${TARGET_NAME}/arq_nes_libretro.so" "${INSTALL}/usr/lib/libretro/arq_nes_libretro.so" || return 1
  install -Dm644 "${PKG_BUILD}/libretro/arq_nes_libretro.info" "${INSTALL}/usr/lib/libretro/arq_nes_libretro.info" || return 1
  install -Dm644 "${PKG_BUILD}/LICENSE" "$notices/LICENSE" || return 1
  cp -r "${PKG_BUILD}/LICENSES" "$notices/"
  cp "${PKG_BUILD}/arqulators/LICENSE" "$notices/Arqulators-LICENSE"
  cp -r "${PKG_BUILD}/arqulators/LICENSES" "$notices/Arqulators-LICENSES"
}
