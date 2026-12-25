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
li x13, 0x421b5d820686afc3
li x14, 0x2f5e0c49f0202b5d
li x15, 0x29d430b47a70a1a3
li x16, 0xc463d32a1c7b9734
li x17, 0x75a76b87a4f82f5e
li x18, 0xe193815aa798771d
li x19, 0xeafbf490845c1f7a
li x20, 0x135668dbebbd3cfa
li x8, 0x8985806c4c4bf77e
fmv.d.x f13, x8
li x8, 0x3f49f989ab4a4715
fmv.d.x f14, x8
li x8, 0x7421933741737b2a
fmv.d.x f15, x8
li x8, 0x6bcf9ba46a8b1270
fmv.d.x f16, x8
li x8, 0x5b80eca73091806
fmv.d.x f17, x8
li x8, 0x45495c253115091a
fmv.d.x f18, x8
li x8, 0x2df066f7ea86b0
fmv.d.x f19, x8
li x8, 0x440d6c325c9cd842
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x80f288ec9ec7eae1
sd x10, 0(x9)
li x10, 0x85b947daa0504a8b
sd x10, 8(x9)
li x10, 0x9d26a53780668ef7
sd x10, 16(x9)
li x10, 0x9496d377d1ab82fd
sd x10, 24(x9)
li x10, 0x910c6b265076dbc9
sd x10, 32(x9)
li x10, 0x259a174ac2dcb81c
sd x10, 40(x9)
li x10, 0x834795883585ca6
sd x10, 48(x9)
li x10, 0xca7b6b77ec3b1c85
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x15, x19
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x19
addi x13, x17, 1272
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x13, 7
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x15
c.mv x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f17, f18, f14, f17, rtz
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 16(sp)
fminm.d f16, f14, f13
csrrs x17, fflags, x0
mulhu x16, x14, x15
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
divuw x16, x19, x13
fmul.s f19, f17, f17, rmm
csrrs x20, fflags, x0
divw x16, x17, x15
addi x18, x13, -1659
froundnx.s f17, f19, rmm
csrrs x19, fflags, x0
fmv.x.d x16, f19
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x14, 25
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x14, x16
mulhsu x13, x18, x18
fcvt.lu.d x14, f19, rmm
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fmaxm.d f15, f13, f18
csrrs x13, fflags, x0
ori x14, x15, -185
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
rem x16, x18, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x15, x18, x14
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x18
fcvt.d.l f17, x18, rdn
csrrs x16, fflags, x0
c.slli x14, 8
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x15, x16
fminm.d f16, f19, f13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x15, 598016
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f20, x15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x14, f13, f13
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, 8
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x19, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rmm
csrrs x13, fflags, x0
fminm.s f19, f14, f19
csrrs x15, fflags, x0
li x12, 2415919036
fld f17, 6(x12)
csrrs x15, fflags, x0
li x14, -1906499877462396151
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, cycle, x14
csrrci x14, dscratch1, 30
fence.i
li x11, 2415919037
sh x17, 15(x11)
fence.i
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
li x12, 2415919064
fld f18, 8(x12)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvtmod.w.d x15, f19, rtz
csrrs x18, fflags, x0
li x2, 2415919058
c.lwsp x15, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x18, f15, rmm
csrrs x14, fflags, x0
csrrci x17, fflags, 6
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f15, f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x20, f20, f18
csrrs x17, fflags, x0
fence.i
fence.i
fence.i
remuw x19, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -31
c.li x19, -11
fcvt.w.s x13, f15, rmm
csrrs x17, fflags, x0
fli.s f19, 16.0
csrrs x20, fflags, x0
fltq.s x19, f17, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.s x13, f13, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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