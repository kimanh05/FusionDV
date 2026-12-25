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
li x13, 0xe9939d305fd20bf1
li x14, 0x669147382341c296
li x15, 0x58dfa37b93a74943
li x16, 0x53aa97bb9a3beeab
li x17, 0xcc38c87ebb056b
li x18, 0x79149456caf90a98
li x19, 0xdf81dc9315ed7246
li x20, 0x3e212478c989d90e
li x8, 0xa9e889e3580e7a6e
fmv.d.x f13, x8
li x8, 0xec9145a26e7674c9
fmv.d.x f14, x8
li x8, 0xe9cd4d7596318f82
fmv.d.x f15, x8
li x8, 0xfebc9f1a0150d178
fmv.d.x f16, x8
li x8, 0xb9dac50c6f01e528
fmv.d.x f17, x8
li x8, 0x6d11517a0ad8b6d4
fmv.d.x f18, x8
li x8, 0x19fb760583b56456
fmv.d.x f19, x8
li x8, 0xc235a4424b01930
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x964a1c143e5db3a3
sd x10, 0(x9)
li x10, 0x369aedd57de9ada6
sd x10, 8(x9)
li x10, 0xcd761f79fbfb130b
sd x10, 16(x9)
li x10, 0xf3d90e3b883973e1
sd x10, 24(x9)
li x10, 0xa5cc97f9e28a8ac0
sd x10, 32(x9)
li x10, 0x1ce7f6ceb55c7da0
sd x10, 40(x9)
li x10, 0xfbdb4e67786a5d7e
sd x10, 48(x9)
li x10, 0x781a1ba44aa628a5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
mulhsu x14, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f17, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x13
divu x20, x14, x20
fround.s f19, f15, rmm
csrrs x16, fflags, x0
divuw x16, x17, x19
fence.i
fsgnj.s f20, f13, f19
csrrs x13, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 14(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
addi x14, x18, 81
c.nop
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, rdn
csrrs x20, fflags, x0
fmul.s f14, f13, f19, dyn
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, 29
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x10)
fence.i
c.subw x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
fcvt.d.w f17, x16
csrrs x19, fflags, x0
fltq.d x17, f13, f17
csrrs x17, fflags, x0
remw x16, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.d x20, f16, rdn
csrrs x17, fflags, x0
froundnx.d f16, f20, rtz
csrrs x13, fflags, x0
fmin.s f18, f13, f16
csrrs x14, fflags, x0
fleq.d x14, f18, f20
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 25
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x15, x20, x13
fsgnjn.d f20, f17, f13
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x16
fnmadd.s f16, f20, f15, f18, rne
csrrs x19, fflags, x0
fcvt.d.wu f14, x18
csrrs x19, fflags, x0
fminm.s f18, f13, f16
csrrs x20, fflags, x0
fence.i
fence.i
mulw x14, x19, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x14, x15
fle.d x18, f17, f18
csrrs x16, fflags, x0
csrrsi x15, dscratch0, 26
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x20, x19, 44
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 4(x8)
csrrs x18, fflags, x0
fcvt.s.wu f19, x17, dyn
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 3(x8)
fcvt.wu.d x19, f19, rne
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x19, x19, x20
fcvt.lu.d x13, f17, rtz
csrrs x14, fflags, x0
c.slli x16, 3
fcvt.d.wu f18, x13
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x15, 58
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 2415919066
lwu x13, 7(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, dyn
csrrs x16, fflags, x0
fsqrt.d f18, f20, dyn
csrrs x15, fflags, x0
feq.d x16, f15, f15
csrrs x15, fflags, x0
c.nop
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 39
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x13
fminm.s f16, f18, f14
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919055
lw x16, 4(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x19
flt.d x17, f20, f20
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
fence.i
fence or, r
fence.i
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x18, 44
fsgnjx.s f13, f13, f20
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x19
mulhu x20, x13, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x12)
csrrs x13, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x11)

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