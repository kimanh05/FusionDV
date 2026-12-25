# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r3-3qAcnc/release/runs/auto-final/round1wt_7/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00733          	add	a4,zero,t6
    80000098:	0f870713          	addi	a4,a4,248
    8000009c:	07073007          	fld	ft0,112(a4)
    800000a0:	07873087          	fld	ft1,120(a4)
    800000a4:	08073107          	fld	ft2,128(a4)
    800000a8:	08873187          	fld	ft3,136(a4)
    800000ac:	09073207          	fld	ft4,144(a4)
    800000b0:	09873287          	fld	ft5,152(a4)
    800000b4:	0a073307          	fld	ft6,160(a4)
    800000b8:	0a873387          	fld	ft7,168(a4)
    800000bc:	00073083          	ld	ra,0(a4)
    800000c0:	00873103          	ld	sp,8(a4)
    800000c4:	01073183          	ld	gp,16(a4)
    800000c8:	01873203          	ld	tp,24(a4)
    800000cc:	02073283          	ld	t0,32(a4)
    800000d0:	02873303          	ld	t1,40(a4)
    800000d4:	03073383          	ld	t2,48(a4)
    800000d8:	03873403          	ld	s0,56(a4)
    800000dc:	04073483          	ld	s1,64(a4)
    800000e0:	04873503          	ld	a0,72(a4)
    800000e4:	05073583          	ld	a1,80(a4)
    800000e8:	05873603          	ld	a2,88(a4)
    800000ec:	06073683          	ld	a3,96(a4)
    800000f0:	06873703          	ld	a4,104(a4)
    800000f4:	46c0566f          	jal	a2,80005560 <fromhost+0x1368>
    800000f8:	b0135bb7          	lui	s7,0xb0135
    800000fc:	cdc0                	sw	s0,28(a1)
    800000fe:	9314                	.insn	2, 0x9314
    80000100:	31a9                	addiw	gp,gp,-22
    80000102:	3750                	fld	fa2,168(a4)
    80000104:	44a6b37b          	.insn	4, 0x44a6b37b
    80000108:	2c58                	fld	fa4,152(s0)
    8000010a:	81dd                	srli	a1,a1,0x17
    8000010c:	fa91                	bnez	a3,80000020 <tohost-0x3fe0>
    8000010e:	f15d                	bnez	a0,800000b4 <tohost-0x3f4c>
    80000110:	9e46                	add	t3,t3,a7
    80000112:	e798e2cf          	.insn	4, 0xe798e2cf
    80000116:	c86e63c3          	fmadd.s	ft7,ft8,ft6,fs9,unknown
    8000011a:	ba06                	fsd	ft1,304(sp)
    8000011c:	dfd2                	sw	s4,252(sp)
    8000011e:	2390                	fld	fa2,0(a5)
    80000120:	7995                	lui	s3,0xfffe5
    80000122:	9124                	.insn	2, 0x9124
    80000124:	a72e                	fsd	fa1,392(sp)
    80000126:	88c8                	.insn	2, 0x88c8
    80000128:	f265                	bnez	a2,80000108 <tohost-0x3ef8>
    8000012a:	6228                	ld	a0,64(a2)
    8000012c:	9faabb67          	.insn	4, 0x9faabb67
	...
    80000138:	b96c                	fsd	fa1,240(a0)
    8000013a:	03c4                	addi	s1,sp,452
    8000013c:	5d50                	lw	a2,60(a0)
    8000013e:	23d6                	fld	ft7,336(sp)
    80000140:	e267d05b          	.insn	4, 0xe267d05b
    80000144:	880d                	andi	s0,s0,3
    80000146:	bf72                	fsd	ft8,440(sp)
    80000148:	1b9e                	slli	s7,s7,0x27
    8000014a:	380d                	addiw	a6,a6,-29
    8000014c:	80b6                	mv	ra,a3
    8000014e:	03a6                	slli	t2,t2,0x9
    80000150:	2f68                	fld	fa0,216(a4)
    80000152:	feae                	sd	a1,376(sp)
    80000154:	6994                	ld	a3,16(a1)
    80000156:	faec                	sd	a1,240(a3)
    80000158:	5fe0                	lw	s0,124(a5)
    8000015a:	1d10                	addi	a2,sp,688
    8000015c:	d58ce5b3          	.insn	4, 0xd58ce5b3
    80000160:	1caa                	slli	s9,s9,0x2a
    80000162:	ce133f43          	.insn	4, 0xce133f43
    80000166:	f489                	bnez	s1,80000070 <tohost-0x3f90>
    80000168:	cbb1                	beqz	a5,800001bc <tohost-0x3e44>
    8000016a:	126d                	addi	tp,tp,-5 # fffffffffffffffb <fromhost+0xffffffff7fffbe03>
    8000016c:	70347827          	.insn	4, 0x70347827
    80000170:	87e8                	.insn	2, 0x87e8
    80000172:	4d7f c87b 8983 3d0e 	.insn	18, 0xee38c0facf7d799d04f23d0e8983c87b4d7f
    8000017a:	04f2 799d cf7d c0fa 
    80000182:	ee38 
    80000184:	d4f1                	beqz	s1,80000150 <tohost-0x3eb0>
    80000186:	8f52                	mv	t5,s4
    80000188:	005a                	c.slli	zero,0x16
    8000018a:	a69e                	fsd	ft7,328(sp)
    8000018c:	d6ca                	sw	s2,108(sp)
    8000018e:	5971                	li	s2,-4
    80000190:	b5df abd0 0448      	.insn	6, 0x0448abd0b5df
    80000196:	97df 0000 0000      	.insn	6, 0x97df
    8000019c:	0000                	unimp
    8000019e:	0000                	unimp
    800001a0:	5051                	c.li	zero,-12
    800001a2:	d05c                	sw	a5,36(s0)
    800001a4:	5ec0                	lw	s0,60(a3)
    800001a6:	0000eb47          	fmsub.s	fs6,ft1,ft0,ft0,unknown
	...
    8000114e:	0000                	unimp
    80001150:	0000f237          	lui	tp,0xf
    80001154:	00420213          	addi	tp,tp,4 # f004 <tohost-0x7fff4ffc>
    80001158:	300eb073          	csrc	mstatus,t4
    8000115c:	01e27233          	and	tp,tp,t5
    80001160:	01e3f3b3          	and	t2,t2,t5
    80001164:	0043c233          	xor	tp,t2,tp
    80001168:	80010137          	lui	sp,0x80010
    8000116c:	a9810113          	addi	sp,sp,-1384 # ffffffff8000fa98 <fromhost+0xffffffff0000b8a0>
    80001170:	01e17133          	and	sp,sp,t5
    80001174:	01e47433          	and	s0,s0,t5
    80001178:	00244133          	xor	sp,s0,sp
    8000117c:	001096b3          	sll	a3,ra,ra
    80001180:	540006ef          	jal	a3,800016c0 <tohost-0x2940>
	...
    800016c0:	800023b7          	lui	t2,0x80002
    800016c4:	7e838393          	addi	t2,t2,2024 # ffffffff800027e8 <fromhost+0xfffffffeffffe5f0>
    800016c8:	00020767          	jalr	a4,tp # 0 <tohost-0x80004000>
	...
    80002e40:	00016083          	lwu	ra,0(sp)
    80002e44:	02d686b3          	mul	a3,a3,a3
    80002e48:	01e3f3b3          	and	t2,t2,t5
    80002e4c:	01e0f0b3          	and	ra,ra,t5
    80002e50:	0070c3b3          	xor	t2,ra,t2
    80002e54:	81327737          	lui	a4,0x81327
    80002e58:	0216c63b          	divw	a2,a3,ra
    80002e5c:	92c70713          	addi	a4,a4,-1748 # ffffffff8132692c <fromhost+0xffffffff01322734>
    80002e60:	0003e603          	lwu	a2,0(t2)
    80002e64:	00968633          	add	a2,a3,s1
    80002e68:	01e77733          	and	a4,a4,t5
    80002e6c:	01e6f6b3          	and	a3,a3,t5
    80002e70:	00e6c733          	xor	a4,a3,a4
    80002e74:	5c9ef6b7          	lui	a3,0x5c9ef
    80002e78:	118e30b7          	lui	ra,0x118e3
    80002e7c:	300ea073          	csrs	mstatus,t4
    80002e80:	00c61633          	sll	a2,a2,a2
    80002e84:	81808093          	addi	ra,ra,-2024 # 118e2818 <tohost-0x6e7217e8>
    80002e88:	00070667          	jalr	a2,a4
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80005560:	00005537 6ec50513 01e57533 01e67633     7U.....n3u..3v..
    80005570:	00a64533 00000013 00000013 00052203     3E..........."..
    80005580:	284040e3 80002337 7e830313 a24561e3     .@@(7#.....~.aE.
    80005590:	01e37333 01e27233 00624333 00000013     3s..3r..3Cb.....
    800055a0:	00000013 00032203 300eb073 00408233     ....."..s..03.@.
    800055b0:	20656563 8000e637 72b0e263 e3060613     cee 7...c..r....
    800055c0:	140190f3 00004337 dea269e3 300ea073     ....7C...i..s..0
    800055d0:	01e67633 01e0f0b3 00c0c633 4b430313     3v......3.....CK
    800055e0:	000603e7 00000000 00000000 00000000     ................
	...
    80006c6c:	baa49628 fa536c9f 5ce13700 cf662740     (....lS..7.\@'f.
	...
    8000a53c:	ffffaf17 ac4f0f13 0ff0000f 001f3423     ......O.....#4..
    8000a54c:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000a55c:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000a56c:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000a57c:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000a58c:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000a59c:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000a5ac:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000a5bc:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000a5cc:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000a5dc:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    8000a5ec:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    8000a5fc:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    8000a60c:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    8000a61c:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    8000a62c:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    8000a63c:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    8000a64c:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    8000a65c:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    8000a66c:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    8000a67c:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    8000de30:	01e37333 01e3f3b3 0063c333 40b47563     3s......3.c.cu.@
    8000de40:	000303e7 00000000 00000000 00000000     ................
	...
