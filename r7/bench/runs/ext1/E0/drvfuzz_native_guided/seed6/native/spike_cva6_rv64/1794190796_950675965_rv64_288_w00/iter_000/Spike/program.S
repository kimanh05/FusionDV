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
li x13, 0xa92996ca0cdfc6e3
li x14, 0x8ae42318b6d49bc8
li x15, 0x6da38effe1179344
li x16, 0xe6c0842f829b49a6
li x17, 0x846d629fee4b69e2
li x18, 0xa9ae664122d07568
li x19, 0xf8bc4e00d11d0958
li x20, 0xe13d38f743728758
li x8, 0xa02f4de59fe724be
fmv.d.x f13, x8
li x8, 0xb7ce01ab66afde3
fmv.d.x f14, x8
li x8, 0x8340a612eb162d31
fmv.d.x f15, x8
li x8, 0x3eac130b66b6a20f
fmv.d.x f16, x8
li x8, 0x4811cf56c19add56
fmv.d.x f17, x8
li x8, 0x410c1b0251c727ea
fmv.d.x f18, x8
li x8, 0xac48c3af63c382d8
fmv.d.x f19, x8
li x8, 0xe43aa7cce7eb3dde
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd003f30c365125ae
sd x10, 0(x9)
li x10, 0xa9d464c453b3c179
sd x10, 8(x9)
li x10, 0x3399a24d59254b
sd x10, 16(x9)
li x10, 0x8ba80d2053be863b
sd x10, 24(x9)
li x10, 0x8e7efc2b534bd2fe
sd x10, 32(x9)
li x10, 0x5d53eafae2f94173
sd x10, 40(x9)
li x10, 0xcd474951b0b69fdd
sd x10, 48(x9)
li x10, 0x3ed2c3a3794a0283
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fcvt.wu.d x15, f18, rdn
csrrs x17, fflags, x0
li x11, 2415919040
c.sd x13, 0(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x16, 12
fround.s f14, f15, rmm
csrrs x18, fflags, x0
fcvt.s.l f13, x17, rup
csrrs x18, fflags, x0
fcvt.s.d f14, f13, rmm
csrrs x20, fflags, x0
fsqrt.d f14, f17, rup
csrrs x20, fflags, x0
fmaxm.d f14, f17, f16
csrrs x20, fflags, x0
li x18, -6365945610786184782
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch0, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
fence.i
fclass.s x14, f20
csrrs x16, fflags, x0
andi x18, x20, -82
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f20, f14, f13
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x13
addi x14, x19, -1336
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x15, fflags, x0
fsgnjn.d f15, f16, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x19, 30
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 21
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 29
fence.i
li x2, 2415919066
c.ldsp x15, 16(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x19, x19
sll x15, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x14, 32
fmax.s f17, f15, f13
csrrs x16, fflags, x0
li x12, 2415919060
fld f13, 13(x12)
csrrs x14, fflags, x0
divw x14, x18, x16
fleq.d x13, f20, f17
csrrs x17, fflags, x0
fmsub.s f16, f13, f18, f18, dyn
csrrs x19, fflags, x0
remw x13, x17, x14
fltq.s x19, f20, f19
csrrs x15, fflags, x0
fence.i
fsgnjn.d f19, f14, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f19, f18, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f13, f14, dyn
csrrs x20, fflags, x0
addiw x13, x13, 1322
fsqrt.s f14, f17, rdn
csrrs x19, fflags, x0
fence.i
fle.d x20, f15, f15
csrrs x15, fflags, x0
fence.i
fcvt.l.d x20, f16, dyn
csrrs x13, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x18, fflags, x0
feq.d x20, f16, f14
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x20, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x15, fflags, x0
csrrci x20, dcsr, 2
li x14, -3164730288950412994
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x17, time, x14
slli x19, x13, 0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, dyn
csrrs x19, fflags, x0
li x8, 2415919071
sw x14, 15(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x17
li x11, 2415919062
lbu x17, 15(x11)
c.mv x14, x18
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
div x16, x13, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x20
mul x14, x16, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x13, x18
lui x15, 307200
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, rmm
csrrs x15, fflags, x0
c.and x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f15, f18, dyn
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 8(sp)
c.nop
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x20
fcvt.wu.d x16, f16, dyn
csrrs x19, fflags, x0
fence o, iw
srlw x17, x14, x13
c.and x15, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 11(x11)
csrrs x19, fflags, x0
fence.i
feq.d x14, f17, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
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