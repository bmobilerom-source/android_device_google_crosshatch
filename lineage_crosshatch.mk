#
# Copyright (C) 2018-2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Unique OTA zip / ro.lineage.version tag (must precede common_full_phone → version.mk).
TARGET_UNOFFICIAL_BUILD_ID := BMOBILE
LINEAGE_VERSION_APPEND_TIME_OF_DAY := true

# Dogfood: ADB without on-device Allow dialog (needed when UI is black).
# Must precede common_full_phone → sets ro.adb.secure=0. Remove for release.
WITH_ADB_INSECURE := true

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit device configuration
$(call inherit-product, device/google/crosshatch/aosp_crosshatch.mk)

include device/google/crosshatch/crosshatch/device-lineage.mk

# Device identifier. This must come after all inclusions
PRODUCT_BRAND := google
PRODUCT_MODEL := Pixel 3 XL
PRODUCT_NAME := lineage_crosshatch

# Boot animation
TARGET_SCREEN_HEIGHT := 2960
TARGET_SCREEN_WIDTH := 1440

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="crosshatch-user 12 SP1A.210812.016.C2 8618562 release-keys" \
    BuildFingerprint=google/crosshatch/crosshatch:12/SP1A.210812.016.C2/8618562:user/release-keys \
    DeviceProduct=crosshatch

$(call inherit-product, vendor/google/crosshatch/crosshatch-vendor.mk)

# Must run after vendor inherit: PRODUCT_PACKAGES_REMOVE is not consumed by the build.
$(call inherit-product, device/google/crosshatch/crosshatch-retrofit-super-trim.mk)
