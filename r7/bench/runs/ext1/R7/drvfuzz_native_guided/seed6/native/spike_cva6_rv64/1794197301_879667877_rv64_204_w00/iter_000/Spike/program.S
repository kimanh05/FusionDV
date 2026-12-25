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
li x13, 0x990475dc6265e067
li x14, 0x50ffca7ce965b953
li x15, 0x81b6ccd48150d1b5
li x16, 0x2181686e1b7f14e
li x17, 0xa081814b97164f4b
li x18, 0xc6a2947f58faabb4
li x19, 0xffcbb813d0d1c7ed
li x20, 0xdeeb52f3e65dae68
li x8, 0x1c83a3a59fdc9ec7
fmv.d.x f13, x8
li x8, 0xe418250b5b745b3c
fmv.d.x f14, x8
li x8, 0x9b38c309d0e5babe
fmv.d.x f15, x8
li x8, 0x56913a9a8c7d420f
fmv.d.x f16, x8
li x8, 0xb947c97da1560d10
fmv.d.x f17, x8
li x8, 0xe754dbde790f74a2
fmv.d.x f18, x8
li x8, 0x9dd296976dc5664b
fmv.d.x f19, x8
li x8, 0xd9fa28d3fa885f17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xab5aae02fafbd93f
sd x10, 0(x9)
li x10, 0xa432c621e04d7029
sd x10, 8(x9)
li x10, 0x5dca503e524fa6fc
sd x10, 16(x9)
li x10, 0x1aea4a818158d2
sd x10, 24(x9)
li x10, 0x2bc8a935a7b6a957
sd x10, 32(x9)
li x10, 0xbc6c7833f03dbe57
sd x10, 40(x9)
li x10, 0xde80bcdff1f42c3f
sd x10, 48(x9)
li x10, 0x7bca4f2d17a39342
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
remw x15, x14, x13
c.srai x13, 53
addi x20, x13, -2007
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 13(x9)
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f15, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x13
flt.d x20, f20, f20
csrrs x18, fflags, x0
divw x17, x19, x14
andi x17, x20, 1001
li x11, 2415919037
lb x18, 3(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rne
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919064
c.ld x15, 8(x11)
srl x16, x17, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 0(x10)
li x20, 7392524753544706580
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x19, instret, x20
li x11, 2415919045
c.lw x14, 8(x11)
fence.i
li x12, 2415919050
c.sw x14, 0(x12)
feq.s x18, f16, f20
csrrs x16, fflags, x0
c.srli x15, 8
fsgnjx.s f18, f18, f18
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x14, x16
fclass.s x15, f13
csrrs x15, fflags, x0
fround.s f20, f18, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f17, 0x1.0p-16
csrrs x17, fflags, x0
li x8, 2415919056
c.sd x14, 8(x8)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x20
fdiv.s f16, f17, f17, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x13, x18, x20
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 11(x8)
fmadd.s f16, f19, f17, f17, dyn
csrrs x14, fflags, x0
fcvt.s.wu f19, x15, dyn
csrrs x18, fflags, x0
fround.s f15, f18, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f14, f17, f17, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032
fld f19, 6(x8)
csrrs x17, fflags, x0
remuw x15, x18, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -425
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
fence.i
fclass.d x20, f19
csrrs x19, fflags, x0
li x2, 2415919037
c.ldsp x16, 0(sp)
mul x16, x15, x19
divuw x20, x16, x13
c.addw x15, x14
csrrsi x20, instret, 1
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x18, x16
sllw x17, x18, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.srli x15, 22
fadd.s f20, f20, f20, rup
csrrs x20, fflags, x0
fltq.s x13, f20, f20
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2187357329921564692 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x11, 2415919072
c.ld x13, 0(x11)
fadd.d f19, f13, f13, rne
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f14, f15, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x14, x13
fence.i
rem x13, x19, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x20, x20
c.mv x14, x16
sltiu x18, x17, -441
sub x17, x18, x18
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
fnmsub.d f13, f14, f15, f20, rne
csrrs x15, fflags, x0
fltq.d x15, f17, f15
csrrs x14, fflags, x0
lui x14, 618496
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x18, x16
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 1(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x15
fadd.d f19, f17, f17, rtz
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x18
li x9, 2415919058
lb x17, 6(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup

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