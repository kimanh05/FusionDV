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
li x13, 0xd49fd1c77516a97f
li x14, 0xc8490963ba96b279
li x15, 0xfd7fb40ae94ef926
li x16, 0xb8c60120860863a2
li x17, 0x6f65983a6c61c914
li x18, 0x123b1c37a92a4b2f
li x19, 0x6e4c2cccc8c02523
li x20, 0x72e64b4cea8d032b
li x8, 0x6eb76fd6db9f13a8
fmv.d.x f13, x8
li x8, 0x654fbc8c173a43e2
fmv.d.x f14, x8
li x8, 0x8ef223885a223190
fmv.d.x f15, x8
li x8, 0xbd7ae65489995430
fmv.d.x f16, x8
li x8, 0xfbc3674398a524d
fmv.d.x f17, x8
li x8, 0x11b134a0cf65da4c
fmv.d.x f18, x8
li x8, 0x5d6c7a9ba1303b8d
fmv.d.x f19, x8
li x8, 0x8a6239e6f2e5630a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95e071ef5d6d6582
sd x10, 0(x9)
li x10, 0x9581849e91cd9415
sd x10, 8(x9)
li x10, 0x1155197654266ac0
sd x10, 16(x9)
li x10, 0x3b28e3f3bc9b287f
sd x10, 24(x9)
li x10, 0xa4e3adaa14b5f664
sd x10, 32(x9)
li x10, 0x3164965dbc3ed62c
sd x10, 40(x9)
li x10, 0x50db7c6d2b7b58ef
sd x10, 48(x9)
li x10, 0x5efbe6abdac1d9f8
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
c.ebreak
fmin.s f15, f19, f16
csrrs x19, fflags, x0
and x15, x15, x14
li x8, 2415919040
lh x14, 16(x8)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 6(x9)
c.slli x17, 59
fsub.s f18, f16, f13, rne
csrrs x13, fflags, x0
fadd.s f19, f20, f14, rtz
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x15, x16
mulhu x18, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f13, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x19
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f14, x18, rne
csrrs x16, fflags, x0
remuw x20, x14, x17
li x2, 2415919057
c.sdsp x20, 8(sp)
fence.i
slti x19, x17, -776
fle.d x13, f14, f15
csrrs x16, fflags, x0
fcvt.s.l f18, x13, dyn
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x16, 17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x18
fcvt.d.lu f17, x15, rne
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 13(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5626612762354678554 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 844569268950811843 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f16, x20
csrrs x14, fflags, x0
c.li x18, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4774571737969420321 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9185990283899250597 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f19, f17, f16
csrrs x14, fflags, x0
fence.i
c.addiw x15, 14
fsub.s f16, f18, f16, rmm
csrrs x20, fflags, x0
c.add x20, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rup
csrrs x16, fflags, x0
fltq.d x20, f17, f15
csrrs x18, fflags, x0
li x8, 2415919038
ld x15, 2(x8)
remu x14, x13, x18
c.slli x18, 59
fcvt.s.l f14, x14, rup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x18, f15, f19
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x14, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
fcvt.lu.s x17, f16, dyn
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 5(x11)
csrrs x14, fflags, x0
fence.i
fence.i
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 2(x12)
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x19, x18, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x19, x19, -599
fence.i
c.slli x17, 41
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rtz
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srl x13, x18, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f14, f18, f19, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f16, f19, f20
csrrs x20, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x20, -579
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 50
fence.i
remw x19, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 0(x11)
csrrs x16, fflags, x0
li x11, 2415919048
c.ld x14, 8(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -608
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x14
divu x15, x14, x19
div x19, x20, x19
fmaxm.d f20, f15, f16
csrrs x15, fflags, x0
feq.d x13, f20, f15
csrrs x17, fflags, x0
li x2, 2415919072
c.ldsp x13, 8(sp)
li x11, 2415919050
sb x17, 2(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x17, x16, x18
divw x18, x19, x14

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