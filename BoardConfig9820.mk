#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

TARGET_LINUX_KERNEL_VERSION := 4.14

TARGET_SOC_BASE := exynos9820

# Gralloc
BOARD_USES_EXYNOS_GRALLOC_VERSION := 4
# GPU AFBC allocation is disabled when the Panfrost linear policy is selected.
# The independent hardware composer AFBC setting is retained below.
ifneq ($(BOARD_EXYNOS_PANFROST_LINEAR_BUFFERS),true)
BOARD_GPU_SUPPORT_AFBC_BASIC := true
endif
BOARD_GRALLOC4_LEGACY_V3_HANDLE := true
BOARD_USES_ALIGN_RESTRICTION := true
BOARD_USES_GRALLOC_ION_SYNC := true
BOARD_EXYNOS_S10B_FORMAT_ALIGN := 64
BOARD_USES_EXYNOS_DATASPACE_FEATURE := true

# Codec2
BOARD_USE_CSC_FILTER := true
BOARD_DEC_USE_VIDEO_DECODER_USAGE := true

# HWComposer
BOARD_USES_EXYNOS_AFBC_FEATURE := true

# SCALER
BOARD_DEFAULT_CSC_HW_SCALER := 4
BOARD_USES_SCALER_M2M1SHOT := true
BOARD_HAS_SCALER_ALIGN_RESTRICTION := true

# Acryl
BOARD_LIBACRYL_DEFAULT_COMPOSITOR := fimg2d_9820
BOARD_LIBACRYL_DEFAULT_SCALER := mscl_9810
BOARD_LIBACRYL_DEFAULT_BLTER := fimg2d_9810_blter
BOARD_LIBACRYL_G2D9810_HDR_PLUGIN := libacryl_plugin_slsi_hdr10

include hardware/samsung_slsi-linaro/config/BoardConfigCommon.mk
