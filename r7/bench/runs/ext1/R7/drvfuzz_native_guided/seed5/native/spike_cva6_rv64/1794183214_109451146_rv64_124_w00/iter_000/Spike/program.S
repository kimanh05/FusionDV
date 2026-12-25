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
li x13, 0x1325690b0f946b47
li x14, 0x2d577e962b102f19
li x15, 0x53ad5bf032df608f
li x16, 0x5f5427d5064feff5
li x17, 0x376f610eb2c30996
li x18, 0x817d4d3984e29e56
li x19, 0x4b4f62519dd6ee8a
li x20, 0x2705b29db57e25b5
li x8, 0x3a1a43fe23007d0f
fmv.d.x f13, x8
li x8, 0x8f00f8ff2cc89edf
fmv.d.x f14, x8
li x8, 0x22cf0b219d29850f
fmv.d.x f15, x8
li x8, 0xfb2e93fc61bd0917
fmv.d.x f16, x8
li x8, 0xe44fe3e50b99079c
fmv.d.x f17, x8
li x8, 0x723f9844bdbe82b7
fmv.d.x f18, x8
li x8, 0xf4b96408b17489f6
fmv.d.x f19, x8
li x8, 0x3a40edb5a5a63e1a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf0e8742782c5da80
sd x10, 0(x9)
li x10, 0xfe0fce497ac4e483
sd x10, 8(x9)
li x10, 0x208a08818e70da0d
sd x10, 16(x9)
li x10, 0x59eac741abdc651e
sd x10, 24(x9)
li x10, 0x163ad1b4591148f0
sd x10, 32(x9)
li x10, 0x8ebab7f4dc7a3c5
sd x10, 40(x9)
li x10, 0xb815e50067f52316
sd x10, 48(x9)
li x10, 0xd46395b6e5ae2184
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
li x9, 2415919067
c.lw x13, 8(x9)
fsgnjn.d f14, f15, f17
csrrs x17, fflags, x0
feq.s x15, f20, f18
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x18, x18
fmv.d.x f19, x15
csrrs x15, fflags, x0
slliw x20, x14, 11
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x20, fflags, x0
fadd.s f16, f20, f17, rdn
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -32
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sub x18, x19, x15
fence.i
csrrwi x16, mtval, 27
fmaxm.d f18, f18, f16
csrrs x20, fflags, x0
li x12, 2415919042
c.ld x13, 0(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x16
li x8, 2415919035
sd x15, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.s f15, f20, dyn
csrrs x19, fflags, x0
fnmadd.s f13, f17, f19, f13, rtz
csrrs x16, fflags, x0
fclass.s x14, f14
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x15, -1697
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919033
c.sdsp x16, 16(sp)
li x9, 2415919055
c.sw x13, 16(x9)
fnmadd.d f19, f20, f20, f18, dyn
csrrs x17, fflags, x0
c.and x14, x15
fsgnjn.s f18, f15, f16
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x15
c.add x16, x15
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
fmul.d f20, f17, f18, rtz
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x13
fmadd.d f13, f17, f16, f16, rne
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x10)
li x11, 2415919034
c.ld x14, 16(x11)
fmaxm.s f20, f15, f16
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rmm
csrrs x14, fflags, x0
mulhsu x13, x16, x20
fence.i
c.or x13, x14
fminm.s f20, f13, f15
csrrs x14, fflags, x0
fcvt.s.l f17, x18, dyn
csrrs x18, fflags, x0
fround.s f13, f13, rup
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x8)
addi x19, x13, 968
andi x19, x20, -873
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 2(x9)
fence.i
fcvt.d.l f17, x19, dyn
csrrs x16, fflags, x0
li x12, 2415919048
lb x19, 14(x12)
c.addi16sp sp, 16
feq.s x14, f18, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x16, x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x17, fflags, x0
fcvt.s.d f19, f14, dyn
csrrs x19, fflags, x0
fli.d f17, -1.0
csrrs x15, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 10(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x14, x20, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x20
c.lui x20, 0x2
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x16, x17, x19
fence.i
li x11, 2415919062
lbu x20, 4(x11)
fence r, i
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x20
fclass.s x18, f19
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919051
ld x18, 13(x8)
divu x14, x17, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 21
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, dyn
csrrs x19, fflags, x0
csrrwi x18, dscratch1, 31
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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