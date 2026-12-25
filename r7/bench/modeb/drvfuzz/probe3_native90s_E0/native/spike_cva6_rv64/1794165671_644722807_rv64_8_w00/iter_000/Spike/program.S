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
li x13, 0x376ed4245b5e9340
li x14, 0xf3533b2ec325c148
li x15, 0x9773fb686e969023
li x16, 0x19e7174ed3cc3b92
li x17, 0xa07fa3d14e515b01
li x18, 0x44206037799e8ac
li x19, 0x6261ef3fe91c1aa0
li x20, 0x10563e6ecc68981d
li x8, 0x68ee8578709b5eca
fmv.d.x f13, x8
li x8, 0x4d8d48c5c91da302
fmv.d.x f14, x8
li x8, 0xc63c4b6322af31e
fmv.d.x f15, x8
li x8, 0x2563f0353eec7c09
fmv.d.x f16, x8
li x8, 0x6ac28b7311aba2c2
fmv.d.x f17, x8
li x8, 0x16b61aaa6652fc46
fmv.d.x f18, x8
li x8, 0x7b811f0e0955919a
fmv.d.x f19, x8
li x8, 0x387350b052d62ebe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ad138f3314ab441
sd x10, 0(x9)
li x10, 0xde6e1f52ea48e67a
sd x10, 8(x9)
li x10, 0xaa2741e6a724b131
sd x10, 16(x9)
li x10, 0xd71ce4eb4c992716
sd x10, 24(x9)
li x10, 0xa1bc251044dcf019
sd x10, 32(x9)
li x10, 0x2ee53bae83ea6be
sd x10, 40(x9)
li x10, 0x45f58e8542fd7e60
sd x10, 48(x9)
li x10, 0x35264ab73e8b9768
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fclass.d x20, f16
csrrs x14, fflags, x0
srli x16, x19, 51
li x11, 2415919056
fsw f17, 8(x11)
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rdn
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x17, fflags, x0
fence.i
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x16, fflags, x0
fence.i
csrrsi x17, time, 3
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x17, 33
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919065
flw f20, 3(x12)
csrrs x15, fflags, x0
mulh x15, x16, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x9, 2415919033
c.ld x13, 0(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f14, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x13, dpc, 14
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 12(x10)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x20
fcvt.lu.d x14, f18, dyn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x13, x13, 867
flt.d x20, f17, f17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraw x15, x15, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
and x13, x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x15, fflags, x0
c.slli x15, 52
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x19
fence.i
li x2, 2415919055
c.sdsp x19, 8(sp)
fnmsub.s f18, f13, f18, f16, rmm
csrrs x20, fflags, x0
fminm.s f15, f16, f15
csrrs x17, fflags, x0
ori x13, x17, -1175
li x14, 2641926700590108483
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x17, cycle, x14
sltiu x18, x20, -1167
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f18, 0.5
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x18, x18
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x17, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x20, x15
li x10, 2415919049
c.ld x14, 8(x10)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
remuw x14, x13, x16
fence.tso
fence.i
fence.i
div x20, x20, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x18, x18
c.srai x14, 48
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 12(x11)
fmsub.s f14, f14, f15, f19, rmm
csrrs x18, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
c.li x14, 5
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
c.addiw x15, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919050
c.lw x14, 12(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f20, f13
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x16
mulhsu x19, x13, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x17, 1149
fcvt.lu.d x15, f17, dyn
csrrs x15, fflags, x0
fence.i
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 12(x9)
csrrs x18, fflags, x0
fnmadd.s f17, f16, f14, f18, dyn
csrrs x16, fflags, x0
remu x13, x16, x15
fltq.s x19, f18, f19
csrrs x17, fflags, x0
fsgnj.d f15, f17, f17
csrrs x15, fflags, x0
fcvt.s.l f13, x16, dyn
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x15
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x14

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