#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/omni/config/common.mk)

# Inherit from mione_U1 device
$(call inherit-product, device/mione/mione_U1/device.mk)

PRODUCT_DEVICE := mione_U1
PRODUCT_NAME := omni_mione_U1
PRODUCT_BRAND := mione
PRODUCT_MODEL := mione U1
PRODUCT_MANUFACTURER := mione

PRODUCT_GMS_CLIENTID_BASE := android-mione

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="mione_U1-user 12 SP1A.210812.016 1705717445 release-keys"

BUILD_FINGERPRINT := mione/mione_U1/mione_U1:13/TP1A.220624.014/1705717445:user/release-keys
