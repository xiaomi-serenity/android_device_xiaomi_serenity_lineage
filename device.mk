#
# SPDX-FileCopyrightText: The Serenity Project
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from the Serenity vendor blobs
$(call inherit-product, vendor/xiaomi/serenity/serenity-vendor.mk)

# APEX
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# Virtual A/B with compressed snapshots
PRODUCT_VIRTUAL_AB_COMPRESSION_METHOD := lz4
PRODUCT_VIRTUAL_AB_COMPRESSION_FACTOR := 65536
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/vabc_features.mk)

# Recovery HALs
PRODUCT_PACKAGES += \
    android.hardware.boot-service.default_recovery \
    android.hardware.fastboot-service.example_recovery \
    android.hardware.health-service.example_recovery

# Power stats, the platform builds the service the blob list used to ship
PRODUCT_PACKAGES += \
    android.hardware.power.stats-service.example

# DRM, health and sensors, the platform builds what the blob list used to ship
PRODUCT_PACKAGES += \
    android.hardware.drm-service.clearkey \
    android.hardware.health-service.example \
    android.hardware.sensors-service.multihal \
    rkp_factory_extraction_tool

# OTA
PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload \
    update_verifier

PRODUCT_PACKAGES += \
    checkpoint_gc \
    otapreopt_script

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=erofs \
    POSTINSTALL_OPTIONAL_system=true

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_vendor=true \
    POSTINSTALL_PATH_vendor=bin/checkpoint_gc \
    FILESYSTEM_TYPE_vendor=erofs \
    POSTINSTALL_OPTIONAL_vendor=true

# fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

# Kernel modules, the loader config and the boot mode lists
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/modules/init.insmod.cfg:vendor_dlkm/lib/modules/init.insmod.cfg \
    $(LOCAL_PATH)/prebuilts/modules/modules.load.cali:vendor_dlkm/lib/modules/modules.load.cali \
    $(LOCAL_PATH)/prebuilts/modules/modules.load.charger:vendor_dlkm/lib/modules/modules.load.charger

# Kernel module loader, the stock script and the vendor init that starts it
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilts/bin/init.insmod.sh:$(TARGET_COPY_OUT_VENDOR)/bin/init.insmod.sh \
    $(LOCAL_PATH)/rootdir/etc/init.serenity.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.serenity.rc

# Toybox, the platform builds the binary and its symlink farm
PRODUCT_PACKAGES += \
    toybox_vendor

# Vendor tools, the platform builds the same file at the same path
PRODUCT_PACKAGES += \
    awk_vendor \
    dumpsys_vendor \
    logwrapper_vendor \
    sh_vendor

# RRO overlays (prebuilt APK stock di vendor/overlay, dipasang oleh vendor tree;
# 51 modul prebuilt_overlay + PRODUCT_PACKAGES digenerate dari proprietary-files.txt)

# RRO overlays (source-based, compile dari XML)
PRODUCT_PACKAGES += \
    FrameworkResOverlay \
    SerenityFrameworkResOverlay \
    SystemUIOverlaySerenity

# Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Rootdir, the fstab has to sit in the first stage ramdisk to mount super.
# The destination must stay relative to $(PRODUCT_OUT): the build prefixes it,
# so TARGET_VENDOR_RAMDISK_OUT (which already contains $(PRODUCT_OUT)) would
# land the file in a nested out/out path and vendor_boot would boot without it.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/fstab.serenity:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.serenity \
    $(LOCAL_PATH)/recovery/root/init.recovery.common.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.common.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.serenity.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.serenity.rc

# Touch firmware the panel drivers request at probe
PRODUCT_COPY_FILES += \
    $(foreach f,$(wildcard $(LOCAL_PATH)/recovery/root/vendor/firmware/focaltech_ts_* $(LOCAL_PATH)/recovery/root/vendor/firmware/novatek_ts_* $(LOCAL_PATH)/recovery/root/vendor/firmware/omnivision_ts_*),$(f):$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/$(notdir $(f)))
