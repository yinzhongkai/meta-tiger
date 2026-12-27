# SPDX-License-Identifier: MIT
FILESEXTRAPATHS:prepend := "${THISDIR}/u-boot:"

SRC_URI:append:tiger-aarch64 = " \
    file://0001-arm-add-standalone-U-Boot-support-for-tiger.patch \
    file://0002-arm-tiger-reserve-tfa-memory.patch \
    file://0003-arm-tiger-preserve-linux-memory-node.patch \
"

UBOOT_MACHINE:tiger-aarch64 = "tiger_defconfig"
