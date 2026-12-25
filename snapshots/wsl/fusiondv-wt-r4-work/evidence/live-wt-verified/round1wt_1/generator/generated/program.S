# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-wt-release-4qqTXT/evidence/live-wt-verified/round1wt_1/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f003b3          	add	t2,zero,t6
    80000098:	0e038393          	addi	t2,t2,224
    8000009c:	0383b007          	fld	ft0,56(t2)
    800000a0:	0403b087          	fld	ft1,64(t2)
    800000a4:	0483b107          	fld	ft2,72(t2)
    800000a8:	0503b187          	fld	ft3,80(t2)
    800000ac:	0583b207          	fld	ft4,88(t2)
    800000b0:	0603b287          	fld	ft5,96(t2)
    800000b4:	0683b307          	fld	ft6,104(t2)
    800000b8:	0703b387          	fld	ft7,112(t2)
    800000bc:	0003b083          	ld	ra,0(t2)
    800000c0:	0083b103          	ld	sp,8(t2)
    800000c4:	0103b183          	ld	gp,16(t2)
    800000c8:	0183b203          	ld	tp,24(t2)
    800000cc:	0203b283          	ld	t0,32(t2)
    800000d0:	0283b303          	ld	t1,40(t2)
    800000d4:	0303b383          	ld	t2,48(t2)
    800000d8:	3b8032ef          	jal	t0,80003490 <tohost-0xb70>
    800000dc:	0000                	unimp
    800000de:	0000                	unimp
    800000e0:	b2387b53          	.insn	4, 0xb2387b53
    800000e4:	e5f4                	sd	a3,200(a1)
    800000e6:	1df4                	addi	a3,sp,764
    800000e8:	834f5a6b          	.insn	4, 0x834f5a6b
    800000ec:	b779                	j	8000007a <tohost-0x3f86>
    800000ee:	4872                	lw	a6,28(sp)
    800000f0:	ae10                	fsd	fa2,24(a2)
    800000f2:	d2f2                	sw	t3,100(sp)
    800000f4:	96221a57          	.insn	4, 0x96221a57
    800000f8:	2d52                	fld	fs10,272(sp)
    800000fa:	7846                	ld	a6,112(sp)
    800000fc:	d90e                	sw	gp,176(sp)
    800000fe:	079a                	slli	a5,a5,0x6
    80000100:	05f2                	slli	a1,a1,0x1c
    80000102:	dc95                	beqz	s1,8000003e <tohost-0x3fc2>
    80000104:	8661                	srai	a2,a2,0x18
    80000106:	5536                	lw	a0,108(sp)
    80000108:	877a                	mv	a4,t5
    8000010a:	0df1                	addi	s11,s11,28
    8000010c:	9eb4                	.insn	2, 0x9eb4
    8000010e:	c475                	beqz	s0,800001fa <tohost-0x3e06>
	...
    80000118:	ecc76f27          	.insn	4, 0xecc76f27
    8000011c:	878a                	mv	a5,sp
    8000011e:	f0f9                	bnez	s1,800000e4 <tohost-0x3f1c>
    80000120:	b13d                	j	7ffffd4e <tohost-0x42b2>
    80000122:	65ce                	ld	a1,208(sp)
    80000124:	3889                	addiw	a7,a7,-30
    80000126:	61a5                	lui	gp,0x9
    80000128:	4766                	lw	a4,88(sp)
    8000012a:	00c4                	addi	s1,sp,68
    8000012c:	494b3b87          	fld	fs7,1172(s6)
    80000130:	0446                	slli	s0,s0,0x11
    80000132:	b14c                	fsd	fa1,160(a0)
    80000134:	e272                	sd	t3,256(sp)
    80000136:	6f9f 515f ec72      	.insn	6, 0xec72515f6f9f
    8000013c:	ee5d                	bnez	a2,800001fa <tohost-0x3e06>
    8000013e:	00002893          	slti	a7,zero,0
    80000142:	0000                	unimp
    80000144:	0000                	unimp
    80000146:	0000                	unimp
    80000148:	b59e                	fsd	ft7,232(sp)
    8000014a:	2f05155b          	.insn	4, 0x2f05155b
    8000014e:	5ad9                	li	s5,-10
    80000150:	3f7c                	fld	fa5,248(a4)
    80000152:	6dac                	ld	a1,88(a1)
    80000154:	3f25                	addiw	t5,t5,-23
    80000156:	35b2                	fld	fa1,296(sp)
	...
    800002c0:	0002d103          	lhu	sp,0(t0)
    800002c4:	01e3f3b3          	and	t2,t2,t5
    800002c8:	01e27233          	and	tp,tp,t5
    800002cc:	007243b3          	xor	t2,tp,t2
    800002d0:	000080b7          	lui	ra,0x8
    800002d4:	0261003b          	mulw	zero,sp,t1
    800002d8:	32008093          	addi	ra,ra,800 # 8320 <tohost-0x7fffbce0>
    800002dc:	01e0f0b3          	and	ra,ra,t5
    800002e0:	01e2f2b3          	and	t0,t0,t5
    800002e4:	0012c0b3          	xor	ra,t0,ra
    800002e8:	0000a237          	lui	tp,0xa
    800002ec:	00008067          	ret
	...
    80000970:	f8461137          	lui	sp,0xf8461
    80000974:	d4a10113          	addi	sp,sp,-694 # fffffffff8460d4a <fromhost+0xffffffff7845cb52>
    80000978:	01e17133          	and	sp,sp,t5
    8000097c:	01e27233          	and	tp,tp,t5
    80000980:	00224133          	xor	sp,tp,sp
    80000984:	300ea073          	csrs	mstatus,t4
    80000988:	00012007          	flw	ft0,0(sp)
    8000098c:	f84663b7          	lui	t2,0xf8466
    80000990:	1f238393          	addi	t2,t2,498 # fffffffff84661f2 <fromhost+0xffffffff78461ffa>
    80000994:	920176e3          	bgeu	sp,zero,800002c0 <tohost-0x3d40>
	...
    80003490:	b8b0d1b7          	lui	gp,0xb8b0d
    80003494:	d2618193          	addi	gp,gp,-730 # ffffffffb8b0cd26 <fromhost+0xffffffff38b08b2e>
    80003498:	026283b3          	mul	t2,t0,t1
    8000349c:	01e1f1b3          	and	gp,gp,t5
    800034a0:	01e27233          	and	tp,tp,t5
    800034a4:	003241b3          	xor	gp,tp,gp
    800034a8:	3238c2b7          	lui	t0,0x3238c
    800034ac:	2613d163          	bge	t2,ra,8000370e <tohost-0x8f2>
    800034b0:	190063ef          	jal	t2,80009640 <fromhost+0x5448>
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80004520:	00038067 00000000 00000000 00000000     g...............
	...
    80004ca0:	d7020213 01e27233 01e0f0b3 0040c233     ....3r......3.@.
    80004cb0:	8385f2b7 000053b3 2e134c63 00000000     .....S..cL......
	...
    80004fb0:	6c00c963 16428293 00020367 00000000     c..l..B.g.......
	...
    80009640:	d5328293 01e2f2b3 01e0f0b3 0050c2b3     ..2...........P.
    80009650:	300eb073 b1cf716f 00000000 00000000     s..0oq..........
	...
    8000d05c:	cdf53b31 1d9c6727 6b873d03 d6ba0e00     1;..'g...=.k....
	...
    8000d850:	ffff6f17 7b0f0f13 0ff0000f 001f3423     .o.....{....#4..
    8000d860:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000d870:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000d880:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000d890:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000d8a0:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000d8b0:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000d8c0:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000d8d0:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000d8e0:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000d8f0:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    8000d900:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    8000d910:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    8000d920:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    8000d930:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    8000d940:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    8000d950:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    8000d960:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    8000d970:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    8000d980:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    8000d990:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
