SUMMARY = "Custom user tfo and SSH keys"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://authorized_keys"

inherit useradd

USERADD_PACKAGES = "${PN}"

GROUPADD_PARAM:${PN} = "-f docker"
USERADD_PARAM:${PN} = "-m -s /bin/sh -p '*' -G sudo,docker,video tfo"

do_install() {
    install -d -m 0700 ${D}/home/tfo/.ssh
    
    # set the ssh key for tfo user
    install -m 0600 ${WORKDIR}/authorized_keys ${D}/home/tfo/.ssh/authorized_keys
    
    chown -R tfo:tfo ${D}/home/tfo
}

FILES:${PN} += "/home/tfo/.ssh/authorized_keys"
