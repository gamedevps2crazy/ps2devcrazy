# Test VU assembly for dvp-as syntax research
.global test_vu_start
.global test_vu_end

test_vu_start:
.p2align 8
.vu
    nop                     lq VF01, 0(VI00)
    nop                     lq VF02, 1(VI00)
    nop                     nop
test_vu_end: