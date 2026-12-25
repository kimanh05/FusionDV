    .section .text
    .globl   _start

_start:
    la       t0, trap_handler
    csrw     mtvec, t0

    csrr     t0, mstatus
    li       t1, 0x00003000         # enable FPU (FS = 0b11)
    or       t0, t0, t1
    csrw     mstatus, t0
    csrw     fcsr, x0               # clear floating-point status

    j        user_code

user_code:
li x13, 0x3e47339df8d63749
li x14, 0xc2ee1555a57e4ffd
li x15, 0xb4adc94d66d602f2
li x16, 0xc78a4fb0601aaa67
li x17, 0xa485a8d37c973baa
li x18, 0xfa4c4098fcd47d85
li x19, 0xc732f1ef15f9e48b
li x20, 0xbb2f05e0122cedfd
li x8, 0x74898b55bb59ab5d
fmv.d.x f13, x8
li x8, 0xb4eb1c8778af9028
fmv.d.x f14, x8
li x8, 0x12b239fda75dc9dc
fmv.d.x f15, x8
li x8, 0x19e56b0cbe11455b
fmv.d.x f16, x8
li x8, 0x2cfef6bc75a9292e
fmv.d.x f17, x8
li x8, 0x9840c698fba73c58
fmv.d.x f18, x8
li x8, 0xece51497d961fe6a
fmv.d.x f19, x8
li x8, 0xe525f5bc12dc2f22
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x328084ef311f9edf
sd x10, 0(x9)
li x10, 0xce8390b81de3d115
sd x10, 8(x9)
li x10, 0x2ad535b177ec03b
sd x10, 16(x9)
li x10, 0x4a2407b4ef4786e1
sd x10, 24(x9)
li x10, 0x260173f7a18dab8d
sd x10, 32(x9)
li x10, 0x8e93201ce21eecfd
sd x10, 40(x9)
li x10, 0xe4ee69629387724b
sd x10, 48(x9)
li x10, 0xf4dd2bddfee1eeee
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
ori x13, x17, 1058
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f15, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x20, 1625
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmadd.d f16, f15, f17, f13, dyn
csrrs x13, fflags, x0
li x8, 2415919034
ld x14, 16(x8)
c.srli x15, 35
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x9)
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4016289349 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 312461293 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0

exit:
    li       t0, 1                  # always report success (exit code 0)
    la       t1, tohost
    sd       t0, 0(t1)
1:
    j        1b

    .align   2
trap_handler:
    csrr     t0, mepc               # offending PC
    csrr     t1, mcause             # trap cause
    slli     t5, t1, 1              # clear interrupt bit -> synchronous cause only
    srli     t1, t5, 1

    li       t2, 2                  # default length (compressed)
    li       t3, 2                  # illegal instruction -> mtval holds encoding
    beq      t1, t3, use_mtval
    li       t3, 1                  # instruction access fault
    beq      t1, t3, update_mepc
    li       t3, 12                 # instruction page fault
    beq      t1, t3, update_mepc

    lhu      t4, 0(t0)              # fetch lower half-word of instruction
    j        decode_length

use_mtval:
    csrr     t4, mtval              # mtval contains the faulting instruction

decode_length:
    andi     t4, t4, 3
    li       t3, 3
    bne      t4, t3, compressed_len
    li       t2, 4                  # standard 32-bit instruction
    j        update_mepc

compressed_len:
    li       t2, 2                  # compressed instruction

update_mepc:
    add      t0, t0, t2             # skip offending instruction
    csrw     mepc, t0
    csrw     mcause, x0
    csrw     mtval, x0
    csrw     mip, x0
    mret

    .section .tohost,"aw",@progbits
    .align   6
    .globl   tohost
    .globl   fromhost
tohost:
    .dword  0
fromhost:
    .dword  0
