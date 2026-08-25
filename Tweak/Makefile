TARGET := iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME ?= rootless

# rootHide supports arm64e devices only. Conventional rootless bootstraps also
# run on arm64 devices, so produce a universal rootless tweak by default.
ifeq ($(THEOS_PACKAGE_SCHEME),roothide)
ARCHS := arm64e
else
ARCHS := arm64 arm64e
endif

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := AppEnumerationFix
AppEnumerationFix_FILES := Tweak.mm
AppEnumerationFix_CFLAGS := -fobjc-arc
AppEnumerationFix_FRAMEWORKS := Foundation

include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	install.exec "sbreload"
