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
li x13, 0x65d10dc348d70e75
li x14, 0xeeb290cc9b7eb03d
li x15, 0x3e39a7c02cdda800
li x16, 0x66778dfff1c0ddf
li x17, 0xf6499b69400e1122
li x18, 0x26887f2bde3091bd
li x19, 0xf7bfd3f48f22b67c
li x20, 0xe2e83672adb5bbac
li x8, 0x7576cd3da33904b5
fmv.d.x f13, x8
li x8, 0xeab250f6241c6e27
fmv.d.x f14, x8
li x8, 0x961a5049e1786603
fmv.d.x f15, x8
li x8, 0x47af3dd6be2fd53f
fmv.d.x f16, x8
li x8, 0x8d5cacfd6fcde98e
fmv.d.x f17, x8
li x8, 0xc263286a3914dda1
fmv.d.x f18, x8
li x8, 0xb3397b5740902e88
fmv.d.x f19, x8
li x8, 0xd34122c979362ab1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6af8e81d21fe41be
sd x10, 0(x9)
li x10, 0x9a93c175c63a9fb2
sd x10, 8(x9)
li x10, 0xb7ff7ed0f3c906b2
sd x10, 16(x9)
li x10, 0x433c8f3e7b213077
sd x10, 24(x9)
li x10, 0x4e68cd24ec382b0d
sd x10, 32(x9)
li x10, 0x9b05424c8c00b3a6
sd x10, 40(x9)
li x10, 0xeb38ededd1022a63
sd x10, 48(x9)
li x10, 0x209c0261857f8649
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
flt.s x17, f20, f13
csrrs x14, fflags, x0
mul x17, x18, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
slt x15, x19, x19
mulw x20, x19, x14
fence.i
mulhu x18, x19, x14
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 5(x10)
csrrs x15, fflags, x0
fence.i
fdiv.d f16, f13, f19, rtz
csrrs x20, fflags, x0
csrrci x16, mtval, 27
flt.s x15, f18, f18
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x13
fence.tso
fminm.d f15, f16, f15
csrrs x13, fflags, x0
fle.s x16, f16, f19
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 4(x9)
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 5(x12)
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x15
c.nop
fltq.s x20, f16, f17
csrrs x14, fflags, x0
fence.i
fnmadd.d f19, f19, f13, f18, rne
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x17, x16
froundnx.s f20, f20, rup
csrrs x14, fflags, x0
rem x15, x17, x17
sub x13, x17, x18
li x2, 2415919068
c.ldsp x15, 16(sp)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 9(x11)
feq.s x16, f20, f17
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 9
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x13, x13
fence.i
fdiv.s f20, f14, f20, rmm
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, rup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 53
fsgnjx.d f14, f13, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x18, fflags, x0
c.slli x15, 59
fence.i
fence.i
fnmsub.d f14, f18, f17, f13, rdn
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x19
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x13
c.xor x14, x15
divu x13, x14, x16
fltq.s x14, f17, f16
csrrs x16, fflags, x0
c.addiw x13, -24
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 1(x8)
csrrs x14, fflags, x0
flt.s x16, f14, f14
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x17, x13, 10
addiw x14, x18, -994
li x9, 2415919057
sw x18, 10(x9)
fence.i
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x16
c.addi x20, -9
fmin.d f18, f17, f16
csrrs x15, fflags, x0
fence.i
fleq.d x19, f19, f20
csrrs x14, fflags, x0
c.mv x18, x13
fmaxm.d f16, f15, f17
csrrs x18, fflags, x0
fnmsub.d f13, f14, f15, f16, rdn
csrrs x19, fflags, x0
c.addi16sp sp, 16
feq.s x14, f16, f16
csrrs x13, fflags, x0
c.subw x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x19, fflags, x0
addi x15, x18, 1741
li x2, 2415919034
c.ldsp x13, 16(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 46
fcvt.d.lu f18, x19, rtz
csrrs x13, fflags, x0
sub x16, x16, x15
fcvt.l.d x14, f17, rup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f18, f19, f19, dyn
csrrs x20, fflags, x0
fsgnjn.s f13, f14, f18
csrrs x18, fflags, x0
fsgnj.d f19, f13, f20
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fmsub.s f14, f18, f16, f18, dyn
csrrs x15, fflags, x0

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