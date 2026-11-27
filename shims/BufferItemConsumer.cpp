/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

#include <gui/BufferItem.h>
#include <gui/BufferItemConsumer.h>
#include <ui/Fence.h>
#include <utils/Errors.h>
#include <utils/Timers.h>

#include <optional>

using android::BufferItem;
using android::BufferItemConsumer;
using android::Fence;
using android::sp;
using android::status_t;

extern "C" status_t
_ZN7android18BufferItemConsumer13acquireBufferEPNS_10BufferItemElb(
        BufferItemConsumer* thisptr, BufferItem* item, nsecs_t presentWhen,
        bool waitForFence) {
    return thisptr->acquireBuffer(item, presentWhen, waitForFence, std::nullopt);
}

extern "C" status_t
_ZN7android18BufferItemConsumer13releaseBufferERKNS_10BufferItemERKNS_2spINS_5FenceEEE(
        BufferItemConsumer* thisptr, const BufferItem& item,
        const sp<Fence>& releaseFence) {
    return thisptr->releaseBuffer(item, releaseFence, std::nullopt);
}
