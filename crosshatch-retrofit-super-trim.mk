#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Historical name kept by lineage_crosshatch.mk / lineage_blueline.mk.
#
# Package removal is NOT done here: inherit-product cannot filter packages
# added by a sibling vendor makefile. The real trim is:
#
#   device/google/crosshatch/bmobile-remove-telemetry.mk
#
# included at the end of vendor/google/crosshatch/crosshatch-vendor.mk.
