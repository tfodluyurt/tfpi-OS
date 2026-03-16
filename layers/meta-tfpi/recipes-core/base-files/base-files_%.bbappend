FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
    file://motd \
    file://issue \
    file://tfpi-env.sh \
"

do_install:append() {
    install -m 0644 ${WORKDIR}/motd ${D}${sysconfdir}/motd
    install -m 0644 ${WORKDIR}/issue ${D}${sysconfdir}/issue
    install -m 0644 ${WORKDIR}/issue ${D}${sysconfdir}/issue.net
    
    sed -i "s/@VERSION@/${DISTRO_VERSION}/g" ${D}${sysconfdir}/motd
    sed -i "s/@VERSION@/${DISTRO_VERSION}/g" ${D}${sysconfdir}/issue
    sed -i "s/@VERSION@/${DISTRO_VERSION}/g" ${D}${sysconfdir}/issue.net
    
    install -d ${D}${sysconfdir}/profile.d
    install -m 0755 ${WORKDIR}/tfpi-env.sh ${D}${sysconfdir}/profile.d/tfpi-env.sh
    
    sed -i "s/@VERSION@/${DISTRO_VERSION}/g" ${D}${sysconfdir}/profile.d/tfpi-env.sh
}