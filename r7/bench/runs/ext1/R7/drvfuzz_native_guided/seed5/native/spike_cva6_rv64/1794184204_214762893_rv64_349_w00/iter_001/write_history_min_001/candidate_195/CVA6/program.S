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
li x13, 0xbcd050bff23874f4
li x14, 0x8c856743352137a0
li x15, 0x5c4cb1672e77967b
li x16, 0xc739013c60a636e4
li x17, 0x4b4d313533d470f8
li x18, 0x860b022ff030e1a3
li x19, 0xd8ef318ce140fdeb
li x20, 0x5a2ea3a1d6c365c4
li x8, 0x1a500a53eee881be
fmv.d.x f13, x8
li x8, 0xca86e2504bcedf19
fmv.d.x f14, x8
li x8, 0x50a6812c9c888a30
fmv.d.x f15, x8
li x8, 0xa75dca1111c2c1a5
fmv.d.x f16, x8
li x8, 0x27e1ba069faa266f
fmv.d.x f17, x8
li x8, 0x21549e86382c97ce
fmv.d.x f18, x8
li x8, 0xe7fcee5672f3e8d7
fmv.d.x f19, x8
li x8, 0x2eb672ab366b848
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc06aefc32795fa03
sd x10, 0(x9)
li x10, 0xa8490f6a96efcbde
sd x10, 8(x9)
li x10, 0xcf16ab61b986a7aa
sd x10, 16(x9)
li x10, 0x71ac9e07892f06d0
sd x10, 24(x9)
li x10, 0xba36e526004607d4
sd x10, 32(x9)
li x10, 0xd2f65a6a9a6ae566
sd x10, 40(x9)
li x10, 0x20a3a78e93b9bec1
sd x10, 48(x9)
li x10, 0x1bfbc3309d63685c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 625624157 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 21285619 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f18, dyn # Post data-sensitive cleanup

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
