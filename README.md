# meta-imx415-arducam (SDK 5.20 / dunfell / kernel 5.10)

Camera layer for the **Arducam IMX415 module** on `onekiwi-rzv2h-4gb` and
`onekiwi-rzv2h-8gb`. Only the camera differences live here; the board BSP
stays in `meta-renesas`.

Arducam module: 24 MHz INCK, I2C `0x37`, one camera on CSI20, 4 lanes at
720 Mbps/lane, RAW12, 3840x2160 25 fps.

| Patch | Machines | Changes |
|---|---|---|
| `0001-media-imx415-arducam-driver.patch` | 4gb, 8gb | `imx415.c` (24 MHz clock params, 720 Mbps mode, power-on timing), `rzg2l-csi2.c` (D-PHY 720 Mbps), `rzg2l-dma.c` (CRU stop waits) |
| `0002-onekiwi-rzv2h-4gb-arducam-dts.patch` | 4gb | camera nodes of `onekiwi-rzv2h-4gb.dts` |
| `0003-onekiwi-rzv2h-8gb-arducam-dts.patch` | 8gb | camera nodes of `onekiwi-rzv2h-8gb.dts` |

dts change: `clk_ext_camera` 24 MHz, `imx415a@37` on `i2c6_csi0` with
`link-frequencies` 360 MHz, `imx415b` and `csi21` removed, ISP uses `imx415a` only.

Ready-made build confs (template conf + this layer):
```
cp meta-imx415-arducam/docs/template/conf/onekiwi-rzv2h-4gb/*.conf build/conf/   # or onekiwi-rzv2h-8gb
```
Or add `${TOPDIR}/../meta-imx415-arducam` to your own `bblayers.conf`. Remove it to go back
to the default dual IMX415 (74.25 MHz) configuration. Do not combine with
another camera layer that patches `imx415.c` or the same dts nodes.
`CONFIG_VIDEO_IMX415` comes from `meta-rz-features/meta-rz-isp`, so that layer
must be present (it is in the standard SDK 5.20 workspace).
