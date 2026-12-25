# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/auto-r2/round1wt_10/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000098:	100a0a13          	addi	s4,s4,256
    8000009c:	0a0a3007          	fld	ft0,160(s4)
    800000a0:	0a8a3087          	fld	ft1,168(s4)
    800000a4:	0b0a3107          	fld	ft2,176(s4)
    800000a8:	000a3083          	ld	ra,0(s4)
    800000ac:	008a3103          	ld	sp,8(s4)
    800000b0:	010a3183          	ld	gp,16(s4)
    800000b4:	018a3203          	ld	tp,24(s4)
    800000b8:	020a3283          	ld	t0,32(s4)
    800000bc:	028a3303          	ld	t1,40(s4)
    800000c0:	030a3383          	ld	t2,48(s4)
    800000c4:	038a3403          	ld	s0,56(s4)
    800000c8:	040a3483          	ld	s1,64(s4)
    800000cc:	048a3503          	ld	a0,72(s4)
    800000d0:	050a3583          	ld	a1,80(s4)
    800000d4:	058a3603          	ld	a2,88(s4)
    800000d8:	060a3683          	ld	a3,96(s4)
    800000dc:	068a3703          	ld	a4,104(s4)
    800000e0:	070a3783          	ld	a5,112(s4)
    800000e4:	078a3803          	ld	a6,120(s4)
    800000e8:	080a3883          	ld	a7,128(s4)
    800000ec:	088a3903          	ld	s2,136(s4)
    800000f0:	090a3983          	ld	s3,144(s4)
    800000f4:	098a3a03          	ld	s4,152(s4)
    800000f8:	6b906a6f          	jal	s4,80006fb0 <fromhost+0x2db8>
    800000fc:	0000                	unimp
    800000fe:	0000                	unimp
    80000100:	aa3c                	fsd	fa5,80(a2)
    80000102:	9edf 355c 1f6b      	.insn	6, 0x1f6b355c9edf
    80000108:	b3ed                	j	7ffffef2 <tohost-0x410e>
    8000010a:	7c5f 2e7e 23b8      	.insn	6, 0x23b82e7e7c5f
    80000110:	926c                	.insn	2, 0x926c
    80000112:	d749                	beqz	a4,8000009c <tohost-0x3f64>
    80000114:	4652                	lw	a2,20(sp)
    80000116:	fa0f2cbf 318c6a2e 	.insn	8, 0x318c6a2efa0f2cbf
    8000011e:	20df 1000 3f77      	.insn	6, 0x3f77100020df
    80000124:	77a8                	ld	a0,104(a5)
    80000126:	1e0ebc53          	.insn	4, 0x1e0ebc53
    8000012a:	7702                	ld	a4,32(sp)
    8000012c:	5e55                	li	t3,-11
    8000012e:	cd51                	beqz	a0,800001ca <tohost-0x3e36>
    80000130:	9cd077af          	.insn	4, 0x9cd077af
    80000134:	fcd4                	sd	a3,184(s1)
    80000136:	7c6d                	lui	s8,0xffffb
    80000138:	2260                	fld	fs0,192(a2)
    8000013a:	7120                	ld	s0,96(a0)
    8000013c:	f8d0                	sd	a2,176(s1)
    8000013e:	9400                	.insn	2, 0x9400
    80000140:	8245                	srli	a2,a2,0x11
    80000142:	f34a                	sd	s2,416(sp)
    80000144:	471c                	lw	a5,8(a4)
    80000146:	a91a                	fsd	ft6,144(sp)
    80000148:	d48a                	sw	sp,104(sp)
    8000014a:	74ec                	ld	a1,232(s1)
    8000014c:	87bd                	srai	a5,a5,0xf
    8000014e:	655ddf0f          	.insn	4, 0x655ddf0f
    80000152:	54cc                	lw	a1,44(s1)
    80000154:	043ac49b          	.insn	4, 0x043ac49b
    80000158:	8919                	andi	a0,a0,6
    8000015a:	ce3c                	sw	a5,88(a2)
    8000015c:	be82                	fsd	ft0,376(sp)
    8000015e:	e48e                	sd	gp,72(sp)
	...
    80000168:	6b2e                	ld	s6,200(sp)
    8000016a:	87c5                	srai	a5,a5,0x11
    8000016c:	6c94                	ld	a3,24(s1)
    8000016e:	ff4e                	sd	s3,440(sp)
    80000170:	f211                	bnez	a2,80000074 <tohost-0x3f8c>
    80000172:	11b6                	slli	gp,gp,0x2d
    80000174:	a3a2                	fsd	fs0,448(sp)
    80000176:	2409                	addiw	s0,s0,2
    80000178:	5b5d                	li	s6,-9
    8000017a:	6ae1                	lui	s5,0x18
    8000017c:	33be                	fld	ft7,488(sp)
    8000017e:	377c0fd3          	.insn	4, 0x377c0fd3
    80000182:	da90                	sw	a2,48(a3)
    80000184:	1aa0                	addi	s0,sp,376
    80000186:	1abb1f63          	bne	s6,a1,80000344 <tohost-0x3cbc>
    8000018a:	0089                	addi	ra,ra,2 # 2002 <tohost-0x80001ffe>
    8000018c:	84a0                	.insn	2, 0x84a0
    8000018e:	dd37b927          	fsd	fs3,-558(a5)
    80000192:	5c38                	lw	a4,120(s0)
    80000194:	ac43775b          	.insn	4, 0xac43775b
    80000198:	d8df 4c76 1dae      	.insn	6, 0x1dae4c76d8df
    8000019e:	0bf94187          	.insn	4, 0x0bf94187
    800001a2:	5d60                	lw	s0,124(a0)
    800001a4:	11f9                	addi	gp,gp,-2
    800001a6:	85d8                	.insn	2, 0x85d8
    800001a8:	3e90                	fld	fa2,56(a3)
    800001aa:	e63bd7a3          	.insn	4, 0xe63bd7a3
    800001ae:	ca6c                	sw	a1,84(a2)
    800001b0:	00f2                	slli	ra,ra,0x1c
    800001b2:	88bebed3          	.insn	4, 0x88bebed3
    800001b6:	00005fd3          	fadd.s	ft11,ft0,ft0,unknown
	...
    800031de:	0000                	unimp
    800031e0:	40a0513b          	sraw	sp,zero,a0
    800031e4:	2fd0656f          	jal	a0,80009ce0 <fromhost+0x5ae8>
	...
    80003d74:	613e                	ld	sp,456(sp)
    80003d76:	08f26463          	bltu	tp,a5,80003dfe <tohost-0x202>
    80003d7a:	fa3e                	sd	a5,304(sp)
    80003d7c:	567d                	li	a2,-1
    80003d7e:	359e                	fld	fa1,480(sp)
    80003d80:	09ca                	slli	s3,s3,0x12
    80003d82:	e4bd                	bnez	s1,80003df0 <tohost-0x210>
    80003d84:	c40e                	sw	gp,8(sp)
    80003d86:	7a01                	lui	s4,0xfffe0
    80003d88:	15bc                	addi	a5,sp,744
    80003d8a:	ed371cab          	.insn	4, 0xed371cab
    80003d8e:	1d5d                	addi	s10,s10,-9
    80003d90:	6c6a                	ld	s8,152(sp)
    80003d92:	42bf24db          	.insn	4, 0x42bf24db
    80003d96:	3e89                	addiw	t4,t4,-30 # 5fe2 <tohost-0x7fffe01e>
    80003d98:	8b12                	mv	s6,tp
    80003d9a:	ef69afc7          	.insn	4, 0xef69afc7
    80003d9e:	00009b57          	.insn	4, 0x9b57
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80006fb0:	0301d6b3 02f2713b 033a023b eae18237     ....;q..;.:.7...
    80006fc0:	02d01533 6ec20213 01e27233 01e87833     3......n3r..3x..
    80006fd0:	00484233 8000e0b7 00020683 db408093     3BH...........@.
    80006fe0:	01e0f0b3 01e6f6b3 0016c0b3 9f4fc5ef     ..............O.
	...
    80007058:	ffffdf17 fa8f0f13 0ff0000f 001f3423     ............#4..
    80007068:	0ff0000f 002f3823 0ff0000f 003f3c23     ....#8/.....#<?.
    80007078:	0ff0000f 024f3023 0ff0000f 025f3423     ....#0O.....#4_.
    80007088:	0ff0000f 026f3823 0ff0000f 027f3c23     ....#8o.....#<..
    80007098:	0ff0000f 048f3023 0ff0000f 049f3423     ....#0......#4..
    800070a8:	0ff0000f 04af3823 0ff0000f 04bf3c23     ....#8......#<..
    800070b8:	0ff0000f 06cf3023 0ff0000f 06df3423     ....#0......#4..
    800070c8:	0ff0000f 06ef3823 0ff0000f 06ff3c23     ....#8......#<..
    800070d8:	0ff0000f 090f3023 0ff0000f 091f3423     ....#0......#4..
    800070e8:	0ff0000f 092f3823 0ff0000f 093f3c23     ....#8/.....#<?.
    800070f8:	0ff0000f 0b4f3023 0ff0000f 0b5f3423     ....#0O.....#4_.
    80007108:	0ff0000f 0b6f3823 0ff0000f 0b7f3c23     ....#8o.....#<..
    80007118:	0ff0000f 0d8f3023 0ff0000f 0c0f3427     ....#0......'4..
    80007128:	0ff0000f 0c1f3827 0ff0000f 0c2f3c27     ....'8......'</.
    80007138:	0ff0000f 0e3f3027 0ff0000f 0e4f3427     ....'0?.....'4O.
    80007148:	0ff0000f 0e5f3827 0ff0000f 0e6f3c27     ....'8_.....'<o.
    80007158:	0ff0000f 107f3027 0ff0000f 108f3427     ....'0......'4..
    80007168:	0ff0000f 109f3827 0ff0000f 10af3c27     ....'8......'<..
    80007178:	0ff0000f 12bf3027 0ff0000f 12cf3427     ....'0......'4..
    80007188:	0ff0000f 12df3827 0ff0000f 00100293     ....'8..........
    80007198:	005f3023 0ff0000f 0000006f 00000013     #0_.....o.......
	...
    80008520:	f57c4137 81397ae3 01302133 d9314fe3     7A|..z9.3!0..O1.
    80008530:	00c5951b 02b9b5b3 21c20213 00a9853b     ...........!;...
    80008540:	856749b7 1ede66b7 300ea073 da32df63     .Ig..f..s..0c.2.
    80008550:	c0209653 01e27233 01e6f6b3 0046c233     S. .3r......3.F.
    80008560:	aab6c7e3 af5fe6ef 00000000 00000000     ......_.........
	...
    80009210:	02d1453b 5cb69863 00093983 02a155bb     ;E..c..\.9...U..
    80009220:	b135d063 00000000 00000000 00000000     c.5.............
	...
    80009ce0:	00b0a023 bad56ee3 02a9e533 40d785bb     #....n..3......@
    80009cf0:	8000e937 002125b3 00200513 00251073     7....%!... .s.%.
    80009d00:	300eb073 00f59593 db290913 0066813b     s..0......).;.f.
    80009d10:	78b588e3 00000000 00000000 00000000     ...x............
	...
    8000aca0:	00a16133 40d5513b 01e97933 01e57533     3a..;Q.@3y..3u..
    8000acb0:	01254933 5754f237 d58fe16f 00000000     3I%.7.TWo.......
	...
