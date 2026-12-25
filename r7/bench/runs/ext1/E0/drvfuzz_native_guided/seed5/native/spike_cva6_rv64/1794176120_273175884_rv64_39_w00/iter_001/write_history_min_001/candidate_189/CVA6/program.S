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
li x13, 0xef408c03c50fd471
li x14, 0xa7dc605f14a42f85
li x15, 0x92c679fe5ac68ea1
li x16, 0x8e7d9fa92f552770
li x17, 0x8cbc029fcff3db8e
li x18, 0x7e543018fef3a28e
li x19, 0xf3fcf60805950197
li x20, 0x9358f2a4da2f3627
li x8, 0xa64839133397eddc
fmv.d.x f13, x8
li x8, 0xd6d267b35b141b72
fmv.d.x f14, x8
li x8, 0xdc1cd33d828c74c0
fmv.d.x f15, x8
li x8, 0x97891db1bcc7935f
fmv.d.x f16, x8
li x8, 0xd306bf6bf4679e1a
fmv.d.x f17, x8
li x8, 0xaecbf4136c113147
fmv.d.x f18, x8
li x8, 0x1fe2075cb42df266
fmv.d.x f19, x8
li x8, 0x325703287f575708
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4abffcb779cd46a0
sd x10, 0(x9)
li x10, 0xe0bbffae5bfc8e8e
sd x10, 8(x9)
li x10, 0x752827e8c9aabc81
sd x10, 16(x9)
li x10, 0xd03f7aacd965cf6f
sd x10, 24(x9)
li x10, 0x269e76a6a1083a61
sd x10, 32(x9)
li x10, 0x3d92e4ceb04fe6cf
sd x10, 40(x9)
li x10, 0xcfc2e9424dd8d303
sd x10, 48(x9)
li x10, 0x599c2cb7af88d031
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919049
c.sdsp x20, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4531417697167809696 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 7009406982956532207 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f17, f15, f17, dyn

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
