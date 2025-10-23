.global test_start
.global test_end

test_start:
.p2align 8
.vu
    nop                     lq VF01, 0x0(VI01)
    add VF02, VF01, VF00    nop
    nop                     iandi VI02, VI01, 0x3
    nop                     nop
test_end: