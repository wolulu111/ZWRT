# SPDX-License-Identifier: GPL-2.0-only
#
# Skyworth SK-D849N CM (NoWiFi variant):
# Same board/partition layout as skyworth_sk-d849n-cm (ZX279133, 512 MiB DDR,
# 256 MiB SPI-NAND, 196 MiB zxboot-ubi concat: ubiconcat0 32M @ 0x200000 +
# ubiconcat1 164M @ 0x5c00000, kernel 32M @ 0x2200000) but PCIe, MSI and WOE
# are disabled and the 32 MiB WOE DDR carveout is reclaimed; Wi-Fi drivers and
# packages are excluded.

define Device/skyworth_sk-d849n-cm-nowifi
  $(Device/zte-xgpon-onu-nand-ubi)
  BOARD_NAME := skyworth_sk-d849n-cm
  DEVICE_VENDOR := Skyworth
  DEVICE_MODEL := SK-D849N CM
  DEVICE_VARIANT := NoWiFi
  DEVICE_DTS := zx279133-skyworth-d849n-cm-nowifi
  KERNEL_SIZE := 32768k
  DEVICE_PACKAGES += \
	kmod-nft-tproxy \
	kmod-nft-socket \
	kmod-nf-conntrack-netlink \
	kmod-fs-ext4 \
	kmod-fs-vfat \
	kmod-fs-exfat \
	kmod-fs-ntfs3 \
	kmod-nls-utf8 \
	kmod-nls-cp437 \
	kmod-nls-iso8859-1 \
	kmod-usb-net-rndis \
	kmod-usb-net-cdc-ncm \
	kmod-usb-net-cdc-ether
  SUPPORTED_DEVICES := skyworth,sk-d849n-cm
endef
TARGET_DEVICES += skyworth_sk-d849n-cm-nowifi
