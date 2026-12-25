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
li x13, 0x8409f83fe10e4da3
li x14, 0xdf9132b76954e441
li x15, 0x24ee2c612a7767b8
li x16, 0xc7928cc7bd361662
li x17, 0x216bbf8e7b9370c5
li x18, 0x353ab6f2c92dd5a2
li x19, 0xa9c549e997a3a80e
li x20, 0x58830cb188aa5ce4
li x8, 0x3b673c470ce49598
fmv.d.x f13, x8
li x8, 0x9a929873df15be00
fmv.d.x f14, x8
li x8, 0x60dbb7fd80cc9a0a
fmv.d.x f15, x8
li x8, 0x7bc79e5290c7e763
fmv.d.x f16, x8
li x8, 0x24793ee1f752f617
fmv.d.x f17, x8
li x8, 0xbc902ce9501c9e87
fmv.d.x f18, x8
li x8, 0xe47e079fb51ca22f
fmv.d.x f19, x8
li x8, 0x648cbdb5c532ec59
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb4ff28ce978f52b6
sd x10, 0(x9)
li x10, 0x9c467d16b732307d
sd x10, 8(x9)
li x10, 0x7fec6cf604fdeb9e
sd x10, 16(x9)
li x10, 0xfff191716a9c1d24
sd x10, 24(x9)
li x10, 0xcb0a29f556cc9ab6
sd x10, 32(x9)
li x10, 0xd0c13f56e284591a
sd x10, 40(x9)
li x10, 0x99a9235ea593138e
sd x10, 48(x9)
li x10, 0x6604fbd5e3196c92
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
fmadd.s f14, f20, f20, f18, rdn
csrrs x15, fflags, x0
li x11, 2415919048
c.sd x15, 16(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rdn
csrrs x16, fflags, x0
c.srli x15, 11
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
sra x20, x20, x16
li x12, 2415919048
fsw f16, 1(x12)
csrrs x15, fflags, x0
fsgnjn.d f20, f13, f15
csrrs x16, fflags, x0
remu x20, x17, x14
li x11, 2415919049
lh x13, 11(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x17, x13
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x18
c.sub x14, x13
fnmsub.s f13, f14, f15, f16, dyn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x10)
remu x19, x17, x19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 8(x10)
fence.i
srlw x13, x15, x18
rem x13, x17, x13
fli.d f19, -1.0
csrrs x19, fflags, x0
c.xor x14, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 21
fence.i
fmv.d.x f13, x18
csrrs x13, fflags, x0
fence.tso
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
c.nop
c.slli x18, 19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x14, f14, f15
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srli x13, 7
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x15
fnmsub.s f18, f14, f17, f17, rup
csrrs x15, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 2(x10)
fence.i
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 15(x9)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, 16
c.srai x14, 57
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3043319096 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2658387806 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 5357436572289148584 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3703273395611235738 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x17, f19, f19
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x13
fltq.d x20, f20, f13
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slt x20, x20, x20
fadd.d f15, f15, f19, dyn
csrrs x16, fflags, x0
li x2, 2415919042
c.ldsp x19, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f14, f18, f14, f20, dyn
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x15, rup
csrrs x16, fflags, x0
c.subw x13, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraw x15, x13, x19
sra x13, x20, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, dyn
csrrs x15, fflags, x0
fsub.d f17, f19, f15, dyn
csrrs x20, fflags, x0
fnmsub.s f13, f13, f15, f15, dyn
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x14, x18, x16
fmax.d f17, f13, f18
csrrs x14, fflags, x0
c.srai x15, 55
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x15
li x10, 2415919038
sd x14, 13(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x13, x14, x20
fence.i
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, dyn
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x13
andi x16, x20, -1889
fnmadd.d f14, f18, f18, f17, dyn
csrrs x19, fflags, x0
fsqrt.d f20, f13, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3148808712835602021 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2642328146369885567 # Pseudo instruction for data-sensitive setup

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