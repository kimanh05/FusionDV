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
li x13, 0x748cb22d883512c1
li x14, 0xdf30e7aa13387b15
li x15, 0x78067fad75dcc6de
li x16, 0x8ff5f79b4c8b1d0
li x17, 0x22d5c5c0a7854ff5
li x18, 0xed539615f3b4854c
li x19, 0xfb7835de14885ad3
li x20, 0x5a7b3b55631b7c7b
li x8, 0x72085780efc35156
fmv.d.x f13, x8
li x8, 0xc0f41c3aed70c7fb
fmv.d.x f14, x8
li x8, 0x74cb7620281df816
fmv.d.x f15, x8
li x8, 0x81f9e035fd1f6a90
fmv.d.x f16, x8
li x8, 0xce711e78b1770f2f
fmv.d.x f17, x8
li x8, 0x79c12a7e20c81c22
fmv.d.x f18, x8
li x8, 0xc8cc8f1c6346c0
fmv.d.x f19, x8
li x8, 0x55c02e5d120a4583
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb2ad0031c68a64ad
sd x10, 0(x9)
li x10, 0x16823dd63e21854
sd x10, 8(x9)
li x10, 0x66ad120f891b7008
sd x10, 16(x9)
li x10, 0x4ca5b507122e5218
sd x10, 24(x9)
li x10, 0xacfe3b67bc5b4e39
sd x10, 32(x9)
li x10, 0xad21c00a9da9077a
sd x10, 40(x9)
li x10, 0xb8ae4166ee276501
sd x10, 48(x9)
li x10, 0x6dab9370a44d4703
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
fmv.w.x f14, x13
csrrs x18, fflags, x0
fcvt.s.d f18, f17, dyn
csrrs x17, fflags, x0
fli.s f17, nan
csrrs x17, fflags, x0
fcvt.d.lu f16, x20, rdn
csrrs x13, fflags, x0
remw x15, x14, x19
li x14, 15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, fflags, x14
fadd.s f15, f14, f18, rmm
csrrs x17, fflags, x0
fltq.s x13, f16, f20
csrrs x14, fflags, x0
fnmsub.d f13, f17, f20, f14, rdn
csrrs x15, fflags, x0
fcvt.l.d x14, f20, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x20, x20, x15
fdiv.s f16, f16, f15, rmm
csrrs x13, fflags, x0
slt x19, x20, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x2, 2415919038
c.lwsp x16, 0(sp)
c.or x13, x13
csrrsi x19, dcsr, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f13, f17, f15, dyn
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x17, x15, x17
li x11, 2415919053
sb x17, 10(x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.add x14, x20
fsgnjn.d f14, f20, f18
csrrs x19, fflags, x0
fcvt.s.l f18, x13, rtz
csrrs x16, fflags, x0
li x2, 2415919039
c.swsp x17, 8(sp)
c.addiw x15, -30
fence.i
mulhu x19, x19, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x17, x14
c.slli x14, 26
fence.i
fnmadd.d f13, f19, f17, f17, rmm
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
sra x15, x19, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
mulhsu x20, x20, x15
li x13, 2
csrrs x17, frm, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
slli x14, x14, 49
fence.i
csrrsi x20, dpc, 11
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x17
li x9, 2415919053
flw f17, 14(x9)
csrrs x17, fflags, x0
mulw x16, x16, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
mulhsu x17, x17, x16
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 13(x10)
divw x19, x20, x14
fcvt.lu.d x16, f15, dyn
csrrs x16, fflags, x0
srl x16, x13, x16
fle.d x17, f13, f14
csrrs x19, fflags, x0
fadd.d f19, f16, f15, dyn
csrrs x16, fflags, x0
fcvt.d.wu f19, x20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x13, x15
sub x20, x17, x20
csrrsi x17, dscratch1, 0
li x2, 2415919061
c.lwsp x20, 8(sp)
fence.i
csrrci x16, frm, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x14
li x12, 2415919055
fsw f19, 6(x12)
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x20, x13
c.li x19, 30
fdiv.d f14, f14, f14, rtz
csrrs x19, fflags, x0
slliw x13, x16, 29
fence.i
fdiv.d f19, f14, f20, rup
csrrs x13, fflags, x0
fcvt.s.lu f15, x15, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x16, x20, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x16
fli.s f20, nan
csrrs x19, fflags, x0
fround.d f14, f20, rtz
csrrs x18, fflags, x0
c.nop
fmaxm.s f20, f16, f20
csrrs x18, fflags, x0
fence.i
fmsub.s f14, f14, f13, f16, dyn
csrrs x19, fflags, x0
fround.s f20, f16, dyn
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x20, 517
csrrwi x15, mscratch, 21
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 931405373423702592 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4505883208371399749 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x19, f13, f19
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x18, f15, dyn
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x14
mulhu x18, x19, x14
fmaxm.s f13, f20, f16
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup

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