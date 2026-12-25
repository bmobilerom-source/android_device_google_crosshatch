#
# Copyright (C) 2018-2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Kernel
BOARD_KERNEL_IMAGE_NAME := Image.lz4
TARGET_COMPILE_WITH_MSM_KERNEL := true
TARGET_KERNEL_CLANG_VERSION := r416183b
TARGET_KERNEL_CLANG_PATH := $(abspath .)/prebuilts/clang/kernel/$(HOST_PREBUILT_TAG)/clang-$(TARGET_KERNEL_CLANG_VERSION)
TARGET_KERNEL_CONFIG := b1c1_defconfig
# msm-4.9 gold+LLVMgold LTO module links (qcacld wlan.ko) fail intermittently when
# lto-llvm temp objects under out/soong/.temp disappear during parallel builds.
KERNEL_LTO := none
TARGET_KERNEL_LLVM_BINUTILS := false
TARGET_KERNEL_SOURCE := kernel/google/msm-4.9
TARGET_NEEDS_DTBOIMAGE := true

# Manifests
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += vendor/lineage/config/device_framework_matrix.xml

# Partitions
AB_OTA_PARTITIONS += \
    vendor
ifneq ($(PRODUCT_USE_DYNAMIC_PARTITIONS), true)
    BOARD_VENDORIMAGE_PARTITION_SIZE := 805306368
endif
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4

# Reserve space for gapps install
-include vendor/lineage/config/BoardConfigReservedSize.mk
# Retrofit super group is fixed at 4069523456 bytes (Pixel 3/3 XL retrofit dynamic partitions).
# lpmake logical size ≈ used blocks + *_PARTITION_RESERVED_SIZE (see build_image.py).
# BmobileMusic (~10 MiB) is kept; reclaim super space from OTA headroom, not app drops.
ifeq ($(PRODUCT_RETROFIT_DYNAMIC_PARTITIONS),true)
BOARD_PRODUCTIMAGE_PARTITION_RESERVED_SIZE := 148000000
BOARD_SYSTEM_EXTIMAGE_PARTITION_RESERVED_SIZE := 12582912
BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 29360128
endif

# SELinux
BOARD_SEPOLICY_DIRS += device/google/crosshatch/sepolicy-lineage/dynamic
BOARD_SEPOLICY_DIRS += device/google/crosshatch/sepolicy-lineage/vendor

# Verified Boot
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3

# Boot animation (ROM Nerve Centre)
TARGET_BOOTANIMATION := vendor/bmobile/bootanimation/bootanimation.zip
