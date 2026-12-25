li x13, 0x846601643d8eb87d
li x14, 0xb79c2e6adfca40b4
li x15, 0xefaee5d1eb002baf
li x16, 0x48ddb7e5be90f6ab
li x17, 0x947e2429a7b2ca1e
li x18, 0xf42631e98e3f6cf8
li x19, 0x6d3d4fed8f78bee7
li x20, 0x8c56985400544e4f
li x8, 0xc1b5fe2a83af0845
fmv.d.x f13, x8
li x8, 0x34e002e29b7cc9d2
fmv.d.x f14, x8
li x8, 0xd0e55e42a928c657
fmv.d.x f15, x8
li x8, 0xfb19ed9f982d2542
fmv.d.x f16, x8
li x8, 0x165141b82d0d5023
fmv.d.x f17, x8
li x8, 0xd2946d0a10fb506a
fmv.d.x f18, x8
li x8, 0x3b53b49debb4e109
fmv.d.x f19, x8
li x8, 0x5c64f708198fec47
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5bf6d482ee7593a
sd x10, 0(x9)
li x10, 0xdcb60af3bdc46a84
sd x10, 8(x9)
li x10, 0x58fd7f0f19788722
sd x10, 16(x9)
li x10, 0xb007e229b549fdb1
sd x10, 24(x9)
li x10, 0x26b1428da87f90fa
sd x10, 32(x9)
li x10, 0x1588ed0b294fd848
sd x10, 40(x9)
li x10, 0xf972fb23c0b2969e
sd x10, 48(x9)
li x10, 0xbfcc8ea5604e9db2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rne
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x16, fflags, x0
fcvt.lu.d x15, f15, dyn
csrrs x19, fflags, x0
fcvt.d.wu f13, x14
csrrs x18, fflags, x0
fcvt.w.s x16, f13, dyn
csrrs x19, fflags, x0
fcvt.wu.s x15, f13, rtz
csrrs x14, fflags, x0
