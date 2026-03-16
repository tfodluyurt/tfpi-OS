FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
    file://25-wlan.network \
    file://boot.mount \
    file://data.mount \
"

do_install:append() {
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${WORKDIR}/25-wlan.network ${D}${sysconfdir}/systemd/network/25-wlan.network

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/boot.mount ${D}${systemd_system_unitdir}/

    install -d ${D}${sysconfdir}/systemd/system/local-fs.target.wants
    ln -sf ${systemd_system_unitdir}/boot.mount ${D}${sysconfdir}/systemd/system/local-fs.target.wants/boot.mount

    install -m 0644 ${WORKDIR}/data.mount ${D}${systemd_system_unitdir}/
    install -d ${D}${sysconfdir}/systemd/system/multi-user.target.wants
    ln -sf ${systemd_system_unitdir}/data.mount ${D}${sysconfdir}/systemd/system/multi-user.target.wants/data.mount
}

FILES:${PN} += " \
    ${sysconfdir}/systemd/network/25-wlan.network \
    ${systemd_system_unitdir}/boot.mount \
    ${sysconfdir}/systemd/system/local-fs.target.wants/boot.mount \
    ${systemd_system_unitdir}/data.mount \
    ${sysconfdir}/systemd/system/multi-user.target.wants/data.mount \
"
