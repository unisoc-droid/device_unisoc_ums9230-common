#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from mainline/unisoc-common
$(call inherit-product, device/mainline/unisoc-common/mainline_unisoc-common.mk)

# Set SoC family
TARGET_UNISOC_SOC_FAMILY := ums9230

# SoC-specific
TARGET_UNISOC_SOC := ums9230

# A/B updates
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    vendor_boot \
    vendor_dlkm \
    odm_dlkm \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor

# Boot control HAL
TARGET_BOOT_HAL := unisoc-aidl

# Partitions
BOARD_BOOT_HEADER_VERSION := 4
BOARD_VENDOR_BOOT_HEADER_VERSION := 4
BOARD_DTBO_HEADER_VERSION := 0

# Dynamic partitions
BOARD_SUPER_PARTITION_GROUPS := ums9230_dynamic_partitions
BOARD_UMS9230_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor product odm system_ext vendor_dlkm odm_dlkm
BOARD_UMS9230_DYNAMIC_PARTITIONS_SIZE := 6438256640
BOARD_SUPER_PARTITION_SIZE := 6442450944

# Filesystem
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_ODM := odm
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_ODM_DLKM := odm_dlkm

# Init
PRODUCT_PACKAGES += \
    fstab.ums9230 \
    init.ums9230.rc \
    init.ums9230.usb.rc

# Recovery
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/rootdir/etc/fstab.ums9230:$(TARGET_COPY_OUT_RECOVERY)/root/first_stage_ramdisk/fstab.ums9230

# Props
TARGET_VENDOR_PROP += device/unisoc/ums9230-common/vendor.prop
TARGET_PRODUCT_PROP += device/unisoc/ums9230-common/product.prop
TARGET_SYSTEM_EXT_PROP += device/unisoc/ums9230-common/system_ext.prop

# Media
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/media/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles.xml \
    device/unisoc/ums9230-common/media/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml \
    device/unisoc/ums9230-common/media/media_codecs_c2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_c2.xml \
    device/unisoc/ums9230-common/media/media_codecs_performance.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance.xml

# Audio
PRODUCT_COPY_FILES += \
    device/unisoc/ums9230-common/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    device/unisoc/ums9230-common/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml \
    device/unisoc/ums9230-common/audio/audio_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info.xml \
    device/unisoc/ums9230-common/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml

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

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += device/unisoc/ums9230-common