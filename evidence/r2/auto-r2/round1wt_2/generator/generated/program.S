# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/auto-r2/round1wt_2/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00233          	add	tp,zero,t6
    80000098:	0c820213          	addi	tp,tp,200 # c8 <tohost-0x80003f38>
    8000009c:	02023007          	fld	ft0,32(tp) # 20 <tohost-0x80003fe0>
    800000a0:	02823087          	fld	ft1,40(tp) # 28 <tohost-0x80003fd8>
    800000a4:	03023107          	fld	ft2,48(tp) # 30 <tohost-0x80003fd0>
    800000a8:	03823187          	fld	ft3,56(tp) # 38 <tohost-0x80003fc8>
    800000ac:	04023207          	fld	ft4,64(tp) # 40 <tohost-0x80003fc0>
    800000b0:	00023083          	ld	ra,0(tp) # 0 <tohost-0x80004000>
    800000b4:	00823103          	ld	sp,8(tp) # 8 <tohost-0x80003ff8>
    800000b8:	01023183          	ld	gp,16(tp) # 10 <tohost-0x80003ff0>
    800000bc:	01823203          	ld	tp,24(tp) # 18 <tohost-0x80003fe8>
    800000c0:	1a00426f          	jal	tp,80004260 <fromhost+0x68>
    800000c4:	0000                	unimp
    800000c6:	0000                	unimp
    800000c8:	afee                	fsd	fs11,472(sp)
    800000ca:	30ea                	fld	ft1,184(sp)
    800000cc:	0a16                	slli	s4,s4,0x5
    800000ce:	6b08                	ld	a0,16(a4)
    800000d0:	c2fc                	sw	a5,68(a3)
    800000d2:	006591b3          	sll	gp,a1,t1
    800000d6:	3589ed8b          	.insn	4, 0x3589ed8b
    800000da:	3258                	fld	fa4,160(a2)
    800000dc:	72988d3b          	.insn	4, 0x72988d3b
    800000e0:	9128                	.insn	2, 0x9128
    800000e2:	b7b6                	fsd	fa3,488(sp)
    800000e4:	c844                	sw	s1,20(s0)
    800000e6:	2e69                	addiw	t3,t3,26
    800000e8:	5a00                	lw	s0,48(a2)
    800000ea:	5e15                	li	t3,-27
    800000ec:	9e7e                	add	t3,t3,t6
    800000ee:	80bb916b          	.insn	4, 0x80bb916b
    800000f2:	b288                	fsd	fa0,32(a3)
    800000f4:	2eaa                	fld	ft9,136(sp)
    800000f6:	b8a6428f          	.insn	4, 0xb8a6428f
    800000fa:	eb6639f7          	.insn	4, 0xeb6639f7
    800000fe:	6052                	.insn	2, 0x6052
    80000100:	b18616e7          	.insn	4, 0xb18616e7
    80000104:	1843dc17          	auipc	s8,0x1843d
    80000108:	450c9353          	.insn	4, 0x450c9353
    8000010c:	7548                	ld	a0,168(a0)
    8000010e:	00000377          	.insn	4, 0x0377
	...
    800029ee:	0000                	unimp
    800029f0:	01e17133          	and	sp,sp,t5
    800029f4:	01e0f0b3          	and	ra,ra,t5
    800029f8:	0020c133          	xor	sp,ra,sp
    800029fc:	0000c1b7          	lui	gp,0xc
    80002a00:	00013007          	fld	ft0,0(sp)
    80002a04:	1de18193          	addi	gp,gp,478 # c1de <tohost-0x7fff7e22>
    80002a08:	01e1f1b3          	and	gp,gp,t5
    80002a0c:	01e27233          	and	tp,tp,t5
    80002a10:	003241b3          	xor	gp,tp,gp
    80002a14:	63d0606f          	j	80009850 <fromhost+0x5658>
	...
    80002c78:	00001f17          	auipc	t5,0x1
    80002c7c:	388f0f13          	addi	t5,t5,904 # 80004000 <tohost>
    80002c80:	0ff0000f          	fence
    80002c84:	001f3423          	sd	ra,8(t5)
    80002c88:	0ff0000f          	fence
    80002c8c:	002f3823          	sd	sp,16(t5)
    80002c90:	0ff0000f          	fence
    80002c94:	003f3c23          	sd	gp,24(t5)
    80002c98:	0ff0000f          	fence
    80002c9c:	024f3023          	sd	tp,32(t5)
    80002ca0:	0ff0000f          	fence
    80002ca4:	025f3423          	sd	t0,40(t5)
    80002ca8:	0ff0000f          	fence
    80002cac:	026f3823          	sd	t1,48(t5)
    80002cb0:	0ff0000f          	fence
    80002cb4:	027f3c23          	sd	t2,56(t5)
    80002cb8:	0ff0000f          	fence
    80002cbc:	048f3023          	sd	s0,64(t5)
    80002cc0:	0ff0000f          	fence
    80002cc4:	049f3423          	sd	s1,72(t5)
    80002cc8:	0ff0000f          	fence
    80002ccc:	04af3823          	sd	a0,80(t5)
    80002cd0:	0ff0000f          	fence
    80002cd4:	04bf3c23          	sd	a1,88(t5)
    80002cd8:	0ff0000f          	fence
    80002cdc:	06cf3023          	sd	a2,96(t5)
    80002ce0:	0ff0000f          	fence
    80002ce4:	06df3423          	sd	a3,104(t5)
    80002ce8:	0ff0000f          	fence
    80002cec:	06ef3823          	sd	a4,112(t5)
    80002cf0:	0ff0000f          	fence
    80002cf4:	06ff3c23          	sd	a5,120(t5)
    80002cf8:	0ff0000f          	fence
    80002cfc:	090f3023          	sd	a6,128(t5)
    80002d00:	0ff0000f          	fence
    80002d04:	091f3423          	sd	a7,136(t5)
    80002d08:	0ff0000f          	fence
    80002d0c:	092f3823          	sd	s2,144(t5)
    80002d10:	0ff0000f          	fence
    80002d14:	093f3c23          	sd	s3,152(t5)
    80002d18:	0ff0000f          	fence
    80002d1c:	0b4f3023          	sd	s4,160(t5)
    80002d20:	0ff0000f          	fence
    80002d24:	0b5f3423          	sd	s5,168(t5)
    80002d28:	0ff0000f          	fence
    80002d2c:	0b6f3823          	sd	s6,176(t5)
    80002d30:	0ff0000f          	fence
    80002d34:	0b7f3c23          	sd	s7,184(t5)
    80002d38:	0ff0000f          	fence
    80002d3c:	0d8f3023          	sd	s8,192(t5)
    80002d40:	0ff0000f          	fence
    80002d44:	0c0f3427          	fsd	ft0,200(t5)
    80002d48:	0ff0000f          	fence
    80002d4c:	0c1f3827          	fsd	ft1,208(t5)
    80002d50:	0ff0000f          	fence
    80002d54:	0c2f3c27          	fsd	ft2,216(t5)
    80002d58:	0ff0000f          	fence
    80002d5c:	0e3f3027          	fsd	ft3,224(t5)
    80002d60:	0ff0000f          	fence
    80002d64:	0e4f3427          	fsd	ft4,232(t5)
    80002d68:	0ff0000f          	fence
    80002d6c:	0e5f3827          	fsd	ft5,240(t5)
    80002d70:	0ff0000f          	fence
    80002d74:	0e6f3c27          	fsd	ft6,248(t5)
    80002d78:	0ff0000f          	fence
    80002d7c:	107f3027          	fsd	ft7,256(t5)
    80002d80:	0ff0000f          	fence
    80002d84:	108f3427          	fsd	fs0,264(t5)
    80002d88:	0ff0000f          	fence
    80002d8c:	109f3827          	fsd	fs1,272(t5)
    80002d90:	0ff0000f          	fence
    80002d94:	10af3c27          	fsd	fa0,280(t5)
    80002d98:	0ff0000f          	fence
    80002d9c:	12bf3027          	fsd	fa1,288(t5)
    80002da0:	0ff0000f          	fence
    80002da4:	12cf3427          	fsd	fa2,296(t5)
    80002da8:	0ff0000f          	fence
    80002dac:	12df3827          	fsd	fa3,304(t5)
    80002db0:	0ff0000f          	fence
    80002db4:	00100293          	li	t0,1
    80002db8:	005f3023          	sd	t0,0(t5)
    80002dbc:	0ff0000f          	fence
    80002dc0:	0000006f          	j	80002dc0 <tohost-0x1240>
    80002dc4:	00000013          	nop
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80004260:	5d963237 7fff0137 81c02013 d0202053     72.]7.... ..S  .
    80004270:	27f10113 020251bb 01e17133 01e1f1b3     ...'.Q..3q......
    80004280:	0021c133 00000013 00000013 00010267     3.!.........g...
	...
    80009850:	80003137 c7810113 0200f23b 0001d203     71......;.......
    80009860:	01e17133 01e27233 00224133 00000013     3q..3r..3A".....
    80009870:	00000013 00010067 00000000 00000000     ....g...........
	...
    8000e310:	01e27233 01e0f0b3 0040c233 0211d1bb     3r......3.@.....
    8000e320:	00020067 00000000 00000000 00000000     g...............
	...
    8000eaac:	98fdabd8 bfb88546 93d80fbb 3c266247     ....F.......Gb&<
    8000eabc:	9f333831 dfba23ab 8e8a166d 060ed342     183..#..m...B...
    8000eacc:	4b20b214 c2ea95ad 18776bb7 00000000     .. K.....kw.....
	...
    8000f070:	d231b253 c2320253 01e17133 01e1f1b3     S.1.S.2.3q......
    8000f080:	0021c133 b0ea8237 00310023 61e20213     3.!.7...#.1....a
    8000f090:	0220413b b0ea4137 7c610113 a6005a63     ;A .7A....a|cZ..
	...
    8000f190:	00000137 00110113 221010d3 ed5ff26f     7.........."o._.
	...
    8000fd80:	001081bb 8000f237 000191b3 82820213     ....7...........
    8000fd90:	4011013b 14009073 0020513b 0220e03b     ;..@s...;Q .;. .
    8000fda0:	01e27233 01e17133 00414233 00000013     3r..3q..3BA.....
    8000fdb0:	00000013 00322027 b0eae137 48210113     ....' 2.7.....!H
    8000fdc0:	01e17133 01e0f0b3 0020c133 00000013     3q......3. .....
    8000fdd0:	00000013 00412027 8000f1b7 4042023b     ....' A.....;.B@
    8000fde0:	0210b133 82c18193 01e1f1b3 01e27233     3...........3r..
    8000fdf0:	003241b3 00000013 00000013 0001a087     .A2.............
    8000fe00:	c2012053 b0ea6237 0020d0bb e7e20213     S ..7b.... .....
    8000fe10:	01e27233 01e0f0b3 0040c233 c2224053     3r......3.@.S@".
    8000fe20:	00020167 00000000 00000000 00000000     g...............
	...
