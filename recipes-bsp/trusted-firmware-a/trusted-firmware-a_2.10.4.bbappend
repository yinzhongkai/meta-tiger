FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:tiger-aarch64 = " \
    file://0001-plat-tiger-add-common-platform-support.patch \
    file://0002-plat-tiger-add-bl1.patch \
    file://0003-plat-tiger-add-bl2.patch \
    file://0004-plat-tiger-add-bl31.patch \
    file://0005-plat-tiger-boot-bl33.patch \
"

COMPATIBLE_MACHINE:tiger-aarch64 = "^tiger-aarch64$"
TFA_PLATFORM:tiger-aarch64 = "tiger"
TFA_DEBUG:tiger-aarch64 = "1"
TFA_UBOOT:tiger-aarch64 = "1"
TFA_BUILD_TARGET:tiger-aarch64 = "bl1 bl2 bl31 fip"
TFA_INSTALL_TARGET:tiger-aarch64 = "bl1 bl2 bl31 fip"

# The read-only FIP window on tiger is 16 MiB, including the ToC.
do_compile:append:tiger-aarch64() {
    size=$(stat -c %s "${BUILD_DIR}/fip.bin")
    [ "$size" -gt 0 ] && [ "$size" -le 16777216 ] || bbfatal "Invalid tiger FIP size: $size bytes"
}
