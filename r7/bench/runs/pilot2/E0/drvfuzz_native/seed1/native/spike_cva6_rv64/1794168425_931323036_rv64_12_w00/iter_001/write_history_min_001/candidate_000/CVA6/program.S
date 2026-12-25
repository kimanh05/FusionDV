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
li x13, 0x9431f20b5964dc01
li x14, 0xf02d7398a97edd61
li x15, 0xd97ceca7096edfe7
li x16, 0x52294633ff3dde5d
li x17, 0x33546bb4ef8e39
li x18, 0xd0bfcf3e2d914c5c
li x19, 0x94ef2882e9571c17
li x20, 0x85ef3634cda25dda
li x8, 0x47fb5e308361ff34
fmv.d.x f13, x8
li x8, 0xa0408d7a71e2b2ac
fmv.d.x f14, x8
li x8, 0xf0c974eec11e5298
fmv.d.x f15, x8
li x8, 0x3bc89bf7041d5466
fmv.d.x f16, x8
li x8, 0x7887b8c2609a6e95
fmv.d.x f17, x8
li x8, 0x302376c558c34b6
fmv.d.x f18, x8
li x8, 0xb5271d7625d10e2c
fmv.d.x f19, x8
li x8, 0xaadfdc8298115ccb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1286fd1a92ed0ce7
sd x10, 0(x9)
li x10, 0xc0becd2552d4634e
sd x10, 8(x9)
li x10, 0xd5fcc00262a4c7da
sd x10, 16(x9)
li x10, 0xbcaf49f6e09e7010
sd x10, 24(x9)
li x10, 0x7ce2bd9dcdd3e2c1
sd x10, 32(x9)
li x10, 0x508743f0e803f54a
sd x10, 40(x9)
li x10, 0xdaa3fc379c92775d
sd x10, 48(x9)
li x10, 0x3da94a40043ba72
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.s.d f19, f16, rne
csrrs x15, fflags, x0
fence.i
c.slli x18, 37
fmsub.s f18, f13, f17, f17, rmm
csrrs x18, fflags, x0
csrrwi x20, instret, 15
feq.s x17, f16, f19
csrrs x15, fflags, x0
li x8, 2415919032
ld x16, 11(x8)
rem x15, x13, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x16, f16, rtz
csrrs x13, fflags, x0
fmv.x.w x14, f14
csrrs x19, fflags, x0
li x12, 2415919057
c.ld x14, 16(x12)
csrrs x18, fflags, x0
fence.i
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x16, time, 28
fcvt.s.l f17, x15, rne
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x17, x20
li x11, 2415919032
c.lw x14, 12(x11)
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4911715488341101138 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 5713229010530040426 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f17, dyn # Post data-sensitive cleanup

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
