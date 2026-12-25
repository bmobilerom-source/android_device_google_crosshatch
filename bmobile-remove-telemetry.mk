#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# BMobile production telemetry trim for Pixel 3 / 3 XL.
#
# MUST be pulled in via `include` from inside the vendor product makefile
# (crosshatch-vendor.mk / blueline-vendor.mk) AFTER its PRODUCT_PACKAGES /
# PRODUCT_COPY_FILES += blocks. inherit-product isolation cannot filter a
# sibling makefile's package list — do not rely on inherit-product alone.
#
# Does not touch microG (GmsCore / FakeStore).
#

BMOBILE_REMOVE_TELEMETRY_PACKAGES := \
    DevicePersonalizationPrebuiltPixel3 \
    DeviceIntelligenceNetworkPrebuilt \
    AmbientSensePrebuilt \
    HardwareInfo \
    DMService \
    ConnMO \
    DCMO \
    OemDmTrigger \
    SprintDM \
    DiagMon \
    SprintHM \
    USCCDM \
    product_priv-app_DMService_lib_arm_libdmengine_so \
    product_priv-app_DMService_lib_arm_libdmjavaplugin_so \
    libdmengine \
    libdmjavaplugin

PRODUCT_PACKAGES := $(filter-out $(BMOBILE_REMOVE_TELEMETRY_PACKAGES),$(PRODUCT_PACKAGES))

# Companion product data (~52 MiB Ambient models + OMA-DM / HardwareInfo stubs).
PRODUCT_COPY_FILES := $(foreach pair,$(PRODUCT_COPY_FILES),$(if $(strip \
    $(findstring matcher_tah.leveldb,$(pair))\
    $(findstring music_detector.descriptor,$(pair))\
    $(findstring music_detector.sound_model,$(pair))\
    $(findstring com.android.omadm.service.xml,$(pair))\
    $(findstring com.android.sdm.plugins.connmo.xml,$(pair))\
    $(findstring com.android.sdm.plugins.dcmo.xml,$(pair))\
    $(findstring com.android.sdm.plugins.diagmon.xml,$(pair))\
    $(findstring com.android.sdm.plugins.sprintdm.xml,$(pair))\
    $(findstring com.android.sdm.plugins.usccdm.xml,$(pair))\
    $(findstring com.google.android.hardwareinfo.xml,$(pair))\
    $(findstring com.google.omadm.trigger.xml,$(pair))\
    $(findstring allowlist_com.android.omadm.service.xml,$(pair))\
    ),,$(pair)))

BMOBILE_CROSSHATCH_TELEMETRY_TRIM := true
