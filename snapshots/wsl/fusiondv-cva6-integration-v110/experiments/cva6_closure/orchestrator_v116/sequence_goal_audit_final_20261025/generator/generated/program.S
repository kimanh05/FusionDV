# Disassembly of Cascade machine code; not assembly source

/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/orchestrator_v116/sequence_goal_audit_final_20261025/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00ab3          	add	s5,zero,t6
    80000098:	118a8a93          	addi	s5,s5,280
    8000009c:	0a8ab007          	fld	ft0,168(s5)
    800000a0:	0b0ab087          	fld	ft1,176(s5)
    800000a4:	0b8ab107          	fld	ft2,184(s5)
    800000a8:	0c0ab187          	fld	ft3,192(s5)
    800000ac:	0c8ab207          	fld	ft4,200(s5)
    800000b0:	0d0ab287          	fld	ft5,208(s5)
    800000b4:	0d8ab307          	fld	ft6,216(s5)
    800000b8:	0e0ab387          	fld	ft7,224(s5)
    800000bc:	000ab083          	ld	ra,0(s5)
    800000c0:	008ab103          	ld	sp,8(s5)
    800000c4:	010ab183          	ld	gp,16(s5)
    800000c8:	018ab203          	ld	tp,24(s5)
    800000cc:	020ab283          	ld	t0,32(s5)
    800000d0:	028ab303          	ld	t1,40(s5)
    800000d4:	030ab383          	ld	t2,48(s5)
    800000d8:	038ab403          	ld	s0,56(s5)
    800000dc:	040ab483          	ld	s1,64(s5)
    800000e0:	048ab503          	ld	a0,72(s5)
    800000e4:	050ab583          	ld	a1,80(s5)
    800000e8:	058ab603          	ld	a2,88(s5)
    800000ec:	060ab683          	ld	a3,96(s5)
    800000f0:	068ab703          	ld	a4,104(s5)
    800000f4:	070ab783          	ld	a5,112(s5)
    800000f8:	078ab803          	ld	a6,120(s5)
    800000fc:	080ab883          	ld	a7,128(s5)
    80000100:	088ab903          	ld	s2,136(s5)
    80000104:	090ab983          	ld	s3,144(s5)
    80000108:	098aba03          	ld	s4,152(s5)
    8000010c:	0a0aba83          	ld	s5,160(s5)
    80000110:	350040ef          	jal	80004460 <fromhost+0x268>
    80000114:	0000                	unimp
    80000116:	0000                	unimp
    80000118:	4ff45193          	.insn	4, 0x4ff45193
    8000011c:	cd09                	beqz	a0,80000136 <tohost-0x3eca>
    8000011e:	45e2a62b          	.insn	4, 0x45e2a62b
    80000122:	19dc                	addi	a5,sp,244
    80000124:	ba30                	fsd	fa2,112(a2)
    80000126:	ff97b6ab          	.insn	4, 0xff97b6ab
    8000012a:	e70a                	sd	sp,392(sp)
    8000012c:	2896                	fld	fa7,320(sp)
    8000012e:	0b4642cf          	fnmadd.d	ft5,fa2,fs4,ft1,rmm
    80000132:	0e2e                	slli	t3,t3,0xb
    80000134:	445ca347          	.insn	4, 0x445ca347
    80000138:	7986                	ld	s3,96(sp)
    8000013a:	2cd8                	fld	fa4,152(s1)
    8000013c:	a9dc                	fsd	fa5,144(a1)
    8000013e:	0ae6                	slli	s5,s5,0x19
    80000140:	42b1                	li	t0,12
    80000142:	ddec                	sw	a1,124(a1)
    80000144:	a831                	j	80000160 <tohost-0x3ea0>
    80000146:	c5c1                	beqz	a1,800001ce <tohost-0x3e32>
    80000148:	63e98e9b          	addiw	t4,s3,1598
    8000014c:	d2dc                	sw	a5,36(a3)
    8000014e:	41f2                	lw	gp,28(sp)
    80000150:	7129aa8b          	.insn	4, 0x7129aa8b
    80000154:	3c18                	fld	fa4,56(s0)
    80000156:	0d21                	addi	s10,s10,8
    80000158:	88a6                	mv	a7,s1
    8000015a:	2790                	fld	fa2,8(a5)
    8000015c:	c489                	beqz	s1,80000166 <tohost-0x3e9a>
    8000015e:	9169                	srli	a0,a0,0x3a
    80000160:	5ff0                	lw	a2,124(a5)
    80000162:	a49f 2378 6454      	.insn	6, 0x64542378a49f
    80000168:	e1bc96d7          	.insn	4, 0xe1bc96d7
    8000016c:	f472                	sd	t3,40(sp)
    8000016e:	98b1                	andi	s1,s1,-20
    80000170:	2d0e                	fld	fs10,192(sp)
    80000172:	9611                	srai	a2,a2,0x24
    80000174:	9410                	.insn	2, 0x9410
    80000176:	a624                	fsd	fs1,72(a2)
    80000178:	82d9                	srli	a3,a3,0x16
    8000017a:	4e643cef          	jal	s9,80043660 <fromhost+0x3f468>
    8000017e:	9688                	.insn	2, 0x9688
	...
    80000188:	f82e                	sd	a1,48(sp)
    8000018a:	a4e6                	fsd	fs9,72(sp)
    8000018c:	25b4                	fld	fa3,72(a1)
    8000018e:	00b6                	slli	ra,ra,0xd
	...
    80000198:	a08a                	fsd	ft2,64(sp)
    8000019a:	5871                	li	a6,-4
    8000019c:	a5ce                	fsd	fs3,200(sp)
    8000019e:	68ae                	ld	a7,200(sp)
    800001a0:	a6d5                	j	80000584 <tohost-0x3a7c>
    800001a2:	7be2                	ld	s7,56(sp)
    800001a4:	f1b2                	sd	a2,224(sp)
    800001a6:	ccf6                	sw	t4,88(sp)
    800001a8:	eaf2                	sd	t3,336(sp)
    800001aa:	f43cf8fb          	.insn	4, 0xf43cf8fb
    800001ae:	5c72                	lw	s8,60(sp)
    800001b0:	3e00                	fld	fs0,56(a2)
    800001b2:	7602                	ld	a2,32(sp)
    800001b4:	2b80                	fld	fs0,16(a5)
    800001b6:	c53a                	sw	a4,136(sp)
    800001b8:	dd60                	sw	s0,124(a0)
    800001ba:	8650                	.insn	2, 0x8650
    800001bc:	bc24                	fsd	fs1,120(s0)
    800001be:	498a                	lw	s3,128(sp)
    800001c0:	4cfc                	lw	a5,92(s1)
    800001c2:	af1a                	fsd	ft6,408(sp)
    800001c4:	f8a6                	sd	s1,112(sp)
    800001c6:	60df a007 4702      	.insn	6, 0x4702a00760df
    800001cc:	58bd6fb7          	lui	t6,0x58bd6
    800001d0:	f5e1                	bnez	a1,80000198 <tohost-0x3e68>
    800001d2:	6bad                	lui	s7,0xb
    800001d4:	448a                	lw	s1,128(sp)
    800001d6:	9125                	srli	a0,a0,0x29
    800001d8:	c779                	beqz	a4,800002a6 <tohost-0x3d5a>
    800001da:	6a4c                	ld	a1,144(a2)
    800001dc:	45ad                	li	a1,11
    800001de:	0518                	addi	a4,sp,640
    800001e0:	30bd952f          	.insn	4, 0x30bd952f
    800001e4:	21e1                	addiw	gp,gp,24
    800001e6:	278a                	fld	fa5,128(sp)
    800001e8:	46f2                	lw	a3,28(sp)
    800001ea:	6a6e0bb3          	.insn	4, 0x6a6e0bb3
    800001ee:	0586                	slli	a1,a1,0x1
    800001f0:	7256                	ld	tp,368(sp)
    800001f2:	6f0a                	ld	t5,128(sp)
    800001f4:	5964                	lw	s1,116(a0)
    800001f6:	f77a                	sd	t5,424(sp)
    800001f8:	9199d95b          	.insn	4, 0x9199d95b
    800001fc:	e821                	bnez	s0,8000024c <tohost-0x3db4>
    800001fe:	eb6c                	sd	a1,208(a4)
	...
    80000740:	00008603          	lb	a2,0(ra) # 2000 <tohost-0x80002000>
    80000744:	8000b7b7          	lui	a5,0x8000b
    80000748:	36878793          	addi	a5,a5,872 # ffffffff8000b368 <fromhost+0xffffffff00007170>
    8000074c:	01e7f7b3          	and	a5,a5,t5
    80000750:	01e97933          	and	s2,s2,t5
    80000754:	00f947b3          	xor	a5,s2,a5
    80000758:	800085b7          	lui	a1,0x80008
    8000075c:	b9858593          	addi	a1,a1,-1128 # ffffffff80007b98 <fromhost+0xffffffff000039a0>
    80000760:	0007b603          	ld	a2,0(a5)
    80000764:	01e5f5b3          	and	a1,a1,t5
    80000768:	01e67633          	and	a2,a2,t5
    8000076c:	00b645b3          	xor	a1,a2,a1
    80000770:	4150d09b          	sraiw	ra,ra,0x15
    80000774:	000032b7          	lui	t0,0x3
    80000778:	0005e683          	lwu	a3,0(a1)
    8000077c:	bd528293          	addi	t0,t0,-1067 # 2bd5 <tohost-0x8000142b>
    80000780:	02a5e0b3          	rem	ra,a1,a0
    80000784:	02c6003b          	mulw	zero,a2,a2
    80000788:	01e2f2b3          	and	t0,t0,t5
    8000078c:	01e0f0b3          	and	ra,ra,t5
    80000790:	0050c2b3          	xor	t0,ra,t0
    80000794:	00000013          	nop
    80000798:	00000013          	nop
    8000079c:	00028903          	lb	s2,0(t0)
    800007a0:	80007937          	lui	s2,0x80007
    800007a4:	28090913          	addi	s2,s2,640 # ffffffff80007280 <fromhost+0xffffffff00003088>
    800007a8:	01e97933          	and	s2,s2,t5
    800007ac:	01e67633          	and	a2,a2,t5
    800007b0:	01264933          	xor	s2,a2,s2
    800007b4:	00000013          	nop
    800007b8:	00000013          	nop
    800007bc:	00093883          	ld	a7,0(s2)
    800007c0:	3316c263          	blt	a3,a7,80000ae4 <tohost-0x351c>
    800007c4:	0000e937          	lui	s2,0xe
    800007c8:	11490913          	addi	s2,s2,276 # e114 <tohost-0x7fff5eec>
    800007cc:	01e97933          	and	s2,s2,t5
    800007d0:	01e1f1b3          	and	gp,gp,t5
    800007d4:	0121c933          	xor	s2,gp,s2
    800007d8:	00000013          	nop
    800007dc:	00000013          	nop
    800007e0:	00096883          	lwu	a7,0(s2)
    800007e4:	80009937          	lui	s2,0x80009
    800007e8:	8d090913          	addi	s2,s2,-1840 # ffffffff800088d0 <fromhost+0xffffffff000046d8>
    800007ec:	01e97933          	and	s2,s2,t5
    800007f0:	01e8f8b3          	and	a7,a7,t5
    800007f4:	0128c933          	xor	s2,a7,s2
    800007f8:	8000a637          	lui	a2,0x8000a
    800007fc:	00093883          	ld	a7,0(s2)
    80000800:	800088b7          	lui	a7,0x80008
    80000804:	40460613          	addi	a2,a2,1028 # ffffffff8000a404 <fromhost+0xffffffff0000620c>
    80000808:	b9e88893          	addi	a7,a7,-1122 # ffffffff80007b9e <fromhost+0xffffffff000039a6>
    8000080c:	01e8f8b3          	and	a7,a7,t5
    80000810:	01e6f6b3          	and	a3,a3,t5
    80000814:	0116c8b3          	xor	a7,a3,a7
    80000818:	00000013          	nop
    8000081c:	00000013          	nop
    80000820:	00089903          	lh	s2,0(a7)
    80000824:	d010ea63          	bltu	ra,ra,7ffffd38 <tohost-0x42c8>
    80000828:	0200a533          	mulhsu	a0,ra,zero
    8000082c:	01e67633          	and	a2,a2,t5
    80000830:	01e97933          	and	s2,s2,t5
    80000834:	00c94633          	xor	a2,s2,a2
    80000838:	6a1ce5b7          	lui	a1,0x6a1ce
    8000083c:	300ea073          	csrs	mstatus,t4
    80000840:	87858593          	addi	a1,a1,-1928 # 6a1cd878 <tohost-0x15e36788>
    80000844:	00400693          	li	a3,4
    80000848:	00269073          	fsrm	a3
    8000084c:	2526fce3          	bgeu	a3,s2,800012a4 <tohost-0x2d5c>
    80000850:	000608e7          	jalr	a7,a2
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80004460:	800050b7 00e5b5b3 02b5003b 04808093     .P......;.......
    80004470:	01e0f0b3 01e5f5b3 0015c0b3 04705263     ............cRp.
    80004480:	a790f5b7 33a58593 01e5f5b3 01e4f4b3     .......3........
    80004490:	00b4c5b3 00000013 00000013 0035a027     ............'.5.
    800044a0:	2a708353 000009b7 b2316b63 00498993     S.p*....ck1...I.
    800044b0:	01e9f9b3 01e5f5b3 0135c9b3 0000b003     ..........5.....
    800044c0:	00099003 249ff437 ee040413 01e47433     ....7..$....3t..
    800044d0:	01e57533 00854433 00200113 00211073     3u..3D.... .s.!.
    800044e0:	000107b7 04000593 00359073 00040567     ........s.5.g...
	...
    80009224:	0f4eace8 772b3c53 65e5ff1e 2a64872a     ..N.S<+w...e*.d*
    80009234:	4d032bb6 00000000 00000000 00000000     .+.M............
	...
    8000ac50:	01e5f5b3 01e0f0b3 00b0c5b3 00000013     ................
    8000ac60:	00000013 0005e083 c80503e3 8000f0b7     ................
    8000ac70:	ad308093 01e0f0b3 01e97933 001940b3     ..0.....3y...@..
    8000ac80:	ac1f556f 00000000 00000000 00000000     oU..............
	...
    8000b110:	00200493 00249073 a213a953 800015b7     .. .s.$.S.......
    8000b120:	212aca63 22208353 9f158593 00400513     c.*!S. "......@.
    8000b130:	00251073 67138363 12321253 c1878793     s.%.c..gS.2.....
    8000b140:	89294ae3 01e7f7b3 01e0f0b3 00f0c7b3     .J).............
    8000b150:	300eb073 0230c0bb 000781e7 00000000     s..0..0.........
	...
    8000ce48:	ffff7f17 1b8f0f13 0ff0000f 001f3423     ............#4..
    8000ce58:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000ce68:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000ce78:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000ce88:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000ce98:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000cea8:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000ceb8:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000cec8:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000ced8:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000cee8:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    8000cef8:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    8000cf08:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    8000cf18:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    8000cf28:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    8000cf38:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    8000cf48:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    8000cf58:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    8000cf68:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    8000cf78:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    8000cf88:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
