SUMMARY = "Linux kernel for the tiger board"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"

inherit kernel

DEPENDS += "flex-native"
COMPATIBLE_MACHINE = "^tiger-aarch64$"
LINUX_VERSION = "${PV}"

SRC_URI = "https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-${PV}.tar.xz \
           file://defconfig \
           file://0001-arm64-dts-add-tiger.patch \
           "
SRC_URI[sha256sum] = "d926a06c63dd8ac7df3f86ee1ffc2ce2a3b81a2d168484e76b5b389aba8e56d0"

S = "${WORKDIR}/linux-${PV}"

KERNEL_CONFIG_COMMAND = "oe_runmake -C ${S} O=${B} KCONFIG_ALLCONFIG=${WORKDIR}/defconfig allnoconfig"
