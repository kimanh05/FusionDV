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
li x13, 0x5b9e64c3217630c2
li x14, 0xba66fcc31c24032b
li x15, 0xaea8e48aeeeaad87
li x16, 0xa7c69d369ebebc06
li x17, 0x38a2a64941801e6f
li x18, 0x4378577562d980cb
li x19, 0xb8436d2799e3a49
li x20, 0x9be43ed7dd159b29
li x8, 0xdb23919650a94e01
fmv.d.x f13, x8
li x8, 0xe662ee41b2be410e
fmv.d.x f14, x8
li x8, 0xc3eddaaec9c8d1e
fmv.d.x f15, x8
li x8, 0x897c297f71eb6ead
fmv.d.x f16, x8
li x8, 0x20ffaa30707b98a8
fmv.d.x f17, x8
li x8, 0x4c94c011f7cf58a
fmv.d.x f18, x8
li x8, 0x3254ecda73d24a95
fmv.d.x f19, x8
li x8, 0xa463b1ebcb9d278d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ba2505ea9140ab6
sd x10, 0(x9)
li x10, 0x2077ca812841518f
sd x10, 8(x9)
li x10, 0xb248ef01d2a64461
sd x10, 16(x9)
li x10, 0x2176176735c5a827
sd x10, 24(x9)
li x10, 0x6b1aef0f30638557
sd x10, 32(x9)
li x10, 0x1d5e5ced927a2ee0
sd x10, 40(x9)
li x10, 0xd6d7331f908f1f05
sd x10, 48(x9)
li x10, 0x6cc7f13fa448472e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
sraiw x17, x15, 16
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x9)
fcvt.d.wu f13, x16
csrrs x19, fflags, x0
sltiu x14, x14, 1396
feq.d x13, f16, f17
csrrs x16, fflags, x0
fmadd.d f18, f15, f13, f18, rtz
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
rem x17, x17, x19
fli.d f13, 256.0
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x14, x16, 0
li x13, 2
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x17, frm, x13
csrrsi x18, dpc, 7
li x13, -3420830164549512280
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x15, time, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
rem x17, x15, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x17
fcvt.s.l f14, x19, dyn
csrrs x19, fflags, x0
fence.i
or x20, x17, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x17, fflags, x0
fcvtmod.w.d x13, f13, rtz
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
sllw x13, x16, x14
fminm.s f13, f14, f19
csrrs x15, fflags, x0
fnmadd.s f13, f14, f19, f14, dyn
csrrs x20, fflags, x0
fltq.d x17, f17, f15
csrrs x13, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rup
csrrs x13, fflags, x0
c.lui x20, 0xffff8
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
add x20, x20, x16
li x11, 2415919059
c.lw x14, 4(x11)
fleq.d x19, f18, f13
csrrs x15, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x17, x20, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x19, x13, x19
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 6(x10)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
fcvt.d.lu f14, x18, rdn
csrrs x15, fflags, x0
fence.i
fcvt.lu.s x20, f14, rup
csrrs x17, fflags, x0
fmv.x.d x17, f16
csrrs x17, fflags, x0
li x12, 2415919071
lbu x16, 7(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.d x20, f13, rtz
csrrs x16, fflags, x0
divw x19, x16, x16
c.xor x15, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x20, x18, 795
sltiu x16, x13, 962
remu x18, x14, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x20, fflags, x0
fence.i
froundnx.d f16, f18, rne
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, 665
addiw x20, x15, -853
remw x18, x16, x14
fround.s f19, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x19
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x16, x19
fnmadd.s f14, f14, f18, f13, rmm
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rdn
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x18, 58
c.addi x16, -8
fcvt.s.l f16, x16, rtz
csrrs x20, fflags, x0
fltq.s x19, f15, f14
csrrs x16, fflags, x0
fleq.s x14, f16, f14
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x13
fli.d f20, 16.0
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x14, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rne
csrrs x19, fflags, x0
slli x20, x17, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1205735983566388844 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -123039772569354971 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f16 # Post data-sensitive cleanup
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