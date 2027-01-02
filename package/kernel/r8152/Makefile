include $(TOPDIR)/rules.mk

PKG_NAME:=r8152
PKG_VERSION:=2.22.1
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.bz2
PKG_SOURCE_URL:=https://github.com/zerowrt/rtl8152/releases/download/$(PKG_VERSION)
PKG_HASH:=35e5d00d6a2c198c0470d3f8f3f4fa3eb535983ba96ae36d15e7791b9293be53

PKG_LICENSE:=GPLv2

include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/package.mk

define KernelPackage/usb-net-rtl8152-vendor
  TITLE:=Realtek RTL8152 USB Fast/Gigabit Ethernet driver
  SUBMENU:=USB Support
  DEPENDS:=+kmod-usb-net
  FILES:=$(PKG_BUILD_DIR)/src/r8152.ko
  AUTOLOAD:=$(call AutoProbe,r8152)
  CONFLICTS:=kmod-usb-net-rtl8152
endef

define KernelPackage/usb-net-rtl8152-vendor/description
  Kernel module for Realtek RTL8152/RTL8153/RTL8154/RTL8156/RTL8157/RTL8159 Based USB Ethernet Adapters
endef

define Build/Compile
	+$(KERNEL_MAKE) M="$(PKG_BUILD_DIR)/src" modules
endef

$(eval $(call KernelPackage,usb-net-rtl8152-vendor))
