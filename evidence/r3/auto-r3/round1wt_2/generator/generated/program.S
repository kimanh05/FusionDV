# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r3-3qAcnc/release/runs/auto-r3/round1wt_2/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f002b3          	add	t0,zero,t6
    80000098:	0c028293          	addi	t0,t0,192
    8000009c:	0282b007          	fld	ft0,40(t0)
    800000a0:	0302b087          	fld	ft1,48(t0)
    800000a4:	0002b083          	ld	ra,0(t0)
    800000a8:	0082b103          	ld	sp,8(t0)
    800000ac:	0102b183          	ld	gp,16(t0)
    800000b0:	0182b203          	ld	tp,24(t0)
    800000b4:	0202b283          	ld	t0,32(t0)
    800000b8:	209010ef          	jal	80001ac0 <tohost-0x2540>
    800000bc:	0000                	unimp
    800000be:	0000                	unimp
    800000c0:	746fedf3          	csrrsi	s11,0x746,31
    800000c4:	ceafc30b          	.insn	4, 0xceafc30b
    800000c8:	a38d                	j	8000062a <tohost-0x39d6>
    800000ca:	fb7e                	sd	t6,432(sp)
    800000cc:	0f92                	slli	t6,t6,0x4
    800000ce:	e374                	sd	a3,192(a4)
    800000d0:	731f 315f 6b7b      	.insn	6, 0x6b7b315f731f
    800000d6:	8ec9                	or	a3,a3,a0
    800000d8:	3bd0                	fld	fa2,176(a5)
    800000da:	e47e                	sd	t6,8(sp)
    800000dc:	2011                	.insn	2, 0x2011
    800000de:	5d50                	lw	a2,60(a0)
    800000e0:	b31f 8cd1 ac73      	.insn	6, 0xac738cd1b31f
    800000e6:	925e                	add	tp,tp,s7
	...
    800000f0:	a84c                	fsd	fa1,144(s0)
    800000f2:	40a8                	lw	a0,64(s1)
    800000f4:	5771                	li	a4,-4
    800000f6:	a6de                	fsd	fs7,328(sp)
	...
    80001ac0:	cc52ece3          	bltu	t0,t0,80001798 <tohost-0x2868>
    80001ac4:	c0201053          	fcvt.l.s	zero,ft0,rtz
    80001ac8:	d031b0d3          	fcvt.s.lu	ft1,gp,rup
    80001acc:	7b7e2237          	lui	tp,0x7b7e2
    80001ad0:	0222d033          	divu	zero,t0,sp
    80001ad4:	11320213          	addi	tp,tp,275 # 7b7e2113 <tohost-0x4821eed>
    80001ad8:	22100053          	fsgnj.d	ft0,ft0,ft1
    80001adc:	0a0080d3          	fsub.d	ft1,ft1,ft0,rne
    80001ae0:	3a30cbe3          	blt	ra,gp,80002696 <tohost-0x196a>
    80001ae4:	01e27233          	and	tp,tp,t5
    80001ae8:	01e17133          	and	sp,sp,t5
    80001aec:	00414233          	xor	tp,sp,tp
    80001af0:	0210c0bb          	divw	ra,ra,ra
    80001af4:	800081b7          	lui	gp,0x80008
    80001af8:	29b18193          	addi	gp,gp,667 # ffffffff8000829b <fromhost+0xffffffff000040a3>
    80001afc:	00021083          	lh	ra,0(tp) # 0 <tohost-0x80004000>
    80001b00:	e2001153          	fclass.d	sp,ft0
    80001b04:	01e1f1b3          	and	gp,gp,t5
    80001b08:	01e0f0b3          	and	ra,ra,t5
    80001b0c:	0030c1b3          	xor	gp,ra,gp
    80001b10:	00000013          	nop
    80001b14:	00000013          	nop
    80001b18:	00218023          	sb	sp,0(gp)
    80001b1c:	a00011d3          	flt.s	gp,ft0,ft0
    80001b20:	e6101863          	bne	zero,ra,80001190 <tohost-0x2e70>
    80001b24:	0cd130b7          	lui	ra,0xcd13
    80001b28:	18708093          	addi	ra,ra,391 # cd13187 <tohost-0x732f0e79>
    80001b2c:	0200404b          	fnmsub.d	ft0,ft0,ft0,ft0,rmm
    80001b30:	01e0f0b3          	and	ra,ra,t5
    80001b34:	01e2f2b3          	and	t0,t0,t5
    80001b38:	0012c0b3          	xor	ra,t0,ra
    80001b3c:	00000013          	nop
    80001b40:	00000013          	nop
    80001b44:	0000b007          	fld	ft0,0(ra)
    80001b48:	80003137          	lui	sp,0x80003
    80001b4c:	f8804093          	xori	ra,zero,-120
    80001b50:	101000d3          	fmul.s	ft1,ft0,ft1,rne
    80001b54:	0001f233          	and	tp,gp,zero
    80001b58:	0f010113          	addi	sp,sp,240 # ffffffff800030f0 <fromhost+0xfffffffeffffeef8>
    80001b5c:	01e17133          	and	sp,sp,t5
    80001b60:	01e27233          	and	tp,tp,t5
    80001b64:	00224133          	xor	sp,tp,sp
    80001b68:	00000013          	nop
    80001b6c:	00000013          	nop
    80001b70:	00010067          	jr	sp
	...
    80001ca0:	00002f17          	auipc	t5,0x2
    80001ca4:	360f0f13          	addi	t5,t5,864 # 80004000 <tohost>
    80001ca8:	0ff0000f          	fence
    80001cac:	001f3423          	sd	ra,8(t5)
    80001cb0:	0ff0000f          	fence
    80001cb4:	002f3823          	sd	sp,16(t5)
    80001cb8:	0ff0000f          	fence
    80001cbc:	003f3c23          	sd	gp,24(t5)
    80001cc0:	0ff0000f          	fence
    80001cc4:	024f3023          	sd	tp,32(t5)
    80001cc8:	0ff0000f          	fence
    80001ccc:	025f3423          	sd	t0,40(t5)
    80001cd0:	0ff0000f          	fence
    80001cd4:	026f3823          	sd	t1,48(t5)
    80001cd8:	0ff0000f          	fence
    80001cdc:	027f3c23          	sd	t2,56(t5)
    80001ce0:	0ff0000f          	fence
    80001ce4:	048f3023          	sd	s0,64(t5)
    80001ce8:	0ff0000f          	fence
    80001cec:	049f3423          	sd	s1,72(t5)
    80001cf0:	0ff0000f          	fence
    80001cf4:	04af3823          	sd	a0,80(t5)
    80001cf8:	0ff0000f          	fence
    80001cfc:	04bf3c23          	sd	a1,88(t5)
    80001d00:	0ff0000f          	fence
    80001d04:	06cf3023          	sd	a2,96(t5)
    80001d08:	0ff0000f          	fence
    80001d0c:	06df3423          	sd	a3,104(t5)
    80001d10:	0ff0000f          	fence
    80001d14:	06ef3823          	sd	a4,112(t5)
    80001d18:	0ff0000f          	fence
    80001d1c:	06ff3c23          	sd	a5,120(t5)
    80001d20:	0ff0000f          	fence
    80001d24:	090f3023          	sd	a6,128(t5)
    80001d28:	0ff0000f          	fence
    80001d2c:	091f3423          	sd	a7,136(t5)
    80001d30:	0ff0000f          	fence
    80001d34:	092f3823          	sd	s2,144(t5)
    80001d38:	0ff0000f          	fence
    80001d3c:	093f3c23          	sd	s3,152(t5)
    80001d40:	0ff0000f          	fence
    80001d44:	0b4f3023          	sd	s4,160(t5)
    80001d48:	0ff0000f          	fence
    80001d4c:	0b5f3423          	sd	s5,168(t5)
    80001d50:	0ff0000f          	fence
    80001d54:	0b6f3823          	sd	s6,176(t5)
    80001d58:	0ff0000f          	fence
    80001d5c:	0b7f3c23          	sd	s7,184(t5)
    80001d60:	0ff0000f          	fence
    80001d64:	0d8f3023          	sd	s8,192(t5)
    80001d68:	0ff0000f          	fence
    80001d6c:	0c0f3427          	fsd	ft0,200(t5)
    80001d70:	0ff0000f          	fence
    80001d74:	0c1f3827          	fsd	ft1,208(t5)
    80001d78:	0ff0000f          	fence
    80001d7c:	0c2f3c27          	fsd	ft2,216(t5)
    80001d80:	0ff0000f          	fence
    80001d84:	0e3f3027          	fsd	ft3,224(t5)
    80001d88:	0ff0000f          	fence
    80001d8c:	0e4f3427          	fsd	ft4,232(t5)
    80001d90:	0ff0000f          	fence
    80001d94:	0e5f3827          	fsd	ft5,240(t5)
    80001d98:	0ff0000f          	fence
    80001d9c:	0e6f3c27          	fsd	ft6,248(t5)
    80001da0:	0ff0000f          	fence
    80001da4:	107f3027          	fsd	ft7,256(t5)
    80001da8:	0ff0000f          	fence
    80001dac:	108f3427          	fsd	fs0,264(t5)
    80001db0:	0ff0000f          	fence
    80001db4:	109f3827          	fsd	fs1,272(t5)
    80001db8:	0ff0000f          	fence
    80001dbc:	10af3c27          	fsd	fa0,280(t5)
    80001dc0:	0ff0000f          	fence
    80001dc4:	12bf3027          	fsd	fa1,288(t5)
    80001dc8:	0ff0000f          	fence
    80001dcc:	12cf3427          	fsd	fa2,296(t5)
    80001dd0:	0ff0000f          	fence
    80001dd4:	12df3827          	fsd	fa3,304(t5)
    80001dd8:	0ff0000f          	fence
    80001ddc:	00100293          	li	t0,1
    80001de0:	005f3023          	sd	t0,0(t5)
    80001de4:	0ff0000f          	fence
    80001de8:	0000006f          	j	80001de8 <tohost-0x2218>
    80001dec:	00000013          	nop
	...
    800030f0:	800090b7          	lui	ra,0x80009
    800030f4:	a4c08093          	addi	ra,ra,-1460 # ffffffff80008a4c <fromhost+0xffffffff00004854>
    800030f8:	0250513b          	divuw	sp,zero,t0
    800030fc:	01e0f0b3          	and	ra,ra,t5
    80003100:	01e27233          	and	tp,tp,t5
    80003104:	001240b3          	xor	ra,tp,ra
    80003108:	00000013          	nop
    8000310c:	00000013          	nop
    80003110:	0050a023          	sw	t0,0(ra)
    80003114:	800080b7          	lui	ra,0x80008
    80003118:	6f008093          	addi	ra,ra,1776 # ffffffff800086f0 <fromhost+0xffffffff000044f8>
    8000311c:	23107013          	andi	zero,zero,561
    80003120:	2a001053          	fmax.d	ft0,ft0,ft0
    80003124:	c200f2d3          	fcvt.w.d	t0,ft1
    80003128:	01e0f0b3          	and	ra,ra,t5
    8000312c:	01e1f1b3          	and	gp,gp,t5
    80003130:	0011c0b3          	xor	ra,gp,ra
    80003134:	0000b237          	lui	tp,0xb
    80003138:	58420213          	addi	tp,tp,1412 # b584 <tohost-0x7fff8a7c>
    8000313c:	d021c0d3          	fcvt.s.l	ft1,gp,rmm
    80003140:	00008167          	jalr	sp,ra
	...
    80003570:	000012b7          	lui	t0,0x1
    80003574:	66028293          	addi	t0,t0,1632 # 1660 <tohost-0x800029a0>
    80003578:	01e2f2b3          	and	t0,t0,t5
    8000357c:	01e0f0b3          	and	ra,ra,t5
    80003580:	0050c2b3          	xor	t0,ra,t0
    80003584:	00000013          	nop
    80003588:	00000013          	nop
    8000358c:	0002a203          	lw	tp,0(t0)
    80003590:	d02240d3          	fcvt.s.l	ft1,tp,rmm
    80003594:	c0204253          	fcvt.l.s	tp,ft0,rmm
    80003598:	000012b7          	lui	t0,0x1
    8000359c:	66228293          	addi	t0,t0,1634 # 1662 <tohost-0x8000299e>
    800035a0:	02003233          	mulhu	tp,zero,zero
    800035a4:	01e2f2b3          	and	t0,t0,t5
    800035a8:	01e0f0b3          	and	ra,ra,t5
    800035ac:	0050c2b3          	xor	t0,ra,t0
    800035b0:	020270bb          	remuw	ra,tp,zero
    800035b4:	8000f1b7          	lui	gp,0x8000f
    800035b8:	0002d083          	lhu	ra,0(t0)
    800035bc:	020040c3          	fmadd.d	ft1,ft0,ft0,ft0,rmm
    800035c0:	c0302153          	fcvt.lu.s	sp,ft0,rdn
    800035c4:	0010103b          	sllw	zero,zero,ra
    800035c8:	d2111053          	.insn	4, 0xd2111053
    800035cc:	564265e3          	bltu	tp,tp,80004336 <fromhost+0x13e>
    800035d0:	02114133          	div	sp,sp,ra
    800035d4:	0222503b          	divuw	zero,tp,sp
    800035d8:	d1818193          	addi	gp,gp,-744 # ffffffff8000ed18 <fromhost+0xffffffff0000ab20>
    800035dc:	0a10c0cb          	fnmsub.d	ft1,ft1,ft1,ft1,rmm
    800035e0:	01e1f1b3          	and	gp,gp,t5
    800035e4:	01e27233          	and	tp,tp,t5
    800035e8:	003241b3          	xor	gp,tp,gp
    800035ec:	000090b7          	lui	ra,0x9
    800035f0:	00028033          	add	zero,t0,zero
    800035f4:	0001b003          	ld	zero,0(gp)
    800035f8:	6ea08093          	addi	ra,ra,1770 # 96ea <tohost-0x7fffa916>
    800035fc:	01e0f0b3          	and	ra,ra,t5
    80003600:	01e2f2b3          	and	t0,t0,t5
    80003604:	0012c0b3          	xor	ra,t0,ra
    80003608:	512a8137          	lui	sp,0x512a8
    8000360c:	0e31c163          	blt	gp,gp,800036ee <tohost-0x912>
    80003610:	12004053          	fmul.d	ft0,ft0,ft0,rmm
    80003614:	a242efe3          	bltu	t0,tp,80003052 <tohost-0xfae>
    80003618:	00008067          	ret
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    800084c0:	8031e0b7 0081121b 80008093 01e0f0b3     ..1.............
    800084d0:	01e27233 001240b3 c02021d3 80317137     3r...@...! .7q1.
    800084e0:	000082e7 00000000 00000000 00000000     ................
	...
    800086f0:	01e27233 01e17133 00414233 785050ef     3r..3q..3BA..PPx
	...
    80009c00:	17010113 d2029053 4011d033 025012b3     ....S...3..@..P.
    80009c10:	01e17133 01e27233 00224133 00000013     3q..3r..3A".....
    80009c20:	00000013 000100e7 00000000 00000000     ................
	...
    8000b8e8:	60e97427 c5abb3ec 10a7b8c3 718ba468     't.`........h..q
    8000b8f8:	c7015fe2 00000000 00000000 00000000     ._..............
	...
    8000e680:	000202e7 00000000 00000000 00000000     ................
	...
