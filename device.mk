#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# Lights
PRODUCT_PACKAGES += \
    android.hardware.light-service.lineage

# Overlay
PRODUCT_PACKAGES += \
    Frameworks-RGDDS-Overlay \
    LineageSDK-RGDDS-Overlay \
    LineageSettings-RGDDS-Overlay

$(call inherit-product, hardware/anbernic/overlay/dualscreen/dualscreen.mk)

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/anbernic/sg6275p-common/common.mk)

# Inherit from the proprietary files makefile.
$(call inherit-product, vendor/anbernic/RGDDS/RGDDS-vendor.mk)
