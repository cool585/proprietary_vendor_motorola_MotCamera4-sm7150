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
# Devices: hanoi, hanoip, minsk.

# Version: 8.0.66.60 (MotCamera3)
ifneq (,$(filter %minsk, $(TARGET_MOTCAMERA3)))
$(call inherit-product, vendor/motorola/MotCamera2AI/motcamera2ai.mk)
include vendor/motorola/MotCamera4-sm7150/minsk/minsk.mk
endif

# Version: 9.0.18.68
ifneq (,$(filter %hanoi %hanoip, $(TARGET_MOTCAMERA4)))
$(call inherit-product, vendor/motorola/MotCamera3AI-sm7150/motcamera3ai.mk)
include vendor/motorola/MotCamera4-sm7150/hanoip/hanoip.mk
endif

ifneq (,$(filter %liber, $(TARGET_MOTCAMERA4)))
$(call inherit-product, vendor/motorola/MotCamera3AI-sm7150/motcamera3ai.mk)
include vendor/motorola/MotCamera4-sm7150/liber/liber.mk
endif

# Moto Camera Common
$(call inherit-product, vendor/motorola/MotCamera-common/common.mk)
