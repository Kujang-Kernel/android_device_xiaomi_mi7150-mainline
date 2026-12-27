#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

TARGET_DEVICE_PATH := device/xiaomi/mi7150-mainline/sweet_mainline

# Inherit from parent
$(call inherit-product, device/xiaomi/mi7150-mainline/device.mk)

# AAPT
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Audio
TARGET_AUDIO_MAINLINE_UCM_PROFILES := sm8250

# Boot animation
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2400

# DSP
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(TARGET_DEVICE_PATH)/socinfo/,$(TARGET_COPY_OUT_VENDOR)/etc/hexagonrpcd-root/socinfo/) \
    $(call find-copy-subdir-files,*,vendor/xiaomi/sweet/proprietary/vendor/etc/acdbdata/,$(TARGET_COPY_OUT_VENDOR)/etc/hexagonrpcd-root/acdb/) \
    $(call find-copy-subdir-files,*,vendor/xiaomi/sweet/proprietary/vendor/etc/sensors/config/,$(TARGET_COPY_OUT_VENDOR)/etc/hexagonrpcd-root/sensors/config/) \
    vendor/xiaomi/sweet/proprietary/vendor/etc/sensors/sns_reg_config:$(TARGET_COPY_OUT_VENDOR)/etc/hexagonrpcd-root/sensors/sns_reg.conf

# Firmware
PRODUCT_COPY_FILES += \
    vendor/xiaomi/sweet/proprietary/vendor/firmware/a615_zap.mbn:$(TARGET_COPY_OUT_ODM)/firmware/qcom/sm7150/xiaomi/sweet/a615_zap.mbn

PRODUCT_PACKAGES += \
    all_symlink_firmware_sweet \
    firmware_sweet_ipa_fws.mbn

# Init
PRODUCT_PACKAGES += \
    fstab.sweet \
    fstab.sweet.vendor_ramdisk \
    init.sweet.rc \
    ueventd.sweet.rc

# SoC
TARGET_QCOM_SOC := sm7150-aa
