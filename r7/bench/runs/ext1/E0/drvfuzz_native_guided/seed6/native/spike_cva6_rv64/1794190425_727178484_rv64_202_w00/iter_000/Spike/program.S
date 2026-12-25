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
li x13, 0xb4fa65910bd86ef1
li x14, 0x2222df2899fb5fc3
li x15, 0x6ba5222af6b5556b
li x16, 0xa22d4f274b9ff85b
li x17, 0xce29d65f82695599
li x18, 0x60c1db8836f35b23
li x19, 0x1e1818edd5b2f650
li x20, 0xd93b56eed8b0634
li x8, 0xcda91fcdd5f7bdb8
fmv.d.x f13, x8
li x8, 0x25a62c1faa958e47
fmv.d.x f14, x8
li x8, 0x1acb8ac27336a0d2
fmv.d.x f15, x8
li x8, 0x6ff5b7986e7b15b8
fmv.d.x f16, x8
li x8, 0x9c2d8b4758cd1b2b
fmv.d.x f17, x8
li x8, 0xf90252a4f1efbc23
fmv.d.x f18, x8
li x8, 0x9c187b6f6c6f089b
fmv.d.x f19, x8
li x8, 0x7f75f0e32d6ced16
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9d8d96dc0d44abd
sd x10, 0(x9)
li x10, 0x522dc936ae1a97ee
sd x10, 8(x9)
li x10, 0x40fc66aadde9dd5b
sd x10, 16(x9)
li x10, 0x64d4e70180aedf07
sd x10, 24(x9)
li x10, 0x87604b5d9d68c34d
sd x10, 32(x9)
li x10, 0x491a5f75871a778d
sd x10, 40(x9)
li x10, 0xe277ae4e30e217b
sd x10, 48(x9)
li x10, 0x4c40d3dbefdf97dc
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
fsub.d f18, f17, f19, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fli.s f20, 1.75
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
and x13, x17, x20
fmaxm.s f18, f14, f18
csrrs x15, fflags, x0
fleq.d x17, f18, f14
csrrs x17, fflags, x0
csrrsi x15, mtval2, 26
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x19, x14, x15
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulw x13, x20, x20
fadd.s f17, f16, f16, rup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 16(x10)
csrrs x13, fflags, x0
c.add x16, x14
li x10, 2415919068
lw x19, 10(x10)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
mulhu x17, x19, x19
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x15
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x9)
c.sub x15, x15
fcvt.s.d f16, f17, rmm
csrrs x15, fflags, x0
fnmadd.s f19, f16, f20, f20, rmm
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -123
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 10
c.addw x15, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
c.mv x13, x18
fsgnjn.s f15, f17, f19
csrrs x18, fflags, x0
fcvt.s.l f20, x14, rup
csrrs x15, fflags, x0
c.nop
sltiu x18, x13, -1379
sra x19, x15, x19
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f14, f16, f18, f20, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x13
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x13
fleq.d x20, f15, f15
csrrs x17, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1970313691 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fence.i
subw x17, x17, x19
fence.i
fnmsub.d f13, f19, f19, f20, rne
csrrs x20, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 10(x12)
fmin.d f15, f17, f13
csrrs x14, fflags, x0
fmax.s f15, f15, f18
csrrs x17, fflags, x0
fence iow, ow
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x20, x15
fnmsub.s f19, f17, f13, f18, rdn
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x15, x15
li x10, 2415919068
sb x16, 4(x10)
fmadd.d f18, f13, f15, f17, rup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
mulw x13, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6585176384009331856 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -1220789778446733943 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x19, f19, dyn
csrrs x19, fflags, x0
li x9, 2415919039
sd x20, 5(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 8(x8)
csrrs x18, fflags, x0
li x11, 2415919061
c.lw x14, 0(x11)
csrrwi x20, mscratch, 2
mulh x19, x14, x20
sll x13, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
sraw x17, x14, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x16, fflags, x0
fmul.s f17, f18, f19, rdn
csrrs x17, fflags, x0
remu x19, x18, x14
li x13, -726909326788837557
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x13
c.li x18, -17
li x13, -5922588522789315325
csrrs x19, dscratch1, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup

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