#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Partitions
BOARD_SUPER_PARTITION_SIZE := 16106127360

# Include the common OEM chipset BoardConfig.
include device/oneplus/sm8650-common/BoardConfigCommon.mk

DEVICE_PATH := device/oneplus/audi

# Assert
TARGET_OTA_ASSERT_DEVICE := OP5CFBL1

# Unify multi-partition fingerprints to Android 17 PJF110/OP5CFBL1 (without lineage_audi)
BUILD_FINGERPRINT = $(PRODUCT_BRAND)/PJF110/OP5CFBL1:$(PLATFORM_VERSION)/$(BUILD_ID)/$(BUILD_NUMBER_FROM_FILE):$(TARGET_BUILD_VARIANT)/$(BUILD_VERSION_TAGS)

BUILD_BROKEN_VENDOR_PROPERTY_NAMESPACE := true

# Display
TARGET_SCREEN_DENSITY := 530

# Kernel
TARGET_KERNEL_ADDITIONAL_FLAGS += CONFIG_AUDI_DTB=y
TARGET_KERNEL_CONFIG += vendor/oplus/audi_opt.config

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/properties/odm.prop
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/properties/product.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/properties/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 103

# Include the proprietary files BoardConfig.
include vendor/oneplus/audi/BoardConfigVendor.mk
