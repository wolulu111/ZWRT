# SPDX-License-Identifier: GPL-2.0-only
#
# Skyworth SK-D849N CM (China Mobile GPON/XG-PON ONU + MT7916AN Wi-Fi 6,
# vid=2): ZX279133, 512 MiB DDR, 256 MiB SPI-NAND with a non-destructive
# dual-boot layout -- ALL stock partitions (u-boot/kernel0/others/
# parameter tags/usercfg/middleware/wlan/phoneapp/osgi/awifi) preserved
# read-only; only the stock kernel1 slot (32 MiB @ 0x2200000) and the
# stock plugin_data region (96 MiB @ 0x9c00000) are reused as the ZWRT
# raw FIT kernel and dynamic UBI.
#  - 1x 2.5GbE RTL8226/RTL8221B (C45 @ MDIO1 PHY 5) + 3x 1GbE + dual USB.
#  - GN28L95 BOSA on &pon_i2c (gpio0.7/0.8), txp=gpio2.2, opsd=gpio2.1.
#  - Dual-band MT7916AN Wi-Fi 6 over pcie0 + pcie1 using the native ZWRT
#    wireless stack (mt76 + kmod-mt7916-firmware + zte-wlan-caldata factory
#    calibration extraction from the read-only "wlan" partition) with WOE
#    (zfp-woe-mtk) 0-CPU NPU offload.
# Board parameters from the real-device community port
# nianqing126/sk-d849n-cm-zwrt (hardware), adapted to the native ZWRT
# wireless packaging.

define Device/skyworth_sk-d849n-cm
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := Skyworth
  DEVICE_MODEL := SK-D849N CM
  DEVICE_DTS := zx279133-skyworth-d849n-cm
  KERNEL_SIZE := 32768k
  DEVICE_PACKAGES += \
	wpad-openssl \
	iw \
	wifi-scripts \
	wireless-regdb \
	kmod-mt7915e \
	kmod-mt7916-firmware \
	zte-wlan-caldata \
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
TARGET_DEVICES += skyworth_sk-d849n-cm
