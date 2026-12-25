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
li x13, 0x40f97bdc97a7085e
li x14, 0x722eafa30b6831bd
li x15, 0xdf38b5d95957b814
li x16, 0x4f8955766c893d2d
li x17, 0xbc55e80f4e114f19
li x18, 0xb04d6e2e2fe81a18
li x19, 0xa0310d536c388e78
li x20, 0xca0cf1b1ceb6256f
li x8, 0x3228c0ef83a18b6d
fmv.d.x f13, x8
li x8, 0xd4ffc5524ff88659
fmv.d.x f14, x8
li x8, 0xdcf2210e451b45da
fmv.d.x f15, x8
li x8, 0x4146c0ad78eed30e
fmv.d.x f16, x8
li x8, 0x224d60ece5507669
fmv.d.x f17, x8
li x8, 0x95ba2af0ffd1d74e
fmv.d.x f18, x8
li x8, 0x7478ddea1ec4dfd2
fmv.d.x f19, x8
li x8, 0xec49207c1a85b410
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6585ecfc1b05c82b
sd x10, 0(x9)
li x10, 0xa1c0c0fe4503468c
sd x10, 8(x9)
li x10, 0x6822adcee7090925
sd x10, 16(x9)
li x10, 0x3f6faa6401b05f78
sd x10, 24(x9)
li x10, 0x8ac5e23571f1d63a
sd x10, 32(x9)
li x10, 0xaf8eeb67fa6f52df
sd x10, 40(x9)
li x10, 0xbf6fcb276ed38210
sd x10, 48(x9)
li x10, 0xa6f30d7432bd3fd2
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
divuw x18, x13, x20
fcvt.l.s x13, f18, rmm
csrrs x15, fflags, x0
fsgnj.s f17, f13, f16
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fsqrt.d f15, f13, dyn
csrrs x20, fflags, x0
fcvt.lu.s x17, f15, rup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x14
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 15(x8)
divuw x15, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add x13, x20, x15
fminm.d f13, f18, f18
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x19
li x12, 2415919057
sw x17, 2(x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
flt.d x16, f16, f14
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f20, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1563994491 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 851454436 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x20, x14
fltq.d x16, f17, f16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
ori x19, x14, -531
li x10, 2415919055
lwu x17, 9(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 62
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 1(x9)
fence.i
fence.i
fnmadd.d f20, f13, f18, f18, dyn
csrrs x20, fflags, x0
fltq.s x16, f20, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x15
sub x17, x15, x15
li x14, 1
csrrc x16, frm, x14
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 4(x9)
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x14, x15, x19
c.srli x14, 60
c.and x15, x15
c.nop
slti x19, x20, -300
fcvt.lu.s x16, f15, rup
csrrs x20, fflags, x0
srl x15, x13, x20
li x19, -7399876457427236782
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x13, time, x19
fclass.s x18, f14
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, dyn
csrrs x16, fflags, x0
rem x14, x13, x13
li x10, 2415919063
sh x19, 15(x10)
li x15, 6
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, fcsr, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rup
csrrs x18, fflags, x0
fence.i
fence.i
div x19, x17, x14
fcvt.w.d x15, f17, dyn
csrrs x18, fflags, x0
fmin.s f18, f20, f17
csrrs x14, fflags, x0
fence.i
fltq.d x18, f18, f15
csrrs x18, fflags, x0
fence.i
fence.i
remu x19, x14, x16
mul x15, x16, x20
fence.i
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 10(x12)
c.addw x13, x15
li x12, 2415919034
c.ld x14, 16(x12)
srl x19, x14, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x17, x16, x16
c.sub x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f15, f20, f13
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f18, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f19, f13, f17, f14, rdn
csrrs x13, fflags, x0
fcvt.lu.d x14, f19, dyn
csrrs x16, fflags, x0
fsqrt.d f17, f20, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x11)
li x17, -5959167812857538029
csrrs x13, time, x17
csrrci x20, dscratch1, 22
c.addw x13, x14
sra x14, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f16, x19, rup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x15
fdiv.s f15, f15, f14, dyn
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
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