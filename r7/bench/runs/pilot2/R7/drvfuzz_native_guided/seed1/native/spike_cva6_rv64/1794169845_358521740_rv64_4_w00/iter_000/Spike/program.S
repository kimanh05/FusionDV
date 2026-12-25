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
li x13, 0xa6c4f864aaf48ea5
li x14, 0xc4fb30a7e19b84d6
li x15, 0x126a4d8d40a8bec6
li x16, 0x2fd9a31aecc5e70c
li x17, 0x6c7a7491c3893a7d
li x18, 0x251340001864dc
li x19, 0x677f314405470b85
li x20, 0x51f1879c64397fa4
li x8, 0x6fbaebda2a78f078
fmv.d.x f13, x8
li x8, 0x5e3a81c9a7d1a4a8
fmv.d.x f14, x8
li x8, 0x7df852f0e7f85153
fmv.d.x f15, x8
li x8, 0x6c29ea93643844a0
fmv.d.x f16, x8
li x8, 0x51648343aa7f035
fmv.d.x f17, x8
li x8, 0x7f569e58b879b5b3
fmv.d.x f18, x8
li x8, 0x11809c6790134694
fmv.d.x f19, x8
li x8, 0xdd6b0b5e77a657e1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x16faae22b7de2ec1
sd x10, 0(x9)
li x10, 0x6e78699f2271df16
sd x10, 8(x9)
li x10, 0x5eaf7688b4d4b6b5
sd x10, 16(x9)
li x10, 0xfb7b4654f2bed7f6
sd x10, 24(x9)
li x10, 0x8ba4d69d5f3c914c
sd x10, 32(x9)
li x10, 0xe7536b669ed72031
sd x10, 40(x9)
li x10, 0x4ddf158ee36a70df
sd x10, 48(x9)
li x10, 0x3ec70442e82f793e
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
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
fsgnj.d f15, f20, f15
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
fli.d f13, 1.25
csrrs x13, fflags, x0
li x8, 2415919057
c.ld x15, 0(x8)
add x16, x19, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
fence.i
mulhsu x17, x19, x18
subw x15, x20, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x18, x19
fence.i
fence.i
li x8, 2415919042
fsw f16, 0(x8)
csrrs x16, fflags, x0
add x14, x20, x20
li x10, 2415919037
sd x14, 1(x10)
feq.s x16, f15, f14
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f20, 0x1.0p-3
csrrs x16, fflags, x0
c.add x20, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 4
c.or x15, x13
fsgnjn.s f20, f17, f14
csrrs x19, fflags, x0
csrrsi x15, instret, 27
slt x19, x17, x14
fence.i
li x10, 2415919044
lwu x14, 10(x10)
flt.d x17, f13, f19
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4017172886 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 563831416 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srli x18, x14, 29
li x11, 2415919042
c.lw x14, 16(x11)
li x8, 2415919043
fsd f16, 12(x8)
csrrs x18, fflags, x0
addi x17, x14, -1436
fdiv.d f16, f17, f18, rne
csrrs x18, fflags, x0
fltq.s x17, f17, f13
csrrs x17, fflags, x0
c.or x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x20, x20, x14
remu x18, x13, x20
divu x14, x19, x18
remu x19, x18, x19
c.andi x15, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x16, 6
fence.i
fcvt.d.w f17, x13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f19, f19, f13
csrrs x13, fflags, x0
fcvt.lu.d x19, f17, dyn
csrrs x18, fflags, x0
fmaxm.s f19, f20, f16
csrrs x16, fflags, x0
fli.s f19, 0.5
csrrs x18, fflags, x0
csrrci x14, instret, 3
li x16, 3623781498850764727
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x16
fcvt.lu.s x14, f20, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x18, x14, x15
fnmsub.d f19, f19, f16, f19, dyn
csrrs x17, fflags, x0
rem x15, x17, x15
li x11, 2415919066
c.sw x14, 16(x11)
rem x14, x17, x16
fcvt.s.l f15, x13, dyn
csrrs x14, fflags, x0
fmv.x.w x20, f16
csrrs x18, fflags, x0
li x10, 2415919055
sb x14, 4(x10)
c.li x19, -3
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x13
fminm.s f16, f16, f19
csrrs x15, fflags, x0
c.slli x15, 29
fdiv.d f20, f19, f14, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -8
lui x16, 1040384
csrrwi x18, time, 21
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 6(x11)
fnmsub.d f13, f19, f14, f20, rdn
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x19, rne
csrrs x13, fflags, x0
divuw x16, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f18, f16, f20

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