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
li x13, 0x65980e7679be9152
li x14, 0x344d57b4a9be60b1
li x15, 0x55360cdcf8b430ce
li x16, 0x5ec6a4e34ad924d9
li x17, 0xaba18a2a8ec7e036
li x18, 0x60adf978a0c1e10e
li x19, 0x7241b52e69ac0d6d
li x20, 0x81bdd7cdadb48b7f
li x8, 0x84df5de48bc886e5
fmv.d.x f13, x8
li x8, 0x8bfb40b2fee524b7
fmv.d.x f14, x8
li x8, 0xea93de48440cad94
fmv.d.x f15, x8
li x8, 0xedb2675444b85c27
fmv.d.x f16, x8
li x8, 0x744634aaab4230e3
fmv.d.x f17, x8
li x8, 0x49a5798ece881cae
fmv.d.x f18, x8
li x8, 0xafe4c74298e19045
fmv.d.x f19, x8
li x8, 0x604d82530a1950b7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6432c9ce04430c
sd x10, 0(x9)
li x10, 0xafad6d0a0e41eb85
sd x10, 8(x9)
li x10, 0x5e9afb6dce471d83
sd x10, 16(x9)
li x10, 0xec32a3ded121c70f
sd x10, 24(x9)
li x10, 0xf9260bfa033b2d05
sd x10, 32(x9)
li x10, 0x35b3147648ba1c85
sd x10, 40(x9)
li x10, 0x4a6ba15d053ac79b
sd x10, 48(x9)
li x10, 0x8157d3ec9783a881
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5845547505579853745 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4771645326585195361 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f19, dyn # Post data-sensitive cleanup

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
