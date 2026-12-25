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
li x13, 0x8eb4f71ec0842062
li x14, 0x98de8c613f6178a6
li x15, 0xd6c3c888e6f93d12
li x16, 0x995016f29e10a04a
li x17, 0xb7a1f13f2893ac76
li x18, 0x2cf82b6a6b4b45e0
li x19, 0x9447e51e74c018b
li x20, 0xd5341b41aa310e59
li x8, 0xdf4f872593a8d61f
fmv.d.x f13, x8
li x8, 0x86bf9dda8df14375
fmv.d.x f14, x8
li x8, 0x3fa21f43e07065b1
fmv.d.x f15, x8
li x8, 0xb0a6655c9544652c
fmv.d.x f16, x8
li x8, 0xfdcee6f920769167
fmv.d.x f17, x8
li x8, 0x84946ee8df65d59a
fmv.d.x f18, x8
li x8, 0x94f19e1780e3ddc5
fmv.d.x f19, x8
li x8, 0x16bec25de7ce0cb9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb2b8c9885ffcb9b1
sd x10, 0(x9)
li x10, 0x1fb8caf2c251389b
sd x10, 8(x9)
li x10, 0xc3d2c8f456a8c50c
sd x10, 16(x9)
li x10, 0xbd4d9d7d02138c0e
sd x10, 24(x9)
li x10, 0x4f018e8c6905cec0
sd x10, 32(x9)
li x10, 0xa7d05ad54540d470
sd x10, 40(x9)
li x10, 0xc9e3129165c3b918
sd x10, 48(x9)
li x10, 0x82b472ad521a887c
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 3
fminm.s f20, f15, f19
csrrs x17, fflags, x0
fence.i
c.lui x13, 0xfffe0
li x10, 2415919041
ld x14, 1(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f18, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f16, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, dyn
csrrs x16, fflags, x0
fmul.d f13, f18, f15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x15
c.li x20, 11
mulhu x20, x13, x19
mul x19, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x13, 30
fmadd.s f17, f17, f19, f17, rmm
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x13
li x11, 2415919044
lwu x14, 12(x11)
andi x19, x19, 468
fence r, iw
fmin.d f15, f19, f17
csrrs x15, fflags, x0
fnmsub.d f16, f20, f15, f13, rtz
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rmm
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 7(x10)
froundnx.d f13, f14, dyn
csrrs x18, fflags, x0
fmax.d f18, f20, f20
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x16, x15, x17
li x12, 2415919048
fld f14, 0(x12)
csrrs x20, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x14
fround.d f15, f17, rup
csrrs x15, fflags, x0
li x15, 3038547339379299837
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 4176773361730967228
csrrw x18, dpc, x20
fltq.d x19, f15, f13
csrrs x14, fflags, x0
li x8, 2415919071
sb x17, 13(x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xori x15, x16, 854
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x17, x16, 4
fence.i
flt.d x19, f14, f19
csrrs x15, fflags, x0
ori x18, x20, -467
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1729979230037297158 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1211035338229089576 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f19, f14, f14
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x20, x20
fltq.d x15, f19, f13
csrrs x17, fflags, x0
li x9, 2415919059
lwu x16, 1(x9)
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x20, fflags, x0
slliw x14, x20, 9
c.addi x14, 19
fence.i
divu x20, x19, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 9
li x19, 5801661351275284603
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch0, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x17
fminm.s f19, f16, f13
csrrs x19, fflags, x0
li x11, 2415919048
lhu x18, 14(x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rdn
csrrs x19, fflags, x0
fnmadd.s f13, f20, f15, f15, rup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x13
fcvt.w.s x13, f20, rmm
csrrs x15, fflags, x0
fnmadd.s f18, f13, f20, f18, rdn
csrrs x17, fflags, x0
fence.i
li x18, -8967282401805401468
csrrs x14, instret, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x16, x17, x20
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x19
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x18, x15, x19
fence.i
li x8, 2415919035
c.sw x15, 4(x8)
fence.i
fsgnj.s f16, f15, f17
csrrs x17, fflags, x0
fence.i
c.or x15, x13
li x2, 2415919036
c.sdsp x17, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4077956068 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1180935198 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x15, x15
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 7
remw x14, x13, x20
fsub.s f17, f14, f14, dyn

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