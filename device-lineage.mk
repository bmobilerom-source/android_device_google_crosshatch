#
# Copyright (C) 2018-2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay-lineage

# Add common definitions for Qualcomm
$(call inherit-product, hardware/qcom-caf/common/common.mk)

# AiAi Config
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/allowlist_com.google.android.as.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/allowlist_com.google.android.as.xml

# Camera
PRODUCT_PRODUCT_PROPERTIES += \
    ro.vendor.camera.extensions.package=com.google.android.apps.camera.services \
    ro.vendor.camera.extensions.service=com.google.android.apps.camera.services.extensions.service.PixelExtensions

# Elmyra
PRODUCT_PACKAGES += \
    ElmyraService

# EUICC
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.euicc.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.hardware.telephony.euicc.xml

# Google Assistant
PRODUCT_PRODUCT_PROPERTIES += ro.opa.eligible_device=true

# Lineage Health
include hardware/google/pixel/lineage_health/device.mk

$(call soong_config_set,lineage_health,charging_control_charging_path,/sys/class/power_supply/battery/charge_disable)
$(call soong_config_set,lineage_health,charging_control_charging_enabled,0)
$(call soong_config_set,lineage_health,charging_control_charging_disabled,1)

# LiveDisplay
PRODUCT_PACKAGES += \
    vendor.lineage.livedisplay-service.sdm

$(call soong_config_set,livedisplay_sdm,enable_dm,false)

# Parts
PRODUCT_PACKAGES += \
    GoogleParts

# Face Unlock (ParanoidSense / crDroid-Axion path)
# Disabled: SenseProvider in system_server + Megvii HAL caused boot-loop
# suspicion on crosshatch (framework_watchdog fatal_count=3). Re-enable after
# stable boot and camera_id validation.
TARGET_FACE_UNLOCK_SUPPORTED := false

ifeq ($(TARGET_FACE_UNLOCK_SUPPORTED),true)
PRODUCT_PACKAGES += \
    FaceUnlock \
    FaceUnlockOverlay

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.biometrics.face.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.biometrics.face.xml

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.face.sense_service=true \
    ro.face.sense_service.camera_id=1
endif

# RCS
PRODUCT_PACKAGES += \
    PresencePolling \
    RcsService

# Build necessary packages for vendor

# CHRE
PRODUCT_PACKAGES += \
    chre_daemon_msm

# Configstore
PRODUCT_PACKAGES += \
    disable_configstore

# Display
$(call soong_config_set,qtidisplay,drmpp,true)

# Background blur (QS / notification shade). Users can still disable it in
# Monet Colors; battery saver and critical thermal already force it off.
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.surface_flinger.supports_background_blur=1

# Predictive back: force OnBackInvoked even when the app did not opt in.
PRODUCT_PRODUCT_PROPERTIES += \
    persist.wm.debug.predictive_back_always_enforce=1

# Identity credential
PRODUCT_PACKAGES += \
    android.hardware.identity_credential.xml

# Telephony
PRODUCT_PACKAGES += \
    qti-telephony-hidl-wrapper \
    qti-telephony-hidl-wrapper-prd \
    qti_telephony_hidl_wrapper.xml \
    qti_telephony_hidl_wrapper_prd.xml \
    qti-telephony-utils \
    qti_telephony_utils.xml

# VNDK FWK detect
PRODUCT_PACKAGES += \
    libvndfwk_detect_jni.qti.vendor

# Properties
TARGET_VENDOR_PROP := $(LOCAL_PATH)/vendor.prop
