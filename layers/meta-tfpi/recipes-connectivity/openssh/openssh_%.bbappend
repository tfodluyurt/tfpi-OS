do_install:append() {
    # Disable Root Login
    sed -i -e 's/#PermitRootLogin.*/PermitRootLogin no/' ${D}${sysconfdir}/ssh/sshd_config
    sed -i -e 's/PermitRootLogin yes/PermitRootLogin no/' ${D}${sysconfdir}/ssh/sshd_config
    
    # Disable Password Authentication entirely
    sed -i -e 's/#PasswordAuthentication yes/PasswordAuthentication no/' ${D}${sysconfdir}/ssh/sshd_config
    sed -i -e 's/PasswordAuthentication yes/PasswordAuthentication no/' ${D}${sysconfdir}/ssh/sshd_config
}
