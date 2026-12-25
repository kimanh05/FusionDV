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
li x13, 0x268b9402b455d7cb
li x14, 0x964979fc80dc0d0d
li x15, 0xa2c51c197ca366cc
li x16, 0x476e532db2a33ab2
li x17, 0x31d97401c612c70
li x18, 0xed061acaad5e7479
li x19, 0xd163f4054266c0b7
li x20, 0xb88e9da8bff2eac4
li x8, 0xb7076c32f43acdb3
fmv.d.x f13, x8
li x8, 0x999b7a9dd5ec98f2
fmv.d.x f14, x8
li x8, 0x4429355a4b422e1f
fmv.d.x f15, x8
li x8, 0x5fc6401644659edd
fmv.d.x f16, x8
li x8, 0xb9a694cd0153262
fmv.d.x f17, x8
li x8, 0xa1c78b6f5dff250e
fmv.d.x f18, x8
li x8, 0xb30db5a3a8c22d7e
fmv.d.x f19, x8
li x8, 0x47a18f11a120efd7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x26e2bb82d4ef9684
sd x10, 0(x9)
li x10, 0xeff4f7bd4651e60a
sd x10, 8(x9)
li x10, 0x3b27a739efc87796
sd x10, 16(x9)
li x10, 0xb2292621a8e24894
sd x10, 24(x9)
li x10, 0x940b98d365011fc6
sd x10, 32(x9)
li x10, 0x426d8956c285a658
sd x10, 40(x9)
li x10, 0x2d7adf0cdcbfa758
sd x10, 48(x9)
li x10, 0xacdce522d8944ecc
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
xor x15, x18, x16
c.ebreak
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 7(x9)
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x17, x15, x18
li x15, 0
csrrw x19, frm, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x13, f20, f13
csrrs x13, fflags, x0
srai x17, x17, 4
fminm.d f19, f20, f17
csrrs x14, fflags, x0
fsgnj.s f17, f16, f17
csrrs x18, fflags, x0
fli.s f16, 0.875
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x17, -1157
fence.i
li x9, 2415919070
c.sw x15, 4(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f15, f14, f16, f15, rne
csrrs x17, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 4(x8)
fmax.s f16, f15, f15
csrrs x17, fflags, x0
li x8, 2415919042
sb x17, 5(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f16, f18, f18
csrrs x13, fflags, x0
flt.d x17, f17, f15
csrrs x16, fflags, x0
fsub.d f17, f18, f18, dyn
csrrs x20, fflags, x0
fclass.s x14, f20
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x18, x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x14, f20, f19
csrrs x14, fflags, x0
c.xor x14, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x18
add x18, x17, x13
fcvt.s.lu f20, x16, rtz
csrrs x13, fflags, x0
fsgnj.d f16, f20, f18
csrrs x18, fflags, x0
fmsub.s f15, f15, f14, f16, dyn
csrrs x15, fflags, x0
slti x13, x16, 121
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 13(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x18, x19
csrrsi x15, mcause, 5
ori x15, x17, -1446
fence.i
sltiu x17, x14, -1751
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x16, x20
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1729391239 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 403681229 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3032180312 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3681221341 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x15, f17, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x19
c.addw x15, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x13, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x18, x19
feq.d x16, f20, f18
csrrs x16, fflags, x0
subw x19, x20, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
fadd.d f17, f20, f16, rmm
csrrs x16, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsub.s f18, f18, f17, rne
csrrs x16, fflags, x0
fmadd.d f20, f17, f13, f14, dyn
csrrs x20, fflags, x0
fmadd.d f13, f20, f19, f20, dyn
csrrs x18, fflags, x0
c.sub x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919042
c.ld x15, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8417011135318039971 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6136995375681005045 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.nop
fdiv.d f19, f14, f17, rdn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x13, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x14
fli.s f18, 0.4375
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand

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