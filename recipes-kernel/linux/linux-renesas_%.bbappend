# Arducam IMX415 module (SDK 5.20, kernel 5.10): 24 MHz INCK, I2C 0x37,
# one camera on CSI20, 4 lanes 720 Mbps, RAW12 3840x2160 25 fps.
# The driver patch is shared; each board gets its own dts patch.
# Applied after meta-rzv2h's 0001-rollback-cru.patch (higher layer priority).
FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_append_onekiwi-rzv2h-4gb = " \
    file://0001-media-imx415-arducam-driver.patch \
    file://0002-onekiwi-rzv2h-4gb-arducam-dts.patch \
"

SRC_URI_append_onekiwi-rzv2h-8gb = " \
    file://0001-media-imx415-arducam-driver.patch \
    file://0003-onekiwi-rzv2h-8gb-arducam-dts.patch \
"
