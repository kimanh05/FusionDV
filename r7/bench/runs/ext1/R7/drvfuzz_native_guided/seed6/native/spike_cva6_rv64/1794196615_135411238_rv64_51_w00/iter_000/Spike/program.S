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
li x13, 0x7d828aaf4154d8f
li x14, 0x4680e585bac47b7a
li x15, 0x3563b43075887527
li x16, 0x97f8c5f6632bf3c1
li x17, 0x2ffab011477729db
li x18, 0xa020021a53c097df
li x19, 0xb3f62f01c239922d
li x20, 0x6c7c609371a60ce0
li x8, 0x77abe21ef94f953d
fmv.d.x f13, x8
li x8, 0x3492f6863e7f26f5
fmv.d.x f14, x8
li x8, 0xb3e0bdc81afb2e11
fmv.d.x f15, x8
li x8, 0xbb0cfedfb19a8e21
fmv.d.x f16, x8
li x8, 0x61e018047590329d
fmv.d.x f17, x8
li x8, 0x3953fed986b71cc5
fmv.d.x f18, x8
li x8, 0x1ac5f2372adb322a
fmv.d.x f19, x8
li x8, 0xce32cbd56ebbd26b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x167177d74e2749ec
sd x10, 0(x9)
li x10, 0x40ce90840205ffa7
sd x10, 8(x9)
li x10, 0x1a2bab8640b6d1ab
sd x10, 16(x9)
li x10, 0xd7c63f0ff58837f7
sd x10, 24(x9)
li x10, 0x9020c22e48533ba0
sd x10, 32(x9)
li x10, 0xd58b66846a2d32ff
sd x10, 40(x9)
li x10, 0xc1eb2c7dfa9daa6
sd x10, 48(x9)
li x10, 0x290f9733005ea963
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
c.addi x14, -30
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x19, x13, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x18, x14, 3
fsqrt.d f20, f14, dyn
csrrs x15, fflags, x0
fence.i
c.addiw x13, 1
flt.d x19, f19, f19
csrrs x14, fflags, x0
lui x14, 319488
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 3(x10)
fence iorw, ow
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x18
li x12, 2415919059
c.ld x13, 8(x12)
divu x15, x19, x15
fmv.w.x f15, x16
csrrs x18, fflags, x0
fminm.s f13, f20, f19
csrrs x14, fflags, x0
li x14, 1
csrrs x20, frm, x14
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x10)
fmsub.d f17, f14, f15, f17, rtz
csrrs x14, fflags, x0
csrrwi x19, dscratch1, 10
remuw x14, x19, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, rmm
csrrs x17, fflags, x0
fence.i
csrrci x20, dcsr, 8
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rne
csrrs x13, fflags, x0
fli.s f20, 0x1.0p-3
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x19, fflags, x0
mulhsu x18, x18, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f16, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x16, x20, x14
fence.i
fltq.s x20, f16, f18
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x19, x16, x18
c.srli x13, 48
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x14
fdiv.d f16, f15, f19, dyn
csrrs x15, fflags, x0
fence w, irw
fence.i
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x13, x19, 27
li x9, 2415919052
ld x15, 4(x9)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
fmsub.s f15, f18, f16, f16, rmm
csrrs x14, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 4(x8)
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x18, fflags, x0
fmv.x.w x15, f13
csrrs x18, fflags, x0
mulw x18, x13, x15
fcvt.d.wu f14, x14
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 5(x12)
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x15
fltq.s x16, f18, f13
csrrs x19, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, rdn
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x20
fltq.d x17, f13, f16
csrrs x17, fflags, x0
and x14, x14, x15
li x11, 2415919045
flw f19, 11(x11)
csrrs x13, fflags, x0
fcvt.wu.d x17, f19, rmm
csrrs x20, fflags, x0
fsgnj.d f20, f20, f14
csrrs x17, fflags, x0
mulhsu x18, x20, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence rw, orw
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.lu f18, x18, dyn
csrrs x13, fflags, x0
li x10, 2415919036
fld f15, 14(x10)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3282442667 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x11, 2415919032
sd x17, 9(x11)
fround.s f20, f20, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 6(x10)
li x12, 2415919041
c.ld x14, 16(x12)
fminm.d f15, f20, f19
csrrs x16, fflags, x0
fence.i
fsgnjn.s f20, f18, f13
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x18
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access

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