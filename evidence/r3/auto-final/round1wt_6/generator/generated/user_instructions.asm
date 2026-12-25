li x13, 0x40ccb86e3ad7e15f
li x14, 0x1e37e66dd5979019
li x15, 0x9dc2f65d39debcc4
li x16, 0x757290b5f03298fc
li x17, 0x237d4d5e59c09e38
li x18, 0xec7cdfea3287d65e
li x19, 0xc1ef4bf08e4330be
li x20, 0x17443148d9ad842e
li x8, 0x3c2f49914b68bc95
fmv.d.x f13, x8
li x8, 0x2c3e96a798abc858
fmv.d.x f14, x8
li x8, 0x1a9206321dbee12d
fmv.d.x f15, x8
li x8, 0xb63b0f870537bbd9
fmv.d.x f16, x8
li x8, 0xb6c7a650e0d96162
fmv.d.x f17, x8
li x8, 0xfa13437d80191c35
fmv.d.x f18, x8
li x8, 0x6e390c6a82656cc2
fmv.d.x f19, x8
li x8, 0x2bbc5396ab8c1117
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9de79a36c923531a
sd x10, 0(x9)
li x10, 0x320cb6fb40e41c6a
sd x10, 8(x9)
li x10, 0x6bffe2e0dac6b2c
sd x10, 16(x9)
li x10, 0xb33afc84ea0a2030
sd x10, 24(x9)
li x10, 0x12ed211d7fd9e40
sd x10, 32(x9)
li x10, 0xd96a17064eee4a4d
sd x10, 40(x9)
li x10, 0xa0b4ad75a18b4c22
sd x10, 48(x9)
li x10, 0x8e8226eb6f64cdae
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x19, f18, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x13, f14, dyn
csrrs x13, fflags, x0
fcvt.lu.d x18, f16, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x16, f14, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
