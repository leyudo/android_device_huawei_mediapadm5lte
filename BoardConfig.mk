#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/huawei/mediapadm5lte

# Inherit from hi3660
include device/huawei/hi3660/BoardConfigCommon.mk

# Match the stock CMR-AL09 C00 ro.huawei.build.version.security_patch.
VENDOR_SECURITY_PATCH := 2022-02-01

BOARD_KERNEL_CMDLINE := $(filter-out androidboot.selinux=permissive,$(BOARD_KERNEL_CMDLINE))

BOARD_SEPOLICY_M4DEFS += huawei_mediapadm5lte=true

BOARD_VENDOR_SEPOLICY_DIRS += device/huawei/mediapadm5lte/sepolicy/vendor

TARGET_FS_CONFIG_GEN += device/huawei/mediapadm5lte/config.fs

BOARD_WPA_SUPPLICANT_PRIVATE_LIB := //device/huawei/compat:lib_driver_cmd_hi1102

# Dynamic partitions (SHT-AL09 China EMUI 9.1 layout: product=488 MiB, no prets/pretvs)
# Reuse preload as backing storage alongside the 8 common backing partitions.
BOARD_SUPER_PARTITION_BLOCK_DEVICES += preload
BOARD_SUPER_PARTITION_PRODUCT_DEVICE_SIZE := 511705088
BOARD_SUPER_PARTITION_PRELOAD_DEVICE_SIZE := 8388608
BOARD_SUPER_PARTITION_SIZE := 5091885056
# Reserve 16 MiB for metadata and alignment across all backing devices.
BOARD_HUAWEI_DYNAMIC_PARTITIONS_SIZE := $(shell expr $(BOARD_SUPER_PARTITION_SIZE) - 16777216)

# Match verified SHT-AL09 32 GB eMMC userdata partition (25035800576 - 32768).
BOARD_USERDATAIMAGE_PARTITION_SIZE := 25035767808

# Assert
TARGET_OTA_ASSERT_DEVICE := mediapadm5lte

# kernel
TARGET_KERNEL_CONFIG += modem.config

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# RIL
ENABLE_VENDOR_RIL_SERVICE := true

# Root
BOARD_ROOT_EXTRA_FOLDERS += \
    3rdmodem \
    3rdmodemnvm \
    3rdmodemnvmbkp \
    modem_log \
    splash2 \
    hw_odm
    
# Vintf
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/prebuilts/manifest.xml
ODM_MANIFEST_SKUS += CMR-AL09 SHT-AL09
ODM_MANIFEST_CMR-AL09_FILES += $(DEVICE_PATH)/prebuilts/manifest_cmr-al09.xml
ODM_MANIFEST_SHT-AL09_FILES += $(DEVICE_PATH)/prebuilts/manifest_cmr-al09.xml
