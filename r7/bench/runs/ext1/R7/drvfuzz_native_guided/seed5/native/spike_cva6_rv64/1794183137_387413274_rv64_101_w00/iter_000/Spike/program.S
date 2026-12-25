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
li x13, 0xbf4c0c3dcfa598b2
li x14, 0x43ef5f8c6ebb522
li x15, 0x2a5d38adea084fb4
li x16, 0x53cf700d017f72f3
li x17, 0x1eb09097c7bc36b3
li x18, 0xd0bfca2146e62adf
li x19, 0x92e72c7f886e0fb1
li x20, 0xb80b85654483c2e9
li x8, 0xb6fbdb83b5a6d460
fmv.d.x f13, x8
li x8, 0x4e0eab0dc12b822d
fmv.d.x f14, x8
li x8, 0x528df4f2f3f897ba
fmv.d.x f15, x8
li x8, 0x9039db1f8cd22afb
fmv.d.x f16, x8
li x8, 0x26d70307c5dede49
fmv.d.x f17, x8
li x8, 0x6b04d3f88221d88c
fmv.d.x f18, x8
li x8, 0xa567a1dca6f704cd
fmv.d.x f19, x8
li x8, 0xfafd1a5ccd247870
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2bb1249e9222f00
sd x10, 0(x9)
li x10, 0x66f76509b440d8a2
sd x10, 8(x9)
li x10, 0xa5e11692ec5f69b5
sd x10, 16(x9)
li x10, 0x671d46e2b1bad199
sd x10, 24(x9)
li x10, 0xe8148c07b81985b6
sd x10, 32(x9)
li x10, 0xd5eabec1a3109c3a
sd x10, 40(x9)
li x10, 0x5177eaff04091107
sd x10, 48(x9)
li x10, 0x5c3e10d28e5ca9b4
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
divw x18, x20, x13
div x14, x15, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, dyn
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x20, x14
li x8, 2415919065
lh x15, 6(x8)
fminm.s f16, f19, f16
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x12)
fli.s f19, 8.0
csrrs x17, fflags, x0
c.nop
srliw x16, x17, 2
c.subw x13, x15
slliw x19, x13, 7
fcvt.wu.s x14, f18, rup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x16, x20
fli.d f15, 16.0
csrrs x16, fflags, x0
fcvt.lu.d x15, f15, rne
csrrs x20, fflags, x0
fmaxm.s f14, f14, f15
csrrs x16, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919046
lw x16, 3(x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x13, x17, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 7
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1328949619792922519 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1679196513377255821 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919056
c.lwsp x20, 0(sp)
fmadd.s f15, f18, f13, f18, rne
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -14
fence.i
csrrsi x16, dcsr, 22
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.s f13, f14, f20, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f13, f13, f14, f15, dyn
csrrs x17, fflags, x0
fleq.d x20, f18, f14
csrrs x20, fflags, x0
fsub.s f15, f14, f13, dyn
csrrs x19, fflags, x0
fli.s f18, 1.25
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x19, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x16
fsgnjn.d f20, f14, f16
csrrs x19, fflags, x0
fence.i
mulh x19, x16, x15
csrrwi x20, mscratch, 2
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
fle.d x13, f15, f17
csrrs x18, fflags, x0
fli.d f13, 4.0
csrrs x13, fflags, x0
fmaxm.d f19, f13, f20
csrrs x13, fflags, x0
mulhsu x20, x18, x16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
fence.i
fadd.s f18, f13, f14, rtz
csrrs x13, fflags, x0
li x10, 2415919059
lh x13, 5(x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x17
sll x14, x18, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x13
c.srai x15, 57
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x18, x19
c.ebreak
fclass.s x19, f16
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x18, x18
fsgnjx.d f17, f16, f18
csrrs x14, fflags, x0
feq.d x18, f13, f13
csrrs x18, fflags, x0
csrrsi x19, mcause, 15
fmv.x.d x16, f15
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, rtz
csrrs x13, fflags, x0
fence.i
fence.i
fsgnj.s f14, f15, f15
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x13
fence.i
li x11, 2415919054
c.lw x13, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919035
c.ldsp x18, 16(sp)
fcvt.w.d x19, f13, rmm
csrrs x19, fflags, x0
c.add x20, x13
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x20
fcvt.s.lu f16, x18, rne
csrrs x15, fflags, x0
fsgnjn.s f19, f20, f20
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x15, x13, -112
c.addw x13, x14
li x11, 2415919058
lhu x16, 13(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner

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