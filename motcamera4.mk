#
# Copyright (C) 2008 - 2026 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# SOONG NAMESPACES
PRODUCT_SOONG_NAMESPACES += \
    vendor/motorola/MotCamera4-sm7150

# Moto Camera 4 Common
$(call inherit-product, vendor/motorola/MotCamera-common/common.mk)

# Moto Camera 3 AI
$(call inherit-product, vendor/motorola/MotCamera3AI-sm7150/motcamera3ai.mk)

# Moto Photo Editor
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)

# Moto Signature App
$(call inherit-product, vendor/motorola/MotoSignatureApp/motosignatureapp.mk)

# Motorola Settings Provider
$(call inherit-product, vendor/motorola/MotorolaSettingsProvider/motorolasettingsprovider.mk)

# Moto Camera 4 for sm7150
# Devices: hanoi, hanoip.

TARGET_MOTCAMERA3_LEGACY := true
TARGET_USES_MOTCAMERA4 := true

# Version: 9.0.18.68
ifneq (,$(filter %hanoi %hanoip, $(TARGET_MOTCAMERA4)))
$(call inherit-product, vendor/motorola/MotCamera4-sm7150/hanoip/hanoip.mk)
endif
