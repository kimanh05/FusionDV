# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/auto-r2/round1wt_4/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f004b3          	add	s1,zero,t6
    80000098:	0d848493          	addi	s1,s1,216
    8000009c:	0484b007          	fld	ft0,72(s1)
    800000a0:	0504b087          	fld	ft1,80(s1)
    800000a4:	0584b107          	fld	ft2,88(s1)
    800000a8:	0604b187          	fld	ft3,96(s1)
    800000ac:	0004b083          	ld	ra,0(s1)
    800000b0:	0084b103          	ld	sp,8(s1)
    800000b4:	0104b183          	ld	gp,16(s1)
    800000b8:	0184b203          	ld	tp,24(s1)
    800000bc:	0204b283          	ld	t0,32(s1)
    800000c0:	0284b303          	ld	t1,40(s1)
    800000c4:	0304b383          	ld	t2,48(s1)
    800000c8:	0384b403          	ld	s0,56(s1)
    800000cc:	0404b483          	ld	s1,64(s1)
    800000d0:	171072ef          	jal	t0,80007a40 <fromhost+0x3848>
    800000d4:	0000                	unimp
    800000d6:	0000                	unimp
    800000d8:	5d1d                	li	s10,-25
    800000da:	bbde7447          	fmsub.d	fs0,ft8,ft9,fs7
    800000de:	0d4a                	slli	s10,s10,0x12
    800000e0:	7bd7b513          	sltiu	a0,a5,1981
    800000e4:	7864                	ld	s1,240(s0)
    800000e6:	61ad8b87          	.insn	4, 0x61ad8b87
    800000ea:	c056895b          	.insn	4, 0xc056895b
    800000ee:	be61                	j	7ffffc86 <tohost-0x437a>
    800000f0:	7d61                	lui	s10,0xffff8
    800000f2:	cc54e323          	.insn	4, 0xcc54e323
    800000f6:	bdf5                	j	7ffffff2 <tohost-0x400e>
    800000f8:	923496f7          	.insn	4, 0x923496f7
    800000fc:	3ae09e7b          	.insn	4, 0x3ae09e7b
    80000100:	f4a6                	sd	s1,104(sp)
    80000102:	432d                	li	t1,11
    80000104:	7eed                	lui	t4,0xffffb
    80000106:	d218                	sw	a4,32(a2)
    80000108:	1ac0725b          	.insn	4, 0x1ac0725b
    8000010c:	c984                	sw	s1,16(a1)
    8000010e:	d9e1                	beqz	a1,800000de <tohost-0x3f22>
    80000110:	f9aa5433          	.insn	4, 0xf9aa5433
    80000114:	805a                	c.mv	zero,s6
    80000116:	728e                	ld	t0,224(sp)
    80000118:	bc71                	j	7ffffbb4 <tohost-0x444c>
    8000011a:	429e                	lw	t0,196(sp)
    8000011c:	9a00                	.insn	2, 0x9a00
    8000011e:	fcfe                	sd	t6,120(sp)
	...
    80000128:	fac1                	bnez	a3,800000b8 <tohost-0x3f48>
    8000012a:	9d8c85c7          	.insn	4, 0x9d8c85c7
    8000012e:	060a                	slli	a2,a2,0x2
    80000130:	7302dd33          	.insn	4, 0x7302dd33
    80000134:	8e65                	and	a2,a2,s1
    80000136:	15dc                	addi	a5,sp,740
    80000138:	cf28                	sw	a0,88(a4)
    8000013a:	c5c34ee3          	blt	t1,t3,7ffffd96 <tohost-0x426a>
    8000013e:	9428                	.insn	2, 0x9428
	...
    80001448:	00003f17          	auipc	t5,0x3
    8000144c:	bb8f0f13          	addi	t5,t5,-1096 # 80004000 <tohost>
    80001450:	0ff0000f          	fence
    80001454:	001f3423          	sd	ra,8(t5)
    80001458:	0ff0000f          	fence
    8000145c:	002f3823          	sd	sp,16(t5)
    80001460:	0ff0000f          	fence
    80001464:	003f3c23          	sd	gp,24(t5)
    80001468:	0ff0000f          	fence
    8000146c:	024f3023          	sd	tp,32(t5)
    80001470:	0ff0000f          	fence
    80001474:	025f3423          	sd	t0,40(t5)
    80001478:	0ff0000f          	fence
    8000147c:	026f3823          	sd	t1,48(t5)
    80001480:	0ff0000f          	fence
    80001484:	027f3c23          	sd	t2,56(t5)
    80001488:	0ff0000f          	fence
    8000148c:	048f3023          	sd	s0,64(t5)
    80001490:	0ff0000f          	fence
    80001494:	049f3423          	sd	s1,72(t5)
    80001498:	0ff0000f          	fence
    8000149c:	04af3823          	sd	a0,80(t5)
    800014a0:	0ff0000f          	fence
    800014a4:	04bf3c23          	sd	a1,88(t5)
    800014a8:	0ff0000f          	fence
    800014ac:	06cf3023          	sd	a2,96(t5)
    800014b0:	0ff0000f          	fence
    800014b4:	06df3423          	sd	a3,104(t5)
    800014b8:	0ff0000f          	fence
    800014bc:	06ef3823          	sd	a4,112(t5)
    800014c0:	0ff0000f          	fence
    800014c4:	06ff3c23          	sd	a5,120(t5)
    800014c8:	0ff0000f          	fence
    800014cc:	090f3023          	sd	a6,128(t5)
    800014d0:	0ff0000f          	fence
    800014d4:	091f3423          	sd	a7,136(t5)
    800014d8:	0ff0000f          	fence
    800014dc:	092f3823          	sd	s2,144(t5)
    800014e0:	0ff0000f          	fence
    800014e4:	093f3c23          	sd	s3,152(t5)
    800014e8:	0ff0000f          	fence
    800014ec:	0b4f3023          	sd	s4,160(t5)
    800014f0:	0ff0000f          	fence
    800014f4:	0b5f3423          	sd	s5,168(t5)
    800014f8:	0ff0000f          	fence
    800014fc:	0b6f3823          	sd	s6,176(t5)
    80001500:	0ff0000f          	fence
    80001504:	0b7f3c23          	sd	s7,184(t5)
    80001508:	0ff0000f          	fence
    8000150c:	0d8f3023          	sd	s8,192(t5)
    80001510:	0ff0000f          	fence
    80001514:	300e9073          	csrw	mstatus,t4
    80001518:	0c0f3427          	fsd	ft0,200(t5)
    8000151c:	0ff0000f          	fence
    80001520:	0c1f3827          	fsd	ft1,208(t5)
    80001524:	0ff0000f          	fence
    80001528:	0c2f3c27          	fsd	ft2,216(t5)
    8000152c:	0ff0000f          	fence
    80001530:	0e3f3027          	fsd	ft3,224(t5)
    80001534:	0ff0000f          	fence
    80001538:	0e4f3427          	fsd	ft4,232(t5)
    8000153c:	0ff0000f          	fence
    80001540:	0e5f3827          	fsd	ft5,240(t5)
    80001544:	0ff0000f          	fence
    80001548:	0e6f3c27          	fsd	ft6,248(t5)
    8000154c:	0ff0000f          	fence
    80001550:	107f3027          	fsd	ft7,256(t5)
    80001554:	0ff0000f          	fence
    80001558:	108f3427          	fsd	fs0,264(t5)
    8000155c:	0ff0000f          	fence
    80001560:	109f3827          	fsd	fs1,272(t5)
    80001564:	0ff0000f          	fence
    80001568:	10af3c27          	fsd	fa0,280(t5)
    8000156c:	0ff0000f          	fence
    80001570:	12bf3027          	fsd	fa1,288(t5)
    80001574:	0ff0000f          	fence
    80001578:	12cf3427          	fsd	fa2,296(t5)
    8000157c:	0ff0000f          	fence
    80001580:	12df3827          	fsd	fa3,304(t5)
    80001584:	0ff0000f          	fence
    80001588:	00100293          	li	t0,1
    8000158c:	005f3023          	sd	t0,0(t5)
    80001590:	0ff0000f          	fence
    80001594:	0000006f          	j	80001594 <tohost-0x2a6c>
    80001598:	00000013          	nop
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80006490:	02000493 00349073 02938333 00009333     ....s.4.3...3...
    800064a0:	00738033 ba03e163 020493b3 300eb073     3.s.c.......s..0
    800064b0:	01e17133 01e1f1b3 0021c133 00000013     3q......3.!.....
    800064c0:	00000013 000103e7 00000000 00000000     ................
	...
    80006c30:	300ea073 0281c3b3 c22191d3 d031b1d3     s..0......!...1.
    80006c40:	0234f4bb c020a3d3 c23144d3 849292e3     ..4... ..D1.....
	...
    80007a40:	a21121d3 0262403b f20000d3 80001137     .!..;@b.....7...
    80007a50:	7e306463 1a010147 c01013d3 92319b63     cd0~G.......c.1.
    80007a60:	d211c053 020400bb 44810113 0c01e7e3     S..........D....
    80007a70:	00100193 00219073 1a00a043 9a10c963     ....s.!.C...c...
    80007a80:	8e728ee3 18312147 0212843b 0283f3bb     ..r.G!1.;.......
    80007a90:	804260e3 000084bb c0219453 9e04e2e3     .`B.....S.!.....
    80007aa0:	300eb073 a684f5e3 0271e033 02143433     s..0....3.q.34..
    80007ab0:	98506063 00000000 00000000 00000000     c`P.............
	...
    8000d630:	9d4443a0 90caeb8c 3eabcf48 c449da25     .CD.....H..>%.I.
    8000d640:	f82eb6d4 a5673f3a d196110b dc3a6075     ....:?g.....u`:.
    8000d650:	9c22aa67 9e48175b 058343c4 2ae5f252     g.".[.H..C..R..*
    8000d660:	de509327 c51edfe8 00000000 00000000     '.P.............
	...
