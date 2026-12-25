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
li x13, 0x23b2e4967a552e1d
li x14, 0x8ddca7e42872c432
li x15, 0xf5580e767499529f
li x16, 0x9789ee574bc646ad
li x17, 0x71d44aabf2835f86
li x18, 0xdda382734ec22421
li x19, 0x1a13b98628596ab9
li x20, 0xecb0cfb8d8c469fe
li x8, 0x14776b70f1b40321
fmv.d.x f13, x8
li x8, 0xfef5874c2b0df368
fmv.d.x f14, x8
li x8, 0x830c46341e3daa88
fmv.d.x f15, x8
li x8, 0xebdfff65b054d91f
fmv.d.x f16, x8
li x8, 0xae67e40a574641a1
fmv.d.x f17, x8
li x8, 0xd8c406fc36b866d0
fmv.d.x f18, x8
li x8, 0x268c4b7672dc39f6
fmv.d.x f19, x8
li x8, 0x9fe347b700e01154
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x17a7cdf5c09c0cd
sd x10, 0(x9)
li x10, 0x810e31174f73b9ed
sd x10, 8(x9)
li x10, 0xaeb3fc020a12c44d
sd x10, 16(x9)
li x10, 0xe584c7bb10206446
sd x10, 24(x9)
li x10, 0x50877939db3ad5e4
sd x10, 32(x9)
li x10, 0x9cf6be0b36df0bbf
sd x10, 40(x9)
li x10, 0xdaa883405e11800d
sd x10, 48(x9)
li x10, 0x1a3263927b7dcc4f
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x18, x19, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x16, 40
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, -28
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x13
fence.i
fmaxm.d f18, f15, f17
csrrs x18, fflags, x0
rem x17, x15, x13
fence.i
li x10, 2415919045
sh x17, 4(x10)
fence.i
c.xor x13, x15
fmsub.d f20, f14, f14, f19, rdn
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.d f14, f13, dyn
csrrs x19, fflags, x0
li x2, 2415919032
c.swsp x14, 16(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.i
fence.i
fcvt.d.wu f14, x13
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x13, 13
li x12, 2415919057
sd x13, 13(x12)
fmin.d f15, f16, f16
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x15
fadd.s f15, f15, f14, rdn
csrrs x14, fflags, x0
divu x20, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
sub x18, x16, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f13, x16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, -25
c.li x16, 9
fence.i
c.addw x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.d x16, f14, f18
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 14(x8)
slliw x14, x14, 0
divu x15, x16, x19
fmin.s f17, f18, f16
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x12, 2415919071
c.ld x13, 16(x12)
fence.i
feq.d x20, f16, f20
csrrs x16, fflags, x0
fnmsub.s f18, f20, f18, f18, dyn
csrrs x20, fflags, x0
mulhu x20, x18, x19
sra x13, x17, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -9
fmsub.s f14, f19, f20, f19, dyn
csrrs x19, fflags, x0
c.lui x15, 0xa
fcvt.w.d x13, f20, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x14, x19, x13
fcvt.lu.d x20, f14, dyn
csrrs x16, fflags, x0
flt.s x14, f16, f17
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x14
and x16, x20, x18
li x9, 2415919063
c.lw x14, 12(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rmm
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x18, x15, x19
c.add x18, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, rne
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, rtz
csrrs x18, fflags, x0
fround.d f13, f13, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033
lb x14, 10(x11)
fcvt.d.w f14, x14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919069
lw x14, 4(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x20
li x9, 2415919038
fld f19, 6(x9)
csrrs x19, fflags, x0
fmadd.s f13, f14, f18, f16, rtz
csrrs x13, fflags, x0
fcvt.w.s x17, f19, dyn
csrrs x13, fflags, x0
fnmadd.s f19, f17, f18, f14, rtz
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 7(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x20, x18
fle.s x17, f16, f18
csrrs x15, fflags, x0
csrrsi x19, mtval, 9
div x17, x19, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x16, x14
fcvt.lu.s x19, f19, rup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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