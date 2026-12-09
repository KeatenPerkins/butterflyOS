# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="arqsnes-lr"
PKG_VERSION="e2cbd0afbd27bea4e79b73a8055b9052cbd74a6a"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/Arqulation/arqSNES"
PKG_URL="${PKG_SITE}.git"
PKG_ARCH="aarch64"
PKG_DEPENDS_TARGET="toolchain"
PKG_TOOLCHAIN="cmake"
PKG_LONGDESC="arqSNES libretro core for SNES."
PKG_MAKE_OPTS_TARGET="arq_snes_libretro"

makeinstall_target() {
  local notices="${INSTALL}/usr/share/licenses/arqsnes-lr"
  install -Dm755 "${PKG_BUILD}/.${TARGET_NAME}/arq_snes_libretro.so" "${INSTALL}/usr/lib/libretro/arq_snes_libretro.so" || return 1
  install -Dm644 "${PKG_BUILD}/libretro/arq_snes_libretro.info" "${INSTALL}/usr/lib/libretro/arq_snes_libretro.info" || return 1
  install -Dm644 "${PKG_BUILD}/LICENSE" "$notices/LICENSE" || return 1
  cp -r "${PKG_BUILD}/LICENSES" "$notices/"
  cp "${PKG_BUILD}/arqulators/LICENSE" "$notices/Arqulators-LICENSE"
  cp -r "${PKG_BUILD}/arqulators/LICENSES" "$notices/Arqulators-LICENSES"
}
