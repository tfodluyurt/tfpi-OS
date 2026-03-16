SUMMARY = "Expand /data partition on first boot"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/files/common-licenses/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = " \
    file://expand-data.sh \
    file://expand-data.service \
"

inherit systemd

SYSTEMD_SERVICE:${PN} = "expand-data.service"
SYSTEMD_AUTO_ENABLE = "enable"

# Force BitBake to ensure these tools are installed if this package is used
RDEPENDS:${PN} += "parted e2fsprogs-resize2fs"

do_install() {
    install -d ${D}${sbindir}
    install -m 0755 ${WORKDIR}/expand-data.sh ${D}${sbindir}/

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/expand-data.service ${D}${systemd_system_unitdir}/
}