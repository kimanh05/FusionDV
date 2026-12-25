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
li x13, 0x9ca3d522863fa807
li x14, 0x6a0df70ca7b4b36
li x15, 0xdcc7392b314d3f66
li x16, 0xfaa1d9da667f4cba
li x17, 0x7f09b4d778d9edd1
li x18, 0xa58cc5d6be131607
li x19, 0x481f8b291f03d3c
li x20, 0x4db03ecdf6f11f0c
li x8, 0xfa5fdef4e3086e5f
fmv.d.x f13, x8
li x8, 0x8727a30c55017d32
fmv.d.x f14, x8
li x8, 0x5777a6f41da172b
fmv.d.x f15, x8
li x8, 0x42900db8112c7467
fmv.d.x f16, x8
li x8, 0x62d55c9df3be99d8
fmv.d.x f17, x8
li x8, 0xb2dff1b65049893c
fmv.d.x f18, x8
li x8, 0x85dd38da8b3a5a5b
fmv.d.x f19, x8
li x8, 0xa239dea2772b4c6b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4beb5aebefa68800
sd x10, 0(x9)
li x10, 0x187b56f82c7d22e5
sd x10, 8(x9)
li x10, 0xad6518170e3c35e9
sd x10, 16(x9)
li x10, 0x2976f7d19050f364
sd x10, 24(x9)
li x10, 0x9691bbacaf2506ba
sd x10, 32(x9)
li x10, 0x309d3b5e359a4a8f
sd x10, 40(x9)
li x10, 0x7b725131769b18bb
sd x10, 48(x9)
li x10, 0xecc069cfb5d47493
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
li x12, 2415919062
fsd f15, 9(x12)
csrrs x15, fflags, x0
li x19, 6745455248950002360
csrrw x20, mtval2, x19
c.addw x14, x13
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 2(x12)
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x20
slti x15, x16, -103
fcvt.s.wu f14, x20, rup
csrrs x16, fflags, x0
li x2, 2415919034
c.ldsp x18, 8(sp)
fcvt.d.wu f15, x13
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x20, x16, x18
flt.d x13, f16, f19
csrrs x14, fflags, x0
fsub.d f18, f17, f17, rmm
csrrs x13, fflags, x0
and x17, x13, x15
li x2, 2415919067
c.swsp x14, 8(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x15
fdiv.s f18, f13, f17, rdn
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rne
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x15, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -300399193823747356 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
mulhu x19, x15, x20
fence.i
c.xor x13, x14
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 5(x9)
mulw x16, x13, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x13
fence.tso
fminm.d f16, f19, f13
csrrs x13, fflags, x0
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x18
c.addiw x14, 8
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, dyn
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x20
li x10, 2415919066
fsd f15, 16(x10)
csrrs x20, fflags, x0
li x8, 2415919042
c.sd x15, 16(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x14
fminm.d f20, f17, f20
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x17, f15, f15
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919044
fsd f15, 16(x10)
csrrs x20, fflags, x0
fcvt.w.d x13, f14, rmm
csrrs x19, fflags, x0
fcvtmod.w.d x14, f15, rtz
csrrs x14, fflags, x0
fence ior, rw
fcvt.w.s x14, f17, dyn
csrrs x19, fflags, x0
fcvt.l.d x14, f17, dyn
csrrs x15, fflags, x0
c.lui x13, 0xfffed
fmv.x.w x16, f14
csrrs x14, fflags, x0
fsgnj.s f20, f17, f17
csrrs x19, fflags, x0
fence.i
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x14
csrrci x17, dscratch0, 12
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 4(x11)
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x19
csrrsi x15, mcause, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f15, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, dyn
csrrs x14, fflags, x0
fcvt.l.s x16, f15, rne
csrrs x20, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x18, x19, x13
fence.i
c.addiw x19, -19
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 15(x10)
c.srli x13, 39
mulw x14, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f18, f15
csrrs x13, fflags, x0
csrrsi x20, cycle, 27
fence.i
sllw x15, x20, x15
c.srli x14, 12
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x13, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x17, f13, f16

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