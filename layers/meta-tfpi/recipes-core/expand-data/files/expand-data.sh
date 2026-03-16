#!/bin/sh

if [ -f /data/.resized ]; then
    exit 0
fi

echo "Starting first-boot expansion of /data partition..."

printf "Yes\n" | parted ---pretend-input-tty /dev/mmcblk0 resizepart 4 100%
partprobe /dev/mmcblk0
udevadm settle
resize2fs /dev/mmcblk0p4

touch /data/.resized
echo "Expansion complete."