include $(TOPDIR)/rules.mk

PKG_NAME:=mihomo
PKG_VERSION:=1.19.36
PKG_RELEASE:=1

PKG_SOURCE:=mihomo-linux-arm64-v$(PKG_VERSION).gz
PKG_SOURCE_URL:=https://github.com/MetaCubeX/mihomo/releases/download/v$(PKG_VERSION)
PKG_HASH:=8ded8c0519e8c10cecdc0e41f1317e798c47947f7337c91a562600ab3ce60925

PKG_LICENSE:=GPL-3.0-only

include $(INCLUDE_DIR)/package.mk

define Package/mihomo
  SECTION:=net
  CATEGORY:=Network
  TITLE:=A rule-based proxy in Go (Clash Meta, prebuilt linux-arm64)
  URL:=https://github.com/MetaCubeX/mihomo
  DEPENDS:=@aarch64
endef

define Package/mihomo/description
  Prebuilt mihomo v$(PKG_VERSION) binary for linux-arm64, with OpenWrt procd
  init script, blank config template and subscription refresh helper.
  The image ships no subscription URL, node credentials or proxy state.
endef

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	gzip -dc $(DL_DIR)/$(PKG_SOURCE) > $(PKG_BUILD_DIR)/mihomo
	chmod 0755 $(PKG_BUILD_DIR)/mihomo
endef

define Build/Compile
endef

define Package/mihomo/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/mihomo $(1)/usr/bin/mihomo
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/mihomo.init $(1)/etc/init.d/mihomo
	$(INSTALL_DIR) $(1)/etc/mihomo
	$(INSTALL_CONF) ./files/config.yaml.template $(1)/etc/mihomo/config.yaml.template
	$(INSTALL_CONF) ./files/subscription.url.template $(1)/etc/mihomo/subscription.url.template
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) ./files/mihomo-sub-update.sh $(1)/usr/sbin/mihomo-sub-update
endef

$(eval $(call BuildPackage,mihomo))
