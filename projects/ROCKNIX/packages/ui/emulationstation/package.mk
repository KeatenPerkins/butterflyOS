# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2024-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="emulationstation"
PKG_VERSION="9d664e2ffa75d0fcfd129c6598318c61b57ff8f7"
PKG_LICENSE="GPL"
PKG_SITE="https://github.com/ROCKNIX/emulationstation-next"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="boost toolchain SDL2 freetype curl freeimage bash rapidjson SDL2_mixer fping p7zip alsa vlc drm_tool pugixml ${OPENGLES}"
PKG_NEED_UNPACK="busybox"
PKG_LONGDESC="Emulationstation emulator frontend"
PKG_BUILD_FLAGS="-gold"

PKG_CMAKE_OPTS_TARGET+=" -DROCKNIX=1 \
                         -DDISABLE_KODI=1 \
                         -DENABLE_FILEMANAGER=0 \
                         -DCEC=0 \
                         -DENABLE_PULSE=1 \
                         -DUSE_SYSTEM_PUGIXML=1 \
                         -DGLES3=1"

[ "${DEVICE}" = "S922X" ] && PKG_CMAKE_OPTS_TARGET+=" -DBATTERYPLUS=1"

pre_configure_target() {
  cp -a ${PKG_DIR}/sources/ButterflyFavorites.h \
    ${PKG_BUILD}/es-app/src/
  cp -a ${PKG_DIR}/sources/LibretroThumbnailScraper.{h,cpp} \
    ${PKG_BUILD}/es-app/src/scrapers/
  cp -a ${PKG_DIR}/sources/bluetooth.svg \
    ${PKG_BUILD}/resources/
  # EmulationStation displays these resources while stopping/restarting. Keep
  # upstream Batocera artwork out of every ButterflyOS shutdown path.
  cp -a ${PKG_DIR}/sources/butterflyos-splash.svg \
    ${PKG_BUILD}/resources/splash.svg
  cp -a ${PKG_DIR}/sources/butterflyos-splash.svg \
    ${PKG_BUILD}/resources/splash_batocera.svg
  cp -a ${PKG_DIR}/sources/butterflyos-splash.png \
    ${PKG_BUILD}/resources/butterflyos-splash.png

  ${TOOLCHAIN}/bin/python3 ${PKG_DIR}/sources/make-screenscraper-credentials.py \
    ${ROOT}/.config/screenscraper.json \
    ${PKG_BUILD}/es-app/src/scrapers/ButterflyScreenScraperCredentials.h

  for key in GAMESDB_APIKEY \
             CHEEVOS_DEV_LOGIN; do
    if [ -z "${!key}" ]; then
      echo "WARNING: ${key} not declared, will not build support."
    else
      echo "USING: ${key} (value hidden)"
    fi
  done

  export DEVICE=$(echo ${DEVICE^^} | sed "s#-#_##g")
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/config/locale
    cp -a ${PKG_BUILD}/locale/lang/* ${INSTALL}/usr/config/locale

    # Pre-generate default (en_US.UTF-8) locale for lower-end devices to speed up first boot
    # This saves a minute or two on RK3326 in a cost of about 1 MB of SYSTEM size
    # Copy-paste of a locale generating part of es_settings script
    I18NPATH=$(get_install_dir glibc)/usr/share/i18n/locales/ \
      localedef --force --verbose --inputfile=en_US --charmap=UTF-8 \
      ${INSTALL}/usr/config/locale/en_US.UTF-8 || true

  mkdir -p ${INSTALL}/usr/config/emulationstation
    cp -a ${PKG_DIR}/config/common/*.cfg ${INSTALL}/usr/config/emulationstation
    # Release builds with developer credentials start with ScreenScraper.
    # Public-source builds without credentials retain the thumbnail fallback.
    if grep -q '^#define SCREENSCRAPER_DEV_LOGIN ' \
      ${PKG_BUILD}/es-app/src/scrapers/ButterflyScreenScraperCredentials.h; then
      sed -i '/<\/config>/i\    <string name="Scraper" value="ScreenScraper" />' \
        ${INSTALL}/usr/config/emulationstation/es_settings.cfg
    fi
    rm -f ${INSTALL}/usr/config/emulationstation/resources/logo.png

  mkdir -p ${INSTALL}/usr/config/emulationstation/resources
    cp -a ${PKG_BUILD}/resources/* ${INSTALL}/usr/config/emulationstation/resources
  if [ "${IMAGE_SUBDEVICE}" = "Miyoo_Flip_V2" ]; then
    install -m644 "${PKG_DIR}/sources/butterflyos-flip-startup.mp4" \
      "${INSTALL}/usr/config/emulationstation/resources/butterflyos-flip-startup.mp4"
  fi

  mkdir -p ${INSTALL}/usr/bin
    cp -a ${PKG_BUILD}/es_settings ${INSTALL}/usr/bin
    cp -a ${PKG_BUILD}/start_es.sh ${INSTALL}/usr/bin
    cp -a ${PKG_BUILD}/serial_number_check ${INSTALL}/usr/bin

  mkdir -p ${INSTALL}/usr/bin
    #ln -sf /storage/.config/emulationstation/resources ${INSTALL}/usr/bin/resources
    cp -a ${PKG_BUILD}/emulationstation ${INSTALL}/usr/bin

  mkdir -p ${INSTALL}/etc
    ln -sf /storage/.cache/system_timezone ${INSTALL}/etc/timezone

  mkdir -p ${INSTALL}/etc/emulationstation
    ln -sf /storage/.config/emulationstation/themes ${INSTALL}/etc/emulationstation/themes
    ln -sf ${INSTALL}/usr/config/emulationstation/es_systems.cfg ${INSTALL}/etc/emulationstation/es_systems.cfg


  # If we're not an emulation device, ES may still be installed so we need a default config.
  if [[ "${EMULATION_DEVICE}" == "no" || "${BASE_ONLY}" == "true" ]]; then
    cat <<EOF >${INSTALL}/usr/config/emulationstation/es_systems.cfg
<?xml version="1.0" encoding="UTF-8"?>
<systemList>
        <system>
                <name>tools</name>
                <fullname>Tools</fullname>
                <manufacturer>ROCKNIX</manufacturer>
                <release>2024</release>
                <hardware>system</hardware>
                <path>/storage/.config/modules</path>
                <extension>.sh</extension>
                <command>%ROM%</command>
                <platform>tools</platform>
                <theme>tools</theme>
        </system>
</systemList>
EOF
  fi

  #Delete all vulkan options from es_features when vulkan is not present
  if [ ! "${VULKAN_SUPPORT}" = "yes" ]; then
    xmlstarlet ed --inplace -d '//choice[contains(@name, "vulkan")]' ${INSTALL}/usr/config/emulationstation/es_features.cfg
  fi
}


post_install() {
  mkdir -p ${INSTALL}/usr/share
    ln -sf /storage/.config/locale ${INSTALL}/usr/share/locale

  mkdir -p ${INSTALL}/usr/lib
    ln -sf /usr/share/locale ${INSTALL}/usr/lib/locale

  mkdir -p ${INSTALL}/usr/config/emulationstation
    ln -sf /usr/share/locale  ${INSTALL}/usr/config/emulationstation/locale
}
