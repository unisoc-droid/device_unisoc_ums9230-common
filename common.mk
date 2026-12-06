#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# SoC selection must be set before inheriting mainline/unisoc-common
TARGET_UNISOC_SOC_FAMILY := ums9230
TARGET_UNISOC_SOC := ums9230

# Boot control HAL (A/B)
TARGET_BOOT_HAL ?= default

# Build logical partition images at sizes determined by their contents.
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Inherit from mainline/unisoc-common
$(call inherit-product, device/mainline/unisoc-common/mainline_unisoc-common.mk)

# Media
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/media/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles.xml \
    device/unisoc/ums9230-common/media/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml \
    device/unisoc/ums9230-common/media/media_codecs_c2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_c2.xml \
    device/unisoc/ums9230-common/media/media_codecs_performance.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance.xml

# Audio
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml \
    device/unisoc/ums9230-common/audio/audio_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info.xml \
    device/unisoc/ums9230-common/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml

# The upstream cuttlefish profile supplies its matching audio policy.
ifneq ($(TARGET_AUDIO_POLICY),cuttlefish)
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml
endif

# Thermal
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/thermal/thermal-engine.conf:$(TARGET_COPY_OUT_VENDOR)/etc/thermal-engine.conf

# WiFi
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/wifi/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \
    device/unisoc/ums9230-common/wifi/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf

# Bluetooth
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/bluetooth/bt_vendor.conf:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth/bt_vendor.conf

# NFC
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/nfc/libnfc-nci.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nci.conf

# Camera
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/camera/camera_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/camera/camera_config.xml

# Sensors
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/sensors/hals.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/hals.conf

# Vendor blobs
$(call inherit-product-if-exists, vendor/unisoc/ums9230-common/ums9230-common-vendor.mk)
