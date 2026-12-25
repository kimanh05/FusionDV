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
li x13, 0xfdda847ab8941b1b
li x14, 0x30d21778c1739a3d
li x15, 0x39d956dadd797020
li x16, 0xf560b90813ec221b
li x17, 0xd48529293b1f451f
li x18, 0x1a61c2a76129de67
li x19, 0x7f519753e08c6b7a
li x20, 0xd72c81141214bdde
li x8, 0x5ba439e0a13452b4
fmv.d.x f13, x8
li x8, 0xfe64c2b18d9b1f21
fmv.d.x f14, x8
li x8, 0xabe42764aba79e2e
fmv.d.x f15, x8
li x8, 0x2edc6ca0c7a58475
fmv.d.x f16, x8
li x8, 0xa1917f56ed9eb288
fmv.d.x f17, x8
li x8, 0xc4263a859e489e5b
fmv.d.x f18, x8
li x8, 0x3544ff618c43e801
fmv.d.x f19, x8
li x8, 0x36ad341908828e28
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf31f549a00c05117
sd x10, 0(x9)
li x10, 0xfc3e0d6d85ab1695
sd x10, 8(x9)
li x10, 0xe5727d52cc5c74f5
sd x10, 16(x9)
li x10, 0x7ae033fb5a23e8b6
sd x10, 24(x9)
li x10, 0xc3d16de8a2cc17a4
sd x10, 32(x9)
li x10, 0x92dbfb8ca82e2f32
sd x10, 40(x9)
li x10, 0x71efd966308ef359
sd x10, 48(x9)
li x10, 0xd2d30a5a2f1a108c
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x20, 1422
fence.i
fence.i
addiw x18, x19, -310
fadd.s f16, f15, f15, dyn
csrrs x18, fflags, x0
fence.i
fence.i
ori x15, x19, 621
fdiv.d f15, f17, f19, dyn
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x16
mulh x14, x17, x13
csrrsi x15, dscratch1, 29
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x18
fence.i
fcvt.lu.s x18, f14, rdn
csrrs x18, fflags, x0
flt.d x20, f14, f14
csrrs x14, fflags, x0
c.ebreak
divuw x13, x20, x13
c.addi16sp sp, 16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f19, f18, f18
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x18, x18
c.nop
fsgnj.s f16, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 11(x10)
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x19, fflags, x0
fsgnjx.d f17, f17, f17
csrrs x19, fflags, x0
fadd.s f16, f13, f18, rup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x14, fflags, x0
divw x20, x17, x15
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 4(x11)
c.lui x16, 0xfffe2
fmadd.d f19, f19, f13, f13, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f18, f14, f20
csrrs x20, fflags, x0
li x8, 2415919039
flw f18, 4(x8)
csrrs x16, fflags, x0
addi x15, x20, -1113
srli x13, x16, 51
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fence.i
ori x15, x17, 874
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 12
fcvt.d.s f14, f13
csrrs x20, fflags, x0
fsgnjx.s f15, f17, f20
csrrs x18, fflags, x0
li x2, 2415919057
c.ldsp x19, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
divu x18, x13, x14
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x10)
flt.d x20, f20, f13
csrrs x13, fflags, x0
divw x15, x17, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.d x13, f17, dyn
csrrs x14, fflags, x0
fence.tso
li x2, 2415919038
c.sdsp x19, 16(sp)
c.lui x16, 0x13
fmaxm.s f14, f19, f13
csrrs x16, fflags, x0
li x8, 2415919039
lbu x19, 11(x8)
fcvt.lu.d x19, f14, rtz
csrrs x17, fflags, x0
rem x17, x19, x19
mulh x20, x15, x20
c.srai x13, 48
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.d f14, f16, f13
csrrs x16, fflags, x0
fmv.d.x f16, x18
csrrs x15, fflags, x0
fmin.d f18, f15, f18
csrrs x17, fflags, x0
fence.i
fence.i
c.addw x15, x15
li x18, 4787532090298185629
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x18
div x17, x20, x16
froundnx.d f15, f16, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmv.x.w x14, f16
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x13, x13, x14
ori x17, x16, -163
remw x19, x14, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup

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