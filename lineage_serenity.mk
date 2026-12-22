#
# SPDX-FileCopyrightText: The Serenity Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from the device configuration
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# The phone launched on Android 15 (API 35), per the device spec sheet
PRODUCT_SHIPPING_API_LEVEL := 35

## Device identifier, this must come after all inclusions
PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := serenity
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := Redmi A5
PRODUCT_NAME := lineage_serenity

PRODUCT_SYSTEM_DEFAULT_LANGUAGE := en-US
PRODUCT_SYSTEM_DEFAULT_COUNTRY := US

PRODUCT_GMS_CLIENTID_BASE := android-Xiaomi-serenity

# Fingerprint read from the stock A17.0.4.0.XGWMIXM vendor build props
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="serenity_global-user 17 CP2A.260605.016 A17.0.4.0.XGWMIXM release-keys" \
    BuildSystemDesc="serenity_global-user 17 CP2A.260605.016 A17.0.4.0.XGWMIXM release-keys" \
    BuildFingerprint=Redmi/serenity_global/serenity:17/CP2A.260605.016/A17.0.4.0.XGWMIXM:user/release-keys
