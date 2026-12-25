# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-wt-release-4qqTXT/evidence/live-wt-verified/round1wt_2/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00b33          	add	s6,zero,t6
    80000098:	130b0b13          	addi	s6,s6,304
    8000009c:	0b0b3007          	fld	ft0,176(s6)
    800000a0:	0b8b3087          	fld	ft1,184(s6)
    800000a4:	0c0b3107          	fld	ft2,192(s6)
    800000a8:	0c8b3187          	fld	ft3,200(s6)
    800000ac:	0d0b3207          	fld	ft4,208(s6)
    800000b0:	0d8b3287          	fld	ft5,216(s6)
    800000b4:	0e0b3307          	fld	ft6,224(s6)
    800000b8:	0e8b3387          	fld	ft7,232(s6)
    800000bc:	0f0b3407          	fld	fs0,240(s6)
    800000c0:	0f8b3487          	fld	fs1,248(s6)
    800000c4:	100b3507          	fld	fa0,256(s6)
    800000c8:	108b3587          	fld	fa1,264(s6)
    800000cc:	110b3607          	fld	fa2,272(s6)
    800000d0:	000b3083          	ld	ra,0(s6)
    800000d4:	008b3103          	ld	sp,8(s6)
    800000d8:	010b3183          	ld	gp,16(s6)
    800000dc:	018b3203          	ld	tp,24(s6)
    800000e0:	020b3283          	ld	t0,32(s6)
    800000e4:	028b3303          	ld	t1,40(s6)
    800000e8:	030b3383          	ld	t2,48(s6)
    800000ec:	038b3403          	ld	s0,56(s6)
    800000f0:	040b3483          	ld	s1,64(s6)
    800000f4:	048b3503          	ld	a0,72(s6)
    800000f8:	050b3583          	ld	a1,80(s6)
    800000fc:	058b3603          	ld	a2,88(s6)
    80000100:	060b3683          	ld	a3,96(s6)
    80000104:	068b3703          	ld	a4,104(s6)
    80000108:	070b3783          	ld	a5,112(s6)
    8000010c:	078b3803          	ld	a6,120(s6)
    80000110:	080b3883          	ld	a7,128(s6)
    80000114:	088b3903          	ld	s2,136(s6)
    80000118:	090b3983          	ld	s3,144(s6)
    8000011c:	098b3a03          	ld	s4,152(s6)
    80000120:	0a0b3a83          	ld	s5,160(s6)
    80000124:	0a8b3b03          	ld	s6,168(s6)
    80000128:	3b8033ef          	jal	t2,800034e0 <tohost-0xb20>
    8000012c:	0000                	unimp
    8000012e:	0000                	unimp
    80000130:	f714aa63          	.insn	4, 0xf714aa63
    80000134:	ee4e                	sd	s3,280(sp)
    80000136:	b575                	j	7fffffe2 <tohost-0x401e>
    80000138:	26076693          	ori	a3,a4,608
    8000013c:	437a                	lw	t1,156(sp)
    8000013e:	c1df 828a f051      	.insn	6, 0xf051828ac1df
    80000144:	afca                	fsd	fs2,472(sp)
    80000146:	ce0c                	sw	a1,24(a2)
    80000148:	6b8e                	ld	s7,192(sp)
    8000014a:	8f16                	mv	t5,t0
    8000014c:	5ed2                	lw	t4,52(sp)
    8000014e:	e015                	bnez	s0,80000172 <tohost-0x3e8e>
    80000150:	8200                	.insn	2, 0x8200
    80000152:	233a                	fld	ft6,392(sp)
    80000154:	95efd2e3          	bge	t6,t5,7ffffa98 <tohost-0x4568>
    80000158:	9bc1                	andi	a5,a5,-16
    8000015a:	2ae4                	fld	fs1,208(a3)
    8000015c:	6e8e                	ld	t4,192(sp)
    8000015e:	813d                	srli	a0,a0,0xf
    80000160:	2eb8                	fld	fa4,88(a3)
    80000162:	aeac                	fsd	fa1,88(a3)
    80000164:	f3da                	sd	s6,480(sp)
    80000166:	d542                	sw	a6,168(sp)
    80000168:	8952                	mv	s2,s4
    8000016a:	f3c5                	bnez	a5,8000010a <tohost-0x3ef6>
    8000016c:	bd37467b          	.insn	4, 0xbd37467b
    80000170:	bb4d8d8b          	.insn	4, 0xbb4d8d8b
    80000174:	7520                	ld	s0,104(a0)
    80000176:	ffaa                	sd	a0,504(sp)
    80000178:	645f a6f0 b93f      	.insn	6, 0xb93fa6f0645f
    8000017e:	b7574783          	lbu	a5,-1163(a4)
    80000182:	6d42                	ld	s10,16(sp)
    80000184:	9bfe                	add	s7,s7,t6
    80000186:	bee00eaf          	.insn	4, 0xbee00eaf
    8000018a:	e5aa2c8f          	.insn	4, 0xe5aa2c8f
    8000018e:	5ee1                	li	t4,-8
    80000190:	bdc8                	fsd	fa0,184(a1)
    80000192:	45d6c12b          	.insn	4, 0x45d6c12b
    80000196:	61b8abbf 5c56f99f 	.insn	8, 0x5c56f99f61b8abbf
    8000019e:	bd5a                	fsd	fs6,184(sp)
	...
    800001a8:	92bd                	srli	a3,a3,0x2f
    800001aa:	ce3e                	sw	a5,28(sp)
    800001ac:	8338                	.insn	2, 0x8338
    800001ae:	7c5c                	ld	a5,184(s0)
    800001b0:	b950                	fsd	fa2,176(a0)
    800001b2:	34c0                	fld	fs0,168(s1)
    800001b4:	d931                	beqz	a0,80000108 <tohost-0x3ef8>
    800001b6:	48e2                	lw	a7,24(sp)
    800001b8:	7ca2                	ld	s9,40(sp)
    800001ba:	d33c                	sw	a5,96(a4)
    800001bc:	71de                	ld	gp,496(sp)
    800001be:	e4f1                	bnez	s1,8000028a <tohost-0x3d76>
    800001c0:	f3cff4a7          	.insn	4, 0xf3cff4a7
    800001c4:	0500                	addi	s0,sp,640
    800001c6:	7e4e                	ld	t3,240(sp)
    800001c8:	6ebd                	lui	t4,0xf
    800001ca:	ef1a                	sd	t1,408(sp)
    800001cc:	f251                	bnez	a2,80000150 <tohost-0x3eb0>
    800001ce:	23eaf577          	.insn	4, 0x23eaf577
    800001d2:	6cb2                	ld	s9,264(sp)
    800001d4:	e39f e635 ae09      	.insn	6, 0xae09e635e39f
    800001da:	5805                	li	a6,-31
    800001dc:	e343ff93          	andi	t6,t2,-460
    800001e0:	7772                	ld	a4,312(sp)
    800001e2:	d21a                	sw	t1,36(sp)
    800001e4:	489f 8756 67f8      	.insn	6, 0x67f88756489f
    800001ea:	2cac                	fld	fa1,88(s1)
    800001ec:	f709                	bnez	a4,800000f6 <tohost-0x3f0a>
    800001ee:	c0a4                	sw	s1,64(s1)
    800001f0:	62a5                	lui	t0,0x9
    800001f2:	5c0d                	li	s8,-29
    800001f4:	8ee2                	mv	t4,s8
    800001f6:	2a4aa067          	.insn	4, 0x2a4aa067
    800001fa:	947a                	add	s0,s0,t5
    800001fc:	847e                	mv	s0,t6
    800001fe:	2cd1                	addiw	s9,s9,20
    80000200:	89a8                	.insn	2, 0x89a8
    80000202:	f346                	sd	a7,416(sp)
    80000204:	03c2                	slli	t2,t2,0x10
    80000206:	30d2                	fld	ft1,304(sp)
    80000208:	da62                	sw	s8,52(sp)
    8000020a:	f3b0                	sd	a2,96(a5)
    8000020c:	a100                	fsd	fs0,0(a0)
    8000020e:	f46c0abb          	.insn	4, 0xf46c0abb
    80000212:	0550                	addi	a2,sp,644
    80000214:	c464                	sw	s1,76(s0)
    80000216:	e3465b37          	lui	s6,0xe3465
    8000021a:	5746                	lw	a4,112(sp)
    8000021c:	bacdbd27          	fsd	fa2,-1094(s11)
    80000220:	a7bc                	fsd	fa5,72(a5)
    80000222:	de0c                	sw	a1,56(a2)
    80000224:	38c8                	fld	fa0,176(s1)
    80000226:	f642                	sd	a6,296(sp)
    80000228:	0afb8c07          	.insn	4, 0x0afb8c07
    8000022c:	1c7ea79b          	.insn	4, 0x1c7ea79b
    80000230:	d2c9                	beqz	a3,800001b2 <tohost-0x3e4e>
    80000232:	c051                	beqz	s0,800002b6 <tohost-0x3d4a>
    80000234:	3e92                	fld	ft9,288(sp)
    80000236:	f8cd                	bnez	s1,800001e8 <tohost-0x3e18>
    80000238:	24a9                	addiw	s1,s1,10
    8000023a:	cc2f84cf          	.insn	4, 0xcc2f84cf
    8000023e:	a324                	fsd	fs1,64(a4)
    80000240:	4f78                	lw	a4,92(a4)
    80000242:	1348                	addi	a0,sp,420
    80000244:	ba2c                	fsd	fa1,112(a2)
    80000246:	69d6                	ld	s3,336(sp)
	...
    800032a0:	02f2e33b          	remw	t1,t0,a5
    800032a4:	016451b3          	srl	gp,s0,s6
    800032a8:	01e3f3b3          	and	t2,t2,t5
    800032ac:	01e1f1b3          	and	gp,gp,t5
    800032b0:	0071c3b3          	xor	t2,gp,t2
    800032b4:	00000013          	nop
    800032b8:	00000013          	nop
    800032bc:	00038a67          	jalr	s4,t2
	...
    800034e0:	bdf913b7          	lui	t2,0xbdf91
    800034e4:	4ef5c3e3          	blt	a1,a5,800041ca <tohost+0x1ca>
    800034e8:	ebb4b313          	sltiu	t1,s1,-325
    800034ec:	288203d3          	fmin.s	ft7,ft4,fs0
    800034f0:	28649653          	fmax.s	fa2,fs1,ft6
    800034f4:	48438393          	addi	t2,t2,1156 # ffffffffbdf91484 <fromhost+0xffffffff3df8d28c>
    800034f8:	d0387153          	fcvt.s.lu	ft2,a6
    800034fc:	0344833b          	mulw	t1,s1,s4
    80003500:	028461bb          	remw	gp,s0,s0
    80003504:	0187d013          	srli	zero,a5,0x18
    80003508:	c00291d3          	fcvt.w.s	gp,ft5,rtz
    8000350c:	48c302e3          	beq	t1,a2,80004190 <tohost+0x190>
    80003510:	28c011d3          	fmax.s	ft3,ft0,fa2
    80003514:	c0238353          	fcvt.l.s	t1,ft7,rne
    80003518:	00636033          	or	zero,t1,t1
    8000351c:	020301bb          	mulw	gp,t1,zero
    80003520:	c031a053          	fcvt.lu.s	zero,ft3,rdn
    80003524:	8435c1e3          	blt	a1,gp,80002d66 <tohost-0x129a>
    80003528:	a2329353          	flt.d	t1,ft5,ft3
    8000352c:	300ea073          	csrs	mstatus,t4
    80003530:	d02181d3          	fcvt.s.l	ft3,gp,rne
    80003534:	d60a76e3          	bgeu	s4,zero,800032a0 <tohost-0xd60>
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    800097b0:	d33bb881 36d5d067 362d46f5 47a54560     ..;.g..6.F-6`E.G
    800097c0:	7f5faf5f 0067c854 3592b9db 00000000     _._.T.g....5....
	...
    8000bc50:	36e378e3 00000000 00000000 00000000     .x.6............
	...
    8000c4d0:	02e713b3 01e37333 01ea7a33 006a4333     ....3s..3z..3Cj.
    8000c4e0:	d1c3ea37 498a0a13 300ea073 300eb073     7......Is..0s..0
    8000c4f0:	a943e137 000303e7 00000000 00000000     7.C.............
	...
    8000c7c0:	8000f337 cdd30313 00e3e3b3 027523b3     7............#u.
    8000c7d0:	020733b3 034a4a3b ceaa4ce3 00000000     .3..;JJ..L......
	...
    8000ecdc:	ffff5f17 324f0f13 0ff0000f 001f3423     ._....O2....#4..
    8000ecec:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000ecfc:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000ed0c:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000ed1c:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000ed2c:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000ed3c:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000ed4c:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000ed5c:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000ed6c:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000ed7c:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    8000ed8c:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    8000ed9c:	0ff0000f 0d8f3023 0ff0000f 300e9073     ....#0......s..0
    8000edac:	0c0f3427 0ff0000f 0c1f3827 0ff0000f     '4......'8......
    8000edbc:	0c2f3c27 0ff0000f 0e3f3027 0ff0000f     '</.....'0?.....
    8000edcc:	0e4f3427 0ff0000f 0e5f3827 0ff0000f     '4O.....'8_.....
    8000eddc:	0e6f3c27 0ff0000f 107f3027 0ff0000f     '<o.....'0......
    8000edec:	108f3427 0ff0000f 109f3827 0ff0000f     '4......'8......
    8000edfc:	10af3c27 0ff0000f 12bf3027 0ff0000f     '<......'0......
    8000ee0c:	12cf3427 0ff0000f 12df3827 0ff0000f     '4......'8......
    8000ee1c:	00100293 005f3023 0ff0000f 0000006f     ....#0_.....o...
    8000ee2c:	00000013 00000000 00000000 00000000     ................
	...
    8000f3e0:	103273c3 3e6a4f63 e967f8e3 0230053b     .s2.cOj>..g.;.0.
    8000f3f0:	02636a33 0021c2d3 02850a3b 300eb073     3jc...!.;...s..0
    8000f400:	02a5073b 02e173bb bdf93a37 0233053b     ;....s..7:..;.3.
    8000f410:	6ae567e3 023573bb 892a0a13 e4a9ece3     .g.j.s5...*.....
    8000f420:	02a0033b 01ea7a33 01e1f1b3 0141ca33     ;...3z......3.A.
    8000f430:	00000013 00000013 000a1303 f4aa4663     ............cF..
    8000f440:	7c7a6ee3 0bf70513 918f3537 02e3573b     .nz|....75..;W..
    8000f450:	4c91a713 f343f4e3 45050513 01e57533     ...L..C....E3u..
    8000f460:	01e3f3b3 00a3c533 0263f3bb 00050367     ....3.....c.g...
	...
    8000f640:	0340403b 02403033 c0358053 f00183d3     ;@@.30@.S.5.....
    8000f650:	d90018e3 00000000 00000000 00000000     ................
	...
