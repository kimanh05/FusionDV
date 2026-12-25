# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/sequence-r2/round1wt_1/generator/generated/program.elf:     file format elf64-littleriscv


Disassembly of section .text.init:

0000000080000000 <tohost-0x4000>:
    80000000:	80000fb7          	lui	t6,0x80000
    80000004:	000f8f93          	mv	t6,t6
    80000008:	020f9f93          	slli	t6,t6,0x20
    8000000c:	020fdf93          	srli	t6,t6,0x20
    80000010:	30201073          	csrw	medeleg,zero
    80000014:	30501073          	csrw	mtvec,zero
    80000018:	10501073          	csrw	stvec,zero
    8000001c:	01f00093          	li	ra,31
    80000020:	3a009073          	csrw	pmpcfg0,ra
    80000024:	00100093          	li	ra,1
    80000028:	03609093          	slli	ra,ra,0x36
    8000002c:	fff08093          	addi	ra,ra,-1
    80000030:	3b009073          	csrw	pmpaddr0,ra
    80000034:	b0001073          	csrw	mcycle,zero
    80000038:	b0201073          	csrw	minstret,zero
    8000003c:	34201073          	csrw	mcause,zero
    80000040:	34301073          	csrw	mtval,zero
    80000044:	34001073          	csrw	mscratch,zero
    80000048:	14201073          	csrw	scause,zero
    8000004c:	14301073          	csrw	stval,zero
    80000050:	14001073          	csrw	sscratch,zero
    80000054:	00006eb7          	lui	t4,0x6
    80000058:	300e9073          	csrw	mstatus,t4
    8000005c:	00000093          	li	ra,0
    80000060:	00309073          	fscsr	ra
    80000064:	000020b7          	lui	ra,0x2
    80000068:	0010dd93          	srli	s11,ra,0x1
    8000006c:	0020de13          	srli	t3,ra,0x2
    80000070:	01be6e33          	or	t3,t3,s11
    80000074:	00000013          	nop
    80000078:	300e2073          	csrs	mstatus,t3
    8000007c:	300da073          	csrs	mstatus,s11
    80000080:	0050dd13          	srli	s10,ra,0x5
    80000084:	300d2073          	csrs	mstatus,s10
    80000088:	fff00f13          	li	t5,-1
    8000008c:	020f1f13          	slli	t5,t5,0x20
    80000090:	ffff4f13          	not	t5,t5
    80000094:	01f00bb3          	add	s7,zero,t6
    80000098:	138b8b93          	addi	s7,s7,312
    8000009c:	0b8bb007          	fld	ft0,184(s7)
    800000a0:	0c0bb087          	fld	ft1,192(s7)
    800000a4:	0c8bb107          	fld	ft2,200(s7)
    800000a8:	0d0bb187          	fld	ft3,208(s7)
    800000ac:	0d8bb207          	fld	ft4,216(s7)
    800000b0:	0e0bb287          	fld	ft5,224(s7)
    800000b4:	0e8bb307          	fld	ft6,232(s7)
    800000b8:	0f0bb387          	fld	ft7,240(s7)
    800000bc:	0f8bb407          	fld	fs0,248(s7)
    800000c0:	100bb487          	fld	fs1,256(s7)
    800000c4:	108bb507          	fld	fa0,264(s7)
    800000c8:	110bb587          	fld	fa1,272(s7)
    800000cc:	118bb607          	fld	fa2,280(s7)
    800000d0:	120bb687          	fld	fa3,288(s7)
    800000d4:	000bb083          	ld	ra,0(s7)
    800000d8:	008bb103          	ld	sp,8(s7)
    800000dc:	010bb183          	ld	gp,16(s7)
    800000e0:	018bb203          	ld	tp,24(s7)
    800000e4:	020bb283          	ld	t0,32(s7)
    800000e8:	028bb303          	ld	t1,40(s7)
    800000ec:	030bb383          	ld	t2,48(s7)
    800000f0:	038bb403          	ld	s0,56(s7)
    800000f4:	040bb483          	ld	s1,64(s7)
    800000f8:	048bb503          	ld	a0,72(s7)
    800000fc:	050bb583          	ld	a1,80(s7)
    80000100:	058bb603          	ld	a2,88(s7)
    80000104:	060bb683          	ld	a3,96(s7)
    80000108:	068bb703          	ld	a4,104(s7)
    8000010c:	070bb783          	ld	a5,112(s7)
    80000110:	078bb803          	ld	a6,120(s7)
    80000114:	080bb883          	ld	a7,128(s7)
    80000118:	088bb903          	ld	s2,136(s7)
    8000011c:	090bb983          	ld	s3,144(s7)
    80000120:	098bba03          	ld	s4,152(s7)
    80000124:	0a0bba83          	ld	s5,160(s7)
    80000128:	0a8bbb03          	ld	s6,168(s7)
    8000012c:	0b0bbb83          	ld	s7,176(s7)
    80000130:	0310a46f          	jal	s0,8000a960 <fromhost+0x6768>
	...
    80000140:	8d1d29bf 5fefacaf 	.insn	8, 0x5fefacaf8d1d29bf
    80000148:	323e                	fld	ft4,488(sp)
    8000014a:	8caa                	mv	s9,a0
    8000014c:	7840                	ld	s0,176(s0)
    8000014e:	737a                	ld	t1,440(sp)
    80000150:	34ac                	fld	fa1,104(s1)
    80000152:	1078                	addi	a4,sp,44
    80000154:	64e0656b          	.insn	4, 0x64e0656b
	...
    80000160:	7158                	ld	a4,160(a0)
    80000162:	9e6d                	.insn	2, 0x9e6d
    80000164:	df60                	sw	s0,124(a4)
    80000166:	4aa8                	lw	a0,80(a3)
    80000168:	e840                	sd	s0,144(s0)
    8000016a:	64c8                	ld	a0,136(s1)
    8000016c:	1e5ec7a7          	.insn	4, 0x1e5ec7a7
    80000170:	44ee                	lw	s1,216(sp)
    80000172:	4e3c                	lw	a5,88(a2)
    80000174:	e2c29f37          	lui	t5,0xe2c29
    80000178:	ee48                	sd	a0,152(a2)
    8000017a:	81ac                	.insn	2, 0x81ac
    8000017c:	4d1f e6ab 7292      	.insn	6, 0x7292e6ab4d1f
    80000182:	968c                	.insn	2, 0x968c
    80000184:	9378                	.insn	2, 0x9378
    80000186:	71ec4c4b          	fnmsub.s	fs8,fs8,ft10,fa4,rmm
    8000018a:	df8d26f7          	.insn	4, 0xdf8d26f7
    8000018e:	8140                	.insn	2, 0x8140
    80000190:	37e6                	fld	fa5,120(sp)
    80000192:	5af6                	lw	s5,124(sp)
    80000194:	b9f9                	j	7ffffe72 <tohost-0x418e>
    80000196:	a3c9                	j	80000758 <tohost-0x38a8>
    80000198:	c634                	sw	a3,72(a2)
    8000019a:	4cd0                	lw	a2,28(s1)
    8000019c:	b396                	fsd	ft5,480(sp)
    8000019e:	4b2d                	li	s6,11
    800001a0:	3194                	fld	fa3,32(a1)
    800001a2:	7446                	ld	s0,112(sp)
    800001a4:	57283607          	fld	fa2,1394(a6)
    800001a8:	63a2                	ld	t2,8(sp)
    800001aa:	050bf3af          	.insn	4, 0x050bf3af
    800001ae:	0000132f          	.insn	4, 0x132f
    800001b2:	0000                	unimp
    800001b4:	0000                	unimp
    800001b6:	0000                	unimp
    800001b8:	ccbe598b          	.insn	4, 0xccbe598b
    800001bc:	211c                	fld	fa5,0(a0)
    800001be:	ef04                	sd	s1,24(a4)
    800001c0:	90ea                	add	ra,ra,s10
    800001c2:	bfe22557          	.insn	4, 0xbfe22557
    800001c6:	7ba9                	lui	s7,0xfffea
    800001c8:	619d                	lui	gp,0x7
    800001ca:	133e                	slli	t1,t1,0x2f
    800001cc:	54ea                	lw	s1,184(sp)
    800001ce:	5bed                	li	s7,-5
    800001d0:	b25de4f3          	csrrsi	s1,0xb25,27
    800001d4:	3cb6                	fld	fs9,360(sp)
    800001d6:	fe20                	sd	s0,120(a2)
    800001d8:	feec4163          	blt	s8,a4,7ffff9ba <tohost-0x4646>
    800001dc:	7988                	ld	a0,48(a1)
    800001de:	1df0                	addi	a2,sp,764
    800001e0:	aaf4                	fsd	fa3,208(a3)
    800001e2:	872d                	srai	a4,a4,0xb
    800001e4:	b68c                	fsd	fa1,40(a3)
    800001e6:	91e0fb37          	lui	s6,0x91e0f
    800001ea:	2112                	fld	ft2,256(sp)
    800001ec:	813a                	mv	sp,a4
    800001ee:	0155                	addi	sp,sp,21
    800001f0:	3b82                	fld	fs7,32(sp)
    800001f2:	1da4                	addi	s1,sp,760
    800001f4:	d8dc                	sw	a5,52(s1)
    800001f6:	c87c                	sw	a5,84(s0)
    800001f8:	c8d9                	beqz	s1,8000028e <tohost-0x3d72>
    800001fa:	fee6                	sd	s9,376(sp)
    800001fc:	57c9                	li	a5,-14
    800001fe:	6b31                	lui	s6,0xc
    80000200:	c16d                	beqz	a0,800002e2 <tohost-0x3d1e>
    80000202:	f4ed                	bnez	s1,800001ec <tohost-0x3e14>
    80000204:	71b5f66b          	.insn	4, 0x71b5f66b
    80000208:	b1a2                	fsd	fs0,224(sp)
    8000020a:	e1dc                	sd	a5,128(a1)
    8000020c:	e2e6a8c3          	fmadd.d	fa7,fa3,fa4,ft8,rdn
    80000210:	5cd6                	lw	s9,116(sp)
    80000212:	b9aa                	fsd	fa0,240(sp)
    80000214:	1dda                	slli	s11,s11,0x36
    80000216:	f57c676f          	jal	a4,7ffc716c <tohost-0x3ce94>
    8000021a:	cd6c                	sw	a1,92(a0)
    8000021c:	800e                	c.mv	zero,gp
    8000021e:	968a                	add	a3,a3,sp
    80000220:	e79c                	sd	a5,8(a5)
    80000222:	e7c2428f          	.insn	4, 0xe7c2428f
    80000226:	31fe                	fld	ft3,504(sp)
    80000228:	cd8a                	sw	sp,216(sp)
    8000022a:	c0aa                	sw	a0,64(sp)
    8000022c:	cc06                	sw	ra,24(sp)
    8000022e:	bee8e3ab          	.insn	4, 0xbee8e3ab
    80000232:	de7c                	sw	a5,124(a2)
    80000234:	8af8                	.insn	2, 0x8af8
    80000236:	8fb9                	xor	a5,a5,a4
	...
    80000240:	977a                	add	a4,a4,t5
    80000242:	f3761377          	.insn	4, 0xf3761377
    80000246:	f1e2                	sd	s8,224(sp)
    80000248:	991e                	add	s2,s2,t2
    8000024a:	7c34                	ld	a3,120(s0)
    8000024c:	c9d0                	sw	a2,20(a1)
    8000024e:	3b5a                	fld	fs6,432(sp)
    80000250:	f915                	bnez	a0,80000184 <tohost-0x3e7c>
    80000252:	e959                	bnez	a0,800002e8 <tohost-0x3d18>
    80000254:	61ae                	ld	gp,200(sp)
    80000256:	2eac9cc7          	.insn	4, 0x2eac9cc7
    8000025a:	5ee2                	lw	t4,56(sp)
    8000025c:	e70bcfa3          	.insn	4, 0xe70bcfa3
	...
    800030f8:	00001f17          	auipc	t5,0x1
    800030fc:	f08f0f13          	addi	t5,t5,-248 # 80004000 <tohost>
    80003100:	0ff0000f          	fence
    80003104:	001f3423          	sd	ra,8(t5)
    80003108:	0ff0000f          	fence
    8000310c:	002f3823          	sd	sp,16(t5)
    80003110:	0ff0000f          	fence
    80003114:	003f3c23          	sd	gp,24(t5)
    80003118:	0ff0000f          	fence
    8000311c:	024f3023          	sd	tp,32(t5)
    80003120:	0ff0000f          	fence
    80003124:	025f3423          	sd	t0,40(t5)
    80003128:	0ff0000f          	fence
    8000312c:	026f3823          	sd	t1,48(t5)
    80003130:	0ff0000f          	fence
    80003134:	027f3c23          	sd	t2,56(t5)
    80003138:	0ff0000f          	fence
    8000313c:	048f3023          	sd	s0,64(t5)
    80003140:	0ff0000f          	fence
    80003144:	049f3423          	sd	s1,72(t5)
    80003148:	0ff0000f          	fence
    8000314c:	04af3823          	sd	a0,80(t5)
    80003150:	0ff0000f          	fence
    80003154:	04bf3c23          	sd	a1,88(t5)
    80003158:	0ff0000f          	fence
    8000315c:	06cf3023          	sd	a2,96(t5)
    80003160:	0ff0000f          	fence
    80003164:	06df3423          	sd	a3,104(t5)
    80003168:	0ff0000f          	fence
    8000316c:	06ef3823          	sd	a4,112(t5)
    80003170:	0ff0000f          	fence
    80003174:	06ff3c23          	sd	a5,120(t5)
    80003178:	0ff0000f          	fence
    8000317c:	090f3023          	sd	a6,128(t5)
    80003180:	0ff0000f          	fence
    80003184:	091f3423          	sd	a7,136(t5)
    80003188:	0ff0000f          	fence
    8000318c:	092f3823          	sd	s2,144(t5)
    80003190:	0ff0000f          	fence
    80003194:	093f3c23          	sd	s3,152(t5)
    80003198:	0ff0000f          	fence
    8000319c:	0b4f3023          	sd	s4,160(t5)
    800031a0:	0ff0000f          	fence
    800031a4:	0b5f3423          	sd	s5,168(t5)
    800031a8:	0ff0000f          	fence
    800031ac:	0b6f3823          	sd	s6,176(t5)
    800031b0:	0ff0000f          	fence
    800031b4:	0b7f3c23          	sd	s7,184(t5)
    800031b8:	0ff0000f          	fence
    800031bc:	0d8f3023          	sd	s8,192(t5)
    800031c0:	0ff0000f          	fence
    800031c4:	0c0f3427          	fsd	ft0,200(t5)
    800031c8:	0ff0000f          	fence
    800031cc:	0c1f3827          	fsd	ft1,208(t5)
    800031d0:	0ff0000f          	fence
    800031d4:	0c2f3c27          	fsd	ft2,216(t5)
    800031d8:	0ff0000f          	fence
    800031dc:	0e3f3027          	fsd	ft3,224(t5)
    800031e0:	0ff0000f          	fence
    800031e4:	0e4f3427          	fsd	ft4,232(t5)
    800031e8:	0ff0000f          	fence
    800031ec:	0e5f3827          	fsd	ft5,240(t5)
    800031f0:	0ff0000f          	fence
    800031f4:	0e6f3c27          	fsd	ft6,248(t5)
    800031f8:	0ff0000f          	fence
    800031fc:	107f3027          	fsd	ft7,256(t5)
    80003200:	0ff0000f          	fence
    80003204:	108f3427          	fsd	fs0,264(t5)
    80003208:	0ff0000f          	fence
    8000320c:	109f3827          	fsd	fs1,272(t5)
    80003210:	0ff0000f          	fence
    80003214:	10af3c27          	fsd	fa0,280(t5)
    80003218:	0ff0000f          	fence
    8000321c:	12bf3027          	fsd	fa1,288(t5)
    80003220:	0ff0000f          	fence
    80003224:	12cf3427          	fsd	fa2,296(t5)
    80003228:	0ff0000f          	fence
    8000322c:	12df3827          	fsd	fa3,304(t5)
    80003230:	0ff0000f          	fence
    80003234:	00100293          	li	t0,1
    80003238:	005f3023          	sd	t0,0(t5)
    8000323c:	0ff0000f          	fence
    80003240:	0000006f          	j	80003240 <tohost-0xdc0>
    80003244:	00000013          	nop
	...
    80003970:	b89d                	j	800031e6 <tohost-0xe1a>
    80003972:	252b2147          	.insn	4, 0x252b2147
    80003976:	6b49                	lui	s6,0x12
    80003978:	f2df 295f 2b99      	.insn	6, 0x2b99295ff2df
    8000397e:	02b1                	addi	t0,t0,12
    80003980:	ca4499c3          	fmadd.d	fs3,fs1,ft4,fs9,rtz
    80003984:	787f                	.insn	2, 0x787f
    80003986:	1e42                	slli	t3,t3,0x30
    80003988:	195c                	addi	a5,sp,180
    8000398a:	9588                	.insn	2, 0x9588
    8000398c:	a6ea                	fsd	fs10,328(sp)
    8000398e:	8b7f b60c d3f6 aa77 	.insn	10, 0x0f5aaa77d3f6b60c8b7f
    80003996:	0f5a 
    80003998:	f8b9                	bnez	s1,800038ee <tohost-0x712>
    8000399a:	362d                	addiw	a2,a2,-21
    8000399c:	137c                	addi	a5,sp,428
    8000399e:	6902                	ld	s2,0(sp)
    800039a0:	ec8a                	sd	sp,88(sp)
    800039a2:	162d36d7          	.insn	4, 0x162d36d7
    800039a6:	e8473ad3          	.insn	4, 0xe8473ad3
    800039aa:	1f80                	addi	s0,sp,1008
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80008d50:	0437 8000 0413 3904 7433 01e4 f4b3 01e4     7......93t......
    80008d60:	c433 0084 0013 0000 0013 0000 4483 0004     3............D..
    80008d70:	dbbb 02e4 f4b7 8000 fb33 027b 5b33 0366     ........3.{.3[f.
    80008d80:	443b 02f0 6bb3 0144 8493 0504 0b3b 028b     ;D...kD.....;...
    80008d90:	f4b3 01e4 7b33 01eb 44b3 009b 0013 0000     ....3{...D......
    80008da0:	0013 0000 8be7 0004 0000 0000 0000 0000     ................
	...
    8000a910:	33b3 0284 fbb3 01eb f4b3 01e4 cbb3 0174     .3............t.
    8000a920:	0013 0000 0013 0000 8a67 000b 0000 0000     ........g.......
	...
    8000a960:	3437 daf6 7013 7342 14d3 d220 0c63 3690     74...pBs.. .c..6
    8000a970:	0413 4744 b073 300e 15e3 aa00 7433 01e4     ..DGs..0....3t..
    8000a980:	7633 01e6 4433 0086 0013 0000 0013 0000     3v..3D..........
    8000a990:	0b83 0004 5a63 76f6 9bb7 8000 8b93 d50b     ....cZ.v........
    8000a9a0:	84bb 0205 a073 300e 54e3 f600 0000 0000     ....s..0.T......
	...
    8000f050:	0b3b 036a b073 300e 74e3 2154 8bbb 016b     ;.j.s..0.tT!..k.
    8000f060:	1a37 8000 6663 569b 0000 0000 0000 0000     7...cf.V........
	...
    8000f5d0:	c063 1368 0000 0000 0000 0000 0000 0000     c.h.............
	...
    8000f6f0:	7bb3 000b e437 9dd5 1733 0287 0a13 80ca     .{..7...3.......
    8000f700:	b073 300e 8b3b 0173 7b33 0204 573b 4007     s..0;.s.3{..;W.@
    8000f710:	bb33 02eb 7a33 01ea 7b33 01eb 4a33 014b     3...3z..3{..3JK.
    8000f720:	1de3 0ae7 b897 2676 6703 000a a073 300e     ......v&.g..s..0
    8000f730:	2753 c223 1bf3 340b b073 300e 889b 6424     S'#....4s..0..$d
    8000f740:	f3b7 0000 8393 5043 db1b 4088 5b13 0132     ......CP...@.[2.
    8000f750:	ab33 0368 f3b3 01e3 f8b3 01e8 c3b3 0078     3.h...........x.
    8000f760:	0013 0000 0013 0000 9703 0003 9263 2978     ............c.x)
	...
    8000f9f0:	a073 300e 1433 0364 e417 caa2 9b53 a226     s..03.d.....S.&.
    8000fa00:	4b33 036b 0b53 a002 181b 003b 0837 8000     3Kk.S.....;.7...
    8000fa10:	0813 3968 8f63 9c8b 3437 8000 6733 0367     ..h9c...74..3gg.
    8000fa20:	7833 01e8 7733 01e7 4833 0107 b073 300e     3x..3w..3H..s..0
    8000fa30:	0883 0008 a073 300e 68bb 0308 2b93 7feb     ....s..0.h...+..
    8000fa40:	0413 0f84 5733 02e8 ebb3 02eb db3b 0108     ....3W......;...
    8000fa50:	8b3b 02e4 7433 01e4 fbb3 01eb c433 008b     ;...3t......3...
    8000fa60:	0013 0000 0013 0000 0867 0004 0000 0000     ........g.......
	...
