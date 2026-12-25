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
li x13, 0x6b3450b5a83d4191
li x14, 0x231a06914889f035
li x15, 0xa3e03124394b165
li x16, 0x3044258faa074c7e
li x17, 0x21a71c157539621b
li x18, 0xdb2d460962833618
li x19, 0xf084077805b94718
li x20, 0x3e5f6f8f6ca8ac25
li x8, 0x27cfa72f73c97f13
fmv.d.x f13, x8
li x8, 0x35d27a26a2a83663
fmv.d.x f14, x8
li x8, 0x4485ff6d53cb40f7
fmv.d.x f15, x8
li x8, 0xf44ce595daded3a
fmv.d.x f16, x8
li x8, 0x23013fa2c55b5ae7
fmv.d.x f17, x8
li x8, 0x728feba6e3c572b
fmv.d.x f18, x8
li x8, 0xe949ba1d2f004aff
fmv.d.x f19, x8
li x8, 0x9b46f5926926dd1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x30a13237f6148cb2
sd x10, 0(x9)
li x10, 0x2062edf05893bd44
sd x10, 8(x9)
li x10, 0x7c098519dad330cf
sd x10, 16(x9)
li x10, 0xe1bd92f22cb43548
sd x10, 24(x9)
li x10, 0x57eb84456bb5950f
sd x10, 32(x9)
li x10, 0xc718f6f6384b9690
sd x10, 40(x9)
li x10, 0xeabb451d561e1032
sd x10, 48(x9)
li x10, 0x7340a84ebadf0ef
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3337944451 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3194381151 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f14, dyn # Post data-sensitive cleanup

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
