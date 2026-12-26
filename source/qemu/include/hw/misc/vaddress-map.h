/*
 * Sizes of renderer memory mappings (vaddress_host_map and vaddress_host_unmap, vaddress.c).
 *
 * gfxstream rounds a host-visible allocation to 4 KiB, but HVF maps only whole host pages (16 KiB on Apple silicon): a
 * region of another size is not mapped, and the guest's accesses to it trap. The mapping is therefore rounded up to the
 * host page, but only when the rounded range stays inside the guest block and inside the host allocation the mapping
 * came from: the rest of the page is then the allocation's own memory, not someone else's.
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

#ifndef HW_MISC_VADDRESS_MAP_H
#define HW_MISC_VADDRESS_MAP_H

#include <stdint.h>

/* `size` rounded up to a multiple of `page` (a power of two). 0 when that overflows. */
static inline uint64_t vaddress_round_to_page(uint64_t size, uint64_t page)
{
    if (size > UINT64_MAX - (page - 1)) {
        return 0;
    }
    return (size + page - 1) & ~(page - 1);
}

/*
 * The size to map for a request of `size` bytes at host address `hva`, inside a guest block of `block_size` bytes.
 * `own` and `own_size` are the host allocation the mapping is taken from (its start and length); own == 0 when the
 * caller cannot tell (in process). A request that is already a whole number of pages maps as it is. Otherwise the
 * rounded size is returned when it fits both the block and the allocation, and 0 when it does not (the caller refuses
 * the mapping).
 */
static inline uint64_t vaddress_host_map_size(uint64_t size, uint64_t page, uint64_t block_size, uint64_t hva,
                                              uint64_t own, uint64_t own_size)
{
    uint64_t rounded;

    if (size == 0) {
        return 0;
    }
    rounded = vaddress_round_to_page(size, page);
    if (rounded == 0 || rounded > block_size) {
        return 0;
    }
    if (rounded == size) {
        return rounded;
    }
    if (own == 0 || hva < own || hva - own > own_size || rounded > own_size - (hva - own)) {
        return 0;
    }
    return rounded;
}

#endif
