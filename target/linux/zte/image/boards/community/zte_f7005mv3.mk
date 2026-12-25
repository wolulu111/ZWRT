# SPDX-License-Identifier: GPL-2.0-only
#
# ZTE ZXHN F7005MV3 (China Mobile 10G XG-PON ONU, HW V3.0, vid=5-F7005MV3):
#  - ZX279133 (133s Secure Boot), 512 MiB DDR3, 256 MiB SkyHigh
#    ML02G300WHI00 SPI-NAND.
#  - 1x 2.5GbE Realtek RTL8221B-VB-CG (C45 @ MDIO0 PHY 1 -> XMAC0/XPCS0)
#    + 3x 1GbE, 1x USB 3.0 + 1x USB 2.0. No Wi-Fi.
#  - 10G XG-PON asymmetric BOSA (Semtech GN28L96/GN28L97) on pon_i2c
#    (gpio0.9/gpio0.10), laser TX power-down on gpio2.2.
#  - 16 MiB bare FIT kernel @ 0x00700000 + 233 MiB dynamic UBI @ 0x01700000
#    (reclaimed stock wlan/usercfg/middle/oem_kernel1/oem_kernel2/osgi1/
#    osgi2/plugin_data region), matching the existing
#    zx279133-zte-f7005mv3.dts.

# Built by .github/workflows/build-firmware.yml (per-device loop, 6 plugins).
define Device/zte_f7005mv3
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7005MV3
  DEVICE_DTS := zx279133-zte-f7005mv3
  KERNEL_SIZE := 16384k
  SUPPORTED_DEVICES := zte,f7005mv3
endef
TARGET_DEVICES += zte_f7005mv3
