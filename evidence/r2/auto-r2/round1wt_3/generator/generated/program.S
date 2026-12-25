# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/auto-r2/round1wt_3/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000098:	0b828293          	addi	t0,t0,184
    8000009c:	0282b007          	fld	ft0,40(t0)
    800000a0:	0002b083          	ld	ra,0(t0)
    800000a4:	0082b103          	ld	sp,8(t0)
    800000a8:	0102b183          	ld	gp,16(t0)
    800000ac:	0182b203          	ld	tp,24(t0)
    800000b0:	0202b283          	ld	t0,32(t0)
    800000b4:	48c031ef          	jal	gp,80003540 <tohost-0xac0>
    800000b8:	b871a63f 9ee7d352 	.insn	8, 0x9ee7d352b871a63f
    800000c0:	7c24                	ld	s1,120(s0)
    800000c2:	6279                	lui	tp,0x1e
    800000c4:	2260                	fld	fs0,192(a2)
    800000c6:	c8ea                	sw	s10,80(sp)
    800000c8:	e528                	sd	a0,72(a0)
    800000ca:	b740                	fsd	fs0,168(a4)
    800000cc:	f345                	bnez	a4,8000006c <tohost-0x3f94>
    800000ce:	bf23174f          	.insn	4, 0xbf23174f
    800000d2:	0dac                	addi	a1,sp,728
    800000d4:	d568                	sw	a0,108(a0)
    800000d6:	3550                	fld	fa2,168(a0)
    800000d8:	9456                	add	s0,s0,s5
    800000da:	e154                	sd	a3,128(a0)
    800000dc:	6300                	ld	s0,0(a4)
    800000de:	37b14f0f          	.insn	4, 0x37b14f0f
    800000e2:	60c0                	ld	s0,128(s1)
    800000e4:	1df0ce53          	.insn	4, 0x1df0ce53
	...
    800010d0:	9c818193          	addi	gp,gp,-1592
    800010d4:	01e1f1b3          	and	gp,gp,t5
    800010d8:	01e2f2b3          	and	t0,t0,t5
    800010dc:	0032c1b3          	xor	gp,t0,gp
    800010e0:	0000b027          	fsd	ft0,0(ra) # 2000 <tohost-0x80002000>
    800010e4:	80003137          	lui	sp,0x80003
    800010e8:	00122023          	sw	ra,0(tp) # 1e000 <tohost-0x7ffe6000>
    800010ec:	98b10113          	addi	sp,sp,-1653 # ffffffff8000298b <fromhost+0xfffffffeffffe793>
    800010f0:	04000293          	li	t0,64
    800010f4:	00329073          	fscsr	t0
    800010f8:	0001b027          	fsd	ft0,0(gp)
    800010fc:	01e17133          	and	sp,sp,t5
    80001100:	01e2f2b3          	and	t0,t0,t5
    80001104:	0022c133          	xor	sp,t0,sp
    80001108:	340192f3          	csrrw	t0,mscratch,gp
    8000110c:	000082b7          	lui	t0,0x8
    80001110:	70828293          	addi	t0,t0,1800 # 8708 <tohost-0x7fffb8f8>
    80001114:	01e2f2b3          	and	t0,t0,t5
    80001118:	01e0f0b3          	and	ra,ra,t5
    8000111c:	0050c2b3          	xor	t0,ra,t0
    80001120:	4002503b          	sraw	zero,tp,zero
    80001124:	00010023          	sb	zero,0(sp)
    80001128:	00028167          	jalr	sp,t0
	...
    80002b30:	800032b7          	lui	t0,0x80003
    80002b34:	9c828293          	addi	t0,t0,-1592 # ffffffff800029c8 <fromhost+0xfffffffeffffe7d0>
    80002b38:	02000113          	li	sp,32
    80002b3c:	00311073          	fscsr	sp
    80002b40:	01e2f2b3          	and	t0,t0,t5
    80002b44:	01e27233          	and	tp,tp,t5
    80002b48:	005242b3          	xor	t0,tp,t0
    80002b4c:	6350706f          	j	8000a980 <fromhost+0x6788>
	...
    80003540:	0212e03b          	remw	zero,t0,ra
    80003544:	e27951b7          	lui	gp,0xe2795
    80003548:	020242bb          	divw	t0,tp,zero
    8000354c:	5ec18193          	addi	gp,gp,1516 # ffffffffe27955ec <fromhost+0xffffffff627913f4>
    80003550:	f0507763          	bgeu	zero,t0,80002c5e <tohost-0x13a2>
    80003554:	0022d03b          	srlw	zero,t0,sp
    80003558:	d0221053          	fcvt.s.l	ft0,tp,rtz
    8000355c:	01e1f1b3          	and	gp,gp,t5
    80003560:	01e17133          	and	sp,sp,t5
    80003564:	003141b3          	xor	gp,sp,gp
    80003568:	00000013          	nop
    8000356c:	00000013          	nop
    80003570:	00018203          	lb	tp,0(gp)
    80003574:	4002513b          	sraw	sp,tp,zero
    80003578:	0211d2bb          	divuw	t0,gp,ra
    8000357c:	800031b7          	lui	gp,0x80003
    80003580:	b3018193          	addi	gp,gp,-1232 # ffffffff80002b30 <fromhost+0xfffffffeffffe938>
    80003584:	20000053          	fmv.s	ft0,ft0
    80003588:	01e1f1b3          	and	gp,gp,t5
    8000358c:	01e27233          	and	tp,tp,t5
    80003590:	003241b3          	xor	gp,tp,gp
    80003594:	00000013          	nop
    80003598:	00000013          	nop
    8000359c:	000180e7          	jalr	gp
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    8000738c:	c139be97 be9feb55 5ba428f7 4d274521     ..9.U....(.[!E'M
    8000739c:	f0ab8938 94ebc679 3de51656 048db373     8...y...V..=s...
    800073ac:	2f7304ab baf5866d 3b9739f9 6980df94     ..s/m....9.;...i
    800073bc:	f48897dc 548fe1e0 f109e42f 00000000     .......T/.......
	...
    80008c50:	01e0f0b3 01e2f2b3 0012c0b3 800031b7     .............1..
    80008c60:	c70f806f 00000000 00000000 00000000     o...............
	...
    80009c40:	8022e863 00000000 00000000 00000000     c.".............
	...
    8000a980:	0012b023 0000b0b7 50227163 0b408093     #.......cq"P..@.
    8000a990:	c0202053 01e0f0b3 01e2f2b3 0012c0b3     S  .............
    8000a9a0:	00000013 00000013 00009283 0000b237     ............7...
    8000a9b0:	d010a053 0b020213 01e27233 01e0f0b3     S.......3r......
    8000a9c0:	0040c233 800030b7 9c808093 a622ca63     3.@..0......c.".
	...
    8000aec0:	000040b7 8e408093 7421cee3 403152b3     .@....@...!t.R1@
    8000aed0:	01e0f0b3 01e17133 001140b3 00000013     ....3q...@......
    8000aee0:	00000013 0000e103 d030c053 32128ee3     ........S.0....2
    8000aef0:	00009237 73420213 0200803b 01b29193     7.....Bs;.......
    8000af00:	01e27233 01e0f0b3 0040c233 e2cd21b7     3r......3.@..!..
    8000af10:	000202e7 00000000 00000000 00000000     ................
	...
    8000befc:	ffff8f17 104f0f13 0ff0000f 001f3423     ......O.....#4..
    8000bf0c:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000bf1c:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000bf2c:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000bf3c:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000bf4c:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000bf5c:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000bf6c:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000bf7c:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000bf8c:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000bf9c:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    8000bfac:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    8000bfbc:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    8000bfcc:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    8000bfdc:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    8000bfec:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    8000bffc:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    8000c00c:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    8000c01c:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    8000c02c:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    8000c03c:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
