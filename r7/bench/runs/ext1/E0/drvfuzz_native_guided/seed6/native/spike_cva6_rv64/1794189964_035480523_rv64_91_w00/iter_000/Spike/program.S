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
li x13, 0x9961e32cf36957f1
li x14, 0x860db866cd090f1b
li x15, 0xe49315d3d39b0c82
li x16, 0x64714b4022c5ca7
li x17, 0x109f166d06d8eb86
li x18, 0xbbe718efd78d96a3
li x19, 0x4ee467ec755f42ee
li x20, 0x1324727c53a8608f
li x8, 0x54ddf95d1caf3de3
fmv.d.x f13, x8
li x8, 0xcf9def32fd7beac5
fmv.d.x f14, x8
li x8, 0x4a11af0366dffc39
fmv.d.x f15, x8
li x8, 0x421bed5c66a27646
fmv.d.x f16, x8
li x8, 0xd31cacae34374beb
fmv.d.x f17, x8
li x8, 0xe90fe77f95a96744
fmv.d.x f18, x8
li x8, 0x57a97ff1f88e4b42
fmv.d.x f19, x8
li x8, 0xf684412f1e4a3041
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x23e04bef3201645f
sd x10, 0(x9)
li x10, 0x82343adcb0cc4e48
sd x10, 8(x9)
li x10, 0xf8abb460cfb4db13
sd x10, 16(x9)
li x10, 0x9dc921ea33dec0f9
sd x10, 24(x9)
li x10, 0xde17cc1ee9ad7840
sd x10, 32(x9)
li x10, 0xf6c29850c06dbd6
sd x10, 40(x9)
li x10, 0xd41bf7a4034cc912
sd x10, 48(x9)
li x10, 0xe9be0bbc1c398317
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
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x15
fence.i
li x13, 8236378226236366982
csrrs x20, mscratch, x13
fence.i
divu x14, x19, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x15, x20
slliw x16, x19, 4
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 1(x12)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x20, x13, x16
mulhu x17, x18, x16
fsqrt.d f18, f17, rtz
csrrs x19, fflags, x0
fminm.d f17, f17, f14
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2415919053
fsd f14, 8(x8)
csrrs x17, fflags, x0
fmax.d f16, f16, f18
csrrs x15, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
srli x20, x14, 58
lui x20, 507904
c.andi x14, 3
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x19, x20, x19
remu x13, x18, x18
remw x13, x17, x19
fli.s f15, -1.0
csrrs x20, fflags, x0
li x12, 2415919035
flw f15, 16(x12)
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fcvt.s.lu f20, x15, rup
csrrs x15, fflags, x0
fclass.s x13, f14
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x13, f20, f15
csrrs x18, fflags, x0
fence.i
fminm.d f19, f17, f13
csrrs x14, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 2(x11)
c.lui x13, 0xf
fcvt.d.wu f19, x19
csrrs x18, fflags, x0
c.li x16, -30
fence.i
mulhu x18, x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f13, 0.5
csrrs x19, fflags, x0
fsub.d f17, f14, f16, dyn
csrrs x17, fflags, x0
li x2, 2415919056
c.lwsp x18, 8(sp)
c.and x14, x13
mulhsu x13, x15, x16
csrrci x15, dcsr, 24
fence.i
flt.d x15, f16, f17
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x17
fsgnj.s f16, f20, f16
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x14, 260
feq.s x17, f13, f17
csrrs x13, fflags, x0
c.andi x14, 23
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 52
li x8, 2415919069
lhu x18, 8(x8)
fli.d f13, 1.5
csrrs x13, fflags, x0
c.addw x13, x13
li x16, 1074500168
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x15, dcsr, x16
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, 6
fle.d x16, f14, f18
csrrs x17, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 11(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919035
c.sw x15, 12(x8)
fence.i
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 8(x12)
fmul.s f17, f17, f17, rmm
csrrs x19, fflags, x0
c.lui x16, 0x6
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x17
or x15, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f13, f17, f16, rup
csrrs x17, fflags, x0
li x17, 22
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, fflags, x17
fmul.s f18, f14, f18, dyn
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 11(x10)
fsqrt.s f20, f18, rup
csrrs x13, fflags, x0
li x11, 2415919057
lw x18, 16(x11)
divu x17, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.d x17, f14, rtz
csrrs x18, fflags, x0
li x9, 2415919032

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