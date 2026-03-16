SUMMARY = "RAUC OTA Update Bundle for TF Pi"
DESCRIPTION = "Signed bundle containing the ext4 rootfs"

inherit bundle

# This MUST exactly match the 'compatible' line in rauc/files/system.conf !!!
RAUC_BUNDLE_COMPATIBLE = "TFPi" 
RAUC_BUNDLE_VERSION = "1.0"
RAUC_BUNDLE_FORMAT = "verity"

# Tell RAUC what to put inside the bundle
RAUC_BUNDLE_SLOTS = "rootfs"
RAUC_SLOT_rootfs = "tfpi-image-minimal"
RAUC_SLOT_rootfs[fstype] = "ext4"

# Point to the keys generated in the rauc recipe folder
RAUC_KEY_FILE = "${THISDIR}/../rauc/files/development-1.key.pem"
RAUC_CERT_FILE = "${THISDIR}/../rauc/files/development-1.cert.pem"
