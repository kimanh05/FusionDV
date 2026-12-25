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
li x13, 0xcf878df49f90174e
li x14, 0x3a5b74440f8ccb26
li x15, 0x72b78ef4511a61df
li x16, 0xfb4ae583e4ece240
li x17, 0x9c2f7198d90a02db
li x18, 0x1ba21eb1decc0da5
li x19, 0xc1eb65af940146de
li x20, 0xe7be068badee982d
li x8, 0x208359bb380f667d
fmv.d.x f13, x8
li x8, 0x3c17c6b929dd9caa
fmv.d.x f14, x8
li x8, 0x52f5f03e87782144
fmv.d.x f15, x8
li x8, 0x620d3e8410ad6cfe
fmv.d.x f16, x8
li x8, 0xfcb6ad47ebdbb902
fmv.d.x f17, x8
li x8, 0xb3923bd83b7d301d
fmv.d.x f18, x8
li x8, 0xea7d94bcc69820be
fmv.d.x f19, x8
li x8, 0x4ac5de3bf9c01abf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x33cfcc5a012bd9ae
sd x10, 0(x9)
li x10, 0xe4f311d2120e4832
sd x10, 8(x9)
li x10, 0x6f768336a44431f5
sd x10, 16(x9)
li x10, 0xec3e46cec8c1a60c
sd x10, 24(x9)
li x10, 0x2d2570605a9dec7
sd x10, 32(x9)
li x10, 0x56fe6e0e52a364e0
sd x10, 40(x9)
li x10, 0x163f22fa7f62a0eb
sd x10, 48(x9)
li x10, 0xaaf3362c6b2f9c14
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3154868868 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
divuw x15, x14, x19
li x10, 2415919056
lb x16, 11(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x14, x20
fadd.d f15, f18, f18, rtz
csrrs x14, fflags, x0
fence.i
slti x18, x17, -922
fcvt.s.wu f20, x13, dyn
csrrs x13, fflags, x0
fltq.d x15, f20, f14
csrrs x18, fflags, x0
fltq.s x18, f20, f19
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919056
ld x13, 8(x12)
fnmadd.d f18, f15, f18, f16, rup
csrrs x20, fflags, x0
fsgnjx.d f13, f15, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919036
c.ld x14, 8(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, dyn
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, rmm
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x14
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x16, x18, 779
fleq.d x17, f14, f19
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 59
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
slti x16, x16, 1476
lui x19, 61440
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f18, f13, f20
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, 8
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x20, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x14, x18, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x20
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x13
fcvt.w.s x19, f15, rup
csrrs x17, fflags, x0
fdiv.s f19, f13, f17, rup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 12
fcvt.wu.s x18, f20, rmm
csrrs x14, fflags, x0
fsgnjn.s f19, f13, f16
csrrs x15, fflags, x0
fence.i
fence.i
fle.s x16, f17, f16
csrrs x13, fflags, x0
li x9, 2415919050
lhu x18, 12(x9)
c.li x17, 12
divw x19, x14, x13
remu x15, x16, x20
c.li x14, 22
fmadd.d f20, f14, f14, f20, dyn
csrrs x18, fflags, x0
remuw x17, x18, x20
li x12, 2415919054
fld f14, 15(x12)
csrrs x17, fflags, x0
sltiu x16, x18, -1601
li x16, 584932060985393630
csrrs x20, dscratch0, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x14, x18
c.and x15, x14
c.slli x16, 2
c.or x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f14, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f15, f15, f13, rne
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x16, x18
fsgnj.d f15, f15, f17
csrrs x19, fflags, x0
fence.i
fcvtmod.w.d x14, f14, rtz
csrrs x18, fflags, x0
li x9, 2415919046
ld x18, 9(x9)
or x19, x19, x14
fsgnjn.d f19, f14, f17
csrrs x19, fflags, x0
c.ebreak
froundnx.d f13, f15, rne
csrrs x19, fflags, x0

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