#!/bin/bash
set -e

ROM_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$ROM_ROOT"

if [ ! -f "build/envsetup.sh" ]; then
    echo "Error: ROM root not found at $ROM_ROOT"
    exit 1
fi

clone_if_missing() {
    local repo_url=$1
    local branch=$2
    local target_dir=$3
    if [ ! -d "$target_dir" ]; then
        echo "Cloning $target_dir..."
        if [ -n "$branch" ]; then
            git clone "$repo_url" -b "$branch" "$target_dir"
        else
            git clone "$repo_url" "$target_dir"
        fi
        echo "Done."
    fi
}

# Git clones
clone_if_missing "https://github.com/fogos-clo/android_device_motorola_fogos.git" "calcite" "device/motorola/fogos"
clone_if_missing "https://github.com/fogos-clo/android_device_motorola_sm6375-common.git" "calcite" "device/motorola/sm6375-common"
clone_if_missing "https://github.com/fogos-clo/proprietary_vendor_motorola_fogos.git" "calcite" "vendor/motorola/fogos"
clone_if_missing "https://github.com/fogos-clo/proprietary_vendor_motorola_sm6375-common.git" "calcite" "vendor/motorola/sm6375-common"
clone_if_missing "https://github.com/fogos-clo/android_kernel_motorola_sm6375.git" "calcite" "kernel/motorola/sm6375"

# Additional repos
clone_if_missing "https://github.com/fogos-clo/android_hardware_motorola" "calcite" "hardware/motorola"
clone_if_missing "https://github.com/fogos-clo/android_hardware_samsung_slsi_nfc.git" "" "hardware/samsung_slsi/nfc"

# QTI legacy (-888 / legacy) HALs for sm6375 (holi)
clone_if_missing "https://github.com/AOSPA/android_hardware_qcom_display.git" "calcite-888" "hardware/qcom/display"
clone_if_missing "https://github.com/AOSPA/android_hardware_qcom_media.git" "calcite-888" "hardware/qcom/media"
clone_if_missing "https://github.com/AOSPA/android_hardware_qcom_audio.git" "calcite-888" "vendor/qcom/opensource/audio-hal/primary-hal"

# Replace repo-synced thermal-hal (celerity/netlink-only) with AOSPA calcite-legacy
if [ -L "vendor/qcom/opensource/thermal-hal/.git" ]; then
    echo "Replacing repo-managed vendor/qcom/opensource/thermal-hal with calcite-legacy..."
    rm -rf "vendor/qcom/opensource/thermal-hal"
fi
clone_if_missing "https://github.com/AOSPA/android_hardware_qcom_thermal.git" "calcite-legacy" "vendor/qcom/opensource/thermal-hal"
