#
# SPDX-FileCopyrightText: The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

# SOONG NAMESPACES
PRODUCT_SOONG_NAMESPACES += \
    vendor/motorola/MotCamera4-sm7150

# Moto Photo Editor
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)

# Moto Signature App
$(call inherit-product, vendor/motorola/MotoSignatureApp/motosignatureapp.mk)

# Motorola Settings Provider
$(call inherit-product, vendor/motorola/MotorolaSettingsProvider/motorolasettingsprovider.mk)

# Moto Camera 4 for sm7150
# Devices: hanoi, hanoip, liber.

# Version: 9.0.18.68
ifneq (,$(filter %hanoi %hanoip, $(TARGET_MOTCAMERA4)))
$(call inherit-product, vendor/motorola/MotCamera3AI-sm7150/motcamera3ai.mk)
include vendor/motorola/MotCamera4-sm7150/hanoip/hanoip.mk
endif

ifneq (,$(filter %liber, $(TARGET_MOTCAMERA4)))
$(call inherit-product, vendor/motorola/MotCamera3AI-sm7150/motcamera3ai.mk)
include vendor/motorola/MotCamera4-sm7150/liber/liber.mk
endif

# Moto Camera 4 common files
# Merged from MotCamera-common. Camera 2 and Camera 5 support was dropped; this
# tree is Camera 4 only. All sm7150 devices (hanoi, hanoip, liber) use the
# legacy package set below.

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    vendor/motorola/MotCamera4-sm7150/sepolicy/private

TARGET_SYSTEM_PROP += \
    vendor/motorola/MotCamera4-sm7150/proprietary/system/build.prop

TARGET_SYSTEM_EXT_PROP += \
    vendor/motorola/MotCamera4-sm7150/proprietary/system_ext/etc/build.prop

TARGET_PRODUCT_PROP += \
    vendor/motorola/MotCamera4-sm7150/proprietary/product/etc/build.prop

TARGET_VENDOR_PROP += \
    vendor/motorola/MotCamera4-sm7150/proprietary/vendor/build.prop

ifneq (,$(filter %true, $(TARGET_USES_MOTCAMERA4)))
ifneq (,$(filter %true, $(TARGET_MOTCAMERA3_LEGACY)))
# Moto Camera 4 on legacy Camera 3 devices
PRODUCT_PACKAGES += \
    com.motorola.androidx.camera.extensions \
    com.motorola.camera3.lens \
    deviceowner-configuration-com.motorola.camera3 \
    hiddenapi-whitelist-com.motorola.camera3 \
    init.motcamera3.lens \
    init.moto_package_name.motcamera3 \
    initial-package-stopped-states-com.motorola.camera3 \
    public.libraries-motocamera
else
# Moto Camera 4
PRODUCT_PACKAGES += \
    com.motorola.aiservices.maya \
    com.motorola.camera.extensions \
    com.motorola.camera3.adobe_scan \
    com.motorola.camera3.lens \
    deviceowner-configuration-com.motorola.camera3 \
    hiddenapi-whitelist-com.motorola.camera3 \
    init.motcamera3.lens \
    init.moto_package_name.motcamera3 \
    initial-package-stopped-states-com.motorola.camera3
endif
endif
