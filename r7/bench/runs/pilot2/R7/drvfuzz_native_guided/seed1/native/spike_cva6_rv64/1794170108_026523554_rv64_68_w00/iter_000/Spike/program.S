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
li x13, 0x480bea784f6ddf9d
li x14, 0x697df07b1df924cc
li x15, 0x474ca4c8f768d40
li x16, 0x411808fd51ff2953
li x17, 0x83120f5096e1c462
li x18, 0xfed2f96d7597e466
li x19, 0x6c3aaac64c20a799
li x20, 0xeaefa6df9ef79cb9
li x8, 0xfe00968c4961efe
fmv.d.x f13, x8
li x8, 0xb428270c0fc74fc1
fmv.d.x f14, x8
li x8, 0xe0b1a5def37a546f
fmv.d.x f15, x8
li x8, 0x612d4c3a2dda3cde
fmv.d.x f16, x8
li x8, 0xf0ba1f50e700c763
fmv.d.x f17, x8
li x8, 0x7ccd2d66692ef4c3
fmv.d.x f18, x8
li x8, 0xd6caea83cd8ba9b2
fmv.d.x f19, x8
li x8, 0x679219efca1db086
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7b62c3c65bc98037
sd x10, 0(x9)
li x10, 0x70c36d41923ef7ef
sd x10, 8(x9)
li x10, 0x32ec1bbe09f6552c
sd x10, 16(x9)
li x10, 0x4750a6e23461bdba
sd x10, 24(x9)
li x10, 0x9371301f661fd577
sd x10, 32(x9)
li x10, 0x3fde9b3aa0f50317
sd x10, 40(x9)
li x10, 0xe0f4e050c11f4698
sd x10, 48(x9)
li x10, 0x7dd9359b911b0a0d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f15, x19, dyn
csrrs x19, fflags, x0
c.nop
divuw x17, x17, x18
c.and x15, x15
mul x18, x15, x20
li x12, 2415919039
lwu x16, 13(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rtz
csrrs x13, fflags, x0
fence.i
remu x13, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x19
fminm.d f13, f18, f20
csrrs x18, fflags, x0
divw x13, x13, x19
c.addiw x13, -12
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x14, x13
fmax.d f15, f14, f18
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7481164305013200628 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5781064432691611481 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 15(x10)
fence.i
c.addi16sp sp, 16
fsub.d f17, f17, f19, rdn
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x17
fcvt.d.w f18, x14
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
fsgnjn.s f17, f17, f15
csrrs x17, fflags, x0
fli.s f19, 0x1.0p-15
csrrs x16, fflags, x0
fclass.s x15, f16
csrrs x16, fflags, x0
c.xor x15, x15
li x8, 2415919036
lhu x17, 15(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, rup
csrrs x15, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 2(x10)
ori x20, x13, 306
fle.s x13, f18, f14
csrrs x20, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x19
fmsub.d f18, f15, f17, f14, rmm
csrrs x18, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
c.srai x15, 62
fcvt.d.s f17, f14
csrrs x17, fflags, x0
sltiu x16, x14, 1128
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x17, x14
mulhsu x13, x20, x18
fcvt.w.s x16, f18, dyn
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
sub x13, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f19, f13, dyn
csrrs x20, fflags, x0
c.add x15, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x13, x13, 1458
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x19
fli.s f13, 1.0
csrrs x15, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 15(x11)
csrrs x14, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.w.x f13, x20
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x19, fflags, x0
fmul.s f17, f18, f19, dyn
csrrs x18, fflags, x0
fence.i
fmadd.s f19, f13, f19, f19, rmm
csrrs x18, fflags, x0
fmadd.d f19, f14, f18, f13, rtz
csrrs x18, fflags, x0
fence.i
c.ebreak
addw x19, x15, x16
li x12, 2415919065
c.ld x13, 16(x12)
fence.i
sllw x17, x18, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f20, f19
csrrs x17, fflags, x0
fcvt.d.l f16, x17, dyn
csrrs x16, fflags, x0
c.srli x13, 30
fsgnjx.d f20, f13, f17
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 0(sp)
fclass.s x13, f17
csrrs x15, fflags, x0
li x9, 2415919043
lw x15, 3(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 0(x11)
fmul.s f20, f13, f18, rup
csrrs x15, fflags, x0
fcvt.s.lu f13, x15, rne
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x20, x17
fltq.s x17, f16, f14
csrrs x19, fflags, x0
fmax.s f13, f17, f20
csrrs x14, fflags, x0
fleq.s x17, f13, f16
csrrs x14, fflags, x0
remw x14, x15, x18
feq.d x14, f14, f13
csrrs x18, fflags, x0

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