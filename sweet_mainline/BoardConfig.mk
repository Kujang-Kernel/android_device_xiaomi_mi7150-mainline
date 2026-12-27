#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from parent
include device/xiaomi/mi7150-mainline/BoardConfig.mk

# Boot parameters
BOARD_KERNEL_CMDLINE += \
    androidboot.hardware=sweet

# Display
TARGET_SCREEN_DENSITY := 352

# OTA
TARGET_OTA_ASSERT_DEVICE := sweet_mainline,sweet,sweetin

# Partitions
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456

BOARD_SUPER_PARTITION_BLOCK_DEVICES := super
BOARD_SUPER_PARTITION_METADATA_DEVICE := super
BOARD_SUPER_PARTITION_SUPER_DEVICE_SIZE := 9126805504

BOARD_SUPER_PARTITION_SIZE := 9126805504

BOARD_MI7150_MAINLINE_DYNPART_SIZE := $(shell expr $(BOARD_SUPER_PARTITION_SIZE) - 4194304 )

# Recovery
TARGET_RECOVERY_FSTAB := $(TARGET_DEVICE_PATH)/fstab/fstab.sweet
