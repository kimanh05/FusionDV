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
li x13, 0x6884db64538fbdf2
li x14, 0xef0e6b31a46345de
li x15, 0xc4c2c0c41b2d0473
li x16, 0x3b1f1ce9e832f479
li x17, 0xd31b3ea8b77676be
li x18, 0x5e4270749106a29b
li x19, 0x680e238d0c29f640
li x20, 0xcb195025a62ac03b
li x8, 0x8789e8f9948dafd4
fmv.d.x f13, x8
li x8, 0xef6afcc786b3963
fmv.d.x f14, x8
li x8, 0xe0b02e947afb95c4
fmv.d.x f15, x8
li x8, 0xc97f9277ac6ffa16
fmv.d.x f16, x8
li x8, 0x29c51fc24cb603f9
fmv.d.x f17, x8
li x8, 0xdf7e09abd7fb1183
fmv.d.x f18, x8
li x8, 0x5287b37274ef9c0
fmv.d.x f19, x8
li x8, 0x62e301c9cad2f237
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x89c61837fe0c0494
sd x10, 0(x9)
li x10, 0x773fa6feec2edde
sd x10, 8(x9)
li x10, 0xf254512abede9ba6
sd x10, 16(x9)
li x10, 0x7858b4dfd428fa11
sd x10, 24(x9)
li x10, 0xc9336189354c2e3
sd x10, 32(x9)
li x10, 0x5fb17157d7a87ee5
sd x10, 40(x9)
li x10, 0x125e1d0dafd1d8cd
sd x10, 48(x9)
li x10, 0x52652dbe2039d93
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
fcvt.lu.s x18, f19, rup
csrrs x20, fflags, x0
fence.i
fsub.s f16, f18, f15, rdn
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
li x10, 2415919069
sw x18, 11(x10)
mulhu x20, x15, x15
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x19
fmaxm.s f18, f19, f16
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.s x17, f14
csrrs x17, fflags, x0
li x8, 2415919035
lb x19, 16(x8)
fmsub.s f17, f18, f18, f17, dyn
csrrs x15, fflags, x0
fltq.s x20, f15, f15
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x18, 0x7
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x18
fcvt.s.w f19, x17, dyn
csrrs x14, fflags, x0
c.li x16, -28
fence.i
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 14(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sraw x20, x13, x17
fcvt.s.l f17, x15, rdn
csrrs x17, fflags, x0
c.xor x14, x13
rem x16, x16, x15
fsgnjx.d f13, f17, f15
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x15
fmadd.s f17, f13, f17, f18, dyn
csrrs x20, fflags, x0
csrrci x20, mtval, 20
c.addw x14, x13
c.li x15, 21
or x20, x14, x15
fround.d f16, f19, rdn
csrrs x17, fflags, x0
fmv.x.d x13, f18
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
srai x17, x15, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -3135789357264497840 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6661975324495732510 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919065
sh x20, 7(x12)
fcvt.wu.d x20, f18, rmm
csrrs x20, fflags, x0
fcvt.s.w f13, x14, rup
csrrs x17, fflags, x0
c.xor x13, x15
remu x19, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x15, x15
fsgnj.d f14, f15, f14
csrrs x19, fflags, x0
fence.i
fadd.d f14, f15, f18, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
flt.d x14, f15, f15
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addi x20, 16
li x2, 2415919068
c.lwsp x18, 12(sp)
mulhsu x19, x16, x20
fmv.w.x f14, x18
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fsub.d f14, f20, f20, rmm
csrrs x16, fflags, x0
fmsub.s f18, f15, f15, f19, rtz
csrrs x20, fflags, x0
sraw x15, x18, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x13
fmv.d.x f13, x16
csrrs x14, fflags, x0
li x11, 2415919045
lb x14, 16(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x14, x16, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x9)
mulhu x17, x20, x18
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rne
csrrs x14, fflags, x0
c.sub x14, x14
fence.i
froundnx.d f18, f20, dyn
csrrs x14, fflags, x0
fnmadd.s f19, f14, f14, f19, dyn
csrrs x15, fflags, x0
divw x17, x17, x15
fence.i
c.ebreak
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3908320799 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup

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