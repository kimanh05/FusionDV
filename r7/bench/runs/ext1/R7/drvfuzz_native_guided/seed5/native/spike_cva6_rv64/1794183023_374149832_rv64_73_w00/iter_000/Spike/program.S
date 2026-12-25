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
li x13, 0x4500a00f11eb3abe
li x14, 0x19cb317fc863163d
li x15, 0x808d152a0b1c7f18
li x16, 0x260a6f99ec512119
li x17, 0xa670c0d5aec62e3
li x18, 0x323a2375a186fc5c
li x19, 0x776a4d6f7b89d795
li x20, 0x175b3b8c76134ca3
li x8, 0x37acc6f8afb10197
fmv.d.x f13, x8
li x8, 0x5652b97764caa190
fmv.d.x f14, x8
li x8, 0xad863112cb1f1f63
fmv.d.x f15, x8
li x8, 0xf11ee26e6c23428a
fmv.d.x f16, x8
li x8, 0xfab49633cd2d2c9a
fmv.d.x f17, x8
li x8, 0xa8737096e64fee55
fmv.d.x f18, x8
li x8, 0x5c0b09d9bc99cd85
fmv.d.x f19, x8
li x8, 0x76c411ab6b0750d4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe5c56236bd1d6d0c
sd x10, 0(x9)
li x10, 0x880f48e6cfff6418
sd x10, 8(x9)
li x10, 0xbace5aad4aa32af9
sd x10, 16(x9)
li x10, 0x9c86b63112198c38
sd x10, 24(x9)
li x10, 0x94604851aa0d0e7d
sd x10, 32(x9)
li x10, 0xaa079d4a839c84ef
sd x10, 40(x9)
li x10, 0x1bbc7c1ea0a74e9
sd x10, 48(x9)
li x10, 0x66890d3198afd81c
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
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fmv.d.x f16, x19
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x13, f19, f16
csrrs x16, fflags, x0
mulhsu x19, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x13
fence.i
fence.i
fcvt.w.s x17, f20, rdn
csrrs x19, fflags, x0
and x17, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmv.x.d x18, f13
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 0(x8)
divw x20, x18, x17
fence.i
fsgnjn.d f16, f18, f18
csrrs x20, fflags, x0
c.nop
li x9, 2415919038
c.lw x13, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x15, 13
c.addiw x13, -10
flt.s x18, f20, f20
csrrs x14, fflags, x0
mul x20, x15, x20
fsgnjn.s f19, f18, f19
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x15, f15
csrrs x14, fflags, x0
lui x15, 376832
divw x19, x14, x14
xor x19, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f14, f15, f14, rup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f19, f13, f18
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x15, fflags, x0
mulw x15, x16, x18
xor x19, x14, x15
fmadd.d f20, f13, f19, f13, rne
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x17, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 10(x9)
csrrs x20, fflags, x0
fsqrt.s f19, f13, dyn
csrrs x18, fflags, x0
fclass.s x19, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, -23
c.lui x13, 0x15
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x19, x13, 594
fcvt.d.w f18, x13
csrrs x15, fflags, x0
li x2, 2415919061
c.lwsp x16, 8(sp)
c.andi x13, 25
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
c.subw x15, x14
csrrwi x13, instret, 3
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x15, x13, 509
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x20, f15, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x18, f20, f18
csrrs x19, fflags, x0
andi x17, x17, 417
fcvt.s.l f14, x20, rtz
csrrs x13, fflags, x0
froundnx.d f19, f14, rmm
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addi x20, 8
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x13
fadd.s f17, f20, f16, rne
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x14
c.and x13, x14
fence.i
mulhsu x16, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 718172255 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2479831943 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f15, x18, rup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 0(x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x18, x16, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup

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