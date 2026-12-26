
#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add a feed source
echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default

# Add luci-theme-vantage
git clone https://github.com/anothaDev/luci-theme-vantage package/luci-theme-vantage

# 添加 honk + luci-app-honk（仅取所需目录）
git clone --depth 1 https://github.com/kenzok8/openwrt-honk /tmp/openwrt-honk-src
mv /tmp/openwrt-honk-src/honk /tmp/openwrt-honk-src/luci-app-honk package/

# 添加 v2ray-geoip / v2ray-geosite 依赖（v2ray-geodata 包，仅取该目录）
git clone --depth 1 --filter=blob:none --sparse https://github.com/kenzok8/small /tmp/small-geodata-src
git -C /tmp/small-geodata-src sparse-checkout set v2ray-geodata
mv /tmp/small-geodata-src/v2ray-geodata package/

# 添加 MaoFan 主题与仪表盘（luci-theme/luci-app/maofan-data/maofan-stun）
git clone --depth 1 https://github.com/huladabang/luci-theme-maofan /tmp/luci-theme-maofan-src
mkdir -p package/maofan
cp -r /tmp/luci-theme-maofan-src/packages/. package/maofan/
