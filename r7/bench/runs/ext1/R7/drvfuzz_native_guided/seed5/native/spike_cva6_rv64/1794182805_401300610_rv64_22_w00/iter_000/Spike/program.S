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
li x13, 0x35ddcbe96f34463
li x14, 0x3ce02efea0c34e8b
li x15, 0x2c47f67654c4b18c
li x16, 0xf278c95c86f3f6e7
li x17, 0x825c3247b9a7642c
li x18, 0x8e64c5adee520b09
li x19, 0xc7af1a2e5ff5dba2
li x20, 0xdfbcaa4a82ab1139
li x8, 0x47a64cb2b5d84a00
fmv.d.x f13, x8
li x8, 0x1b638478eabc1c1d
fmv.d.x f14, x8
li x8, 0xe14176b1a09f48dc
fmv.d.x f15, x8
li x8, 0xf5cc36a5d4388d1b
fmv.d.x f16, x8
li x8, 0xd1d6d7b31854d8fa
fmv.d.x f17, x8
li x8, 0x61e6006a76bde946
fmv.d.x f18, x8
li x8, 0x89d4510849f01a1b
fmv.d.x f19, x8
li x8, 0x23f6b1b6ddc6a9e1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa026a7f919baffad
sd x10, 0(x9)
li x10, 0xfbd0414ae7ae2056
sd x10, 8(x9)
li x10, 0xd423220e88d40668
sd x10, 16(x9)
li x10, 0x1bda701f30e1d519
sd x10, 24(x9)
li x10, 0xe9d07091af52d06
sd x10, 32(x9)
li x10, 0x42383c8c85b18e2a
sd x10, 40(x9)
li x10, 0xa91634940f2e98ed
sd x10, 48(x9)
li x10, 0x994cf846b6aae73a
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
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x13
fence.i
fcvt.d.s f16, f17
csrrs x20, fflags, x0
fsqrt.s f13, f18, rne
csrrs x14, fflags, x0
c.addiw x13, -17
fcvt.d.l f17, x20, dyn
csrrs x20, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x16
divu x20, x14, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x10, 2415919069
c.lw x15, 8(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, dyn
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x15
csrrs x15, fflags, x0
fmax.d f15, f17, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f20, x20, rup
csrrs x19, fflags, x0
div x16, x16, x20
c.srai x13, 61
li x11, 2415919036
lh x16, 3(x11)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x15
fence.i
fence.i
srl x20, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f20, f19, rne
csrrs x20, fflags, x0
remu x20, x15, x18
remw x20, x17, x20
fmsub.s f14, f16, f14, f18, rne
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x13, f13
csrrs x14, fflags, x0
c.li x14, 17
divuw x13, x19, x15
c.lui x15, 0xffff0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 0(x10)
c.srli x14, 20
fsgnjn.d f13, f19, f19
csrrs x14, fflags, x0
froundnx.s f17, f19, dyn
csrrs x13, fflags, x0
c.sub x14, x13
fmaxm.d f18, f15, f19
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 22
li x14, 4
csrrs x17, frm, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
or x15, x13, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 15(x9)
csrrs x18, fflags, x0
fence.i
fsgnjn.s f20, f13, f16
csrrs x20, fflags, x0
fround.s f19, f16, rup
csrrs x14, fflags, x0
fence.i
c.addi x20, -16
and x16, x18, x18
fcvt.wu.d x17, f15, rup
csrrs x15, fflags, x0
div x13, x17, x16
c.ebreak
fmin.d f18, f20, f20
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x15
or x13, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f16, x16, rmm
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
and x15, x15, x18
fmax.s f20, f18, f13
csrrs x20, fflags, x0
c.subw x13, x13
fnmadd.d f16, f16, f17, f16, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1969027356 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3433717293 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f18, f14, rmm
csrrs x16, fflags, x0
divw x13, x15, x20
li x2, 2415919067
c.lwsp x17, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3611683226 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2567620823 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x20, f16, dyn
csrrs x13, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 10(x10)
fence.i
c.addiw x13, 11
fmsub.d f13, f19, f19, f17, dyn
csrrs x20, fflags, x0
fence.i
fcvt.l.d x19, f17, dyn
csrrs x16, fflags, x0
fmaxm.d f13, f18, f20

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