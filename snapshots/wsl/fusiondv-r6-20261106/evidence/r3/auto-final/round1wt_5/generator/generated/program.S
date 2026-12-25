# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r3-3qAcnc/release/runs/auto-final/round1wt_5/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000098:	108a8a93          	addi	s5,s5,264
    8000009c:	0a8ab007          	fld	ft0,168(s5)
    800000a0:	0b0ab087          	fld	ft1,176(s5)
    800000a4:	0b8ab107          	fld	ft2,184(s5)
    800000a8:	0c0ab187          	fld	ft3,192(s5)
    800000ac:	000ab083          	ld	ra,0(s5)
    800000b0:	008ab103          	ld	sp,8(s5)
    800000b4:	010ab183          	ld	gp,16(s5)
    800000b8:	018ab203          	ld	tp,24(s5)
    800000bc:	020ab283          	ld	t0,32(s5)
    800000c0:	028ab303          	ld	t1,40(s5)
    800000c4:	030ab383          	ld	t2,48(s5)
    800000c8:	038ab403          	ld	s0,56(s5)
    800000cc:	040ab483          	ld	s1,64(s5)
    800000d0:	048ab503          	ld	a0,72(s5)
    800000d4:	050ab583          	ld	a1,80(s5)
    800000d8:	058ab603          	ld	a2,88(s5)
    800000dc:	060ab683          	ld	a3,96(s5)
    800000e0:	068ab703          	ld	a4,104(s5)
    800000e4:	070ab783          	ld	a5,112(s5)
    800000e8:	078ab803          	ld	a6,120(s5)
    800000ec:	080ab883          	ld	a7,128(s5)
    800000f0:	088ab903          	ld	s2,136(s5)
    800000f4:	090ab983          	ld	s3,144(s5)
    800000f8:	098aba03          	ld	s4,152(s5)
    800000fc:	0a0aba83          	ld	s5,160(s5)
    80000100:	1d007aef          	jal	s5,800072d0 <fromhost+0x30d8>
    80000104:	0000                	unimp
    80000106:	0000                	unimp
    80000108:	c0602ddb          	.insn	4, 0xc0602ddb
    8000010c:	4851                	li	a6,20
    8000010e:	0778                	addi	a4,sp,908
    80000110:	b36d                	j	7ffffeba <tohost-0x4146>
    80000112:	f996                	sd	t0,240(sp)
    80000114:	e1d8                	sd	a4,128(a1)
    80000116:	e11c                	sd	a5,0(a0)
    80000118:	fb54                	sd	a3,176(a4)
    8000011a:	88136393          	ori	t2,t1,-1919
    8000011e:	4c04cdcf          	.insn	4, 0x4c04cdcf
    80000122:	ad05                	j	80000752 <tohost-0x38ae>
    80000124:	7918                	ld	a4,48(a0)
    80000126:	9f11                	subw	a4,a4,a2
    80000128:	3bbe                	fld	fs7,488(sp)
    8000012a:	e14d                	bnez	a0,800001cc <tohost-0x3e34>
    8000012c:	f4e1                	bnez	s1,800000f4 <tohost-0x3f0c>
    8000012e:	8872                	mv	a6,t3
    80000130:	7e86                	ld	t4,96(sp)
    80000132:	b624                	fsd	fs1,104(a2)
    80000134:	2bf1                	addiw	s7,s7,28
    80000136:	bc9f 0d91 f689      	.insn	6, 0xf6890d91bc9f
    8000013c:	91e8                	.insn	2, 0x91e8
    8000013e:	ad28                	fsd	fa0,88(a0)
    80000140:	ff28                	sd	a0,120(a4)
    80000142:	46ee                	lw	a3,216(sp)
    80000144:	7f5e                	ld	t5,496(sp)
    80000146:	53f9                	li	t2,-2
    80000148:	b7ff46ef          	jal	a3,7fff4cc6 <tohost-0xf33a>
    8000014c:	88a75b67          	.insn	4, 0x88a75b67
    80000150:	ea78                	sd	a4,208(a2)
    80000152:	ce29                	beqz	a2,800001ac <tohost-0x3e54>
    80000154:	e73c                	sd	a5,72(a4)
    80000156:	cdea                	sw	s10,216(sp)
    80000158:	93e6                	add	t2,t2,s9
    8000015a:	7695                	lui	a3,0xfffe5
    8000015c:	4632                	lw	a2,12(sp)
    8000015e:	c094                	sw	a3,0(s1)
    80000160:	37e4b88f          	.insn	4, 0x37e4b88f
    80000164:	3fd2                	fld	ft11,304(sp)
    80000166:	34a0                	fld	fs0,104(s1)
    80000168:	5732                	lw	a4,44(sp)
    8000016a:	6cec                	ld	a1,216(s1)
    8000016c:	97f8                	.insn	2, 0x97f8
    8000016e:	b835                	j	7ffff9aa <tohost-0x4656>
    80000170:	5ee1ff13          	andi	t5,gp,1518
    80000174:	a952                	fsd	fs4,144(sp)
    80000176:	69a2b4ff 080ba391 	.insn	16, 0xb3ea35c6ff9e81fc080ba39169a2b4ff
    8000017e:	ff9e81fc b3ea35c6 
    80000186:	97c5                	srai	a5,a5,0x31
    80000188:	c770                	sw	a2,76(a4)
    8000018a:	4c20                	lw	s0,88(s0)
    8000018c:	479c                	lw	a5,8(a5)
    8000018e:	04ae36c7          	.insn	4, 0x04ae36c7
    80000192:	e10d79c7          	fmsub.s	fs3,fs10,fa6,ft8
    80000196:	55cd                	li	a1,-13
    80000198:	a1ae                	fsd	fa1,192(sp)
    8000019a:	6ac9e213          	ori	tp,s3,1708
    8000019e:	51be                	lw	gp,236(sp)
    800001a0:	15417d6b          	.insn	4, 0x15417d6b
    800001a4:	e11d                	bnez	a0,800001ca <tohost-0x3e36>
    800001a6:	2e9c                	fld	fa5,24(a3)
    800001a8:	cac6560b          	.insn	4, 0xcac6560b
    800001ac:	d3ba8c63          	beq	s5,s11,7ffff6e4 <tohost-0x491c>
    800001b0:	3a91                	addiw	s5,s5,-28
    800001b2:	8ba3d4ff 3c32c573 	.insn	20, 0xb4fc566ff9a806f5069a27f13c32c5738ba3d4ff
    800001ba:	069a27f1 f9a806f5 
    800001c2:	b4fc566f 
    800001c6:	200f1abb          	.insn	4, 0x200f1abb
    800001ca:	3682                	fld	fa3,32(sp)
    800001cc:	17e4                	addi	s1,sp,1004
    800001ce:	985d                	andi	s0,s0,-9
	...
    80000990:	a01025d3          	feq.s	a1,ft0,ft1
    80000994:	01e2f2b3          	and	t0,t0,t5
    80000998:	01e6f6b3          	and	a3,a3,t5
    8000099c:	0056c2b3          	xor	t0,a3,t0
    800009a0:	fc474363          	blt	a4,tp,80000166 <tohost-0x3e9a>
    800009a4:	8000bab7          	lui	s5,0x8000b
    800009a8:	0002b583          	ld	a1,0(t0)
    800009ac:	538a8a93          	addi	s5,s5,1336 # ffffffff8000b538 <fromhost+0xffffffff00007340>
    800009b0:	1cb6ea63          	bltu	a3,a1,80000b84 <tohost-0x347c>
    800009b4:	01eafab3          	and	s5,s5,t5
    800009b8:	01e5f5b3          	and	a1,a1,t5
    800009bc:	0155cab3          	xor	s5,a1,s5
    800009c0:	00000013          	nop
    800009c4:	00000013          	nop
    800009c8:	000ae583          	lwu	a1,0(s5)
    800009cc:	000075b7          	lui	a1,0x7
    800009d0:	40560abb          	subw	s5,a2,t0
    800009d4:	6352fd63          	bgeu	t0,s5,8000100e <tohost-0x2ff2>
    800009d8:	77858593          	addi	a1,a1,1912 # 7778 <tohost-0x7fffc888>
    800009dc:	d03a9053          	fcvt.s.lu	ft0,s5,rtz
    800009e0:	e7f2c693          	xori	a3,t0,-385
    800009e4:	d03af1d3          	fcvt.s.lu	ft3,s5
    800009e8:	01e5f5b3          	and	a1,a1,t5
    800009ec:	01e3f3b3          	and	t2,t2,t5
    800009f0:	00b3c5b3          	xor	a1,t2,a1
    800009f4:	d222f053          	fcvt.d.l	ft0,t0
    800009f8:	0075b023          	sd	t2,0(a1)
    800009fc:	7fff5437          	lui	s0,0x7fff5
    80000a00:	d0259153          	fcvt.s.l	ft2,a1,rtz
    80000a04:	ac740413          	addi	s0,s0,-1337 # 7fff4ac7 <tohost-0xf539>
    80000a08:	2a2001d3          	fmin.d	ft3,ft0,ft2
    80000a0c:	000004b7          	lui	s1,0x0
    80000a10:	34b85f63          	bge	a6,a1,80000d6e <tohost-0x3292>
    80000a14:	ed55fce3          	bgeu	a1,s5,800008ec <tohost-0x3714>
    80000a18:	00048493          	mv	s1,s1
    80000a1c:	c0214ad3          	fcvt.l.s	s5,ft2,rmm
    80000a20:	1953c4e3          	blt	t2,s5,800013a8 <tohost-0x2c58>
    80000a24:	967afbe3          	bgeu	s5,t2,8000039a <tohost-0x3c66>
    80000a28:	01e4f4b3          	and	s1,s1,t5
    80000a2c:	01e2f2b3          	and	t0,t0,t5
    80000a30:	0092c4b3          	xor	s1,t0,s1
    80000a34:	0236e5bb          	remw	a1,a3,gp
    80000a38:	00549023          	sh	t0,0(s1) # 0 <tohost-0x80004000>
    80000a3c:	01e47433          	and	s0,s0,t5
    80000a40:	01e77733          	and	a4,a4,t5
    80000a44:	00874433          	xor	s0,a4,s0
    80000a48:	8000b6b7          	lui	a3,0x8000b
    80000a4c:	53e68693          	addi	a3,a3,1342 # ffffffff8000b53e <fromhost+0xffffffff00007346>
    80000a50:	00043027          	fsd	ft0,0(s0)
    80000a54:	01e6f6b3          	and	a3,a3,t5
    80000a58:	01e5f5b3          	and	a1,a1,t5
    80000a5c:	00d5c6b3          	xor	a3,a1,a3
    80000a60:	00000013          	nop
    80000a64:	00000013          	nop
    80000a68:	0006c583          	lbu	a1,0(a3)
    80000a6c:	000005b7          	lui	a1,0x0
    80000a70:	40058593          	addi	a1,a1,1024 # 400 <tohost-0x80003c00>
    80000a74:	01e5f5b3          	and	a1,a1,t5
    80000a78:	01eafab3          	and	s5,s5,t5
    80000a7c:	00bac5b3          	xor	a1,s5,a1
    80000a80:	00000013          	nop
    80000a84:	00000013          	nop
    80000a88:	0155b023          	sd	s5,0(a1)
    80000a8c:	239183b7          	lui	t2,0x23918
    80000a90:	d4b38393          	addi	t2,t2,-693 # 23917d4b <tohost-0x5c6ec2b5>
    80000a94:	5e56eee3          	bltu	a3,t0,80001890 <tohost-0x2770>
    80000a98:	01e3f3b3          	and	t2,t2,t5
    80000a9c:	01e7f7b3          	and	a5,a5,t5
    80000aa0:	0077c3b3          	xor	t2,a5,t2
    80000aa4:	00000013          	nop
    80000aa8:	00000013          	nop
    80000aac:	0003c583          	lbu	a1,0(t2)
    80000ab0:	3a93c8e3          	blt	t2,s1,80001660 <tohost-0x29a0>
	...
    80001660:	800054b7          	lui	s1,0x80005
    80001664:	40b5d6bb          	sraw	a3,a1,a1
    80001668:	b0048493          	addi	s1,s1,-1280 # ffffffff80004b00 <fromhost+0xffffffff00000908>
    8000166c:	01e4f4b3          	and	s1,s1,t5
    80001670:	01e5f5b3          	and	a1,a1,t5
    80001674:	0095c4b3          	xor	s1,a1,s1
    80001678:	00000013          	nop
    8000167c:	00000013          	nop
    80001680:	000485e7          	jalr	a1,s1
	...
    8000173c:	00003f17          	auipc	t5,0x3
    80001740:	8c4f0f13          	addi	t5,t5,-1852 # 80004000 <tohost>
    80001744:	0ff0000f          	fence
    80001748:	001f3423          	sd	ra,8(t5)
    8000174c:	0ff0000f          	fence
    80001750:	002f3823          	sd	sp,16(t5)
    80001754:	0ff0000f          	fence
    80001758:	003f3c23          	sd	gp,24(t5)
    8000175c:	0ff0000f          	fence
    80001760:	024f3023          	sd	tp,32(t5)
    80001764:	0ff0000f          	fence
    80001768:	025f3423          	sd	t0,40(t5)
    8000176c:	0ff0000f          	fence
    80001770:	026f3823          	sd	t1,48(t5)
    80001774:	0ff0000f          	fence
    80001778:	027f3c23          	sd	t2,56(t5)
    8000177c:	0ff0000f          	fence
    80001780:	048f3023          	sd	s0,64(t5)
    80001784:	0ff0000f          	fence
    80001788:	049f3423          	sd	s1,72(t5)
    8000178c:	0ff0000f          	fence
    80001790:	04af3823          	sd	a0,80(t5)
    80001794:	0ff0000f          	fence
    80001798:	04bf3c23          	sd	a1,88(t5)
    8000179c:	0ff0000f          	fence
    800017a0:	06cf3023          	sd	a2,96(t5)
    800017a4:	0ff0000f          	fence
    800017a8:	06df3423          	sd	a3,104(t5)
    800017ac:	0ff0000f          	fence
    800017b0:	06ef3823          	sd	a4,112(t5)
    800017b4:	0ff0000f          	fence
    800017b8:	06ff3c23          	sd	a5,120(t5)
    800017bc:	0ff0000f          	fence
    800017c0:	090f3023          	sd	a6,128(t5)
    800017c4:	0ff0000f          	fence
    800017c8:	091f3423          	sd	a7,136(t5)
    800017cc:	0ff0000f          	fence
    800017d0:	092f3823          	sd	s2,144(t5)
    800017d4:	0ff0000f          	fence
    800017d8:	093f3c23          	sd	s3,152(t5)
    800017dc:	0ff0000f          	fence
    800017e0:	0b4f3023          	sd	s4,160(t5)
    800017e4:	0ff0000f          	fence
    800017e8:	0b5f3423          	sd	s5,168(t5)
    800017ec:	0ff0000f          	fence
    800017f0:	0b6f3823          	sd	s6,176(t5)
    800017f4:	0ff0000f          	fence
    800017f8:	0b7f3c23          	sd	s7,184(t5)
    800017fc:	0ff0000f          	fence
    80001800:	0d8f3023          	sd	s8,192(t5)
    80001804:	0ff0000f          	fence
    80001808:	0c0f3427          	fsd	ft0,200(t5)
    8000180c:	0ff0000f          	fence
    80001810:	0c1f3827          	fsd	ft1,208(t5)
    80001814:	0ff0000f          	fence
    80001818:	0c2f3c27          	fsd	ft2,216(t5)
    8000181c:	0ff0000f          	fence
    80001820:	0e3f3027          	fsd	ft3,224(t5)
    80001824:	0ff0000f          	fence
    80001828:	0e4f3427          	fsd	ft4,232(t5)
    8000182c:	0ff0000f          	fence
    80001830:	0e5f3827          	fsd	ft5,240(t5)
    80001834:	0ff0000f          	fence
    80001838:	0e6f3c27          	fsd	ft6,248(t5)
    8000183c:	0ff0000f          	fence
    80001840:	107f3027          	fsd	ft7,256(t5)
    80001844:	0ff0000f          	fence
    80001848:	108f3427          	fsd	fs0,264(t5)
    8000184c:	0ff0000f          	fence
    80001850:	109f3827          	fsd	fs1,272(t5)
    80001854:	0ff0000f          	fence
    80001858:	10af3c27          	fsd	fa0,280(t5)
    8000185c:	0ff0000f          	fence
    80001860:	12bf3027          	fsd	fa1,288(t5)
    80001864:	0ff0000f          	fence
    80001868:	12cf3427          	fsd	fa2,296(t5)
    8000186c:	0ff0000f          	fence
    80001870:	12df3827          	fsd	fa3,304(t5)
    80001874:	0ff0000f          	fence
    80001878:	00100293          	li	t0,1
    8000187c:	005f3023          	sd	t0,0(t5)
    80001880:	0ff0000f          	fence
    80001884:	0000006f          	j	80001884 <tohost-0x277c>
    80001888:	00000013          	nop
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80004b00:	f20581d3 5555f3e3 8000b6b7 a2218ad3     ......UU......!.
    80004b10:	0d53ca63 000005b7 1221f0d3 d6b82737     c.S.......!.7'..
    80004b20:	53e68693 01e6f6b3 01e1f1b3 00d1c6b3     ...S............
    80004b30:	0300a3ef 00000000 00000000 00000000     ................
	...
    80006bb0:	52a8f103 ecfbdf9b 70895043 060ea4b1     ...R....CP.p....
    80006bc0:	51a6bb53 5e787e66 1c66fb5d 89a9ad93     S..Qf~x^].f.....
    80006bd0:	777d98a7 00000000 00000000 00000000     ..}w............
	...
    800072d0:	a2210ad3 e3935ab7 a54a8a93 01eafab3     ..!..Z....J.....
    800072e0:	01e1f1b3 0151cab3 c03121d3 001aa027     ......Q..!1.'...
    800072f0:	340491f3 7a30ece3 8b526fe3 614d9a37     ...4..0z.oR.7.Ma
    80007300:	01d0d19b 7fff5ab7 c031a753 cf760393     .....Z..S.1...v.
    80007310:	abea0a13 effa8a93 01eafab3 01e77733     ............3w..
    80007320:	01574ab3 40e754b3 01ea7a33 01e2f2b3     .JW..T.@3z......
    80007330:	0142ca33 b7e404b7 000ae983 000a2087     3.B.......... ..
    80007340:	10010153 48648493 01e4f4b3 01e3f3b3     S.....dH........
    80007350:	0093c4b3 b7e409b7 0be98993 e2010ad3     ................
    80007360:	0074a023 1001c053 406adabb 01e9f9b3     #.t.S.....j@....
    80007370:	01e3f3b3 0133c9b3 00000013 00000013     ......3.........
    80007380:	0009e383 82998ce3 000004b7 c02192d3     ..............!.
    80007390:	7fff53b7 a3838393 00048493 300ea073     .S..........s..0
    800073a0:	8159eae3 01e4f4b3 01e9f9b3 0099c4b3     ..Y.............
    800073b0:	c22102d3 63d016ef 00000000 00000000     ..!....c........
	...
    800091f0:	c559e563 00929693 acd70de3 0256a2b3     c.Y...........V.
    80009200:	01e3f3b3 01e2f2b3 0072c3b3 0004b283     ..........r.....
    80009210:	00538023 403ad5bb 800743b7 32b98063     #.S...:@.C..c..2
    80009220:	e4038393 01e3f3b3 01e5f5b3 0075c3b3     ..............u.
    80009230:	000022b7 70428293 000386e7 00000000     ."....Bp........
	...
    8000c240:	f50f4aef 00000000 00000000 00000000     .J..............
	...
    8000eb60:	015a93bb 00458593 d033a153 0006a027     ..Z...E.S.3.'...
    8000eb70:	43870713 015680bb 01e5f5b3 01e6f6b3     ...C..V.........
    8000eb80:	00b6c5b3 c01176d3 0025a027 103191d3     .....v..'.%...1.
    8000eb90:	01e77733 01e9f9b3 00e9c733 483ad863     3w......3...c.:H
    8000eba0:	8f19b0b7 c221c5d3 81808093 b91f2aef     ......!......*..
	...
