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
li x13, 0xc61df7ac462707ee
li x14, 0xf7da5c97766dd3d4
li x15, 0x60bb6397f437f52a
li x16, 0x97e3d5881e47c4df
li x17, 0xc67c6252f9f5da46
li x18, 0xeffdb9cf6c0cb92f
li x19, 0x46529dc717ff2366
li x20, 0x15f4d6ab67bc040d
li x8, 0x13cfa8cf817e494a
fmv.d.x f13, x8
li x8, 0xce5dc911f02d1be2
fmv.d.x f14, x8
li x8, 0x3da5637252eb7763
fmv.d.x f15, x8
li x8, 0xa22e92975e3906c1
fmv.d.x f16, x8
li x8, 0x35b77a01b286ffe5
fmv.d.x f17, x8
li x8, 0xc06f05a3c6ca7139
fmv.d.x f18, x8
li x8, 0xfd23d805c1a23ece
fmv.d.x f19, x8
li x8, 0xe1c88864a3b51ebb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a6982fe32b3ff36
sd x10, 0(x9)
li x10, 0x706b5e6859a8e6db
sd x10, 8(x9)
li x10, 0x78cfdac038cbab00
sd x10, 16(x9)
li x10, 0x301f1e8cce87374
sd x10, 24(x9)
li x10, 0x59f97a3da2c73264
sd x10, 32(x9)
li x10, 0xb2296d7ebd41d1d1
sd x10, 40(x9)
li x10, 0x935b73c631a71801
sd x10, 48(x9)
li x10, 0x50e35ef4e9710696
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
li x12, 2415919059
lwu x13, 13(x12)
fcvt.lu.s x18, f19, rmm
csrrs x18, fflags, x0
addw x13, x15, x13
fence.i
feq.d x13, f18, f15
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
lui x14, 262144
li x15, 3055162960057385003
csrrw x15, dscratch1, x15
sra x15, x20, x14
li x11, 2415919055
c.sd x14, 16(x11)
fcvt.l.d x16, f20, rne
csrrs x14, fflags, x0
flt.s x17, f19, f14
csrrs x17, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x15, x19
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 9(x11)
mul x19, x16, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x19, x14
add x15, x14, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
froundnx.d f16, f14, rdn
csrrs x18, fflags, x0
li x12, 2415919047
c.lw x13, 12(x12)
mulhsu x13, x15, x15
fmax.s f17, f17, f18
csrrs x16, fflags, x0
fclass.d x14, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x16, 3
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x15
fence.i
and x13, x19, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 9(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x16
c.li x19, 26
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x14
fmv.x.d x14, f20
csrrs x13, fflags, x0
fence.i
c.addi x14, -23
mulw x18, x13, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 8
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 0(x12)
fence.i
fdiv.s f14, f13, f13, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x19, f20, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f16, f20, f17
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 25
c.addi x18, 15
mul x17, x16, x19
slli x14, x19, 40
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.subw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x19, x17, x18
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f14, f16, f16
csrrs x14, fflags, x0
li x2, 2415919045
c.ldsp x19, 16(sp)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 9(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.wu f19, x18
csrrs x15, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 1
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x19, x19
fminm.d f19, f13, f16
csrrs x18, fflags, x0
li x12, 2415919067
fsd f17, 8(x12)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919071
flw f19, 15(x9)
csrrs x13, fflags, x0
fence.i
fsub.s f17, f20, f15, rne
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x16
fsub.s f19, f13, f13, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919050
lw x16, 11(x11)
li x15, 4776412884828882431
csrrs x16, dscratch0, x15
fence.i
fnmadd.s f16, f19, f19, f20, rtz
csrrs x20, fflags, x0
feq.s x16, f14, f13
csrrs x18, fflags, x0
csrrwi x15, mcause, 11
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x13
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919057
c.ld x14, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f17, x18, dyn
csrrs x20, fflags, x0
c.li x16, 23
fmin.s f20, f15, f20
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x15
fmv.w.x f20, x13
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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