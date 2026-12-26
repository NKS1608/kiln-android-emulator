/*
 * Unit test for hw/misc/vaddress-map.h: the sizes of renderer memory mappings (docs/PERFORMANCE-AUDIT.md, P12).
 * A 4 KiB request on a 16 KiB host page must be mapped as a page, but only where the page belongs to the allocation.
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

#undef NDEBUG
#include <assert.h>
#include <stdint.h>
#include <stdio.h>

#include "hw/misc/vaddress-map.h"

#define KIB    1024ULL
#define PAGE   (16 * KIB)  /* Apple silicon's host page; nothing below depends on it being this one */

int main(void)
{
    /* whole pages map as they are, with or without a known allocation */
    assert(vaddress_host_map_size(PAGE, PAGE, 4 * PAGE, 0x100000, 0, 0) == PAGE);
    assert(vaddress_host_map_size(3 * PAGE, PAGE, 4 * PAGE, 0x100000, 0, 0) == 3 * PAGE);

    /* a 4 KiB request is rounded to the page when the page is the allocation's (the Mach entry covers it) */
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * PAGE, 0x200000, 0x200000, 2 * PAGE) == PAGE);
    /* from an offset inside the allocation: the rounded range must still fit it */
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * PAGE, 0x200000 + 4 * KIB, 0x200000, PAGE) == 0);
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * PAGE, 0x200000 + 4 * KIB, 0x200000, 2 * PAGE) == PAGE);
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * PAGE, 0x200000 + PAGE, 0x200000, 2 * PAGE) == PAGE);
    /* the allocation ends before the page does: refused */
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * PAGE, 0x200000, 0x200000, 4 * KIB) == 0);
    /* in process (no allocation known): an unaligned request is refused, an aligned one is not */
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * PAGE, 0x200000, 0, 0) == 0);
    /* the block must hold the rounded size */
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * KIB, 0x200000, 0x200000, 2 * PAGE) == 0);
    /* hva before the allocation, empty and overflowing requests */
    assert(vaddress_host_map_size(4 * KIB, PAGE, 4 * PAGE, 0x1ff000, 0x200000, 2 * PAGE) == 0);
    assert(vaddress_host_map_size(0, PAGE, 4 * PAGE, 0x200000, 0x200000, 2 * PAGE) == 0);
    assert(vaddress_host_map_size(UINT64_MAX - 1, PAGE, UINT64_MAX, 0x200000, 0x200000, 2 * PAGE) == 0);

    /* unmap uses the same rounding as the map */
    assert(vaddress_round_to_page(4 * KIB, PAGE) == PAGE);
    assert(vaddress_round_to_page(PAGE, PAGE) == PAGE);
    assert(vaddress_round_to_page(PAGE + 1, PAGE) == 2 * PAGE);

    printf("test_vaddress_map: ok\n");
    return 0;
}
