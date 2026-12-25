# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/auto-baseline/round1wt_7/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00333          	add	t1,zero,t6
    80000098:	0d830313          	addi	t1,t1,216
    8000009c:	03033007          	fld	ft0,48(t1)
    800000a0:	03833087          	fld	ft1,56(t1)
    800000a4:	04033107          	fld	ft2,64(t1)
    800000a8:	04833187          	fld	ft3,72(t1)
    800000ac:	05033207          	fld	ft4,80(t1)
    800000b0:	05833287          	fld	ft5,88(t1)
    800000b4:	06033307          	fld	ft6,96(t1)
    800000b8:	00033083          	ld	ra,0(t1)
    800000bc:	00833103          	ld	sp,8(t1)
    800000c0:	01033183          	ld	gp,16(t1)
    800000c4:	01833203          	ld	tp,24(t1)
    800000c8:	02033283          	ld	t0,32(t1)
    800000cc:	02833303          	ld	t1,40(t1)
    800000d0:	4900e06f          	j	8000e560 <fromhost+0xa368>
    800000d4:	0000                	unimp
    800000d6:	0000                	unimp
    800000d8:	348b40a7          	.insn	4, 0x348b40a7
    800000dc:	f5a0                	sd	s0,104(a1)
    800000de:	b66c11eb          	.insn	4, 0xb66c11eb
    800000e2:	a295                	j	80000246 <tohost-0x3dba>
    800000e4:	f0ad                	bnez	s1,80000046 <tohost-0x3fba>
    800000e6:	7e62                	ld	t3,56(sp)
    800000e8:	7115                	addi	sp,sp,-224
    800000ea:	7a6e                	ld	s4,248(sp)
    800000ec:	5ae2                	lw	s5,56(sp)
    800000ee:	a2c5                	j	800002ce <tohost-0x3d32>
    800000f0:	08817c63          	bgeu	sp,s0,80000188 <tohost-0x3e78>
    800000f4:	a9e0                	fsd	fs0,208(a1)
    800000f6:	5d42                	lw	s10,48(sp)
    800000f8:	3c70                	fld	fa2,248(s0)
    800000fa:	64c6                	ld	s1,80(sp)
    800000fc:	1929                	addi	s2,s2,-22
    800000fe:	9b51                	andi	a4,a4,-12
    80000100:	4da8                	lw	a0,88(a1)
    80000102:	f3f2                	sd	t3,480(sp)
    80000104:	462c                	lw	a1,72(a2)
    80000106:	96c1                	srai	a3,a3,0x30
    80000108:	9c12                	add	s8,s8,tp
    8000010a:	3fe5db53          	.insn	4, 0x3fe5db53
    8000010e:	a32f019b          	addiw	gp,t5,-1486
    80000112:	cd05                	beqz	a0,8000014a <tohost-0x3eb6>
    80000114:	25c2                	fld	fa1,16(sp)
    80000116:	adc6                	fsd	fa7,216(sp)
    80000118:	14b9                	addi	s1,s1,-18
    8000011a:	1ee4                	addi	s1,sp,892
    8000011c:	5636                	lw	a2,108(sp)
    8000011e:	3db1                	addiw	s11,s11,-20
    80000120:	5e4c                	lw	a1,60(a2)
    80000122:	efe47ca7          	.insn	4, 0xefe47ca7
    80000126:	ed1e                	sd	t2,152(sp)
    80000128:	5042                	.insn	2, 0x5042
    8000012a:	22d4                	fld	fa3,128(a3)
    8000012c:	2c04                	fld	fs1,24(s0)
    8000012e:	1d5e                	slli	s10,s10,0x37
    80000130:	e81f 0083 a1c1      	.insn	6, 0xa1c10083e81f
    80000136:	61ba                	ld	gp,392(sp)
    80000138:	6b9107c3          	fmadd.d	fa5,ft2,fs9,fa3,rne
    8000013c:	159e                	slli	a1,a1,0x27
    8000013e:	00004553          	fadd.s	fa0,ft0,ft0,rmm
	...
    800005be:	0000                	unimp
    800005c0:	4032d13b          	sraw	sp,t0,gp
    800005c4:	022162bb          	remw	t0,sp,sp
    800005c8:	7fff1237          	lui	tp,0x7fff1
    800005cc:	44720213          	addi	tp,tp,1095 # 7fff1447 <tohost-0x12bb9>
    800005d0:	00007137          	lui	sp,0x7
    800005d4:	01e27233          	and	tp,tp,t5
    800005d8:	01e37333          	and	t1,t1,t5
    800005dc:	00434233          	xor	tp,t1,tp
    800005e0:	00000013          	nop
    800005e4:	00000013          	nop
    800005e8:	00023303          	ld	t1,0(tp) # 0 <tohost-0x80004000>
    800005ec:	80008337          	lui	t1,0x80008
    800005f0:	300eb073          	csrc	mstatus,t4
    800005f4:	020041bb          	divw	gp,zero,zero
    800005f8:	23030313          	addi	t1,t1,560 # ffffffff80008230 <fromhost+0xffffffff00004038>
    800005fc:	01e37333          	and	t1,t1,t5
    80000600:	01e2f2b3          	and	t0,t0,t5
    80000604:	0062c333          	xor	t1,t0,t1
    80000608:	005251bb          	srlw	gp,tp,t0
    8000060c:	300ea073          	csrs	mstatus,t4
    80000610:	001092bb          	sllw	t0,ra,ra
    80000614:	00333023          	sd	gp,0(t1)
    80000618:	98e10113          	addi	sp,sp,-1650 # 698e <tohost-0x7fffd672>
    8000061c:	300eb073          	csrc	mstatus,t4
    80000620:	01e17133          	and	sp,sp,t5
    80000624:	01e27233          	and	tp,tp,t5
    80000628:	00224133          	xor	sp,tp,sp
    8000062c:	0250623b          	remw	tp,zero,t0
    80000630:	00010023          	sb	zero,0(sp)
    80000634:	7ffc82b7          	lui	t0,0x7ffc8
    80000638:	0041013b          	addw	sp,sp,tp
    8000063c:	23428293          	addi	t0,t0,564 # 7ffc8234 <tohost-0x3bdcc>
    80000640:	40d3531b          	sraiw	t1,t1,0xd
    80000644:	01e2f2b3          	and	t0,t0,t5
    80000648:	01e37333          	and	t1,t1,t5
    8000064c:	005342b3          	xor	t0,t1,t0
    80000650:	944046e3          	bgtz	tp,7fffff9c <tohost-0x4064>
    80000654:	4022523b          	sraw	tp,tp,sp
    80000658:	300ea073          	csrs	mstatus,t4
    8000065c:	8000c337          	lui	t1,0x8000c
    80000660:	024071bb          	remuw	gp,zero,tp
    80000664:	0002a003          	lw	zero,0(t0)
    80000668:	0251523b          	divuw	tp,sp,t0
    8000066c:	eb430313          	addi	t1,t1,-332 # ffffffff8000beb4 <fromhost+0xffffffff00007cbc>
    80000670:	00000113          	li	sp,0
    80000674:	00311073          	fscsr	sp
    80000678:	01e37333          	and	t1,t1,t5
    8000067c:	01e17133          	and	sp,sp,t5
    80000680:	00614333          	xor	t1,sp,t1
    80000684:	0200023b          	mulw	tp,zero,zero
    80000688:	00031023          	sh	zero,0(t1)
    8000068c:	00000237          	lui	tp,0x0
    80000690:	00020213          	mv	tp,tp
    80000694:	402302bb          	subw	t0,t1,sp
    80000698:	01e27233          	and	tp,tp,t5
    8000069c:	01e2f2b3          	and	t0,t0,t5
    800006a0:	0042c233          	xor	tp,t0,tp
    800006a4:	402152bb          	sraw	t0,sp,sp
    800006a8:	00026003          	lwu	zero,0(tp) # 0 <tohost-0x80004000>
    800006ac:	0000e337          	lui	t1,0xe
    800006b0:	5c830313          	addi	t1,t1,1480 # e5c8 <tohost-0x7fff5a38>
    800006b4:	01e37333          	and	t1,t1,t5
    800006b8:	01e27233          	and	tp,tp,t5
    800006bc:	00624333          	xor	t1,tp,t1
    800006c0:	800081b7          	lui	gp,0x80008
    800006c4:	00035203          	lhu	tp,0(t1)
    800006c8:	3022134f          	fnmadd.s	ft6,ft4,ft2,ft6,rtz
    800006cc:	6622e863          	bltu	t0,sp,80000d3c <tohost-0x32c4>
    800006d0:	23018193          	addi	gp,gp,560 # ffffffff80008230 <fromhost+0xffffffff00004038>
    800006d4:	01e1f1b3          	and	gp,gp,t5
    800006d8:	01e17133          	and	sp,sp,t5
    800006dc:	003141b3          	xor	gp,sp,gp
    800006e0:	00000013          	nop
    800006e4:	00000013          	nop
    800006e8:	0011b027          	fsd	ft1,0(gp)
    800006ec:	300eb073          	csrc	mstatus,t4
    800006f0:	000002b7          	lui	t0,0x0
    800006f4:	00028293          	mv	t0,t0
    800006f8:	01e2f2b3          	and	t0,t0,t5
    800006fc:	01e1f1b3          	and	gp,gp,t5
    80000700:	0051c2b3          	xor	t0,gp,t0
    80000704:	80004137          	lui	sp,0x80004
    80000708:	00028023          	sb	zero,0(t0) # 0 <tohost-0x80004000>
    8000070c:	b4329e63          	bne	t0,gp,7ffffa68 <tohost-0x4598>
    80000710:	5d010113          	addi	sp,sp,1488 # ffffffff800045d0 <fromhost+0xffffffff000003d8>
    80000714:	300ea073          	csrs	mstatus,t4
    80000718:	00000193          	li	gp,0
    8000071c:	00319073          	fscsr	gp
    80000720:	01e17133          	and	sp,sp,t5
    80000724:	01e1f1b3          	and	gp,gp,t5
    80000728:	0021c133          	xor	sp,gp,sp
    8000072c:	00000013          	nop
    80000730:	00000013          	nop
    80000734:	00010067          	jr	sp
	...
    800034f0:	00001f17          	auipc	t5,0x1
    800034f4:	b10f0f13          	addi	t5,t5,-1264 # 80004000 <tohost>
    800034f8:	0ff0000f          	fence
    800034fc:	001f3423          	sd	ra,8(t5)
    80003500:	0ff0000f          	fence
    80003504:	002f3823          	sd	sp,16(t5)
    80003508:	0ff0000f          	fence
    8000350c:	003f3c23          	sd	gp,24(t5)
    80003510:	0ff0000f          	fence
    80003514:	024f3023          	sd	tp,32(t5)
    80003518:	0ff0000f          	fence
    8000351c:	025f3423          	sd	t0,40(t5)
    80003520:	0ff0000f          	fence
    80003524:	026f3823          	sd	t1,48(t5)
    80003528:	0ff0000f          	fence
    8000352c:	027f3c23          	sd	t2,56(t5)
    80003530:	0ff0000f          	fence
    80003534:	048f3023          	sd	s0,64(t5)
    80003538:	0ff0000f          	fence
    8000353c:	049f3423          	sd	s1,72(t5)
    80003540:	0ff0000f          	fence
    80003544:	04af3823          	sd	a0,80(t5)
    80003548:	0ff0000f          	fence
    8000354c:	04bf3c23          	sd	a1,88(t5)
    80003550:	0ff0000f          	fence
    80003554:	06cf3023          	sd	a2,96(t5)
    80003558:	0ff0000f          	fence
    8000355c:	06df3423          	sd	a3,104(t5)
    80003560:	0ff0000f          	fence
    80003564:	06ef3823          	sd	a4,112(t5)
    80003568:	0ff0000f          	fence
    8000356c:	06ff3c23          	sd	a5,120(t5)
    80003570:	0ff0000f          	fence
    80003574:	090f3023          	sd	a6,128(t5)
    80003578:	0ff0000f          	fence
    8000357c:	091f3423          	sd	a7,136(t5)
    80003580:	0ff0000f          	fence
    80003584:	092f3823          	sd	s2,144(t5)
    80003588:	0ff0000f          	fence
    8000358c:	093f3c23          	sd	s3,152(t5)
    80003590:	0ff0000f          	fence
    80003594:	0b4f3023          	sd	s4,160(t5)
    80003598:	0ff0000f          	fence
    8000359c:	0b5f3423          	sd	s5,168(t5)
    800035a0:	0ff0000f          	fence
    800035a4:	0b6f3823          	sd	s6,176(t5)
    800035a8:	0ff0000f          	fence
    800035ac:	0b7f3c23          	sd	s7,184(t5)
    800035b0:	0ff0000f          	fence
    800035b4:	0d8f3023          	sd	s8,192(t5)
    800035b8:	0ff0000f          	fence
    800035bc:	0c0f3427          	fsd	ft0,200(t5)
    800035c0:	0ff0000f          	fence
    800035c4:	0c1f3827          	fsd	ft1,208(t5)
    800035c8:	0ff0000f          	fence
    800035cc:	0c2f3c27          	fsd	ft2,216(t5)
    800035d0:	0ff0000f          	fence
    800035d4:	0e3f3027          	fsd	ft3,224(t5)
    800035d8:	0ff0000f          	fence
    800035dc:	0e4f3427          	fsd	ft4,232(t5)
    800035e0:	0ff0000f          	fence
    800035e4:	0e5f3827          	fsd	ft5,240(t5)
    800035e8:	0ff0000f          	fence
    800035ec:	0e6f3c27          	fsd	ft6,248(t5)
    800035f0:	0ff0000f          	fence
    800035f4:	107f3027          	fsd	ft7,256(t5)
    800035f8:	0ff0000f          	fence
    800035fc:	108f3427          	fsd	fs0,264(t5)
    80003600:	0ff0000f          	fence
    80003604:	109f3827          	fsd	fs1,272(t5)
    80003608:	0ff0000f          	fence
    8000360c:	10af3c27          	fsd	fa0,280(t5)
    80003610:	0ff0000f          	fence
    80003614:	12bf3027          	fsd	fa1,288(t5)
    80003618:	0ff0000f          	fence
    8000361c:	12cf3427          	fsd	fa2,296(t5)
    80003620:	0ff0000f          	fence
    80003624:	12df3827          	fsd	fa3,304(t5)
    80003628:	0ff0000f          	fence
    8000362c:	00100293          	li	t0,1
    80003630:	005f3023          	sd	t0,0(t5)
    80003634:	0ff0000f          	fence
    80003638:	0000006f          	j	80003638 <tohost-0x9c8>
    8000363c:	00000013          	nop
	...
    80003f90:	800102b7          	lui	t0,0x80010
    80003f94:	0001e203          	lwu	tp,0(gp)
    80003f98:	ad028293          	addi	t0,t0,-1328 # ffffffff8000fad0 <fromhost+0xffffffff0000b8d8>
    80003f9c:	0252f353          	fadd.d	ft6,ft5,ft5
    80003fa0:	4041023b          	subw	tp,sp,tp
    80003fa4:	00000193          	li	gp,0
    80003fa8:	00319073          	fscsr	gp
    80003fac:	08000313          	li	t1,128
    80003fb0:	00331073          	fscsr	t1
    80003fb4:	083312d3          	fsub.s	ft5,ft6,ft3,rtz
    80003fb8:	01e2f2b3          	and	t0,t0,t5
    80003fbc:	01e1f1b3          	and	gp,gp,t5
    80003fc0:	0051c2b3          	xor	t0,gp,t0
    80003fc4:	00000013          	nop
    80003fc8:	00000013          	nop
    80003fcc:	00028267          	jalr	tp,t0
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    800045d0:	300eb073 0202023b 0000c337 4832e663     s..0;...7...c.2H
    800045e0:	7e630313 01e37333 01e17133 00614333     ..c~3s..3q..3Ca.
    800045f0:	0201e2bb 000062b7 00331023 300ea073     .....b..#.3.s..0
    80004600:	52628293 00000213 00221073 02222133     ..bR....s.".3!".
    80004610:	01e2f2b3 01e37333 005342b3 00000013     ....3s...BS.....
    80004620:	00000013 000281e7 00000000 00000000     ................
	...
    80009b50:	c2208253 01e1f1b3 01e17133 003141b3     S. .....3q...A1.
    80009b60:	4162531b 966048e3 0001b023 7fff4337     .SbA.H`.#...7C..
    80009b70:	a04112d3 14f30313 20619153 41b2519b     ..A.....S.a .Q.A
    80009b80:	000022b7 96428293 0852b153 01e37333     ."....B.S.R.3s..
    80009b90:	01e1f1b3 0061c333 00000013 00000013     ....3.a.........
    80009ba0:	00032307 01e2f2b3 01e17133 005142b3     .#......3q...BQ.
    80009bb0:	00000013 00000013 00029023 000021b7     ........#....!..
    80009bc0:	96418193 01e1f1b3 01e17133 003141b3     ..A.....3q...A1.
    80009bd0:	bc0fa2ef 00000000 00000000 00000000     ................
	...
    8000e560:	00003337 300eb073 229511b7 8dc18193     73..s..0..."....
    8000e570:	4081529b 300ea073 300eb073 f5e30313     .R.@s..0s..0....
    8000e580:	01e1f1b3 01e17133 003141b3 00000013     ....3q...A1.....
    8000e590:	00000013 0051b023 01e37333 01e1f1b3     ....#.Q.3s......
    8000e5a0:	0061c333 00000013 00000013 00034103     3.a..........A..
    8000e5b0:	bd0cc2b7 8ca28293 0120911b 0010033b     .......... .;...
    8000e5c0:	00620133 4190d19b f841d863 01e2f2b3     3.b....Ac.A.....
    8000e5d0:	01e17133 005142b3 0201c33b 00028067     3q...BQ.;...g...
	...
    8000e710:	0000b237 a2202153 80008337 66820213     7...S! .7......f
    8000e720:	40218033 23030313 000021b7 7c211c63     3.!@...#.!..c.!|
    8000e730:	01e37333 01e17133 00614333 96018193     3s..3q..3Ca.....
    8000e740:	00133027 00008137 084082c3 01e27233     '0..7.....@.3r..
    8000e750:	01e37333 00434233 c4010113 7a507f63     3s..3BC.....c.Pz
    8000e760:	01e17133 01e2f2b3 0022c133 2232a0d3     3q......3."...2"
    8000e770:	00024283 00010267 00000000 00000000     .B..g...........
	...
    8000ef00:	72434aba cf3931f8 daa0a8c3 9fbad8f8     .JCr.19.........
    8000ef10:	3c86ee48 08a564bb 55436f77 9de91ef7     H..<.d..woCU....
    8000ef20:	9700ff0f 00000000 00000000 00000000     ................
	...
    8000fad0:	d2127153 0000e137 7c010113 a05291d3     Sq..7......|..R.
    8000fae0:	300ea073 01e17133 01e27233 00224133     s..03q..3r..3A".
    8000faf0:	00000013 00000013 00013107 80008137     .........1..7...
    8000fb00:	2b410113 01e17133 01e37333 00234133     ..A+3q..3s..3A#.
    8000fb10:	00000213 00321073 00012283 4111519b     ....s.2.."...Q.A
    8000fb20:	c23311d3 80003237 0261e2bb 4f420213     ..3.72....a...BO
    8000fb30:	00300193 00219073 0031531b 00400293     ..0.s.!..S1...@.
    8000fb40:	00229073 0250633b a222a353 c2234153     s.".;cP.S.".SA#.
    8000fb50:	01e27233 01e2f2b3 0042c233 9a230d63     3r......3.B.c.#.
    8000fb60:	e7d4d1b7 00020067 00000000 00000000     ....g...........
	...
