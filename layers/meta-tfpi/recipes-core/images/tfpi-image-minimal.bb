SUMMARY = "The TF Pi Custom Minimal Image"
LICENSE = "MIT"

inherit core-image

IMAGE_FSTYPES = "wic wic.bmap ext4"
WKS_FILE = "dual-bank.wks"

EXTRA_IMAGE_FEATURES += "ssh-server-openssh"

IMAGE_INSTALL:append = " \
    packagegroup-core-boot \
    kernel-image \
    kernel-modules \
    systemd \
    systemd-conf \
    e2fsprogs-resize2fs \
    e2fsprogs-tune2fs \
    parted \
"

IMAGE_INSTALL:append = " \
    rauc \
    libubootenv-bin \
"

IMAGE_INSTALL:append = " custom-user sudo"

IMAGE_INSTALL:append = " expand-data"