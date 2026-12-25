# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r5-work-uka5m6/evidence/r5/deterministic/round1wt_3/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00b33          	add	s6,zero,t6
    80000098:	118b0b13          	addi	s6,s6,280
    8000009c:	0b0b3007          	fld	ft0,176(s6)
    800000a0:	0b8b3087          	fld	ft1,184(s6)
    800000a4:	0c0b3107          	fld	ft2,192(s6)
    800000a8:	0c8b3187          	fld	ft3,200(s6)
    800000ac:	0d0b3207          	fld	ft4,208(s6)
    800000b0:	0d8b3287          	fld	ft5,216(s6)
    800000b4:	0e0b3307          	fld	ft6,224(s6)
    800000b8:	000b3083          	ld	ra,0(s6)
    800000bc:	008b3103          	ld	sp,8(s6)
    800000c0:	010b3183          	ld	gp,16(s6)
    800000c4:	018b3203          	ld	tp,24(s6)
    800000c8:	020b3283          	ld	t0,32(s6)
    800000cc:	028b3303          	ld	t1,40(s6)
    800000d0:	030b3383          	ld	t2,48(s6)
    800000d4:	038b3403          	ld	s0,56(s6)
    800000d8:	040b3483          	ld	s1,64(s6)
    800000dc:	048b3503          	ld	a0,72(s6)
    800000e0:	050b3583          	ld	a1,80(s6)
    800000e4:	058b3603          	ld	a2,88(s6)
    800000e8:	060b3683          	ld	a3,96(s6)
    800000ec:	068b3703          	ld	a4,104(s6)
    800000f0:	070b3783          	ld	a5,112(s6)
    800000f4:	078b3803          	ld	a6,120(s6)
    800000f8:	080b3883          	ld	a7,128(s6)
    800000fc:	088b3903          	ld	s2,136(s6)
    80000100:	090b3983          	ld	s3,144(s6)
    80000104:	098b3a03          	ld	s4,152(s6)
    80000108:	0a0b3a83          	ld	s5,160(s6)
    8000010c:	0a8b3b03          	ld	s6,168(s6)
    80000110:	2c00536f          	jal	t1,800053d0 <fromhost+0x11d8>
    80000114:	0000                	unimp
    80000116:	0000                	unimp
    80000118:	491f41e3          	blt	t5,a7,80000d9a <tohost-0x3266>
    8000011c:	cc75                	beqz	s0,80000218 <tohost-0x3de8>
    8000011e:	52f8                	lw	a4,100(a3)
    80000120:	d228                	sw	a0,96(a2)
    80000122:	7f51                	lui	t5,0xffff4
    80000124:	7e9f e9f3 08e7      	.insn	6, 0x08e7e9f37e9f
    8000012a:	1594                	addi	a3,sp,736
    8000012c:	54f4                	lw	a3,108(s1)
    8000012e:	0dd2                	slli	s11,s11,0x14
    80000130:	862c                	.insn	2, 0x862c
    80000132:	94c6                	add	s1,s1,a7
    80000134:	a301                	j	80000634 <tohost-0x39cc>
    80000136:	e474                	sd	a3,200(s0)
    80000138:	5995                	li	s3,-27
    8000013a:	c3c1                	beqz	a5,800001ba <tohost-0x3e46>
    8000013c:	8d82                	jr	s11
    8000013e:	cd4c7fbf de5b92c8 	.insn	8, 0xde5b92c8cd4c7fbf
    80000146:	8a48                	.insn	2, 0x8a48
    80000148:	7062                	.insn	2, 0x7062
    8000014a:	4ada                	lw	s5,148(sp)
    8000014c:	6e01b647          	.insn	4, 0x6e01b647
    80000150:	f9d6                	sd	s5,240(sp)
    80000152:	009e                	slli	ra,ra,0x7
    80000154:	b9b8                	fsd	fa4,112(a1)
    80000156:	4cd0                	lw	a2,28(s1)
    80000158:	e18d                	bnez	a1,8000017a <tohost-0x3e86>
    8000015a:	8450                	.insn	2, 0x8450
    8000015c:	0baa                	slli	s7,s7,0xa
    8000015e:	6c51                	lui	s8,0x14
    80000160:	b6d9                	j	7ffffd26 <tohost-0x42da>
    80000162:	2ba24ed3          	.insn	4, 0x2ba24ed3
    80000166:	8d5c                	.insn	2, 0x8d5c
    80000168:	27f2                	fld	fa5,280(sp)
    8000016a:	7e259df3          	csrrw	s11,0x7e2,a1
    8000016e:	47e4                	lw	s1,76(a5)
    80000170:	ba83b497          	auipc	s1,0xba83b
    80000174:	e515                	bnez	a0,800001a0 <tohost-0x3e60>
    80000176:	1223120b          	.insn	4, 0x1223120b
    8000017a:	2ecc                	fld	fa1,152(a3)
    8000017c:	cc40ffcf          	.insn	4, 0xcc40ffcf
    80000180:	f3b5                	bnez	a5,800000e4 <tohost-0x3f1c>
    80000182:	664c                	ld	a1,136(a2)
    80000184:	cc69                	beqz	s0,8000025e <tohost-0x3da2>
    80000186:	cbcefb6b          	.insn	4, 0xcbcefb6b
    8000018a:	9602                	jalr	a2
    8000018c:	effd                	bnez	a5,8000028a <tohost-0x3d76>
    8000018e:	45e44193          	xori	gp,s0,1118
    80000192:	38340e3f 5d50bf31 	.insn	8, 0x5d50bf3138340e3f
    8000019a:	b79a                	fsd	ft6,488(sp)
    8000019c:	33e4                	fld	fs1,224(a5)
    8000019e:	3cd37323          	.insn	4, 0x3cd37323
    800001a2:	3854                	fld	fa3,176(s0)
    800001a4:	7735                	lui	a4,0xfffed
    800001a6:	3596                	fld	fa1,352(sp)
    800001a8:	cbf9                	beqz	a5,8000027e <tohost-0x3d82>
    800001aa:	a6e295b3          	.insn	4, 0xa6e295b3
    800001ae:	6446                	ld	s0,80(sp)
    800001b0:	ce75                	beqz	a2,800002ac <tohost-0x3d54>
    800001b2:	de3c163f 6eb6f053 	.insn	8, 0x6eb6f053de3c163f
    800001ba:	68639fb7          	lui	t6,0x68639
    800001be:	2b4e                	fld	fs6,208(sp)
    800001c0:	2ec4                	fld	fs1,152(a3)
    800001c2:	b4f9                	j	7ffffc90 <tohost-0x4370>
    800001c4:	37e5                	addiw	a5,a5,-7
    800001c6:	77df1f4f          	.insn	4, 0x77df1f4f
    800001ca:	931f f7af 8c3f      	.insn	6, 0x8c3ff7af931f
    800001d0:	5f2c                	lw	a1,120(a4)
    800001d2:	8b82                	jr	s7
    800001d4:	db7e                	sw	t6,180(sp)
    800001d6:	7d65                	lui	s10,0xffff9
    800001d8:	62d4                	ld	a3,128(a3)
    800001da:	8cdd5b8f          	.insn	4, 0x8cdd5b8f
    800001de:	8bc605d7          	.insn	4, 0x8bc605d7
    800001e2:	44f8                	lw	a4,76(s1)
    800001e4:	b2b9                	j	7ffffb32 <tohost-0x44ce>
    800001e6:	a766                	fsd	fs9,392(sp)
    800001e8:	91b5                	srli	a1,a1,0x2d
    800001ea:	a51d                	j	80000810 <tohost-0x37f0>
    800001ec:	1aaa                	slli	s5,s5,0x2a
    800001ee:	6689                	lui	a3,0x2
    800001f0:	d1ebcedb          	.insn	4, 0xd1ebcedb
    800001f4:	c2d4                	sw	a3,4(a3)
    800001f6:	96f2                	add	a3,a3,t3
    800001f8:	2f96                	fld	ft11,320(sp)
    800001fa:	3cf1                	addiw	s9,s9,-4
    800001fc:	4560                	lw	s0,76(a0)
    800001fe:	ac9c                	fsd	fa5,24(s1)
	...
    800031a0:	36048493          	addi	s1,s1,864 # 3a83b4d0 <tohost-0x457c8b30>
    800031a4:	0032d1b3          	srl	gp,t0,gp
    800031a8:	7ffff1b7          	lui	gp,0x7ffff
    800031ac:	01e4f4b3          	and	s1,s1,t5
    800031b0:	01e87833          	and	a6,a6,t5
    800031b4:	009844b3          	xor	s1,a6,s1
    800031b8:	020a583b          	divuw	a6,s4,zero
    800031bc:	11f18193          	addi	gp,gp,287 # 7ffff11f <tohost-0x4ee1>
    800031c0:	00033287          	fld	ft5,0(t1)
    800031c4:	01e1f1b3          	and	gp,gp,t5
    800031c8:	01e87833          	and	a6,a6,t5
    800031cc:	003841b3          	xor	gp,a6,gp
    800031d0:	80001637          	lui	a2,0x80001
    800031d4:	81f60613          	addi	a2,a2,-2017 # ffffffff8000081f <fromhost+0xfffffffeffffc627>
    800031d8:	01e67633          	and	a2,a2,t5
    800031dc:	01eb7b33          	and	s6,s6,t5
    800031e0:	00cb4633          	xor	a2,s6,a2
    800031e4:	300eb073          	csrc	mstatus,t4
    800031e8:	0100543b          	srlw	s0,zero,a6
    800031ec:	0288403b          	divw	zero,a6,s0
    800031f0:	300ea073          	csrs	mstatus,t4
    800031f4:	2051a253          	fsgnjx.s	ft4,ft3,ft5
    800031f8:	0007a187          	flw	ft3,0(a5)
    800031fc:	8000f837          	lui	a6,0x8000f
    80003200:	0051b027          	fsd	ft5,0(gp)
    80003204:	1b080813          	addi	a6,a6,432 # ffffffff8000f1b0 <fromhost+0xffffffff0000afb8>
    80003208:	01e87833          	and	a6,a6,t5
    8000320c:	01e47433          	and	s0,s0,t5
    80003210:	01044833          	xor	a6,s0,a6
    80003214:	a60789e3          	beqz	a5,80002c86 <tohost-0x137a>
    80003218:	3280b1ef          	jal	gp,8000e540 <fromhost+0xa348>
	...
    80003950:	b37a6837          	lui	a6,0xb37a6
    80003954:	b1080813          	addi	a6,a6,-1264 # ffffffffb37a5b10 <fromhost+0xffffffff337a1918>
    80003958:	01e87833          	and	a6,a6,t5
    8000395c:	01e47433          	and	s0,s0,t5
    80003960:	01044833          	xor	a6,s0,a6
    80003964:	d222a253          	fcvt.d.l	ft4,t0,rdn
    80003968:	0334e03b          	remw	zero,s1,s3
    8000396c:	2c6b94b7          	lui	s1,0x2c6b9
    80003970:	2a848493          	addi	s1,s1,680 # 2c6b92a8 <tohost-0x5394ad58>
    80003974:	01e4f4b3          	and	s1,s1,t5
    80003978:	01e47433          	and	s0,s0,t5
    8000397c:	009444b3          	xor	s1,s0,s1
    80003980:	0000b437          	lui	s0,0xb
    80003984:	4d7cfb37          	lui	s6,0x4d7cf
    80003988:	ebbb0b13          	addi	s6,s6,-325 # 4d7ceebb <tohost-0x32835145>
    8000398c:	01eb7b33          	and	s6,s6,t5
    80003990:	01e0f0b3          	and	ra,ra,t5
    80003994:	0160cb33          	xor	s6,ra,s6
    80003998:	d1440413          	addi	s0,s0,-748 # ad14 <tohost-0x7fff92ec>
    8000399c:	f20900d3          	fmv.d.x	ft1,s2
    800039a0:	6e0ad8e3          	bgez	s5,80004890 <fromhost+0x698>
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80004890:	01e47433 01eafab3 008ac433 20112153     3t......3...S!. 
    800048a0:	f36f8237 34820213 0206603b 02001033     7.o....4;`..3...
    800048b0:	01e27233 01e8f8b3 0048c233 0197101b     3r......3.H.....
    800048c0:	86066f63 d8d9e637 00040067 00000000     co..7...g.......
	...
    800053d0:	00006ab7 044a8a93 01eafab3 01e37333     .j....J.....3s..
    800053e0:	01534ab3 b85435b7 964b3b13 b517dae3     .JS..5T..;K.....
    800053f0:	23358593 d231f253 01e5f5b3 01e97933     ..5#S.1.....3y..
    80005400:	00b945b3 aecc97b7 14778793 01e7f7b3     .E........w.....
    80005410:	01e6f6b3 00f6c7b3 b8543b37 233b0b13     ........7;T...;#
    80005420:	300ea073 ff51e537 000a8367 00000000     s..07.Q.g.......
	...
    80006150:	38850513 4064d4bb 01eb7b33 01e97933     ...8..d@3{..3y..
    80006160:	01694b33 00000013 00000013 000b3027     3Ki.........'0..
    80006170:	01e57533 01e17133 00a14533 95943337     3u..3q..3E..73..
    80006180:	40e25b1b 3cf30313 a0411b53 01e37333     .[.@...<S.A.3s..
    80006190:	01e1f1b3 0061c333 15b354b7 0369d3bb     ....3.a..T....i.
    800061a0:	89948493 01e4f4b3 01e9f9b3 0099c4b3     ................
    800061b0:	0035b027 02739833 69cc83b7 e9696b63     '.5.3.s....icki.
    800061c0:	010161b3 27c38393 01e3f3b3 01e1f1b3     .a.....'........
    800061d0:	0071c3b3 0044b027 06000193 00319073     ..q.'.D.....s.1.
    800061e0:	800084b7 00050067 00000000 00000000     ....g...........
	...
    8000c8d0:	2be4a3f0 72fcc464 3a6444a4 5fdb0a81     ...+d..r.Dd:..._
    8000c8e0:	96d15cfa a742af4d ca8d813e 7e6c8060     .\..M.B.>...`.l~
    8000c8f0:	88e7216d 59da213d 664a84d4 64909c0e     m!..=!.Y..Jf...d
    8000c900:	26e9725b f5d5eaa9 00000000 00000000     [r.&............
	...
    8000cc44:	ffff7f17 3bcf0f13 0ff0000f 001f3423     .......;....#4..
    8000cc54:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    8000cc64:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    8000cc74:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    8000cc84:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    8000cc94:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    8000cca4:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    8000ccb4:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    8000ccc4:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    8000ccd4:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    8000cce4:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    8000ccf4:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    8000cd04:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    8000cd14:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    8000cd24:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    8000cd34:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    8000cd44:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    8000cd54:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    8000cd64:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    8000cd74:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    8000cd84:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    8000e540:	c8044a63 a21801b7 0280003b 0080003b     cJ......;...;...
    8000e550:	00080467 00000000 00000000 00000000     g...............
	...
    8000f1b0:	0024b027 2b418193 00064403 ac636b63     '.$...A+.D..ckc.
    8000f1c0:	01e1f1b3 01e47433 003441b3 946da337     ....3t...A4.7.m.
    8000f1d0:	6f430313 01e37333 01e5f5b3 0065c333     ..Co3s......3.e.
    8000f1e0:	0000d437 8e040413 01e47433 01e87833     7.......3t..3x..
    8000f1f0:	00884433 00000013 00000013 00040067     3D..........g...
	...
