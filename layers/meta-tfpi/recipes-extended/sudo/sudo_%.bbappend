do_install:append() {
    install -d ${D}${sysconfdir}/sudoers.d
    
    echo "%sudo ALL=(ALL:ALL) NOPASSWD: ALL" > ${D}${sysconfdir}/sudoers.d/001-sudo-nopasswd

    chmod 0440 ${D}${sysconfdir}/sudoers.d/001-sudo-nopasswd
}
