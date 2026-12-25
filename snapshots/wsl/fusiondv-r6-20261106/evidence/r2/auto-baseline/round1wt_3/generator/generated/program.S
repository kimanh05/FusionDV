# Disassembly of Cascade machine code; not assembly source

/tmp/fusiondv-r2-dqbiil/release/runs/auto-baseline/round1wt_3/generator/generated/program.elf:     file format elf64-littleriscv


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
    800000b4:	34c0d0ef          	jal	8000d400 <fromhost+0x9208>
    800000b8:	ae64461b          	.insn	4, 0xae64461b
    800000bc:	98b707bf b5e1cce5 	.insn	8, 0xb5e1cce598b707bf
    800000c4:	8f31                	xor	a4,a4,a2
    800000c6:	cfe9                	beqz	a5,800001a0 <tohost-0x3e60>
    800000c8:	a616                	fsd	ft5,264(sp)
    800000ca:	b9c8                	fsd	fa0,176(a1)
    800000cc:	687a958b          	.insn	4, 0x687a958b
    800000d0:	fc5a                	sd	s6,56(sp)
    800000d2:	281d                	addiw	a6,a6,7
    800000d4:	8a02                	jr	s4
    800000d6:	89d2                	mv	s3,s4
    800000d8:	c1f6                	sw	t4,192(sp)
    800000da:	999f 73da 4d04      	.insn	6, 0x4d0473da999f
    800000e0:	a889f5db          	.insn	4, 0xa889f5db
    800000e4:	f078                	sd	a4,224(s0)
    800000e6:	0000d243          	fmadd.s	ft4,ft1,ft0,ft0,unknown
	...
    800007e6:	0000                	unimp
    800007e8:	00004f17          	auipc	t5,0x4
    800007ec:	818f0f13          	addi	t5,t5,-2024 # 80004000 <tohost>
    800007f0:	0ff0000f          	fence
    800007f4:	001f3423          	sd	ra,8(t5)
    800007f8:	0ff0000f          	fence
    800007fc:	002f3823          	sd	sp,16(t5)
    80000800:	0ff0000f          	fence
    80000804:	003f3c23          	sd	gp,24(t5)
    80000808:	0ff0000f          	fence
    8000080c:	024f3023          	sd	tp,32(t5)
    80000810:	0ff0000f          	fence
    80000814:	025f3423          	sd	t0,40(t5)
    80000818:	0ff0000f          	fence
    8000081c:	026f3823          	sd	t1,48(t5)
    80000820:	0ff0000f          	fence
    80000824:	027f3c23          	sd	t2,56(t5)
    80000828:	0ff0000f          	fence
    8000082c:	048f3023          	sd	s0,64(t5)
    80000830:	0ff0000f          	fence
    80000834:	049f3423          	sd	s1,72(t5)
    80000838:	0ff0000f          	fence
    8000083c:	04af3823          	sd	a0,80(t5)
    80000840:	0ff0000f          	fence
    80000844:	04bf3c23          	sd	a1,88(t5)
    80000848:	0ff0000f          	fence
    8000084c:	06cf3023          	sd	a2,96(t5)
    80000850:	0ff0000f          	fence
    80000854:	06df3423          	sd	a3,104(t5)
    80000858:	0ff0000f          	fence
    8000085c:	06ef3823          	sd	a4,112(t5)
    80000860:	0ff0000f          	fence
    80000864:	06ff3c23          	sd	a5,120(t5)
    80000868:	0ff0000f          	fence
    8000086c:	090f3023          	sd	a6,128(t5)
    80000870:	0ff0000f          	fence
    80000874:	091f3423          	sd	a7,136(t5)
    80000878:	0ff0000f          	fence
    8000087c:	092f3823          	sd	s2,144(t5)
    80000880:	0ff0000f          	fence
    80000884:	093f3c23          	sd	s3,152(t5)
    80000888:	0ff0000f          	fence
    8000088c:	0b4f3023          	sd	s4,160(t5)
    80000890:	0ff0000f          	fence
    80000894:	0b5f3423          	sd	s5,168(t5)
    80000898:	0ff0000f          	fence
    8000089c:	0b6f3823          	sd	s6,176(t5)
    800008a0:	0ff0000f          	fence
    800008a4:	0b7f3c23          	sd	s7,184(t5)
    800008a8:	0ff0000f          	fence
    800008ac:	0d8f3023          	sd	s8,192(t5)
    800008b0:	0ff0000f          	fence
    800008b4:	0c0f3427          	fsd	ft0,200(t5)
    800008b8:	0ff0000f          	fence
    800008bc:	0c1f3827          	fsd	ft1,208(t5)
    800008c0:	0ff0000f          	fence
    800008c4:	0c2f3c27          	fsd	ft2,216(t5)
    800008c8:	0ff0000f          	fence
    800008cc:	0e3f3027          	fsd	ft3,224(t5)
    800008d0:	0ff0000f          	fence
    800008d4:	0e4f3427          	fsd	ft4,232(t5)
    800008d8:	0ff0000f          	fence
    800008dc:	0e5f3827          	fsd	ft5,240(t5)
    800008e0:	0ff0000f          	fence
    800008e4:	0e6f3c27          	fsd	ft6,248(t5)
    800008e8:	0ff0000f          	fence
    800008ec:	107f3027          	fsd	ft7,256(t5)
    800008f0:	0ff0000f          	fence
    800008f4:	108f3427          	fsd	fs0,264(t5)
    800008f8:	0ff0000f          	fence
    800008fc:	109f3827          	fsd	fs1,272(t5)
    80000900:	0ff0000f          	fence
    80000904:	10af3c27          	fsd	fa0,280(t5)
    80000908:	0ff0000f          	fence
    8000090c:	12bf3027          	fsd	fa1,288(t5)
    80000910:	0ff0000f          	fence
    80000914:	12cf3427          	fsd	fa2,296(t5)
    80000918:	0ff0000f          	fence
    8000091c:	12df3827          	fsd	fa3,304(t5)
    80000920:	0ff0000f          	fence
    80000924:	00100293          	li	t0,1
    80000928:	005f3023          	sd	t0,0(t5)
    8000092c:	0ff0000f          	fence
    80000930:	0000006f          	j	80000930 <tohost-0x36d0>
    80000934:	00000013          	nop
	...
    800019f0:	000202e7          	jalr	t0,tp # 0 <tohost-0x80004000>
	...

0000000080004000 <tohost>:
	...

00000000800041f8 <fromhost>:
	...
    8000bd3c:	79cf3704 777b219b c2df2a52 961da3dd     .7.y.!{wR*......
    8000bd4c:	50a97067 00000000 00000000 00000000     gp.P............
	...
    8000ca80:	9202811b b4208f63 1e228de3 ec218193     ....c. ..."...!.
    8000ca90:	01e1f1b3 01e17133 003141b3 00000013     ....3q...A1.....
    8000caa0:	00000013 0001e103 01e27233 01e1f1b3     ........3r......
    8000cab0:	0041c233 f3df41ef 00000000 00000000     3.A..A..........
	...
    8000d400:	e2000153 a81dd137 03a25093 af210113     S...7....P....!.
    8000d410:	0230f1bb 01e17133 01e27233 00224133     ..0.3q..3r..3A".
    8000d420:	00009237 23c20213 00016183 199f31b7     7......#.a...1..
    8000d430:	e4029863 00000000 00000000 00000000     c...............
	...
