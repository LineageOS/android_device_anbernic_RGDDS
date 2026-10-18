#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/display_settings.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display_settings.xml \
    $(LOCAL_PATH)/configs/display/device_state_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/devicestate/device_state_configuration.xml \
    $(LOCAL_PATH)/configs/display/display_id_4630947136022936452.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947136022936452.xml \
    $(LOCAL_PATH)/configs/display/display_id_4630947208275769219.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947208275769219.xml \
    $(LOCAL_PATH)/configs/display/display_layout_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_layout_configuration.xml

# IDC
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/idc/fts_ts.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts.idc \
    $(LOCAL_PATH)/configs/idc/fts_ts_secondary.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts_secondary.idc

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
