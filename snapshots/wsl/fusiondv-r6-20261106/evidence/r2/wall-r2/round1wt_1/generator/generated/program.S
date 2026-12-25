# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/wall-r2/round1wt_1/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f001b3          	add	gp,zero,t6
    80000098:	0c018193          	addi	gp,gp,192
    8000009c:	0181b007          	fld	ft0,24(gp)
    800000a0:	0201b087          	fld	ft1,32(gp)
    800000a4:	0281b107          	fld	ft2,40(gp)
    800000a8:	0301b187          	fld	ft3,48(gp)
    800000ac:	0001b083          	ld	ra,0(gp)
    800000b0:	0081b103          	ld	sp,8(gp)
    800000b4:	0101b183          	ld	gp,16(gp)
    800000b8:	1780f06f          	j	8000f230 <fromhost+0xb038>
    800000bc:	0000                	unimp
    800000be:	0000                	unimp
    800000c0:	d91f 9a13 582f      	.insn	6, 0x582f9a13d91f
    800000c6:	26cd                	addiw	a3,a3,19
    800000c8:	89c81807          	.insn	4, 0x89c81807
    800000cc:	070f215b          	.insn	4, 0x070f215b
    800000d0:	05b9                	addi	a1,a1,14
    800000d2:	868ade1b          	.insn	4, 0x868ade1b
    800000d6:	535664d7          	.insn	4, 0x535664d7
    800000da:	ac81                	j	8000032a <tohost-0x3cd6>
    800000dc:	059f b2a7 0fab      	.insn	6, 0x0fabb2a7059f
    800000e2:	b278                	fsd	fa4,224(a2)
    800000e4:	670e                	ld	a4,192(sp)
    800000e6:	d38a                	sw	sp,228(sp)
    800000e8:	05ba                	slli	a1,a1,0xe
    800000ea:	abd2974b          	fnmsub.d	fa4,ft5,ft9,fs5,rtz
    800000ee:	68f9a73b          	.insn	4, 0x68f9a73b
    800000f2:	a2ce                	fsd	fs3,320(sp)
    800000f4:	6da1                	lui	s11,0x8
    800000f6:	2fea                	fld	ft11,152(sp)
	...
    80001be0:	5c205063          	blez	sp,800021a0 <tohost-0x1e60>
    80001be4:	2601ee63          	bltu	gp,zero,80001e60 <tohost-0x21a0>
    80001be8:	0231a1b3          	mulhsu	gp,gp,gp
    80001bec:	8000b0b7          	lui	ra,0x8000b
    80001bf0:	3f808093          	addi	ra,ra,1016 # ffffffff8000b3f8 <fromhost+0xffffffff00007200>
    80001bf4:	eda1f013          	andi	zero,gp,-294
    80001bf8:	01e0f0b3          	and	ra,ra,t5
    80001bfc:	01e1f1b3          	and	gp,gp,t5
    80001c00:	0011c0b3          	xor	ra,gp,ra
    80001c04:	00000013          	nop
    80001c08:	00000013          	nop
    80001c0c:	0000b103          	ld	sp,0(ra)
    80001c10:	8000b0b7          	lui	ra,0x8000b
    80001c14:	11e04013          	xori	zero,zero,286
    80001c18:	002051b3          	srl	gp,zero,sp
    80001c1c:	1a00a1c3          	fmadd.d	ft3,ft1,ft0,ft3,rdn
    80001c20:	4001803b          	subw	zero,gp,zero
    80001c24:	0231003b          	mulw	zero,sp,gp
    80001c28:	f3a12193          	slti	gp,sp,-198
    80001c2c:	3ff08093          	addi	ra,ra,1023 # ffffffff8000b3ff <fromhost+0xffffffff00007207>
    80001c30:	0021113b          	sllw	sp,sp,sp
    80001c34:	02317033          	remu	zero,sp,gp
    80001c38:	0231d03b          	divuw	zero,gp,gp
    80001c3c:	01e0f0b3          	and	ra,ra,t5
    80001c40:	01e1f1b3          	and	gp,gp,t5
    80001c44:	0011c0b3          	xor	ra,gp,ra
    80001c48:	00000013          	nop
    80001c4c:	00000013          	nop
    80001c50:	00008003          	lb	zero,0(ra)
    80001c54:	001101bb          	addw	gp,sp,ra
    80001c58:	6a4881b7          	lui	gp,0x6a488
    80001c5c:	1aab8137          	lui	sp,0x1aab8
    80001c60:	020030b3          	mulhu	ra,zero,zero
    80001c64:	021010b3          	mulh	ra,zero,ra
    80001c68:	101074e3          	bgeu	zero,ra,80002570 <tohost-0x1a90>
	...
    80002184:	2b5d                	addiw	s6,s6,23
    80002186:	612d                	addi	sp,sp,224
    80002188:	5e4a                	lw	t3,176(sp)
    8000218a:	2784                	fld	fs1,8(a5)
    8000218c:	4cb9                	li	s9,14
    8000218e:	c0d84163          	blt	a6,a3,80001590 <tohost-0x2a70>
    80002192:	679cc2b3          	.insn	4, 0x679cc2b3
    80002196:	76668bb3          	.insn	4, 0x76668bb3
    8000219a:	16b8                	addi	a4,sp,872
    8000219c:	1594                	addi	a3,sp,736
    8000219e:	1d64                	addi	s1,sp,700
    800021a0:	a7ea                	fsd	fs10,456(sp)
    800021a2:	daa6                	sw	s1,116(sp)
    800021a4:	0759                	addi	a4,a4,22
    800021a6:	f76d                	bnez	a4,80002190 <tohost-0x1e70>
    800021a8:	4e01                	li	t3,0
    800021aa:	88f0                	.insn	2, 0x88f0
    800021ac:	37e5                	addiw	a5,a5,-7
    800021ae:	730c                	ld	a1,32(a4)
    800021b0:	dbe5                	beqz	a5,800021a0 <tohost-0x1e60>
    800021b2:	a345                	j	80002752 <tohost-0x18ae>
	...
    80002570:	4810fae3          	bgeu	ra,ra,80003204 <tohost-0xdfc>
	...
    80003204:	00001f17          	auipc	t5,0x1
    80003208:	dfcf0f13          	addi	t5,t5,-516 # 80004000 <tohost>
    8000320c:	0ff0000f          	fence
    80003210:	001f3423          	sd	ra,8(t5)
    80003214:	0ff0000f          	fence
    80003218:	002f3823          	sd	sp,16(t5)
    8000321c:	0ff0000f          	fence
    80003220:	003f3c23          	sd	gp,24(t5)
    80003224:	0ff0000f          	fence
    80003228:	024f3023          	sd	tp,32(t5)
    8000322c:	0ff0000f          	fence
    80003230:	025f3423          	sd	t0,40(t5)
    80003234:	0ff0000f          	fence
    80003238:	026f3823          	sd	t1,48(t5)
    8000323c:	0ff0000f          	fence
    80003240:	027f3c23          	sd	t2,56(t5)
    80003244:	0ff0000f          	fence
    80003248:	048f3023          	sd	s0,64(t5)
    8000324c:	0ff0000f          	fence
    80003250:	049f3423          	sd	s1,72(t5)
    80003254:	0ff0000f          	fence
    80003258:	04af3823          	sd	a0,80(t5)
    8000325c:	0ff0000f          	fence
    80003260:	04bf3c23          	sd	a1,88(t5)
    80003264:	0ff0000f          	fence
    80003268:	06cf3023          	sd	a2,96(t5)
    8000326c:	0ff0000f          	fence
    80003270:	06df3423          	sd	a3,104(t5)
    80003274:	0ff0000f          	fence
    80003278:	06ef3823          	sd	a4,112(t5)
    8000327c:	0ff0000f          	fence
    80003280:	06ff3c23          	sd	a5,120(t5)
    80003284:	0ff0000f          	fence
    80003288:	090f3023          	sd	a6,128(t5)
    8000328c:	0ff0000f          	fence
    80003290:	091f3423          	sd	a7,136(t5)
    80003294:	0ff0000f          	fence
    80003298:	092f3823          	sd	s2,144(t5)
    8000329c:	0ff0000f          	fence
    800032a0:	093f3c23          	sd	s3,152(t5)
    800032a4:	0ff0000f          	fence
    800032a8:	0b4f3023          	sd	s4,160(t5)
    800032ac:	0ff0000f          	fence
    800032b0:	0b5f3423          	sd	s5,168(t5)
    800032b4:	0ff0000f          	fence
    800032b8:	0b6f3823          	sd	s6,176(t5)
    800032bc:	0ff0000f          	fence
    800032c0:	0b7f3c23          	sd	s7,184(t5)
    800032c4:	0ff0000f          	fence
    800032c8:	0d8f3023          	sd	s8,192(t5)
    800032cc:	0ff0000f          	fence
    800032d0:	0c0f3427          	fsd	ft0,200(t5)
    800032d4:	0ff0000f          	fence
    800032d8:	0c1f3827          	fsd	ft1,208(t5)
    800032dc:	0ff0000f          	fence
    800032e0:	0c2f3c27          	fsd	ft2,216(t5)
    800032e4:	0ff0000f          	fence
    800032e8:	0e3f3027          	fsd	ft3,224(t5)
    800032ec:	0ff0000f          	fence
    800032f0:	0e4f3427          	fsd	ft4,232(t5)
    800032f4:	0ff0000f          	fence
    800032f8:	0e5f3827          	fsd	ft5,240(t5)
    800032fc:	0ff0000f          	fence
    80003300:	0e6f3c27          	fsd	ft6,248(t5)
    80003304:	0ff0000f          	fence
    80003308:	107f3027          	fsd	ft7,256(t5)
    8000330c:	0ff0000f          	fence
    80003310:	108f3427          	fsd	fs0,264(t5)
    80003314:	0ff0000f          	fence
    80003318:	109f3827          	fsd	fs1,272(t5)
    8000331c:	0ff0000f          	fence
    80003320:	10af3c27          	fsd	fa0,280(t5)
    80003324:	0ff0000f          	fence
    80003328:	12bf3027          	fsd	fa1,288(t5)
    8000332c:	0ff0000f          	fence
    80003330:	12cf3427          	fsd	fa2,296(t5)
    80003334:	0ff0000f          	fence
    80003338:	12df3827          	fsd	fa3,304(t5)
    8000333c:	0ff0000f          	fence
    80003340:	00100293          	li	t0,1
    80003344:	005f3023          	sd	t0,0(t5)
    80003348:	0ff0000f          	fence
    8000334c:	0000006f          	j	8000334c <tohost-0xcb4>
    80003350:	00000013          	nop
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    8000edd0:	403180b3 01a0919b 300ea073 0210b033     ..1@....s..03...
    8000ede0:	be110113 74104de3 00100193 00219073     .....M.t....s.!.
    8000edf0:	01e17133 01e1f1b3 0021c133 00000013     3q......3.!.....
    8000ee00:	00000013 000100e7 00000000 00000000     ................
	...
    8000f230:	023020b3 28009053 8000b1b7 54211763     . 0.S..(....c.!T
    8000f240:	4c209863 00000000 00000000 00000000     c. L............
	...
    8000f710:	300eb073 2600c863 46214f63 3ff18193     s..0c..&cO!F...?
    8000f720:	ca109063 01e1f1b3 01e0f0b3 0030c1b3     c.............0.
    8000f730:	3c015863 00000000 00000000 00000000     cX.<............
	...
    8000fa30:	80002137 0200f03b 300ea073 300eb073     7!..;...s..0s..0
    8000fa40:	41d0d093 b810d663 00000000 00000000     ...Ac...........
	...
    8000fb00:	00118023 41b1d09b 7fff5137 7831ebe3     #......A7Q....1x
    8000fb10:	0200c1bb c0c10113 01e17133 01e0f0b3     ........3q......
    8000fb20:	0020c133 00000013 00000013 00012023     3. .........# ..
    8000fb30:	440162e3 ee01fee3 00000000 00000000     .b.D............
	...
