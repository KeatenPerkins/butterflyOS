# SPDX-License-Identifier: GPL-2.0-or-later

PKG_NAME="ludicrousn64-lr"
PKG_VERSION="23f800b02f082d818c0db227a761b20267a8eb41"
PKG_LICENSE="GPL-2.0-only"
PKG_SITE="https://github.com/KMFDManic/ludicrous-2k24-xtreme-amped"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_ARCH="aarch64"
PKG_DEPENDS_TARGET="toolchain ${OPENGLES}"
PKG_TOOLCHAIN="make"
PKG_LONGDESC="ludicrous-2k24-xtreme-amped libretro core for N64."
PKG_BUILD_FLAGS="-lto"
PKG_MAKE_OPTS_TARGET="platform=unix ARCH=aarch64 WITH_DYNAREC=aarch64 FORCE_GLES=0 FORCE_GLES3=1"

makeinstall_target() {
  local notices="${INSTALL}/usr/share/licenses/ludicrousn64-lr"
  install -Dm755 "${PKG_BUILD}/km_ludicrousn64_2k24_xtreme_amped_libretro.so" "${INSTALL}/usr/lib/libretro/km_ludicrousn64_2k24_xtreme_amped_libretro.so" || return 1
  install -Dm644 "${PKG_BUILD}/info/km_ludicrousn64_2k24_xtreme_amped_libretro.info" "${INSTALL}/usr/lib/libretro/km_ludicrousn64_2k24_xtreme_amped_libretro.info" || return 1
  install -Dm644 "${PKG_BUILD}/LICENSE" "$notices/LICENSE" || return 1
}
