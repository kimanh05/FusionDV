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
li x13, 0xbd9f466a138fb105
li x14, 0xe05d24422066a25a
li x15, 0x9f771bbf45a858f0
li x16, 0xe35eef11c0dd2132
li x17, 0x5fdc9a853c64e0f5
li x18, 0x6ae33a7ad358efd8
li x19, 0x35433a1a42b61645
li x20, 0xf5503c3f83eab14
li x8, 0x344b467d94362846
fmv.d.x f13, x8
li x8, 0xd9652dd67617a66b
fmv.d.x f14, x8
li x8, 0x9c0dd657cd0d544b
fmv.d.x f15, x8
li x8, 0xf194c3629426462a
fmv.d.x f16, x8
li x8, 0x6eb26d6fb0c34e26
fmv.d.x f17, x8
li x8, 0x5bc4a50c192583d9
fmv.d.x f18, x8
li x8, 0xf8fdff4572094e83
fmv.d.x f19, x8
li x8, 0x98de6bf71f9eb28a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x51713718615fa450
sd x10, 0(x9)
li x10, 0x5cdcf2d60135d8a
sd x10, 8(x9)
li x10, 0xfe2bd089506f8b68
sd x10, 16(x9)
li x10, 0x6c1b5db12c654699
sd x10, 24(x9)
li x10, 0x89d18f89e77b2b9b
sd x10, 32(x9)
li x10, 0xe319a939b555a853
sd x10, 40(x9)
li x10, 0x4088155b9eb9072
sd x10, 48(x9)
li x10, 0x6009b24c4a864c5e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x17, f13, f18
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
li x8, 2415919054
sd x13, 5(x8)
mulw x14, x20, x17
srl x14, x18, x16
remw x13, x18, x16
divu x19, x16, x17
fcvt.wu.s x13, f15, rdn
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 12(x12)
fmin.d f18, f20, f13
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x19, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x18, 1071
fcvt.l.s x15, f17, dyn
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fleq.d x16, f20, f17
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 4(x10)
fltq.d x14, f17, f15
csrrs x15, fflags, x0
fence.i
fdiv.s f15, f17, f18, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x15, 824
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x19, x14, 556
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x17
fsub.s f14, f15, f19, rmm
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, dyn
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x19
fmaxm.d f15, f16, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rne
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
fli.s f19, 0.375
csrrs x15, fflags, x0
li x15, 1141416528
csrrc x18, dcsr, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 7
fcvt.s.l f20, x19, dyn
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x15, x15, 1919
csrrci x17, time, 5
c.andi x14, -3
fence.i
li x10, 2415919062
flw f14, 10(x10)
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x16
divu x17, x16, x14
c.or x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919035
lbu x18, 12(x8)
fence.i
c.srli x14, 14
srliw x16, x18, 22
li x18, -3913756995429714318
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x16
remu x14, x16, x18
sub x18, x13, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
mulh x18, x13, x15
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rdn
csrrs x17, fflags, x0
fli.d f16, 0x1.0p-4
csrrs x14, fflags, x0
fadd.d f16, f14, f14, rmm
csrrs x15, fflags, x0
c.nop
divu x20, x17, x17
fmsub.d f18, f17, f19, f17, dyn
csrrs x17, fflags, x0
fmv.x.w x13, f18
csrrs x14, fflags, x0
c.ebreak
fminm.d f13, f18, f13
csrrs x20, fflags, x0
fleq.s x13, f18, f17
csrrs x13, fflags, x0
flt.d x17, f15, f17
csrrs x18, fflags, x0
mulhu x14, x18, x16
froundnx.d f15, f16, rtz
csrrs x15, fflags, x0
fmul.d f17, f17, f17, rdn
csrrs x14, fflags, x0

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