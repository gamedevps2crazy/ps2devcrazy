.global test_start
.global test_end

test_start:
.p2align 8
.vu
    mulax ACC, VF01, VF02x  nop
    madday ACC, VF03, VF02y nop
    maddaz ACC, VF04, VF02z nop
    maddw VF05, VF06, VF00w nop
    nop                     nop
test_end: