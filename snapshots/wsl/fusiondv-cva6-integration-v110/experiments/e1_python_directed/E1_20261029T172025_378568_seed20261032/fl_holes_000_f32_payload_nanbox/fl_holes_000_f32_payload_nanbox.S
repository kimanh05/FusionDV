.section .text.init,"ax",@progbits
.globl _start
_start:
    .option norvc
    csrw mie, zero
    li t0, 0x6000
    csrs mstatus, t0
    csrw fcsr, zero
    la s0, payload

    li t1, 0x00000000
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffff00000000
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffff00000000
    bne t2, t3, fail

    li t1, 0x80000000
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffff80000000
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffff80000000
    bne t2, t3, fail

    li t1, 0x3f800000
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffff3f800000
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffff3f800000
    bne t2, t3, fail

    li t1, 0xbf800000
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffffbf800000
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffffbf800000
    bne t2, t3, fail

    li t1, 0x7f800000
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffff7f800000
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffff7f800000
    bne t2, t3, fail

    li t1, 0xff800000
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffffff800000
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffffff800000
    bne t2, t3, fail

    li t1, 0x7fc00001
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffff7fc00001
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffff7fc00001
    bne t2, t3, fail

    li t1, 0x7f800001
    sw t1, 0(s0)
    li t2, -1
    sd t2, 8(s0)
    sd zero, 16(s0)
    flw ft0, 0(s0)
    # Raw FLEN=64 readback proves payload and all 32 NaN-box bits.
    fmv.x.d t2, ft0
    li t3, 0xffffffff7f800001
    bne t2, t3, fail
    fsw ft0, 8(s0)
    lwu t2, 8(s0)
    bne t2, t1, fail
    lwu t2, 12(s0)
    li t3, 0xffffffff
    bne t2, t3, fail
    # FSD gives a second independent memory check of the boxed value.
    fsd ft0, 16(s0)
    ld t2, 16(s0)
    li t3, 0xffffffff7f800001
    bne t2, t3, fail
    csrr t0, fflags
    bnez t0, fail
    j pass

pass:
    la t0, tohost
    li t1, 1
    sd t1, 0(t0)
stop:
    j stop
fail:
    la t0, tohost
    li t1, 3
    sd t1, 0(t0)
    j stop

.section .data
.align 4
payload: .space 128
trap_flag: .word 0
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
