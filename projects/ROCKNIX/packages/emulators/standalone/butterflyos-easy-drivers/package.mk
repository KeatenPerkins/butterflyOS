# SPDX-License-Identifier: GPL-2.0-or-later
PKG_NAME="butterflyos-easy-drivers"
PKG_VERSION="easycast-0.3.2-easypsp-0.0.4"
PKG_LICENSE="GPL-2.0-or-later AND Zlib"
PKG_SITE="https://github.com/artmanul7"
PKG_DEPENDS_TARGET="toolchain libmali vulkan-loader"
PKG_TOOLCHAIN="manual"

makeinstall_target() {
  local runtime="${INSTALL}/usr/lib/butterflyos-easy"
  install -d "${runtime}"
  cp -a "${PKG_BUILD}/runtime/." "${runtime}/"
  install -m644 "${PKG_BUILD}/flip-gamecontrollerdb.txt" "${runtime}/easypsp/flip-gamecontrollerdb.txt"
  install -m644 "${PKG_BUILD}/flip-controls.ini" "${runtime}/easypsp/flip-controls.ini"
  install -Dm755 "${PKG_BUILD}/start" "${INSTALL}/usr/bin/butterflyos-easy-start"
  install -Dm755 "${PKG_BUILD}/launch" "${runtime}/launch"
  install -Dm755 "${PKG_BUILD}/restore" "${runtime}/restore"
}
