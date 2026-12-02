export TARGET = iphone:clang:latest:14.0
export ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = ChillMod
ChillMod_FILES = ChillMod.xm
ChillMod_FRAMEWORKS = UIKit Foundation
ChillMod_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
