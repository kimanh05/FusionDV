    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status

    # Relax PMP: one NAPOT entry covers the full address space to allow S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0

    j       user_code

user_code:
li x13, 0x9a78791b26e6c411
li x14, 0x478d81c22754afc7
li x15, 0x9836ef4315d1355c
li x16, 0x54f99e2b91060cd7
li x17, 0x861fefe959b5215f
li x18, 0x750283e3d4fc5a82
li x19, 0xe5d70a565da4fcd6
li x20, 0x3c31f009a8fddc76
li x8, 0x1d79b4138a72cd4c
fmv.d.x f13, x8
li x8, 0xa81543a7509d2b14
fmv.d.x f14, x8
li x8, 0x47ee4ee13d3dc342
fmv.d.x f15, x8
li x8, 0x4c95b43168c00dee
fmv.d.x f16, x8
li x8, 0x7bea3d3691b27268
fmv.d.x f17, x8
li x8, 0xf01ccbde985403bc
fmv.d.x f18, x8
li x8, 0x55b313baf659879e
fmv.d.x f19, x8
li x8, 0x876fdbe936fabf47
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca5c70bbad196bde
sd x10, 0(x9)
li x10, 0x52ffa4d713693d72
sd x10, 8(x9)
li x10, 0x5cad31e6165100da
sd x10, 16(x9)
li x10, 0xa12550cfb82baa8
sd x10, 24(x9)
li x10, 0x22732628eab37965
sd x10, 32(x9)
li x10, 0xc79e6f46520ed462
sd x10, 40(x9)
li x10, 0x654faa6bf2fbef03
sd x10, 48(x9)
li x10, 0xd2774caf451a3ffe
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x18
csrrwi x16, mtval, 0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 9(x8)
fminm.s f18, f20, f19
csrrs x13, fflags, x0
fnmsub.s f14, f13, f18, f18, rmm
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x20, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x17, x19, x15
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 4(x10)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 3(x8)
mulhsu x20, x13, x13
fence.i
li x10, 2415919041
sw x15, 15(x10)
fmsub.s f19, f15, f13, f15, dyn
csrrs x18, fflags, x0
fence.i
li x11, 2415919032
c.sd x14, 16(x11)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x14
c.addiw x14, -8
or x18, x19, x19
slli x19, x17, 23
li x10, 2415919037
c.sw x14, 8(x10)
divw x16, x13, x14
mulhsu x13, x16, x13
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x13, x19, -633
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x20
li x2, 2415919068
c.lwsp x19, 0(sp)
fmaxm.s f16, f20, f17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x20, x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x11, 2415919051
lhu x20, 4(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.andi x13, -25
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x10, 2415919055
flw f20, 6(x10)
csrrs x19, fflags, x0
fence iow, r
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -19
srli x18, x18, 54
fminm.d f19, f16, f14
csrrs x16, fflags, x0
froundnx.d f13, f16, rup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7791869835411973585 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8912898626331062435 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f15, x19, dyn
csrrs x17, fflags, x0
fsqrt.s f14, f15, dyn
csrrs x14, fflags, x0
li x17, 7317181123953011050
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x17
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 3(x8)
fmsub.s f14, f14, f16, f17, rmm
csrrs x13, fflags, x0
fmv.x.w x19, f13
csrrs x16, fflags, x0
flt.d x16, f16, f18
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, rmm
csrrs x19, fflags, x0
fcvt.s.wu f14, x18, rdn
csrrs x16, fflags, x0
fence.i
fcvtmod.w.d x14, f16, rtz
csrrs x13, fflags, x0
mulhsu x16, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fnmadd.s f14, f16, f20, f16, rdn
csrrs x16, fflags, x0
c.mv x13, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x20, x13, 2031
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rne
csrrs x20, fflags, x0
fle.d x17, f20, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
feq.s x18, f14, f14
csrrs x13, fflags, x0
c.li x20, 31
fmax.s f13, f16, f16
csrrs x14, fflags, x0
c.xor x14, x15
fnmadd.s f13, f15, f17, f17, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3716716457 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3545880106 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.wu f16, x20
csrrs x14, fflags, x0
divuw x15, x18, x15
fmul.d f13, f17, f20, rup
csrrs x15, fflags, x0
c.li x13, -20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 9(x11)
csrrs x20, fflags, x0
fsgnj.d f18, f16, f15
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x12)
c.nop
fclass.d x20, f17
csrrs x19, fflags, x0
fence.i

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will actually adjust mepc to skip this spot


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096
    

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0