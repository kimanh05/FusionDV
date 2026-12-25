# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/plateau-r2/round1wt_3/generator/generated/program.elf:     file format elf64-littleriscv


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
    800000b8:	0c893387          	fld	ft7,200(s2)
    800000bc:	00093083          	ld	ra,0(s2)
    800000c0:	00893103          	ld	sp,8(s2)
    800000c4:	01093183          	ld	gp,16(s2)
    800000c8:	01893203          	ld	tp,24(s2)
    800000cc:	02093283          	ld	t0,32(s2)
    800000d0:	02893303          	ld	t1,40(s2)
    800000d4:	03093383          	ld	t2,48(s2)
    800000d8:	03893403          	ld	s0,56(s2)
    800000dc:	04093483          	ld	s1,64(s2)
    800000e0:	04893503          	ld	a0,72(s2)
    800000e4:	05093583          	ld	a1,80(s2)
    800000e8:	05893603          	ld	a2,88(s2)
    800000ec:	06093683          	ld	a3,96(s2)
    800000f0:	06893703          	ld	a4,104(s2)
    800000f4:	07093783          	ld	a5,112(s2)
    800000f8:	07893803          	ld	a6,120(s2)
    800000fc:	08093883          	ld	a7,128(s2)
    80000100:	08893903          	ld	s2,136(s2)
    80000104:	32c0216f          	jal	sp,80002430 <tohost-0x1bd0>
    80000108:	f02a2ecb          	fnmsub.s	ft9,fs4,ft2,ft10,rdn
    8000010c:	d29aedc7          	fmsub.d	fs11,fs5,fs1,fs10,unknown
    80000110:	ff5d                	bnez	a4,800000ce <tohost-0x3f32>
    80000112:	2cd7fa6b          	.insn	4, 0x2cd7fa6b
    80000116:	97ba                	add	a5,a5,a4
    80000118:	d091                	beqz	s1,8000001c <tohost-0x3fe4>
    8000011a:	0955                	addi	s2,s2,21
    8000011c:	3d81                	addiw	s11,s11,-32
    8000011e:	3ee1                	addiw	t4,t4,-8 # 5ff8 <tohost-0x7fffe008>
    80000120:	6a69                	lui	s4,0x1a
    80000122:	1076                	c.slli	zero,0x3d
    80000124:	6d22                	ld	s10,8(sp)
    80000126:	d842                	sw	a6,48(sp)
    80000128:	8650                	.insn	2, 0x8650
    8000012a:	b28c                	fsd	fa1,32(a3)
    8000012c:	a051                	j	800001b0 <tohost-0x3e50>
    8000012e:	5868                	lw	a0,116(s0)
    80000130:	f5a0                	sd	s0,104(a1)
    80000132:	df2e                	sw	a1,188(sp)
    80000134:	73d1                	lui	t2,0xffff4
    80000136:	9db1                	addw	a1,a1,a2
    80000138:	adff 33da d72d 9326 	.insn	14, 0xaeda2be0e94b9326d72d33daadff
    80000140:	e94b 2be0 aeda 
    80000146:	965d                	srai	a2,a2,0x37
    80000148:	b5e4                	fsd	fs1,232(a1)
    8000014a:	a4bd                	j	800003b8 <tohost-0x3c48>
    8000014c:	537d                	li	t1,-1
    8000014e:	c8df e1b1 9b36      	.insn	6, 0x9b36e1b1c8df
    80000154:	449e                	lw	s1,196(sp)
    80000156:	79a0                	ld	s0,112(a1)
    80000158:	a6a1                	j	800004a0 <tohost-0x3b60>
    8000015a:	056d                	addi	a0,a0,27
    8000015c:	21df 1909 622e      	.insn	6, 0x622e190921df
    80000162:	afc6982b          	.insn	4, 0xafc6982b
    80000166:	a3bd                	j	800006d4 <tohost-0x392c>
    80000168:	67f1                	lui	a5,0x1c
    8000016a:	4df5d083          	lhu	ra,1247(a1)
    8000016e:	e612                	sd	tp,264(sp)
    80000170:	3e06                	fld	ft8,96(sp)
    80000172:	ab657aeb          	.insn	4, 0xab657aeb
    80000176:	616a                	ld	sp,152(sp)
    80000178:	cd6d                	beqz	a0,80000272 <tohost-0x3d8e>
    8000017a:	f0d5                	bnez	s1,8000011e <tohost-0x3ee2>
    8000017c:	0441                	addi	s0,s0,16
    8000017e:	25c5                	addiw	a1,a1,17
    80000180:	7b22                	ld	s6,40(sp)
    80000182:	f0ea81e3          	beq	s5,a4,80000084 <tohost-0x3f7c>
    80000186:	2f6a                	fld	ft10,152(sp)
    80000188:	4656                	lw	a2,84(sp)
    8000018a:	445d                	li	s0,23
    8000018c:	aca8                	fsd	fa0,88(s1)
    8000018e:	fa8a                	sd	sp,368(sp)
    80000190:	9c06                	add	s8,s8,ra
    80000192:	31b9                	addiw	gp,gp,-18
    80000194:	0d86                	slli	s11,s11,0x1
    80000196:	7db5                	lui	s11,0xfffed
	...
    800001a0:	81aa                	mv	gp,a0
    800001a2:	c0a0                	sw	s0,64(s1)
    800001a4:	fea6                	sd	s1,376(sp)
    800001a6:	621f ab6b 428a      	.insn	6, 0x428aab6b621f
    800001ac:	01d0                	addi	a2,sp,196
    800001ae:	4378                	lw	a4,68(a4)
    800001b0:	09ac                	addi	a1,sp,216
    800001b2:	a57e                	fsd	ft11,136(sp)
    800001b4:	504c                	lw	a1,36(s0)
    800001b6:	7925                	lui	s2,0xfffe9
    800001b8:	515c                	lw	a5,36(a0)
    800001ba:	8ede                	mv	t4,s7
    800001bc:	d678002b          	.insn	4, 0xd678002b
    800001c0:	8a06                	mv	s4,ra
    800001c2:	227f 7837 eddc 942b 	.insn	14, 0xb60c87acc693942beddc7837227f
    800001ca:	c693 87ac b60c 
    800001d0:	c8b2                	sw	a2,80(sp)
    800001d2:	3176                	fld	ft2,376(sp)
    800001d4:	e7be                	sd	a5,456(sp)
    800001d6:	5a84                	lw	s1,48(a3)
	...
    80000570:	c033f3d3          	fcvt.lu.s	t2,ft7
    80000574:	d023f253          	fcvt.s.l	ft4,t2
    80000578:	8000b7b7          	lui	a5,0x8000b
    8000057c:	1b078793          	addi	a5,a5,432 # ffffffff8000b1b0 <fromhost+0xffffffff00006fb8>
    80000580:	01e7f7b3          	and	a5,a5,t5
    80000584:	01e17133          	and	sp,sp,t5
    80000588:	00f147b3          	xor	a5,sp,a5
    8000058c:	00000013          	nop
    80000590:	00000013          	nop
    80000594:	0027b027          	fsd	ft2,0(a5)
    80000598:	8000d237          	lui	tp,0x8000d
    8000059c:	020167bb          	remw	a5,sp,zero
    800005a0:	00f3c133          	xor	sp,t2,a5
    800005a4:	cd820213          	addi	tp,tp,-808 # ffffffff8000ccd8 <fromhost+0xffffffff00008ae0>
    800005a8:	8000d7b7          	lui	a5,0x8000d
    800005ac:	e20213d3          	fclass.d	t2,ft4
    800005b0:	4183d41b          	sraiw	s0,t2,0x18
    800005b4:	6c8368e3          	bltu	t1,s0,80001484 <tohost-0x2b7c>
    800005b8:	4083513b          	sraw	sp,t1,s0
    800005bc:	0224043b          	mulw	s0,s0,sp
    800005c0:	8000b137          	lui	sp,0x8000b
    800005c4:	f9078793          	addi	a5,a5,-112 # ffffffff8000cf90 <fromhost+0xffffffff00008d98>
    800005c8:	6c0394e3          	bnez	t2,80001490 <tohost-0x2b70>
	...
    80001490:	d023b353          	fcvt.s.l	ft6,t2,rup
    80001494:	1b010113          	addi	sp,sp,432 # ffffffff8000b1b0 <fromhost+0xffffffff00006fb8>
    80001498:	01e27233          	and	tp,tp,t5
    8000149c:	01e3f3b3          	and	t2,t2,t5
    800014a0:	0043c233          	xor	tp,t2,tp
    800014a4:	3202334f          	fnmadd.d	ft6,ft4,ft0,ft6,rup
    800014a8:	01e17133          	and	sp,sp,t5
    800014ac:	01e47433          	and	s0,s0,t5
    800014b0:	00244133          	xor	sp,s0,sp
    800014b4:	00023187          	fld	ft3,0(tp) # 0 <tohost-0x80004000>
    800014b8:	01e7f7b3          	and	a5,a5,t5
    800014bc:	01e47433          	and	s0,s0,t5
    800014c0:	00f447b3          	xor	a5,s0,a5
    800014c4:	8000a3b7          	lui	t2,0x8000a
    800014c8:	00802233          	sgtz	tp,s0
    800014cc:	4004523b          	sraw	tp,s0,zero
    800014d0:	a7438393          	addi	t2,t2,-1420 # ffffffff80009a74 <fromhost+0xffffffff0000587c>
    800014d4:	00078067          	jr	a5
	...
    80002430:	92447ce3          	bgeu	s0,tp,80001d68 <tohost-0x2298>
    80002434:	c0203453          	fcvt.l.s	s0,ft0,rup
    80002438:	03000033          	mul	zero,zero,a6
    8000243c:	028047bb          	divw	a5,zero,s0
    80002440:	0253c23b          	divw	tp,t2,t0
    80002444:	1b362837          	lui	a6,0x1b362
    80002448:	00180813          	addi	a6,a6,1 # 1b362001 <tohost-0x64ca1fff>
    8000244c:	d0323053          	fcvt.s.lu	ft0,tp,rup
    80002450:	01e87833          	and	a6,a6,t5
    80002454:	01e57533          	and	a0,a0,t5
    80002458:	01054833          	xor	a6,a0,a6
    8000245c:	a2231253          	flt.d	tp,ft6,ft2
    80002460:	328c1237          	lui	tp,0x328c1
    80002464:	c033c153          	fcvt.lu.s	sp,ft7,rmm
    80002468:	00080367          	jalr	t1,a6
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80008b38:	a1defa0f 524b09b8 039aa73e d308e325     ......KR>...%...
    80008b48:	8e308c67 2df8cfc2 3baee0a7 00000000     g.0....-...;....
	...
    80009a74:	ffffaf17 58cf0f13 0ff0000f 001f3423     .......X....#4..
    80009a84:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    80009a94:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    80009aa4:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    80009ab4:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    80009ac4:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    80009ad4:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    80009ae4:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    80009af4:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    80009b04:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    80009b14:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    80009b24:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    80009b34:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    80009b44:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    80009b54:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    80009b64:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    80009b74:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    80009b84:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    80009b94:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    80009ba4:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    80009bb4:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    8000c1b0:	223071cb 0087f333 0267d43b d2372353     .q0"3...;.g.S#7.
    8000c1c0:	c0329153 d4020213 d237c153 01e27233     S.2.....S.7.3r..
    8000c1d0:	01e2f2b3 0042c233 8000b2b7 02212033     ....3.B.....3 !.
    8000c1e0:	0020141b 22638153 00026003 020273bb     .. .S.c".`...s..
    8000c1f0:	48b3dc63 d027c0d3 008793bb 0219523b     c..H..'.....;R..
    8000c200:	1b028293 01e2f2b3 01e7f7b3 0057c2b3     ..............W.
    8000c210:	8000b237 1b220213 01e27233 01e3f3b3     7.....".3r......
    8000c220:	0043c233 300eb073 00621023 72885263     3.C.s..0#.b.cR.r
	...
    8000c950:	0042a023 4007813b 0242003b 8000b537     #.B.;..@;.B.7...
    8000c960:	0244043b b8814f63 1b050513 020353bb     ;.D.cO.......S..
    8000c970:	01e57533 01e17133 00a14533 0000a337     3u..3q..3E..7...
    8000c980:	40d383bb 300ea073 00753023 3b027f63     ...@s..0#0u.c..;
    8000c990:	7ea30313 01e37333 01e27233 00624333     ...~3s..3r..3Cb.
    8000c9a0:	00000013 00000013 00033107 4081d3bb     .........1.....@
    8000c9b0:	367380e3 00000000 00000000 00000000     ..s6............
	...
    8000cf90:	00013187 02f4413b 02021793 01e3f3b3     .1..;A..........
    8000cfa0:	01e27233 007243b3 024787bb 9eec77b7     3r...Cr...G..w..
    8000cfb0:	41878793 126313d3 00038167 00000000     ...A..c.g.......
	...
    8000d510:	aca1079b 40438133 02446133 8000b7b7     ....3.C@3aD.....
    8000d520:	c200f053 c2034053 1b078793 01e7f7b3     S...S@..........
    8000d530:	01e17133 00f147b3 00000013 00000013     3q...G..........
    8000d540:	0007b387 82cf306f 00000000 00000000     ....o0..........
	...
