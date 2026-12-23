# SPDX-License-Identifier: GPL-2.0-or-later
PKG_NAME="bananads-sa"
PKG_VERSION="5ecd2f7be5014dfbd7e134b6feed11d956c3adfc"
PKG_SHA256="6ca676f77cd6fcdeaa34a0463fcf5e297a144831722aaed12ae49814cacff61e"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/JorreFog/SuperDrastic"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain SDL2 SDL2_ttf bananads-melon-source Python3"
PKG_TOOLCHAIN="cmake"
PKG_LONGDESC="BananaDS standalone single-display Nintendo DS emulator"

pre_build_target() {
  PKG_CMAKE_SCRIPT="${PKG_BUILD}/bananads/CMakeLists.txt"
}

pre_configure_target() {
  local melon_version=906e9ebb27da8c6a715cd7abab4abfe8a8d29427
  local archive="${SOURCES}/bananads-melon-source/bananads-melon-source-${melon_version}.tar.gz"
  local melon="${PKG_BUILD}/melonds-source"
  if [ ! -f "${melon}/CMakeLists.txt" ]; then
    mkdir -p "${melon}"
    tar -xf "${archive}" --strip-components=1 -C "${melon}" || return 1
  fi
  git -C "${melon}" init -q || return 1
  PKG_CMAKE_OPTS_TARGET+=" -DBANANADS_MELONDS_DIR=${melon} -DBANANADS_SDL=ON -DBANANADS_KMS=OFF"
  PKG_CMAKE_OPTS_TARGET+=" -DBANANADS_ALSA=OFF -DBANANADS_LAN=OFF -DBANANADS_JIT=melonds -DBANANADS_LTO=OFF"
}

make_target() {
  ninja bananads
}

makeinstall_target() {
  install -Dm644 "${PKG_DIR}/scripts/flip-gamecontrollerdb.txt" "${INSTALL}/usr/share/bananads/flip-gamecontrollerdb.txt"
  install -Dm755 bananads "${INSTALL}/usr/bin/bananads"
  install -Dm755 "${PKG_DIR}/scripts/start_bananads.sh" "${INSTALL}/usr/bin/start_bananads.sh"
  install -Dm644 "${PKG_BUILD}/bananads/LICENSE" "${INSTALL}/usr/share/licenses/bananads/LICENSE"
  install -Dm644 "${PKG_BUILD}/melonds-source/LICENSE" "${INSTALL}/usr/share/licenses/bananads/melonDS-LICENSE"
  install -Dm644 "${PKG_BUILD}/THIRD_PARTY.md" "${INSTALL}/usr/share/licenses/bananads/THIRD_PARTY.md"
}
