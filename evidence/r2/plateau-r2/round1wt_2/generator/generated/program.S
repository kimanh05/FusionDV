# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/plateau-r2/round1wt_2/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f007b3          	add	a5,zero,t6
    80000098:	11078793          	addi	a5,a5,272
    8000009c:	0787b007          	fld	ft0,120(a5)
    800000a0:	0807b087          	fld	ft1,128(a5)
    800000a4:	0887b107          	fld	ft2,136(a5)
    800000a8:	0907b187          	fld	ft3,144(a5)
    800000ac:	0987b207          	fld	ft4,152(a5)
    800000b0:	0a07b287          	fld	ft5,160(a5)
    800000b4:	0a87b307          	fld	ft6,168(a5)
    800000b8:	0b07b387          	fld	ft7,176(a5)
    800000bc:	0b87b407          	fld	fs0,184(a5)
    800000c0:	0c07b487          	fld	fs1,192(a5)
    800000c4:	0c87b507          	fld	fa0,200(a5)
    800000c8:	0d07b587          	fld	fa1,208(a5)
    800000cc:	0d87b607          	fld	fa2,216(a5)
    800000d0:	0007b083          	ld	ra,0(a5)
    800000d4:	0087b103          	ld	sp,8(a5)
    800000d8:	0107b183          	ld	gp,16(a5)
    800000dc:	0187b203          	ld	tp,24(a5)
    800000e0:	0207b283          	ld	t0,32(a5)
    800000e4:	0287b303          	ld	t1,40(a5)
    800000e8:	0307b383          	ld	t2,48(a5)
    800000ec:	0387b403          	ld	s0,56(a5)
    800000f0:	0407b483          	ld	s1,64(a5)
    800000f4:	0487b503          	ld	a0,72(a5)
    800000f8:	0507b583          	ld	a1,80(a5)
    800000fc:	0587b603          	ld	a2,88(a5)
    80000100:	0607b683          	ld	a3,96(a5)
    80000104:	0687b703          	ld	a4,104(a5)
    80000108:	0707b783          	ld	a5,112(a5)
    8000010c:	435081ef          	jal	gp,80008d40 <fromhost+0x4b48>
    80000110:	96a4                	.insn	2, 0x96a4
    80000112:	b04c                	fsd	fa1,160(s0)
    80000114:	373d                	addiw	a4,a4,-17
    80000116:	bbf0                	fsd	fa2,240(a5)
    80000118:	0e3152ff 383b25e5 	.insn	20, 0x16954b1c99f33fb6d9641888383b25e50e3152ff
    80000120:	d9641888 99f33fb6 
    80000128:	16954b1c 
    8000012c:	89234a17          	auipc	s4,0x89234
    80000130:	ca9f 9d8d 411d      	.insn	6, 0x411d9d8dca9f
    80000136:	0df1                	addi	s11,s11,28
    80000138:	9942e83f b0dc6c1f 	.insn	8, 0xb0dc6c1f9942e83f
    80000140:	f3ba                	sd	a4,480(sp)
    80000142:	3b80                	fld	fs0,48(a5)
    80000144:	acb6                	fsd	fa3,88(sp)
    80000146:	adc693ff 09091bfa 	.insn	12, 0x8e3d287709091bfaadc693ff
    8000014e:	8e3d2877 
    80000152:	1608                	addi	a0,sp,800
    80000154:	8cc4                	.insn	2, 0x8cc4
    80000156:	2cd4                	fld	fa3,152(s1)
    80000158:	7a20951b          	.insn	4, 0x7a20951b
    8000015c:	1924                	addi	s1,sp,184
    8000015e:	75ac                	ld	a1,104(a1)
    80000160:	fa529663          	bne	t0,t0,7ffff90c <tohost-0x46f4>
    80000164:	e5639957          	.insn	4, 0xe5639957
    80000168:	3ee2                	fld	ft9,56(sp)
    8000016a:	e9e1                	bnez	a1,8000023a <tohost-0x3dc6>
    8000016c:	0079                	c.nop	30
    8000016e:	cf2d                	beqz	a4,800001e8 <tohost-0x3e18>
    80000170:	95fc0ebf 4bc9bb6c 	.insn	8, 0x4bc9bb6c95fc0ebf
    80000178:	e46db28f          	.insn	4, 0xe46db28f
    8000017c:	0bb6                	slli	s7,s7,0xd
    8000017e:	54697b67          	.insn	4, 0x54697b67
    80000182:	b468                	fsd	fa0,232(s0)
    80000184:	fe9489cb          	.insn	4, 0xfe9489cb
    80000188:	5f02                	lw	t5,32(sp)
    8000018a:	f34e                	sd	s3,416(sp)
    8000018c:	ce15                	beqz	a2,800001c8 <tohost-0x3e38>
    8000018e:	78c39a8b          	.insn	4, 0x78c39a8b
    80000192:	c559                	beqz	a0,80000220 <tohost-0x3de0>
    80000194:	6a96                	ld	s5,320(sp)
    80000196:	686d2b63          	.insn	4, 0x686d2b63
    8000019a:	bb2a0ecf          	fnmadd.d	ft9,fs4,fs2,fs7,rne
    8000019e:	1420                	addi	s0,sp,552
    800001a0:	8994                	.insn	2, 0x8994
    800001a2:	7108                	ld	a0,32(a0)
    800001a4:	b712                	fsd	ft4,424(sp)
    800001a6:	3d3a                	fld	fs10,424(sp)
    800001a8:	6c05                	lui	s8,0x1
    800001aa:	78c6                	ld	a7,112(sp)
    800001ac:	1ef6e54b          	.insn	4, 0x1ef6e54b
    800001b0:	c586                	sw	ra,200(sp)
    800001b2:	654c                	ld	a1,136(a0)
    800001b4:	d12db6b7          	lui	a3,0xd12db
    800001b8:	7f14                	ld	a3,56(a4)
    800001ba:	20e3f74b          	fnmsub.s	fa4,ft7,fa4,ft4
    800001be:	48e2                	lw	a7,24(sp)
    800001c0:	6461ae37          	lui	t3,0x6461a
    800001c4:	6758                	ld	a4,136(a4)
    800001c6:	593e                	lw	s2,236(sp)
    800001c8:	849d                	srai	s1,s1,0x7
    800001ca:	dd16f603          	.insn	4, 0xdd16f603
    800001ce:	6f39                	lui	t5,0xe
    800001d0:	193e                	slli	s2,s2,0x2f
    800001d2:	0f1e                	slli	t5,t5,0x7
    800001d4:	2e3e5c37          	lui	s8,0x2e3e5
    800001d8:	2af6                	fld	fs5,344(sp)
    800001da:	1df75fb3          	.insn	4, 0x1df75fb3
    800001de:	8f4c                	.insn	2, 0x8f4c
    800001e0:	b115                	j	7ffffe04 <tohost-0x41fc>
    800001e2:	6b0e                	ld	s6,192(sp)
    800001e4:	79e6997b          	.insn	4, 0x79e6997b
    800001e8:	7b4c                	ld	a1,176(a4)
    800001ea:	5924                	lw	s1,112(a0)
    800001ec:	0b3a                	slli	s6,s6,0xe
    800001ee:	2e96                	fld	ft9,320(sp)
	...
    80002a10:	0032b1b3          	sltu	gp,t0,gp
    80002a14:	0256a1b3          	mulhsu	gp,a3,t0
    80002a18:	0000d2b7          	lui	t0,0xd
    80002a1c:	31828293          	addi	t0,t0,792 # d318 <tohost-0x7fff6ce8>
    80002a20:	0083d1bb          	srlw	gp,t2,s0
    80002a24:	4c8466e3          	bltu	s0,s0,800036f0 <tohost-0x910>
    80002a28:	c8740ce3          	beq	s0,t2,800026c0 <tohost-0x1940>
    80002a2c:	01e2f2b3          	and	t0,t0,t5
    80002a30:	01e47433          	and	s0,s0,t5
    80002a34:	005442b3          	xor	t0,s0,t0
    80002a38:	02d0c433          	div	s0,ra,a3
    80002a3c:	d290f193          	andi	gp,ra,-727
    80002a40:	0000b3b7          	lui	t2,0xb
    80002a44:	003550bb          	srlw	ra,a0,gp
    80002a48:	0002b183          	ld	gp,0(t0)
    80002a4c:	ae838393          	addi	t2,t2,-1304 # aae8 <tohost-0x7fff9518>
    80002a50:	4092d0bb          	sraw	ra,t0,s1
    80002a54:	01e3f3b3          	and	t2,t2,t5
    80002a58:	01e2f2b3          	and	t0,t0,t5
    80002a5c:	0072c3b3          	xor	t2,t0,t2
    80002a60:	00000013          	nop
    80002a64:	00000013          	nop
    80002a68:	00d3b023          	sd	a3,0(t2)
    80002a6c:	0030e0b3          	or	ra,ra,gp
    80002a70:	0250c3b3          	div	t2,ra,t0
    80002a74:	000093b7          	lui	t2,0x9
    80002a78:	7a844563          	blt	s0,s0,80003222 <tohost-0xdde>
    80002a7c:	0220d1b3          	divu	gp,ra,sp
    80002a80:	003112b3          	sll	t0,sp,gp
    80002a84:	50038393          	addi	t2,t2,1280 # 9500 <tohost-0x7fffab00>
    80002a88:	f285a193          	slti	gp,a1,-216
    80002a8c:	01e3f3b3          	and	t2,t2,t5
    80002a90:	01e17133          	and	sp,sp,t5
    80002a94:	007143b3          	xor	t2,sp,t2
    80002a98:	5252c563          	blt	t0,t0,80002fc2 <tohost-0x103e>
    80002a9c:	000380e7          	jalr	t2
	...
    800030b0:	300ea073          	csrs	mstatus,t4
    800030b4:	0080a0b3          	slt	ra,ra,s0
    800030b8:	000000b7          	lui	ra,0x0
    800030bc:	028381b3          	mul	gp,t2,s0
    800030c0:	1ca08093          	addi	ra,ra,458 # 1ca <tohost-0x80003e36>
    800030c4:	d013f453          	fcvt.s.wu	fs0,t2
    800030c8:	8000e7b7          	lui	a5,0x8000e
    800030cc:	01e0f0b3          	and	ra,ra,t5
    800030d0:	01e3f3b3          	and	t2,t2,t5
    800030d4:	0013c0b3          	xor	ra,t2,ra
    800030d8:	0252e2b3          	rem	t0,t0,t0
    800030dc:	84878793          	addi	a5,a5,-1976 # ffffffff8000d848 <fromhost+0xffffffff00009650>
    800030e0:	0000c383          	lbu	t2,0(ra)
    800030e4:	c021c0d3          	fcvt.l.s	ra,ft3,rmm
    800030e8:	c204a053          	fcvt.w.d	zero,fs1,rdn
    800030ec:	0250f3b3          	remu	t2,ra,t0
    800030f0:	01e7f7b3          	and	a5,a5,t5
    800030f4:	01e2f2b3          	and	t0,t0,t5
    800030f8:	00f2c7b3          	xor	a5,t0,a5
    800030fc:	80007437          	lui	s0,0x80007
    80003100:	0007b023          	sd	zero,0(a5)
    80003104:	d1040413          	addi	s0,s0,-752 # ffffffff80006d10 <fromhost+0xffffffff00002b18>
    80003108:	000000b3          	add	ra,zero,zero
    8000310c:	d202a0d3          	.insn	4, 0xd202a0d3
    80003110:	b871fae3          	bgeu	gp,t2,80002ca4 <tohost-0x135c>
    80003114:	0200f2b3          	remu	t0,ra,zero
    80003118:	01e47433          	and	s0,s0,t5
    8000311c:	01e1f1b3          	and	gp,gp,t5
    80003120:	0081c433          	xor	s0,gp,s0
    80003124:	00000013          	nop
    80003128:	00000013          	nop
    8000312c:	000402e7          	jalr	t0,s0
	...
    800034a0:	c0f458e3          	bge	s0,a5,800030b0 <tohost-0xf50>
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80006d10:	0202e2b3 800072b7 02741033 0201c0b3     .....r..3.t.....
    80006d20:	c0208053 a08190d3 12228293 c22280d3     S. ......."...".
    80006d30:	4200b0cf 0283d1b3 22c18153 109084d3     ...B....S.."....
    80006d40:	5de06093 020186b3 01e2f2b3 01e0f0b3     .`.]............
    80006d50:	0050c2b3 c20696e3 000280e7 00000000     ..P.............
	...
    800074fc:	ffffdf17 b04f0f13 0ff0000f 001f3423     ......O.....#4..
    8000750c:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000751c:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000752c:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000753c:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000754c:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000755c:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000756c:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000757c:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000758c:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000759c:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    800075ac:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    800075bc:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    800075cc:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    800075dc:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    800075ec:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    800075fc:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    8000760c:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    8000761c:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    8000762c:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    8000763c:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    80008d40:	00b1939b 300eb073 02d3c1bb 15fcd5b7     ....s..0........
    80008d50:	2560f193 6ef58593 01e5f5b3 01e6f6b3     ..`%...n........
    80008d60:	00b6c5b3 021056b3 00058167 00000000     .....V..g.......
	...
    8000a1a0:	0006b403 01e0f0b3 01e47433 001440b3     ........3t...@..
    8000a1b0:	40e453b3 00008467 00000000 00000000     .S.@g...........
	...
    8000bc20:	8d3683d5 6c3484d5 d993fe0e 380f1283     ..6...4l.......8
    8000bc30:	f17f5d9f 2ce9e513 d79f0519 e3e2362e     .].....,.....6..
    8000bc40:	e06c3173 7519582b 7c95da06 b93eabee     s1l.+X.u...|..>.
    8000bc50:	2de869d1 00000000 00000000 00000000     .i.-............
	...
    8000d850:	9695f137 abc10113 0293f0b3 01e17133     7...........3q..
    8000d860:	01e27233 00224133 800856b7 027372b3     3r..3A"..V...rs.
    8000d870:	e9068693 01e6f6b3 01e3f3b3 00d3c6b3     ................
    8000d880:	800030b7 a1008093 025283b3 00010467     .0........R.g...
	...
