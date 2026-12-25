li x13, 0x6ffadd233210dac4
li x14, 0xde8067ff7be5c78f
li x15, 0x2d20c0fd089d1ee0
li x16, 0xfc80174af82aa945
li x17, 0xda19a68683cb05bc
li x18, 0xcafd0cabaf4e9373
li x19, 0x7ba78133617e5186
li x20, 0x3ac589b5f372a3b9
li x8, 0x1d8d6509a044f535
fmv.d.x f13, x8
li x8, 0x271372e7d666aea5
fmv.d.x f14, x8
li x8, 0xbb5616dc3652fe79
fmv.d.x f15, x8
li x8, 0x1ae80040ca4fe3d
fmv.d.x f16, x8
li x8, 0x78945ba20750ffb5
fmv.d.x f17, x8
li x8, 0x12561ebfceba6576
fmv.d.x f18, x8
li x8, 0x5da0872e9c853e00
fmv.d.x f19, x8
li x8, 0x2e57f26a42a80c83
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbccf12e4280ff343
sd x10, 0(x9)
li x10, 0x9b6dc04ad98ae98f
sd x10, 8(x9)
li x10, 0x601f095867de73c
sd x10, 16(x9)
li x10, 0xf15a6140021dd6bc
sd x10, 24(x9)
li x10, 0x42c972c4dbdd31ca
sd x10, 32(x9)
li x10, 0x13397d45721f6eba
sd x10, 40(x9)
li x10, 0x92d6a97ba6e5ae
sd x10, 48(x9)
li x10, 0x941a15b390a287ff
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.d.w f13, x19
csrrs x16, fflags, x0
fcvt.l.s x18, f18, dyn
csrrs x17, fflags, x0
fcvt.wu.d x14, f17, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f14, x20, dyn
csrrs x19, fflags, x0
fcvt.wu.s x13, f19, rne
csrrs x17, fflags, x0
