#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
#sed -i 's/OpenWrt/P3TERX-Router/g' package/base-files/files/bin/config_generate

# Fix missing Linux 6.18 Kconfig symbol on msm89xx so syncconfig never prompts interactively
for f in target/linux/msm89xx/config-*; do
  if [ -f "$f" ] && ! grep -q 'CONFIG_CRYPTO_DEV_QCOM_RNG' "$f"; then
    echo 'CONFIG_CRYPTO_DEV_QCOM_RNG=y' >> "$f"
  fi
done
exit 0
