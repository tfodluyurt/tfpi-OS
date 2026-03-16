SUMMARY = "Optimizations for Docker boot performance"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI += " \
    file://docker.service \
    file://daemon.json \
    file://docker-modules.conf \
"

do_install() {
    install -d ${D}${sysconfdir}/modules-load.d
    install -m 0644 ${WORKDIR}/docker-modules.conf ${D}${sysconfdir}/modules-load.d/

    # Use /data partition
    install -d ${D}${sysconfdir}/docker
    install -m 0644 ${WORKDIR}/daemon.json ${D}${sysconfdir}/docker/daemon.json
    
    # Autostart service
    install -d ${D}${sysconfdir}/systemd/system
    install -m 0644 ${WORKDIR}/docker.service ${D}${sysconfdir}/systemd/system/docker.service
}