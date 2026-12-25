# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r5-work-uka5m6/evidence/r5/deterministic/round1wt_1/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000098:	0b018193          	addi	gp,gp,176
    8000009c:	0181b007          	fld	ft0,24(gp)
    800000a0:	0001b083          	ld	ra,0(gp)
    800000a4:	0081b103          	ld	sp,8(gp)
    800000a8:	0101b183          	ld	gp,16(gp)
    800000ac:	424001ef          	jal	gp,800004d0 <tohost-0x3b30>
    800000b0:	6494                	ld	a3,8(s1)
    800000b2:	2a2e                	fld	fs4,200(sp)
    800000b4:	7dd1                	lui	s11,0xffff4
    800000b6:	cf523af3          	csrrc	s5,0xcf5,tp
    800000ba:	d318                	sw	a4,32(a4)
    800000bc:	14ac                	addi	a1,sp,616
    800000be:	9106                	add	sp,sp,ra
    800000c0:	ad25                	j	800006f8 <tohost-0x3908>
    800000c2:	ca9793bf 6c08efb1 	.insn	8, 0x6c08efb1ca9793bf
    800000ca:	7e4d                	lui	t3,0xffff3
    800000cc:	717f                	.insn	2, 0x717f
    800000ce:	0168                	addi	a0,sp,140
	...
    800004d0:	0000a0b7          	lui	ra,0xa
    800004d4:	78808093          	addi	ra,ra,1928 # a788 <tohost-0x7fff9878>
    800004d8:	01e0f0b3          	and	ra,ra,t5
    800004dc:	01e1f1b3          	and	gp,gp,t5
    800004e0:	0011c0b3          	xor	ra,gp,ra
    800004e4:	0000a137          	lui	sp,0xa
    800004e8:	78c10113          	addi	sp,sp,1932 # a78c <tohost-0x7fff9874>
    800004ec:	d401c463          	bltz	gp,7ffffa34 <tohost-0x45cc>
    800004f0:	00008023          	sb	zero,0(ra)
    800004f4:	01e17133          	and	sp,sp,t5
    800004f8:	01e1f1b3          	and	gp,gp,t5
    800004fc:	0021c133          	xor	sp,gp,sp
    80000500:	00400093          	li	ra,4
    80000504:	00209073          	fsrm	ra
    80000508:	00012007          	flw	ft0,0(sp)
    8000050c:	0211b033          	mulhu	zero,gp,ra
    80000510:	800080b7          	lui	ra,0x80008
    80000514:	022161bb          	remw	gp,sp,sp
    80000518:	2b808093          	addi	ra,ra,696 # ffffffff800082b8 <fromhost+0xffffffff000040c0>
    8000051c:	01e0f0b3          	and	ra,ra,t5
    80000520:	01e1f1b3          	and	gp,gp,t5
    80000524:	0011c0b3          	xor	ra,gp,ra
    80000528:	8000d137          	lui	sp,0x8000d
    8000052c:	0000b003          	ld	zero,0(ra)
    80000530:	4a910113          	addi	sp,sp,1193 # ffffffff8000d4a9 <fromhost+0xffffffff000092b1>
    80000534:	fcb47037          	lui	zero,0xfcb47
    80000538:	0200d1b3          	divu	gp,ra,zero
    8000053c:	e20000d3          	fmv.x.d	ra,ft0
    80000540:	0200c033          	div	zero,ra,zero
    80000544:	02000193          	li	gp,32
    80000548:	00319073          	fscsr	gp
    8000054c:	01e17133          	and	sp,sp,t5
    80000550:	01e0f0b3          	and	ra,ra,t5
    80000554:	0020c133          	xor	sp,ra,sp
    80000558:	000020b7          	lui	ra,0x2
    8000055c:	ce31cb63          	blt	gp,gp,7ffffa52 <tohost-0x45ae>
    80000560:	00010003          	lb	zero,0(sp)
    80000564:	da908093          	addi	ra,ra,-599 # 1da9 <tohost-0x80002257>
    80000568:	01e0f0b3          	and	ra,ra,t5
    8000056c:	01e17133          	and	sp,sp,t5
    80000570:	001140b3          	xor	ra,sp,ra
    80000574:	80004137          	lui	sp,0x80004
    80000578:	66810113          	addi	sp,sp,1640 # ffffffff80004668 <fromhost+0xffffffff00000470>
    8000057c:	00008067          	ret
	...
    80001c60:	00018067          	jr	gp
	...
    80003020:	000060b7          	lui	ra,0x6
    80003024:	46e07013          	andi	zero,zero,1134
    80003028:	403181b3          	sub	gp,gp,gp
    8000302c:	a0a08093          	addi	ra,ra,-1526 # 5a0a <tohost-0x7fffe5f6>
    80003030:	01e0f0b3          	and	ra,ra,t5
    80003034:	01e17133          	and	sp,sp,t5
    80003038:	001140b3          	xor	ra,sp,ra
    8000303c:	00000013          	nop
    80003040:	00000013          	nop
    80003044:	00308023          	sb	gp,0(ra)
    80003048:	000011b7          	lui	gp,0x1
    8000304c:	7c20c1e3          	blt	ra,sp,8000400e <tohost+0xe>
    80003050:	b7818193          	addi	gp,gp,-1160 # b78 <tohost-0x80003488>
    80003054:	01e1f1b3          	and	gp,gp,t5
    80003058:	01e17133          	and	sp,sp,t5
    8000305c:	003141b3          	xor	gp,sp,gp
    80003060:	11d0811b          	addiw	sp,ra,285
    80003064:	0001b003          	ld	zero,0(gp)
    80003068:	300ea073          	csrs	mstatus,t4
    8000306c:	00000137          	lui	sp,0x0
    80003070:	d231b053          	fcvt.d.lu	ft0,gp,rup
    80003074:	00610113          	addi	sp,sp,6 # 6 <tohost-0x80003ffa>
    80003078:	01e17133          	and	sp,sp,t5
    8000307c:	01e0f0b3          	and	ra,ra,t5
    80003080:	0020c133          	xor	sp,ra,sp
    80003084:	000001b7          	lui	gp,0x0
    80003088:	00218193          	addi	gp,gp,2 # 2 <tohost-0x80003ffe>
    8000308c:	00012007          	flw	ft0,0(sp)
    80003090:	01e1f1b3          	and	gp,gp,t5
    80003094:	01e0f0b3          	and	ra,ra,t5
    80003098:	0030c1b3          	xor	gp,ra,gp
    8000309c:	800060b7          	lui	ra,0x80006
    800030a0:	0021a023          	sw	sp,0(gp)
    800030a4:	d5e08093          	addi	ra,ra,-674 # ffffffff80005d5e <fromhost+0xffffffff00001b66>
    800030a8:	00006133          	or	sp,zero,zero
    800030ac:	01e0f0b3          	and	ra,ra,t5
    800030b0:	01e17133          	and	sp,sp,t5
    800030b4:	001140b3          	xor	ra,sp,ra
    800030b8:	02013133          	mulhu	sp,sp,zero
    800030bc:	80004137          	lui	sp,0x80004
    800030c0:	0000d183          	lhu	gp,0(ra)
    800030c4:	0211b033          	mulhu	zero,gp,ra
    800030c8:	04000093          	li	ra,64
    800030cc:	00309073          	fscsr	ra
    800030d0:	a0000053          	fle.s	zero,ft0,ft0
    800030d4:	800040b7          	lui	ra,0x80004
    800030d8:	6e808093          	addi	ra,ra,1768 # ffffffff800046e8 <fromhost+0xffffffff000004f0>
    800030dc:	c0303053          	fcvt.lu.s	zero,ft0,rup
    800030e0:	0a007053          	fsub.d	ft0,ft0,ft0
    800030e4:	0201f03b          	remuw	zero,gp,zero
    800030e8:	11620197          	auipc	gp,0x11620
    800030ec:	6ea10113          	addi	sp,sp,1770 # ffffffff800046ea <fromhost+0xffffffff000004f2>
    800030f0:	d0302053          	fcvt.s.lu	ft0,zero,rdn
    800030f4:	08000193          	li	gp,128
    800030f8:	00319073          	fscsr	gp
    800030fc:	01e17133          	and	sp,sp,t5
    80003100:	01e1f1b3          	and	gp,gp,t5
    80003104:	0021c133          	xor	sp,gp,sp
    80003108:	e831cf63          	blt	gp,gp,800027a6 <tohost-0x185a>
    8000310c:	00311023          	sh	gp,0(sp)
    80003110:	80009137          	lui	sp,0x80009
    80003114:	4231e1e3          	bltu	gp,gp,80003d36 <tohost-0x2ca>
    80003118:	00000043          	fmadd.s	ft0,ft0,ft0,ft0,rne
    8000311c:	01e0f0b3          	and	ra,ra,t5
    80003120:	01e1f1b3          	and	gp,gp,t5
    80003124:	0011c0b3          	xor	ra,gp,ra
    80003128:	17c10113          	addi	sp,sp,380 # ffffffff8000917c <fromhost+0xffffffff00004f84>
    8000312c:	01e17133          	and	sp,sp,t5
    80003130:	01e1f1b3          	and	gp,gp,t5
    80003134:	0021c133          	xor	sp,gp,sp
    80003138:	00000013          	nop
    8000313c:	00000013          	nop
    80003140:	00012007          	flw	ft0,0(sp)
    80003144:	0000b023          	sd	zero,0(ra)
    80003148:	002111bb          	sllw	gp,sp,sp
    8000314c:	7fffc137          	lui	sp,0x7fffc
    80003150:	4011d1b3          	sra	gp,gp,ra
    80003154:	99110113          	addi	sp,sp,-1647 # 7fffb991 <tohost-0x866f>
    80003158:	01e17133          	and	sp,sp,t5
    8000315c:	01e1f1b3          	and	gp,gp,t5
    80003160:	0021c133          	xor	sp,gp,sp
    80003164:	00000013          	nop
    80003168:	00000013          	nop
    8000316c:	00015083          	lhu	ra,0(sp)
    80003170:	021141b3          	div	gp,sp,ra
    80003174:	4000503b          	sraw	zero,zero,zero
    80003178:	02212133          	mulhsu	sp,sp,sp
    8000317c:	80004137          	lui	sp,0x80004
    80003180:	66810113          	addi	sp,sp,1640 # ffffffff80004668 <fromhost+0xffffffff00000470>
    80003184:	01e17133          	and	sp,sp,t5
    80003188:	01e0f0b3          	and	ra,ra,t5
    8000318c:	0020c133          	xor	sp,ra,sp
    80003190:	0200d033          	divu	zero,ra,zero
    80003194:	00012007          	flw	ft0,0(sp)
    80003198:	7fff60b7          	lui	ra,0x7fff6
    8000319c:	020151bb          	divuw	gp,sp,zero
    800031a0:	08000113          	li	sp,128
    800031a4:	00311073          	fscsr	sp
    800031a8:	80004137          	lui	sp,0x80004
    800031ac:	5ef08093          	addi	ra,ra,1519 # 7fff65ef <tohost-0xda11>
    800031b0:	6e31d863          	bge	gp,gp,800038a0 <tohost-0x760>
	...
    800038a0:	01e0f0b3          	and	ra,ra,t5
    800038a4:	01e1f1b3          	and	gp,gp,t5
    800038a8:	0011c0b3          	xor	ra,gp,ra
    800038ac:	00000013          	nop
    800038b0:	00000013          	nop
    800038b4:	00008067          	ret
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    800065dc:	0b8a0808 6e0db39f e6f52570 c24b1e3a     .......np%..:.K.
    800065ec:	16066223 71974557 56e79b45 00000000     #b..WE.qE..V....
	...
    800082e0:	0200c0bb 00100113 00211073 0210403b     ........s.!.;@..
    800082f0:	01e1f1b3 01e0f0b3 0030c1b3 10208d63     ..........0.c. .
    80008300:	0001a083 0201a033 0000c137 aa810113     ....3...7.......
    80008310:	01e17133 01e1f1b3 0021c133 800031b7     3q......3.!..1..
    80008320:	02018193 300eb073 01e1f1b3 01e0f0b3     ....s..0........
    80008330:	0030c1b3 00010067 00000000 00000000     ..0.g...........
	...
    80009a10:	1400ece3 a2000053 60c10113 400181bb     ....S......`...@
    80009a20:	06000193 00319073 01e17133 01e1f1b3     ....s.1.3q......
    80009a30:	0021c133 00000013 00000013 00012183     3.!..........!..
    80009a40:	800070b7 02000133 3cc08093 01e0f0b3     .p..3......<....
    80009a50:	01e17133 001140b3 00000013 00000013     3q...@..........
    80009a60:	00009183 f2010053 023100b3 00018133     ....S.....1.3...
    80009a70:	0220a033 800041b7 66b18193 02011033     3. ..A.....f3...
    80009a80:	01e1f1b3 01e0f0b3 0030c1b3 00000013     ..........0.....
    80009a90:	00000013 00218023 0010a033 02105a63     ....#.!.3...cZ..
	...
    80009ad0:	ffffaf17 530f0f13 0ff0000f 001f3423     .......S....#4..
    80009ae0:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    80009af0:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    80009b00:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    80009b10:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    80009b20:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    80009b30:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    80009b40:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    80009b50:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    80009b60:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    80009b70:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    80009b80:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    80009b90:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    80009ba0:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    80009bb0:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    80009bc0:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    80009bd0:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    80009be0:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    80009bf0:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    80009c00:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    80009c10:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    8000c900:	0210e0b3 5610e3e3 c03030d3 6431c463     .......V.00.c.1d
    8000c910:	00c0d19b 01e17133 01e0f0b3 0020c133     ....3q......3. .
    8000c920:	00000013 00000013 00012083 22002053     ......... ..S ."
    8000c930:	8810c0e3 80004137 78306ee3 8000d1b7     ....7A...n0x....
    8000c940:	66810113 b800c363 cb018193 01e17133     ...fc.......3q..
    8000c950:	01e0f0b3 0020c133 c600c0e3 01e1f1b3     ....3. .........
    8000c960:	01e0f0b3 0030c1b3 00015083 00005137     ......0..P..7Q..
    8000c970:	34009073 60009263 00018083 e5010113     s..4c..`........
    8000c980:	01e17133 01e1f1b3 0021c133 7fff61b7     3q......3.!..a..
    8000c990:	93718193 00010067 00000000 00000000     ..q.g...........
	...
