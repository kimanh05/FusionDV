# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r3-3qAcnc/release/runs/auto-r3/round1wt_7/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00933          	add	s2,zero,t6
    80000098:	10890913          	addi	s2,s2,264
    8000009c:	09093007          	fld	ft0,144(s2)
    800000a0:	09893087          	fld	ft1,152(s2)
    800000a4:	0a093107          	fld	ft2,160(s2)
    800000a8:	0a893187          	fld	ft3,168(s2)
    800000ac:	0b093207          	fld	ft4,176(s2)
    800000b0:	0b893287          	fld	ft5,184(s2)
    800000b4:	0c093307          	fld	ft6,192(s2)
    800000b8:	00093083          	ld	ra,0(s2)
    800000bc:	00893103          	ld	sp,8(s2)
    800000c0:	01093183          	ld	gp,16(s2)
    800000c4:	01893203          	ld	tp,24(s2)
    800000c8:	02093283          	ld	t0,32(s2)
    800000cc:	02893303          	ld	t1,40(s2)
    800000d0:	03093383          	ld	t2,48(s2)
    800000d4:	03893403          	ld	s0,56(s2)
    800000d8:	04093483          	ld	s1,64(s2)
    800000dc:	04893503          	ld	a0,72(s2)
    800000e0:	05093583          	ld	a1,80(s2)
    800000e4:	05893603          	ld	a2,88(s2)
    800000e8:	06093683          	ld	a3,96(s2)
    800000ec:	06893703          	ld	a4,104(s2)
    800000f0:	07093783          	ld	a5,112(s2)
    800000f4:	07893803          	ld	a6,120(s2)
    800000f8:	08093883          	ld	a7,128(s2)
    800000fc:	08893903          	ld	s2,136(s2)
    80000100:	7e0021ef          	jal	gp,800028e0 <tohost-0x1720>
    80000104:	0000                	unimp
    80000106:	0000                	unimp
    80000108:	77ea                	ld	a5,184(sp)
    8000010a:	bc4e                	fsd	fs3,56(sp)
    8000010c:	a6f1                	j	800004d8 <tohost-0x3b28>
    8000010e:	f566                	sd	s9,168(sp)
    80000110:	9be24817          	auipc	a6,0x9be24
    80000114:	ebe4                	sd	s1,208(a5)
    80000116:	f00d                	bnez	s0,80000038 <tohost-0x3fc8>
    80000118:	cedc                	sw	a5,28(a3)
    8000011a:	45ebdd73          	csrrwi	s10,0x45e,23
    8000011e:	7772                	ld	a4,312(sp)
    80000120:	66c4                	ld	s1,136(a3)
    80000122:	99f77263          	bgeu	a4,t6,7ffff2a6 <tohost-0x4d5a>
    80000126:	4035                	c.li	zero,13
    80000128:	c9dbaf4f          	fnmadd.s	ft10,fs7,ft9,fs9,rdn
    8000012c:	08e4                	addi	s1,sp,92
    8000012e:	c2cd                	beqz	a3,800001d0 <tohost-0x3e30>
    80000130:	81c0                	.insn	2, 0x81c0
    80000132:	c9e714ab          	.insn	4, 0xc9e714ab
    80000136:	d5b4                	sw	a3,104(a1)
    80000138:	1438                	addi	a4,sp,552
    8000013a:	bed46f13          	ori	t5,s0,-1043
    8000013e:	7572                	ld	a0,312(sp)
    80000140:	c838                	sw	a4,80(s0)
    80000142:	2f30                	fld	fa2,88(a4)
    80000144:	7eaaa6a3          	sw	a0,2029(s5)
    80000148:	5520                	lw	s0,104(a0)
    8000014a:	b458                	fsd	fa4,168(s0)
    8000014c:	c579                	beqz	a0,8000021a <tohost-0x3de6>
    8000014e:	9c68                	.insn	2, 0x9c68
    80000150:	b6faaf67          	.insn	4, 0xb6faaf67
    80000154:	bb60c887          	.insn	4, 0xbb60c887
    80000158:	106e                	c.slli	zero,0x3b
    8000015a:	a0f9                	j	80000228 <tohost-0x3dd8>
    8000015c:	c25c503b          	.insn	4, 0xc25c503b
    80000160:	8d9b9d13          	.insn	4, 0x8d9b9d13
    80000164:	0574                	addi	a3,sp,652
    80000166:	a513794b          	.insn	4, 0xa513794b
    8000016a:	d3f0cd1b          	.insn	4, 0xd3f0cd1b
    8000016e:	4258                	lw	a4,4(a2)
    80000170:	f02e                	sd	a1,32(sp)
    80000172:	6522                	ld	a0,8(sp)
    80000174:	ebb786e7          	jalr	a3,-325(a5)
    80000178:	1a53dfef          	jal	t6,8003db1c <fromhost+0x39924>
    8000017c:	3248                	fld	fa0,160(a2)
    8000017e:	0e18                	addi	a4,sp,784
    80000180:	64ba                	ld	s1,392(sp)
    80000182:	e905                	bnez	a0,800001b2 <tohost-0x3e4e>
    80000184:	3404eb67          	.insn	4, 0x3404eb67
    80000188:	c8ba                	sw	a4,80(sp)
    8000018a:	0d32                	slli	s10,s10,0xc
    8000018c:	ab53dc37          	lui	s8,0xab53d
    80000190:	8fdc                	.insn	2, 0x8fdc
    80000192:	c1b79faf          	.insn	4, 0xc1b79faf
    80000196:	2d9a                	fld	fs11,384(sp)
    80000198:	d8da                	sw	s6,112(sp)
    8000019a:	6546                	ld	a0,80(sp)
    8000019c:	a72c                	fsd	fa1,72(a4)
    8000019e:	9988                	.insn	2, 0x9988
    800001a0:	9004                	.insn	2, 0x9004
    800001a2:	001f 4568 7b68      	.insn	6, 0x7b684568001f
    800001a8:	2932                	fld	fs2,264(sp)
    800001aa:	71a1                	lui	gp,0xfffe8
    800001ac:	a994                	fsd	fa3,16(a1)
    800001ae:	2fc77a17          	auipc	s4,0x2fc77
    800001b2:	5e1a                	lw	t3,164(sp)
    800001b4:	91b81293          	.insn	4, 0x91b81293
    800001b8:	02c2                	slli	t0,t0,0x10
    800001ba:	b3bed573          	csrrwi	a0,0xb3b,29
    800001be:	1fe1                	addi	t6,t6,-8 # ffffffff7ffffff8 <fromhost+0xfffffffeffffbe00>
    800001c0:	d7a6                	sw	s1,236(sp)
    800001c2:	2f0ea963          	.insn	4, 0x2f0ea963
    800001c6:	7bb4                	ld	a3,112(a5)
    800001c8:	85ae                	mv	a1,a1
    800001ca:	97f5                	srai	a5,a5,0x3d
    800001cc:	9062                	c.add	zero,s8
    800001ce:	150a                	slli	a0,a0,0x22
	...
    80000950:	01e1f1b3          	and	gp,gp,t5
    80000954:	01e67633          	and	a2,a2,t5
    80000958:	003641b3          	xor	gp,a2,gp
    8000095c:	00000013          	nop
    80000960:	00000013          	nop
    80000964:	00018667          	jalr	a2,gp # fffffffffffe8000 <fromhost+0xffffffff7ffe3e08>
	...
    800028e0:	300eb073          	csrc	mstatus,t4
    800028e4:	f2638337          	lui	t1,0xf2638
    800028e8:	02e1f3b3          	remu	t2,gp,a4
    800028ec:	11a30313          	addi	t1,t1,282 # fffffffff263811a <fromhost+0xffffffff72633f22>
    800028f0:	01e37333          	and	t1,t1,t5
    800028f4:	01e27233          	and	tp,tp,t5
    800028f8:	00624333          	xor	t1,tp,t1
    800028fc:	00000013          	nop
    80002900:	00000013          	nop
    80002904:	00331023          	sh	gp,0(t1)
    80002908:	36fa56b7          	lui	a3,0x36fa5
    8000290c:	8bb68693          	addi	a3,a3,-1861 # 36fa48bb <tohost-0x4905f745>
    80002910:	01e6f6b3          	and	a3,a3,t5
    80002914:	01e57533          	and	a0,a0,t5
    80002918:	00d546b3          	xor	a3,a0,a3
    8000291c:	00000013          	nop
    80002920:	00000013          	nop
    80002924:	0006e383          	lwu	t2,0(a3)
    80002928:	142753f3          	csrrwi	t2,scause,14
    8000292c:	300ea073          	csrs	mstatus,t4
    80002930:	8000e0b7          	lui	ra,0x8000e
    80002934:	0061901b          	slliw	zero,gp,0x6
    80002938:	7d808093          	addi	ra,ra,2008 # ffffffff8000e7d8 <fromhost+0xffffffff0000a5e0>
    8000293c:	06000613          	li	a2,96
    80002940:	00361073          	fscsr	a2
    80002944:	01e0f0b3          	and	ra,ra,t5
    80002948:	01e3f3b3          	and	t2,t2,t5
    8000294c:	0013c0b3          	xor	ra,t2,ra
    80002950:	f26331b7          	lui	gp,0xf2633
    80002954:	0000b007          	fld	ft0,0(ra)
    80002958:	06000793          	li	a5,96
    8000295c:	00379073          	fscsr	a5
    80002960:	0c418193          	addi	gp,gp,196 # fffffffff26330c4 <fromhost+0xffffffff7262eecc>
    80002964:	d233a2d3          	fcvt.d.lu	ft5,t2,rdn
    80002968:	8000e3b7          	lui	t2,0x8000e
    8000296c:	02000633          	mul	a2,zero,zero
    80002970:	01e1f1b3          	and	gp,gp,t5
    80002974:	01e27233          	and	tp,tp,t5
    80002978:	003241b3          	xor	gp,tp,gp
    8000297c:	7dc38393          	addi	t2,t2,2012 # ffffffff8000e7dc <fromhost+0xffffffff0000a5e4>
    80002980:	7f00006f          	j	80003170 <tohost-0xe90>
	...
    80003170:	01e3f3b3          	and	t2,t2,t5
    80003174:	01e67633          	and	a2,a2,t5
    80003178:	007643b3          	xor	t2,a2,t2
    8000317c:	00000013          	nop
    80003180:	00000013          	nop
    80003184:	0003a003          	lw	zero,0(t2)
    80003188:	00018067          	jr	gp
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80004a60:	74e38063 93078793 0206403b c231b653     c..t....;@..S.1.
    80004a70:	a052a253 06000613 00361073 01e7f7b3     S.R.....s.6.....
    80004a80:	01e67633 00f647b3 3b80766f 00000000     3v...G..ov.;....
	...
    80004bd0:	800058b7 38e76863 02c707b3 06188893     .X..ch.8........
    80004be0:	a3c10113 02047033 0207a033 9a07c963     ....3p..3...c...
    80004bf0:	02f5e3b3 00200713 00271073 d0004053     ...... .s.'.S@..
    80004c00:	00300193 00219073 02942633 00300393     ..0.s.!.3&....0.
    80004c10:	00239073 01e8f8b3 01e7f7b3 0117c8b3     s.#.............
    80004c20:	02f781bb 027381bb 0008c603 02c7063b     ......s.....;...
    80004c30:	300eb073 800017b7 0000f1b7 f6818193     s..0............
    80004c40:	300ea073 e0c60ee3 00000000 00000000     s..0............
	...
    80005600:	8000e3b7 06000193 00319073 f0c186e3     ........s.1.....
    80005610:	7bc38393 0320c13b 01e3f3b3 01e7f7b3     ...{;. .........
    80005620:	0077c3b3 8000e137 5a5603e3 0236603b     ..w.7.....VZ;`6.
    80005630:	0003e703 7d810113 300eb073 407058bb     .......}s..0.Xp@
    80005640:	2803e3e3 d991a013 01e17133 01e8f8b3     ...(....3q......
    80005650:	0028c133 300ea073 01113023 d6e88ee3     3.(.s..0#0......
    80005660:	0200773b 5c417137 d6000463 00000000     ;w..7qA\c.......
	...
    80007be4:	b7ddd7cf 70a6b99b ac04642f 1ffbfc63     .......p/d..c...
	...
    8000a5e4:	ffffaf17 a1cf0f13 0ff0000f 001f3423     ............#4..
    8000a5f4:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000a604:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000a614:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000a624:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000a634:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000a644:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000a654:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000a664:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000a674:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000a684:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    8000a694:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    8000a6a4:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    8000a6b4:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    8000a6c4:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    8000a6d4:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    8000a6e4:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    8000a6f4:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    8000a704:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    8000a714:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    8000a724:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    8000be40:	00078467 00000000 00000000 00000000     g...............
	...
