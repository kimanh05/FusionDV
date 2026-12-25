# Disassembly of Cascade machine code; not assembly source

/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/orchestrator_v116/campaign_92a2d2889cad_1/generator/generated/program.elf:     file format elf64-littleriscv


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
    80000094:	01f00933          	add	s2,zero,t6
    80000098:	11890913          	addi	s2,s2,280
    8000009c:	09093007          	fld	ft0,144(s2)
    800000a0:	09893087          	fld	ft1,152(s2)
    800000a4:	0a093107          	fld	ft2,160(s2)
    800000a8:	0a893187          	fld	ft3,168(s2)
    800000ac:	0b093207          	fld	ft4,176(s2)
    800000b0:	0b893287          	fld	ft5,184(s2)
    800000b4:	0c093307          	fld	ft6,192(s2)
    800000b8:	0c893387          	fld	ft7,200(s2)
    800000bc:	0d093407          	fld	fs0,208(s2)
    800000c0:	0d893487          	fld	fs1,216(s2)
    800000c4:	0e093507          	fld	fa0,224(s2)
    800000c8:	00093083          	ld	ra,0(s2)
    800000cc:	00893103          	ld	sp,8(s2)
    800000d0:	01093183          	ld	gp,16(s2)
    800000d4:	01893203          	ld	tp,24(s2)
    800000d8:	02093283          	ld	t0,32(s2)
    800000dc:	02893303          	ld	t1,40(s2)
    800000e0:	03093383          	ld	t2,48(s2)
    800000e4:	03893403          	ld	s0,56(s2)
    800000e8:	04093483          	ld	s1,64(s2)
    800000ec:	04893503          	ld	a0,72(s2)
    800000f0:	05093583          	ld	a1,80(s2)
    800000f4:	05893603          	ld	a2,88(s2)
    800000f8:	06093683          	ld	a3,96(s2)
    800000fc:	06893703          	ld	a4,104(s2)
    80000100:	07093783          	ld	a5,112(s2)
    80000104:	07893803          	ld	a6,120(s2)
    80000108:	08093883          	ld	a7,128(s2)
    8000010c:	08893903          	ld	s2,136(s2)
    80000110:	071076ef          	jal	a3,80007980 <fromhost+0x3788>
    80000114:	0000                	unimp
    80000116:	0000                	unimp
    80000118:	bd19                	j	7fffff2e <tohost-0x40d2>
    8000011a:	5e74                	lw	a3,124(a2)
    8000011c:	6b5739bf 0c28aa87 	.insn	8, 0x0c28aa876b5739bf
    80000124:	f85aa80f          	.insn	4, 0xf85aa80f
    80000128:	6644                	ld	s1,136(a2)
    8000012a:	670a                	ld	a4,128(sp)
    8000012c:	4591                	li	a1,4
    8000012e:	ef82                	sd	zero,472(sp)
    80000130:	88ba                	mv	a7,a4
    80000132:	2321d243          	fmadd.d	ft4,ft3,fs2,ft4,unknown
    80000136:	9ee0                	.insn	2, 0x9ee0
    80000138:	5ad0                	lw	a2,52(a3)
    8000013a:	b7ea                	fsd	fs10,488(sp)
    8000013c:	0958                	addi	a4,sp,148
    8000013e:	0000f143          	fmadd.s	ft2,ft1,ft0,ft0
    80000142:	0000                	unimp
    80000144:	0000                	unimp
    80000146:	0000                	unimp
    80000148:	17ad                	addi	a5,a5,-21
    8000014a:	78a0                	ld	s0,112(s1)
    8000014c:	be5499a7          	.insn	4, 0xbe5499a7
    80000150:	a370                	fsd	fa2,192(a4)
    80000152:	2d99                	addiw	s11,s11,6
    80000154:	a2ae                	fsd	fa1,320(sp)
    80000156:	0089                	addi	ra,ra,2 # 2002 <tohost-0x80001ffe>
    80000158:	342c                	fld	fa1,104(s0)
    8000015a:	4a8a                	lw	s5,128(sp)
    8000015c:	5986                	lw	s3,96(sp)
    8000015e:	13297007          	.insn	4, 0x13297007
    80000162:	dd64                	sw	s1,124(a0)
    80000164:	8b86d597          	auipc	a1,0x8b86d
    80000168:	fe4c                	sd	a1,184(a2)
    8000016a:	2284                	fld	fs1,0(a3)
    8000016c:	1af6                	slli	s5,s5,0x3d
    8000016e:	2984                	fld	fs1,16(a1)
    80000170:	ecfd21ab          	.insn	4, 0xecfd21ab
    80000174:	1f78                	addi	a4,sp,956
    80000176:	417d                	li	sp,31
    80000178:	d7c6                	sw	a7,236(sp)
    8000017a:	7a8dd993          	.insn	4, 0x7a8dd993
    8000017e:	33ed                	addiw	t2,t2,-5
    80000180:	d0e05b37          	lui	s6,0xd0e05
    80000184:	84a0                	.insn	2, 0x84a0
    80000186:	540ad7a3          	.insn	4, 0x540ad7a3
    8000018a:	3b4c3e67          	.insn	4, 0x3b4c3e67
    8000018e:	d5714253          	.insn	4, 0xd5714253
    80000192:	5608                	lw	a0,40(a2)
    80000194:	9522                	add	a0,a0,s0
    80000196:	90a0                	.insn	2, 0x90a0
    80000198:	d701                	beqz	a4,800000a0 <tohost-0x3f60>
    8000019a:	0af9                	addi	s5,s5,30
    8000019c:	bc4e                	fsd	fs3,56(sp)
    8000019e:	ddee                	sw	s11,248(sp)
    800001a0:	d71a                	sw	t1,172(sp)
    800001a2:	ebf68387          	.insn	4, 0xebf68387
    800001a6:	cc25                	beqz	s0,8000021e <tohost-0x3de2>
    800001a8:	2fdf d25c b219      	.insn	6, 0xb219d25c2fdf
    800001ae:	5ad0                	lw	a2,52(a3)
    800001b0:	f5b91203          	lh	tp,-165(s2)
    800001b4:	280c                	fld	fa1,16(s0)
    800001b6:	f355                	bnez	a4,8000015a <tohost-0x3ea6>
	...
    800001c0:	0db2                	slli	s11,s11,0xc
    800001c2:	1a01                	addi	s4,s4,-32
    800001c4:	e18a                	sd	sp,192(sp)
    800001c6:	6724                	ld	s1,72(a4)
    800001c8:	0c2a5893          	.insn	4, 0x0c2a5893
    800001cc:	27d3978f          	.insn	4, 0x27d3978f
    800001d0:	bbdd                	j	7fffffc6 <tohost-0x403a>
    800001d2:	2a5f 4262 74d1      	.insn	6, 0x74d142622a5f
	...
    800001e0:	f9b1                	bnez	a1,80000134 <tohost-0x3ecc>
    800001e2:	b2a1                	j	7ffffb2a <tohost-0x44d6>
    800001e4:	d248                	sw	a0,36(a2)
    800001e6:	4a5a                	lw	s4,148(sp)
    800001e8:	a98d                	j	8000065a <tohost-0x39a6>
    800001ea:	98f8                	.insn	2, 0x98f8
    800001ec:	d125                	beqz	a0,8000014c <tohost-0x3eb4>
    800001ee:	3d16                	fld	fs10,352(sp)
    800001f0:	a130                	fsd	fa2,64(a0)
    800001f2:	47e0                	lw	s0,76(a5)
    800001f4:	35a6                	fld	fa1,104(sp)
    800001f6:	6a28                	ld	a0,80(a2)
    800001f8:	f068                	sd	a0,224(s0)
    800001fa:	0f6c                	addi	a1,sp,924
    800001fc:	7346                	ld	t1,112(sp)
    800001fe:	8af2                	mv	s5,t3
	...
    8000117c:	00003f17          	auipc	t5,0x3
    80001180:	e84f0f13          	addi	t5,t5,-380 # 80004000 <tohost>
    80001184:	0ff0000f          	fence
    80001188:	001f3423          	sd	ra,8(t5)
    8000118c:	0ff0000f          	fence
    80001190:	002f3823          	sd	sp,16(t5)
    80001194:	0ff0000f          	fence
    80001198:	003f3c23          	sd	gp,24(t5)
    8000119c:	0ff0000f          	fence
    800011a0:	024f3023          	sd	tp,32(t5)
    800011a4:	0ff0000f          	fence
    800011a8:	025f3423          	sd	t0,40(t5)
    800011ac:	0ff0000f          	fence
    800011b0:	026f3823          	sd	t1,48(t5)
    800011b4:	0ff0000f          	fence
    800011b8:	027f3c23          	sd	t2,56(t5)
    800011bc:	0ff0000f          	fence
    800011c0:	048f3023          	sd	s0,64(t5)
    800011c4:	0ff0000f          	fence
    800011c8:	049f3423          	sd	s1,72(t5)
    800011cc:	0ff0000f          	fence
    800011d0:	04af3823          	sd	a0,80(t5)
    800011d4:	0ff0000f          	fence
    800011d8:	04bf3c23          	sd	a1,88(t5)
    800011dc:	0ff0000f          	fence
    800011e0:	06cf3023          	sd	a2,96(t5)
    800011e4:	0ff0000f          	fence
    800011e8:	06df3423          	sd	a3,104(t5)
    800011ec:	0ff0000f          	fence
    800011f0:	06ef3823          	sd	a4,112(t5)
    800011f4:	0ff0000f          	fence
    800011f8:	06ff3c23          	sd	a5,120(t5)
    800011fc:	0ff0000f          	fence
    80001200:	090f3023          	sd	a6,128(t5)
    80001204:	0ff0000f          	fence
    80001208:	091f3423          	sd	a7,136(t5)
    8000120c:	0ff0000f          	fence
    80001210:	092f3823          	sd	s2,144(t5)
    80001214:	0ff0000f          	fence
    80001218:	093f3c23          	sd	s3,152(t5)
    8000121c:	0ff0000f          	fence
    80001220:	0b4f3023          	sd	s4,160(t5)
    80001224:	0ff0000f          	fence
    80001228:	0b5f3423          	sd	s5,168(t5)
    8000122c:	0ff0000f          	fence
    80001230:	0b6f3823          	sd	s6,176(t5)
    80001234:	0ff0000f          	fence
    80001238:	0b7f3c23          	sd	s7,184(t5)
    8000123c:	0ff0000f          	fence
    80001240:	0d8f3023          	sd	s8,192(t5)
    80001244:	0ff0000f          	fence
    80001248:	0c0f3427          	fsd	ft0,200(t5)
    8000124c:	0ff0000f          	fence
    80001250:	0c1f3827          	fsd	ft1,208(t5)
    80001254:	0ff0000f          	fence
    80001258:	0c2f3c27          	fsd	ft2,216(t5)
    8000125c:	0ff0000f          	fence
    80001260:	0e3f3027          	fsd	ft3,224(t5)
    80001264:	0ff0000f          	fence
    80001268:	0e4f3427          	fsd	ft4,232(t5)
    8000126c:	0ff0000f          	fence
    80001270:	0e5f3827          	fsd	ft5,240(t5)
    80001274:	0ff0000f          	fence
    80001278:	0e6f3c27          	fsd	ft6,248(t5)
    8000127c:	0ff0000f          	fence
    80001280:	107f3027          	fsd	ft7,256(t5)
    80001284:	0ff0000f          	fence
    80001288:	108f3427          	fsd	fs0,264(t5)
    8000128c:	0ff0000f          	fence
    80001290:	109f3827          	fsd	fs1,272(t5)
    80001294:	0ff0000f          	fence
    80001298:	10af3c27          	fsd	fa0,280(t5)
    8000129c:	0ff0000f          	fence
    800012a0:	12bf3027          	fsd	fa1,288(t5)
    800012a4:	0ff0000f          	fence
    800012a8:	12cf3427          	fsd	fa2,296(t5)
    800012ac:	0ff0000f          	fence
    800012b0:	12df3827          	fsd	fa3,304(t5)
    800012b4:	0ff0000f          	fence
    800012b8:	00100293          	li	t0,1
    800012bc:	005f3023          	sd	t0,0(t5)
    800012c0:	0ff0000f          	fence
    800012c4:	0000006f          	j	800012c4 <tohost-0x2d3c>
    800012c8:	00000013          	nop
	...
    80003ce0:	c6d08be3          	beq	ra,a3,80003956 <tohost-0x6aa>
    80003ce4:	00e33023          	sd	a4,0(t1)
    80003ce8:	00009437          	lui	s0,0x9
    80003cec:	0054b023          	sd	t0,0(s1)
    80003cf0:	79440413          	addi	s0,s0,1940 # 9794 <tohost-0x7fffa86c>
    80003cf4:	06000793          	li	a5,96
    80003cf8:	00379073          	fscsr	a5
    80003cfc:	01e47433          	and	s0,s0,t5
    80003d00:	01e2f2b3          	and	t0,t0,t5
    80003d04:	0082c433          	xor	s0,t0,s0
    80003d08:	00010737          	lui	a4,0x10
    80003d0c:	d1870713          	addi	a4,a4,-744 # fd18 <tohost-0x7fff42e8>
    80003d10:	01e77733          	and	a4,a4,t5
    80003d14:	01e1f1b3          	and	gp,gp,t5
    80003d18:	00e1c733          	xor	a4,gp,a4
    80003d1c:	ee2df337          	lui	t1,0xee2df
    80003d20:	00072283          	lw	t0,0(a4)
    80003d24:	00343023          	sd	gp,0(s0)
    80003d28:	89030313          	addi	t1,t1,-1904 # ffffffffee2de890 <fromhost+0xffffffff6e2da698>
    80003d2c:	01e37333          	and	t1,t1,t5
    80003d30:	01e6f6b3          	and	a3,a3,t5
    80003d34:	0066c333          	xor	t1,a3,t1
    80003d38:	021684bb          	mulw	s1,a3,ra
    80003d3c:	ee2d74b7          	lui	s1,0xee2d7
    80003d40:	f7048493          	addi	s1,s1,-144 # ffffffffee2d6f70 <fromhost+0xffffffff6e2d2d78>
    80003d44:	00e33023          	sd	a4,0(t1)
    80003d48:	01e4f4b3          	and	s1,s1,t5
    80003d4c:	01e6f6b3          	and	a3,a3,t5
    80003d50:	0096c4b3          	xor	s1,a3,s1
    80003d54:	ee2d0737          	lui	a4,0xee2d0
    80003d58:	17c70713          	addi	a4,a4,380 # ffffffffee2d017c <fromhost+0xffffffff6e2cbf84>
    80003d5c:	0077d333          	srl	t1,a5,t2
    80003d60:	d2f2d563          	bge	t0,a5,8000328a <tohost-0xd76>
    80003d64:	c020f353          	fcvt.l.s	t1,ft1
    80003d68:	00000313          	li	t1,0
    80003d6c:	00331073          	fscsr	t1
    80003d70:	01e77733          	and	a4,a4,t5
    80003d74:	01e6f6b3          	and	a3,a3,t5
    80003d78:	00e6c733          	xor	a4,a3,a4
    80003d7c:	2a71b293          	sltiu	t0,gp,679
    80003d80:	7a3781b7          	lui	gp,0x7a378
    80003d84:	000482e7          	jalr	t0,s1
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    80004aa0:	79430313 01e37333 01e2f2b3 0062c333     ..Cy3s......3.b.
    80004ab0:	a2e2d863 00000000 00000000 00000000     c...............
	...
    80006ed0:	0231d733 01e7f7b3 01e77733 00f747b3     3.1.....3w...G..
    80006ee0:	7036f313 00009337 00048493 01e4f4b3     ..6p7...........
    80006ef0:	01e1f1b3 0091c4b3 6e2d16b7 b1e1e417     ..........-n....
    80006f00:	000782e7 00000000 00000000 00000000     ................
	...
    80007760:	f8e68693 01e6f6b3 01e97933 00d946b3     ........3y...F..
    80007770:	029454b3 0006a183 800101b7 02d6c6bb     .T..............
    80007780:	9894e9e3 89018193 d4d85a63 01e1f1b3     ........cZ......
    80007790:	01e4f4b3 0034c1b3 00b490bb 0051b023     ......4.....#.Q.
    800077a0:	5d64b0b7 ac618b63 00a6d6bb 0013149b     ..d]c.a.........
    800077b0:	ef508093 000004b7 01e0f0b3 01e57533     ..P.........3u..
    800077c0:	001540b3 00000013 00000013 0000e783     .@..............
    800077d0:	00d1d433 800057b7 aa178793 ee137a63     3....W......cz..
	...
    80007980:	02b576bb e6e71563 4006033b 038736b7     .v..c...;..@.6..
    80007990:	e00211d3 d0210353 6a335d63 346319e3     ....S.!.c]3j..c4
    800079a0:	0065b1b3 da61eee3 00000000 00000000     ..e...a.........
	...
    80007f70:	0256c433 33018193 16546463 00000000     3.V....3cdT.....
	...
    800080e0:	000706e7 00000000 00000000 00000000     ................
	...
    8000ebd8:	c404d4e7 7cfc920e 915f1635 58c4be52     .......|5._.R..X
    8000ebe8:	873a6470 c8c1a251 b9360533 69135957     pd:.Q...3.6.WY.i
    8000ebf8:	86d06a56 620f8ce5 75c81394 8422e842     Vj.....b...uB.".
    8000ec08:	38ca3296 4adff7dc 00000000 00000000     .2.8...J........
	...
