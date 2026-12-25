li x13, 0x9e7b1417d6c17359
li x14, 0x39010b83c41e4a96
li x15, 0x696725b88fa81264
li x16, 0x50d60d03fa0de41b
li x17, 0x5ea0650218cb388a
li x18, 0x86183a72f57e6c6e
li x19, 0xa55fe6fd60cb4591
li x20, 0x400666de30d32ee3
li x8, 0x13541096755982a1
fmv.d.x f13, x8
li x8, 0x3ee3831af5c4c07e
fmv.d.x f14, x8
li x8, 0x853a106a296a13c6
fmv.d.x f15, x8
li x8, 0xc38ec41411d08fb4
fmv.d.x f16, x8
li x8, 0x9693feebad6825d7
fmv.d.x f17, x8
li x8, 0x3dd1e44431c544ba
fmv.d.x f18, x8
li x8, 0x858d498db6db29d0
fmv.d.x f19, x8
li x8, 0x9a3c5905b4986c92
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd72159ff14361752
sd x10, 0(x9)
li x10, 0xc67a2c4e2cc54407
sd x10, 8(x9)
li x10, 0x49936f2b308b5a91
sd x10, 16(x9)
li x10, 0xa91ca02cc65fd4d7
sd x10, 24(x9)
li x10, 0xb0b39a9c1671c87c
sd x10, 32(x9)
li x10, 0x3db0198ba7c43f06
sd x10, 40(x9)
li x10, 0xc128559391774c1c
sd x10, 48(x9)
li x10, 0x3f60a8d02956719e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.s.lu f18, x20, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f17, x15, dyn
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x13, fflags, x0
fcvt.w.s x20, f16, rdn
csrrs x13, fflags, x0
fcvt.lu.s x16, f18, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, dyn
csrrs x19, fflags, x0
