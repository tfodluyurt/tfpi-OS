FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://unblock-wifi.service"

inherit systemd
SYSTEMD_SERVICE:${PN}:append = " wpa_supplicant@wlan0.service unblock-wifi.service"
SYSTEMD_AUTO_ENABLE:${PN} = "enable"

do_install:append() {
    install -d ${D}${sysconfdir}/wpa_supplicant

    # Use printf to build the file line-by-line. 
    printf "ctrl_interface=/var/run/wpa_supplicant\n" >  ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "ctrl_interface_group=0\n"                >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "update_config=1\n"                       >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "country=TR\n\n"                          >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "network={\n"                             >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "    ssid=\"${WIFI_SSID}\"\n"             >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "    psk=\"${WIFI_PASSWORD}\"\n"         >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "    key_mgmt=WPA-PSK\n"                  >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
    printf "}\n"                                     >> ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf

    chmod 600 ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/unblock-wifi.service ${D}${systemd_system_unitdir}/
}
