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
li x13, 0x872b0a6cc3e0d878
li x14, 0x56a987828170b334
li x15, 0xb68a093cc5f347f4
li x16, 0x900e98193fd49202
li x17, 0xfffc1400cb6b78ed
li x18, 0xfef2f838c9c27570
li x19, 0x8eaf33f3333b3644
li x20, 0x940eb0ae3d0c9dd3
li x8, 0xf9deb5d99fcf6721
fmv.d.x f13, x8
li x8, 0x1ca2f7997141cc2e
fmv.d.x f14, x8
li x8, 0x9eb896935c1c623
fmv.d.x f15, x8
li x8, 0x1e46068ec32311d4
fmv.d.x f16, x8
li x8, 0xa14935b20ad0eaca
fmv.d.x f17, x8
li x8, 0x91c872f22441fbad
fmv.d.x f18, x8
li x8, 0x461a1872ad0c41ea
fmv.d.x f19, x8
li x8, 0xc81134e8104d3401
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4ecb2701fa200cf
sd x10, 0(x9)
li x10, 0xfd518003a5a00569
sd x10, 8(x9)
li x10, 0x7f0f768996c626fe
sd x10, 16(x9)
li x10, 0xcc43fc2ee69d5e95
sd x10, 24(x9)
li x10, 0x5a6a915f870c8070
sd x10, 32(x9)
li x10, 0x90a0f902c55f505a
sd x10, 40(x9)
li x10, 0x100be30ef74a93bf
sd x10, 48(x9)
li x10, 0xa292794939d134bd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6044250699329224367 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4167967060925272874 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f17, dyn # Post data-sensitive cleanup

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
