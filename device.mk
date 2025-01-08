#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/anbernic/sg6275p-common/common.mk)

# Inherit from the proprietary files makefile.
$(call inherit-product, vendor/anbernic/RGDDS/RGDDS-vendor.mk)
