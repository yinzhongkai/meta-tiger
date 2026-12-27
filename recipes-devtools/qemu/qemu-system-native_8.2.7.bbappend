# SPDX-License-Identifier: MIT
# Apply only to the system emulator used by runqemu; retain the OE patch list.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " \
    file://0001-arm-add-minimal-tiger-machine.patch \
    file://0002-arm-tiger-add-read-only-fip.patch \
    file://0003-arm-tiger-wire-gicv2-and-timers.patch \
"
