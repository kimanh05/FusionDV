# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r3-3qAcnc/release/runs/auto-r3/round1wt_5/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00a33          	add	s4,zero,t6
    80000098:	110a0a13          	addi	s4,s4,272
    8000009c:	0a0a3007          	fld	ft0,160(s4)
    800000a0:	0a8a3087          	fld	ft1,168(s4)
    800000a4:	0b0a3107          	fld	ft2,176(s4)
    800000a8:	0b8a3187          	fld	ft3,184(s4)
    800000ac:	0c0a3207          	fld	ft4,192(s4)
    800000b0:	0c8a3287          	fld	ft5,200(s4)
    800000b4:	0d0a3307          	fld	ft6,208(s4)
    800000b8:	0d8a3387          	fld	ft7,216(s4)
    800000bc:	000a3083          	ld	ra,0(s4)
    800000c0:	008a3103          	ld	sp,8(s4)
    800000c4:	010a3183          	ld	gp,16(s4)
    800000c8:	018a3203          	ld	tp,24(s4)
    800000cc:	020a3283          	ld	t0,32(s4)
    800000d0:	028a3303          	ld	t1,40(s4)
    800000d4:	030a3383          	ld	t2,48(s4)
    800000d8:	038a3403          	ld	s0,56(s4)
    800000dc:	040a3483          	ld	s1,64(s4)
    800000e0:	048a3503          	ld	a0,72(s4)
    800000e4:	050a3583          	ld	a1,80(s4)
    800000e8:	058a3603          	ld	a2,88(s4)
    800000ec:	060a3683          	ld	a3,96(s4)
    800000f0:	068a3703          	ld	a4,104(s4)
    800000f4:	070a3783          	ld	a5,112(s4)
    800000f8:	078a3803          	ld	a6,120(s4)
    800000fc:	080a3883          	ld	a7,128(s4)
    80000100:	088a3903          	ld	s2,136(s4)
    80000104:	090a3983          	ld	s3,144(s4)
    80000108:	098a3a03          	ld	s4,152(s4)
    8000010c:	345073ef          	jal	t2,80007c50 <fromhost+0x3a58>
    80000110:	67b1cbef          	jal	s7,8001cf8a <fromhost+0x18d92>
    80000114:	a262                	fsd	fs8,256(sp)
    80000116:	57fc                	lw	a5,108(a5)
    80000118:	51a111c7          	fmsub.s	ft3,ft2,fs10,fa0,rtz
    8000011c:	61b5                	lui	gp,0xd
    8000011e:	8201                	c.srli64	a2
    80000120:	5dce                	lw	s11,240(sp)
    80000122:	751d                	lui	a0,0xfffe7
    80000124:	932a                	add	t1,t1,a0
    80000126:	0312                	slli	t1,t1,0x4
    80000128:	be81                	j	7ffffc78 <tohost-0x4388>
    8000012a:	07f2                	slli	a5,a5,0x1c
    8000012c:	9af0                	.insn	2, 0x9af0
    8000012e:	7868                	ld	a0,240(s0)
    80000130:	7c7c                	ld	a5,248(s0)
    80000132:	aa7c                	fsd	fa5,208(a2)
    80000134:	d8011597          	auipc	a1,0xd8011
    80000138:	e098                	sd	a4,0(s1)
    8000013a:	cebaaf4f          	.insn	4, 0xcebaaf4f
    8000013e:	390ae12b          	.insn	4, 0x390ae12b
    80000142:	0619                	addi	a2,a2,6
    80000144:	4c4a                	lw	s8,144(sp)
    80000146:	65f6                	ld	a1,344(sp)
    80000148:	2865c1b3          	.insn	4, 0x2865c1b3
    8000014c:	d2b2                	sw	a2,100(sp)
    8000014e:	000008e7          	jalr	a7,zero # 0 <tohost-0x80004000>
    80000152:	0000                	unimp
    80000154:	0000                	unimp
    80000156:	0000                	unimp
    80000158:	25c9                	addiw	a1,a1,18 # 58011146 <tohost-0x27ff2eba>
    8000015a:	f048                	sd	a0,160(s0)
    8000015c:	7205                	lui	tp,0xfffe1
    8000015e:	42ce                	lw	t0,208(sp)
    80000160:	93f1                	srli	a5,a5,0x3c
    80000162:	a98a                	fsd	ft2,208(sp)
    80000164:	c439                	beqz	s0,800001b2 <tohost-0x3e4e>
    80000166:	ef92f14f          	.insn	4, 0xef92f14f
    8000016a:	5476                	lw	s0,124(sp)
    8000016c:	fdf4                	sd	a3,248(a1)
    8000016e:	32d8                	fld	fa4,160(a3)
    80000170:	8da6                	mv	s11,s1
    80000172:	fe5c42fb          	.insn	4, 0xfe5c42fb
    80000176:	339e2107          	flw	ft2,825(t3)
    8000017a:	4095                	li	ra,5
    8000017c:	d45c6107          	.insn	4, 0xd45c6107
    80000180:	e1b2                	sd	a2,192(sp)
    80000182:	d779                	beqz	a4,80000150 <tohost-0x3eb0>
    80000184:	c886                	sw	ra,80(sp)
    80000186:	297f deb1 32d2 f69e 	.insn	14, 0x270f80269f96f69e32d2deb1297f
    8000018e:	9f96 8026 270f 
    80000194:	d34e                	sw	s3,164(sp)
    80000196:	5d44                	lw	s1,60(a0)
    80000198:	ceff 4347 6c8b 7ba4 	.insn	18, 0x9b51620bdadfefa917447ba46c8b4347ceff
    800001a0:	1744 efa9 dadf 620b 
    800001a8:	9b51 
    800001aa:	e888                	sd	a0,16(s1)
    800001ac:	3ff8                	fld	fa4,248(a5)
    800001ae:	c86def03          	lwu	t5,-890(s11)
    800001b2:	eb8e                	sd	gp,464(sp)
    800001b4:	e019                	bnez	s0,800001ba <tohost-0x3e46>
    800001b6:	c0992eaf          	amominu.w	t4,s1,(s2)
    800001ba:	cb44                	sw	s1,20(a4)
    800001bc:	e494                	sd	a3,8(s1)
    800001be:	a764                	fsd	fs1,200(a4)
    800001c0:	591d                	li	s2,-25
    800001c2:	e9db81eb          	.insn	4, 0xe9db81eb
    800001c6:	75ae31ff 46abd21b 	.insn	16, 0x94f281916f824bbb46abd21b75ae31ff
    800001ce:	6f824bbb 94f28191 
    800001d6:	ab4a                	fsd	fs2,400(sp)
    800001d8:	10da                	slli	ra,ra,0x36
    800001da:	7914                	ld	a3,48(a0)
    800001dc:	960c                	.insn	2, 0x960c
    800001de:	da41                	beqz	a2,8000016e <tohost-0x3e92>
    800001e0:	2496                	fld	fs1,320(sp)
    800001e2:	077e                	slli	a4,a4,0x1f
    800001e4:	5d08                	lw	a0,56(a0)
    800001e6:	3a58                	fld	fa4,176(a2)
    800001e8:	0bff 0d59 2c79 b13d 	.insn	10, 0xb13d2c790d590bff
    800001f0:	0000 
	...
    8000052e:	0000                	unimp
    80000530:	800090b7          	lui	ra,0x80009
    80000534:	21427e63          	bgeu	tp,s4,80000750 <tohost-0x38b0>
	...
    80000750:	e9108093          	addi	ra,ra,-367 # ffffffff80008e91 <fromhost+0xffffffff00004c99>
    80000754:	01e0f0b3          	and	ra,ra,t5
    80000758:	01e7f7b3          	and	a5,a5,t5
    8000075c:	0017c0b3          	xor	ra,a5,ra
    80000760:	80004a37          	lui	s4,0x80004
    80000764:	00008683          	lb	a3,0(ra)
    80000768:	7fff5237          	lui	tp,0x7fff5
    8000076c:	e663ec63          	bltu	t2,t1,7ffffde4 <tohost-0x421c>
    80000770:	c013c8d3          	fcvt.wu.s	a7,ft7,rmm
    80000774:	b4320213          	addi	tp,tp,-1213 # 7fff4b43 <tohost-0xf4bd>
    80000778:	de0a0a13          	addi	s4,s4,-544 # ffffffff80003de0 <fromhost+0xfffffffefffffbe8>
    8000077c:	01e27233          	and	tp,tp,t5
    80000780:	01e8f8b3          	and	a7,a7,t5
    80000784:	0048c233          	xor	tp,a7,tp
    80000788:	00000013          	nop
    8000078c:	00000013          	nop
    80000790:	00022387          	flw	ft7,0(tp) # 0 <tohost-0x80004000>
    80000794:	0018f8b3          	and	a7,a7,ra
    80000798:	08622053          	fsub.s	ft0,ft4,ft6,rdn
    8000079c:	01ea7a33          	and	s4,s4,t5
    800007a0:	01e7f7b3          	and	a5,a5,t5
    800007a4:	0147ca33          	xor	s4,a5,s4
    800007a8:	00000013          	nop
    800007ac:	00000013          	nop
    800007b0:	000a06e7          	jalr	a3,s4
	...
    80000da0:	800090b7          	lui	ra,0x80009
    80000da4:	ecc08093          	addi	ra,ra,-308 # ffffffff80008ecc <fromhost+0xffffffff00004cd4>
    80000da8:	3c424363          	blt	tp,tp,8000116e <tohost-0x2e92>
    80000dac:	01e0f0b3          	and	ra,ra,t5
    80000db0:	01ea7a33          	and	s4,s4,t5
    80000db4:	001a40b3          	xor	ra,s4,ra
    80000db8:	00000013          	nop
    80000dbc:	00000013          	nop
    80000dc0:	01408023          	sb	s4,0(ra)
    80000dc4:	00007a37          	lui	s4,0x7
    80000dc8:	5faa0a13          	addi	s4,s4,1530 # 75fa <tohost-0x7fffca06>
    80000dcc:	22b241e3          	blt	tp,a1,800017ee <tohost-0x2812>
    80000dd0:	0000a237          	lui	tp,0xa
    80000dd4:	dbe20213          	addi	tp,tp,-578 # 9dbe <tohost-0x7fffa242>
    80000dd8:	d4d159e3          	bge	sp,a3,80000b2a <tohost-0x34d6>
    80000ddc:	02c130b3          	mulhu	ra,sp,a2
    80000de0:	c5b0809b          	addiw	ra,ra,-933
    80000de4:	01ea7a33          	and	s4,s4,t5
    80000de8:	01e17133          	and	sp,sp,t5
    80000dec:	01414a33          	xor	s4,sp,s4
    80000df0:	00000013          	nop
    80000df4:	00000013          	nop
    80000df8:	000a1303          	lh	t1,0(s4)
    80000dfc:	406807bb          	subw	a5,a6,t1
    80000e00:	fc6702e3          	beq	a4,t1,80000dc4 <tohost-0x323c>
    80000e04:	00005337          	lui	t1,0x5
    80000e08:	01e27233          	and	tp,tp,t5
    80000e0c:	01ea7a33          	and	s4,s4,t5
    80000e10:	004a4233          	xor	tp,s4,tp
    80000e14:	cd2d83b7          	lui	t2,0xcd2d8
    80000e18:	02ea70b3          	remu	ra,s4,a4
    80000e1c:	00020a67          	jalr	s4,tp # 0 <tohost-0x80004000>
	...
    80002780:	80009937          	lui	s2,0x80009
    80002784:	e9090913          	addi	s2,s2,-368 # ffffffff80008e90 <fromhost+0xffffffff00004c98>
    80002788:	0079b133          	sltu	sp,s3,t2
    8000278c:	020743b3          	div	t2,a4,zero
    80002790:	40a150bb          	sraw	ra,sp,a0
    80002794:	08517063          	bgeu	sp,t0,80002814 <tohost-0x17ec>
    80002798:	d023b2d3          	fcvt.s.l	ft5,t2,rup
    8000279c:	01e97933          	and	s2,s2,t5
    800027a0:	01e17133          	and	sp,sp,t5
    800027a4:	01214933          	xor	s2,sp,s2
    800027a8:	00000013          	nop
    800027ac:	00000013          	nop
    800027b0:	00292027          	fsw	ft2,0(s2)
    800027b4:	032007b3          	mul	a5,zero,s2
    800027b8:	80009737          	lui	a4,0x80009
    800027bc:	e9070713          	addi	a4,a4,-368 # ffffffff80008e90 <fromhost+0xffffffff00004c98>
    800027c0:	01e77733          	and	a4,a4,t5
    800027c4:	01e7f7b3          	and	a5,a5,t5
    800027c8:	00e7c733          	xor	a4,a5,a4
    800027cc:	dcf0cbe3          	blt	ra,a5,800025a2 <tohost-0x1a5e>
    800027d0:	c0239253          	fcvt.l.s	tp,ft7,rtz
    800027d4:	00073187          	fld	ft3,0(a4)
    800027d8:	0275d7bb          	divuw	a5,a1,t2
    800027dc:	7fff7637          	lui	a2,0x7fff7
    800027e0:	16e60613          	addi	a2,a2,366 # 7fff716e <tohost-0xce92>
    800027e4:	01e67633          	and	a2,a2,t5
    800027e8:	01e3f3b3          	and	t2,t2,t5
    800027ec:	00c3c633          	xor	a2,t2,a2
    800027f0:	300eb073          	csrc	mstatus,t4
    800027f4:	00060a03          	lb	s4,0(a2)
    800027f8:	0013023b          	addw	tp,t1,ra
    800027fc:	01425233          	srl	tp,tp,s4
    80002800:	800018b7          	lui	a7,0x80001
    80002804:	df988893          	addi	a7,a7,-519 # ffffffff80000df9 <fromhost+0xfffffffeffffcc01>
    80002808:	c0f24063          	blt	tp,a5,80001c08 <tohost-0x23f8>
    8000280c:	01e8f8b3          	and	a7,a7,t5
    80002810:	01ea7a33          	and	s4,s4,t5
    80002814:	011a48b3          	xor	a7,s4,a7
    80002818:	00000013          	nop
    8000281c:	00000013          	nop
    80002820:	00088167          	jalr	sp,a7
	...
    80003de0:	000090b7          	lui	ra,0x9
    80003de4:	92008093          	addi	ra,ra,-1760 # 8920 <tohost-0x7fffb6e0>
    80003de8:	01e0f0b3          	and	ra,ra,t5
    80003dec:	01e6f6b3          	and	a3,a3,t5
    80003df0:	0016c0b3          	xor	ra,a3,ra
    80003df4:	00000013          	nop
    80003df8:	00000013          	nop
    80003dfc:	00408023          	sb	tp,0(ra)
    80003e00:	00005237          	lui	tp,0x5
    80003e04:	7c820213          	addi	tp,tp,1992 # 57c8 <tohost-0x7fffe838>
    80003e08:	30d08de3          	beq	ra,a3,80004922 <fromhost+0x72a>
    80003e0c:	01e27233          	and	tp,tp,t5
    80003e10:	01ea7a33          	and	s4,s4,t5
    80003e14:	004a4233          	xor	tp,s4,tp
    80003e18:	00000013          	nop
    80003e1c:	00000013          	nop
    80003e20:	000208e7          	jalr	a7,tp # 0 <tohost-0x80004000>
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80006470:	a7ced31f b852e059 9e31517f 16cb9f8b     ....Y.R..Q1.....
    80006480:	45f463ff 00000000 00000000 00000000     .c.E............
	...
    80006a28:	ffffdf17 5d8f0f13 0ff0000f 001f3423     .......]....#4..
    80006a38:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    80006a48:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    80006a58:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    80006a68:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    80006a78:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    80006a88:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    80006a98:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    80006aa8:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    80006ab8:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    80006ac8:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    80006ad8:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    80006ae8:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    80006af8:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    80006b08:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    80006b18:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    80006b28:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    80006b38:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    80006b48:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    80006b58:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    80006b68:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    80007c50:	e7b1f3b7 c6f38393 01e3f3b3 01e0f0b3     ................
    80007c60:	0070c3b3 00000013 00000013 00038767     ..p.........g...
	...
    8000c060:	fa830313 aa738393 01422a33 40f207bb     ......s.3*B....@
    8000c070:	0ef6ce63 01e3f3b3 01e7f7b3 0077c3b3     c.............w.
    8000c080:	00000013 00000013 00039783 01e37333     ............3s..
    8000c090:	01e3f3b3 0063c333 00000013 00000013     ....3.c.........
    8000c0a0:	00033783 5e7a0fe3 f51d6a37 300ea073     .7....z^7j..s..0
    8000c0b0:	00f180bb eaea0a13 f2030053 4110d793     ........S......A
    8000c0c0:	022043d3 7010e5e3 01ea7a33 01e0f0b3     .C ....p3z......
    8000c0d0:	0140ca33 00000013 00000013 000a5783     3.@..........W..
    8000c0e0:	0000a337 6b230313 fe20d063 00009637     7.....#kc. .7...
    8000c0f0:	ba660613 a0402a53 01e37333 01e17133     ..f.S*@.3s..3q..
    8000c100:	00614333 00000013 00000013 00031083     3Ca.............
    8000c110:	01e67633 01e37333 00c34633 00000013     3v..3s..3F......
    8000c120:	00000013 00060267 00000000 00000000     ....g...........
	...
