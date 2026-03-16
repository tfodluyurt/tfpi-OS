set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

# change the path and versions if you need to!!!
set(SDK_DIR "/opt/tfpi/0.0.1")
set(CMAKE_SYSROOT "${SDK_DIR}/sysroots/cortexa72-poky-linux")

set(CMAKE_C_COMPILER "${SDK_DIR}/sysroots/x86_64-tfpisdk-linux/usr/bin/aarch64-poky-linux/aarch64-poky-linux-gcc")
set(CMAKE_CXX_COMPILER "${SDK_DIR}/sysroots/x86_64-tfpisdk-linux/usr/bin/aarch64-poky-linux/aarch64-poky-linux-g++")

set(ARCH_FLAGS "-mcpu=cortex-a72+crc -mbranch-protection=standard -O2")
set(CMAKE_C_FLAGS "${ARCH_FLAGS}" CACHE STRING "" FORCE)
set(CMAKE_CXX_FLAGS "${ARCH_FLAGS}" CACHE STRING "" FORCE)

set(CMAKE_FIND_ROOT_PATH "${CMAKE_SYSROOT}")
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

set(ENV{PKG_CONFIG_SYSROOT_DIR} "${CMAKE_SYSROOT}")
set(ENV{PKG_CONFIG_PATH} "${CMAKE_SYSROOT}/usr/lib/pkgconfig:${CMAKE_SYSROOT}/usr/share/pkgconfig")
set(ENV{PKG_CONFIG_LIBDIR} "${CMAKE_SYSROOT}/usr/lib/pkgconfig")