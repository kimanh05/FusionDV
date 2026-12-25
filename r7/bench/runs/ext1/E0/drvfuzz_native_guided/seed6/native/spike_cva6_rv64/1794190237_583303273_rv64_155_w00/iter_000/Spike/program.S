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
li x13, 0x56b1a133a3902e2f
li x14, 0x35760a1d5028e34d
li x15, 0x43f547ee6d87664d
li x16, 0x48ff5b12721f8d04
li x17, 0xed065021c723b101
li x18, 0xa1430634f120e20c
li x19, 0x69ed272e1b1f65e7
li x20, 0x2cef00a4962f47d1
li x8, 0xe4cba1e1d4de666f
fmv.d.x f13, x8
li x8, 0x4d012ec66454da16
fmv.d.x f14, x8
li x8, 0x9251690c3f6081e5
fmv.d.x f15, x8
li x8, 0x733ffd48fc258968
fmv.d.x f16, x8
li x8, 0x47605c529bf98310
fmv.d.x f17, x8
li x8, 0xb8f85ba1282d7b0a
fmv.d.x f18, x8
li x8, 0xd4ee9a47c9fe908
fmv.d.x f19, x8
li x8, 0x7cc24df09d989f1f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd89ed65df9f91ef9
sd x10, 0(x9)
li x10, 0x41c66dec614a5e1a
sd x10, 8(x9)
li x10, 0x26d861c4fc2283ac
sd x10, 16(x9)
li x10, 0x3ae71f8db8fe78b2
sd x10, 24(x9)
li x10, 0x83d276792fc3adac
sd x10, 32(x9)
li x10, 0x96858d6903d4bb62
sd x10, 40(x9)
li x10, 0xae900f7c7ba56c6c
sd x10, 48(x9)
li x10, 0x972c07ee3592ec72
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
fsgnjn.d f17, f13, f15
csrrs x16, fflags, x0
c.addi16sp sp, 16
fcvt.d.l f16, x17, dyn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x19
mulw x15, x16, x13
li x11, 2415919033
c.lw x14, 12(x11)
fcvt.lu.s x14, f18, dyn
csrrs x14, fflags, x0
fmv.w.x f16, x13
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -1457
fround.d f19, f14, dyn
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x17, 65
fdiv.s f20, f16, f14, rne
csrrs x18, fflags, x0
or x14, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
and x15, x20, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x13, fflags, x0
xor x20, x17, x15
fmsub.s f16, f19, f14, f19, dyn
csrrs x20, fflags, x0
li x2, 2415919061
c.swsp x20, 8(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x17, time, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f16, f18, rup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rdn
csrrs x20, fflags, x0
fence.i
mulh x14, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x17, x13
li x15, -661553754984117743
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x10)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f19, f13, dyn
csrrs x15, fflags, x0
divuw x19, x13, x15
c.lui x18, 0x1f
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 1(x8)
csrrsi x17, dscratch0, 11
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x13, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x13
c.li x14, 24
fnmadd.s f18, f13, f19, f19, rne
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x20, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x17, x14, -1659
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 11(x9)
feq.d x16, f16, f18
csrrs x19, fflags, x0
divu x20, x19, x19
fminm.s f18, f18, f14
csrrs x17, fflags, x0
fli.d f16, 3.0
csrrs x18, fflags, x0
csrrwi x13, dscratch1, 14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x14
mulh x14, x13, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x19
fence.i
c.li x17, -32
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
fence.i
fmv.x.d x17, f14
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 7(x12)
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rne
csrrs x17, fflags, x0
remuw x15, x17, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 3(x9)
fsgnj.d f17, f14, f20
csrrs x18, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x20, x20, x17
c.srli x14, 19
fence.i
fcvt.d.wu f13, x13
csrrs x20, fflags, x0
froundnx.d f19, f17, dyn
csrrs x15, fflags, x0
c.li x15, 25
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x18
fmaxm.d f16, f13, f16
csrrs x19, fflags, x0
fence.i
fsub.s f15, f16, f14, rmm
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x16, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 10(x12)
fle.s x14, f14, f14
csrrs x18, fflags, x0
li x2, 2415919044
c.lwsp x19, 0(sp)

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