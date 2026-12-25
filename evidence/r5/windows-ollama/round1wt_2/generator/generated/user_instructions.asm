li x13, 0x433f29b7679d6476
li x14, 0x24bb102d727c0b9b
li x15, 0x7d20e7a2f8cbadef
li x16, 0x3f62e05c90a66523
li x17, 0xd208a81dcc7637cc
li x18, 0xa0764b0499a41908
li x19, 0xad6e10d7b3c3cf92
li x20, 0xc1c3278991f78c70
li x8, 0xea2a7de8bc159307
fmv.d.x f13, x8
li x8, 0xb301c3f146a599b9
fmv.d.x f14, x8
li x8, 0xbe1549383818f73d
fmv.d.x f15, x8
li x8, 0xc63c9f2d10c2929f
fmv.d.x f16, x8
li x8, 0x36ffcdcf5baf96cf
fmv.d.x f17, x8
li x8, 0xf51b33927910ecbd
fmv.d.x f18, x8
li x8, 0x30e9cb0c67c937ee
fmv.d.x f19, x8
li x8, 0xf95b39cc2e35fc88
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b179ce8b57b3c07
sd x10, 0(x9)
li x10, 0xe8b31bc5ad6828b0
sd x10, 8(x9)
li x10, 0xdd3233d2783ed3a2
sd x10, 16(x9)
li x10, 0x9903bdc7602302e7
sd x10, 24(x9)
li x10, 0x498e3b8ef7fe13d1
sd x10, 32(x9)
li x10, 0x5a1dbf5774cf34c7
sd x10, 40(x9)
li x10, 0xf008026b27dea25d
sd x10, 48(x9)
li x10, 0x60214c77d8e2962e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, dyn
csrrs x16, fflags, x0
fcvt.w.s x20, f15, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, dyn
csrrs x16, fflags, x0
fcvt.wu.d x15, f15, dyn
csrrs x18, fflags, x0
fcvt.s.w f17, x17, rup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rup
csrrs x14, fflags, x0
fcvt.w.s x20, f18, rtz
csrrs x20, fflags, x0
