#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(LOCAL_PATH)/pre-base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from stanford device
$(call inherit-product, device/huawei/mediapadm5lte/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet.mk)

# Release branding matching clean AOSP display ID while preserving userdebug/adb root & dirty-flash compatibility
LINEAGE_BUILDTYPE := RELEASE

# Device identifier. This must come after all inclusions
PRODUCT_DEVICE := mediapadm5lte
PRODUCT_NAME := lineage_mediapadm5lte
PRODUCT_BRAND := HUAWEI
PRODUCT_MODEL := MediaPad-M5
PRODUCT_MANUFACTURER := HUAWEI

# BuildDesc/BuildFingerprint match the stock SHT-AL09 C00 HarmonyOS 2.0.0.230 firmware
# so Google Play / GMS identifies HUAWEI MediaPad M5 8.4 (HWSHT / SHT-AL09).
# LineageDesc sets ro.build.display.id cleanly without altering signing keys.
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="SHT-AL09-user 102.0.0 HUAWEISHT-AL09 230-CHN-LGRP1 release-keys" \
    BuildFingerprint=HUAWEI/SHT-AL09/HWSHT:9/HUAWEISHT-AL09/102.0.0.230C00:user/release-keys \
    LineageDesc=BP1A.250505.005
