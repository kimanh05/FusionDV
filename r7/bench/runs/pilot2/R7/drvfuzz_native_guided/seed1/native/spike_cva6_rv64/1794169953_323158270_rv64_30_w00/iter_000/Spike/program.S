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
li x13, 0x32a396a225facc6a
li x14, 0x180380ad28d6368d
li x15, 0x9c4330f91c49d0ae
li x16, 0xab3e643a84bbcd24
li x17, 0xb9aff809c4894736
li x18, 0x571a8c769e9eae17
li x19, 0x963bcd03e9e266f
li x20, 0x74e4f0a0a042bb1b
li x8, 0xc6832bfd655be0ee
fmv.d.x f13, x8
li x8, 0xfa13154051080861
fmv.d.x f14, x8
li x8, 0x27197959d3a05e77
fmv.d.x f15, x8
li x8, 0x3632211a3bf45aef
fmv.d.x f16, x8
li x8, 0xbe46c8138f6212d4
fmv.d.x f17, x8
li x8, 0xdab76ac922718dbd
fmv.d.x f18, x8
li x8, 0x769a6a9c5dc18d7e
fmv.d.x f19, x8
li x8, 0x5f0d9590f79f31ac
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d04f36e8f8ff7b
sd x10, 0(x9)
li x10, 0x257ea8d3e35535c0
sd x10, 8(x9)
li x10, 0x178d73e2b582dad1
sd x10, 16(x9)
li x10, 0x7bfee631a011c780
sd x10, 24(x9)
li x10, 0xe1434e2558c3be7e
sd x10, 32(x9)
li x10, 0x8ab69c0de187702c
sd x10, 40(x9)
li x10, 0x883bc84467cda9ad
sd x10, 48(x9)
li x10, 0x7aa1b82e6f54a707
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
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 48
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x13, x17, 10
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, dyn
csrrs x14, fflags, x0
slliw x17, x16, 8
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x17
feq.d x14, f15, f18
csrrs x19, fflags, x0
fle.d x15, f20, f19
csrrs x16, fflags, x0
fmin.d f14, f18, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f18, f15, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f20, f14, f17, rtz
csrrs x17, fflags, x0
c.nop
fence.i
fmul.d f19, f13, f19, dyn
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x18, -65
c.slli x18, 38
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x16
fence.i
flt.d x17, f19, f19
csrrs x15, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 3(x8)
fltq.s x19, f19, f15
csrrs x16, fflags, x0
fence.i
mulw x13, x14, x18
fsgnjx.s f16, f13, f13
csrrs x15, fflags, x0
fence.i
li x10, 2415919052
c.ld x15, 0(x10)
divw x18, x20, x15
fcvt.d.wu f17, x17
csrrs x14, fflags, x0
fli.s f15, 1.75
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 24
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f15, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
srai x19, x18, 63
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x19, 47
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x14, x16, -70
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x20, fflags, x0
fmax.s f18, f13, f19
csrrs x18, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x16, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addiw x13, -29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x16, x18, x20
c.and x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x18, 12
fli.s f17, 1.25
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x14, x15
fcvt.lu.s x14, f19, rmm
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 2
fmsub.s f20, f19, f16, f16, dyn
csrrs x15, fflags, x0
fmin.d f16, f14, f16
csrrs x14, fflags, x0
fleq.d x19, f17, f20
csrrs x15, fflags, x0
mulh x14, x14, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x13
fcvt.d.l f20, x17, rmm
csrrs x17, fflags, x0
srai x18, x19, 49
remw x13, x19, x18
fcvt.s.wu f20, x14, rdn
csrrs x14, fflags, x0
mulhu x18, x16, x13
fence.i
fmv.x.d x20, f20
csrrs x14, fflags, x0
fcvt.s.d f18, f13, dyn
csrrs x18, fflags, x0
c.slli x17, 30
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
mulhsu x17, x16, x13
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x15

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