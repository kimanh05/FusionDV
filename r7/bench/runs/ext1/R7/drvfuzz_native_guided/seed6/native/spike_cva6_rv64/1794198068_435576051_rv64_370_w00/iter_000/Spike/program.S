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
li x13, 0x325ff249d993d7d3
li x14, 0x1c13db89bc74a050
li x15, 0x70e1ff2edf551f60
li x16, 0x4a19625533c540e0
li x17, 0xa2715461f5e43971
li x18, 0x29e60526ef21962f
li x19, 0x7790d33f33c69514
li x20, 0x2fc62810b2ac0a00
li x8, 0x5c44426f7ab3182d
fmv.d.x f13, x8
li x8, 0x26cf841124f6c946
fmv.d.x f14, x8
li x8, 0xd393536b75a61f00
fmv.d.x f15, x8
li x8, 0xe41c618922f0f33a
fmv.d.x f16, x8
li x8, 0x1eb2f7c4e20da267
fmv.d.x f17, x8
li x8, 0x6299fccd7611a3b9
fmv.d.x f18, x8
li x8, 0x6f38e63dc92fee2f
fmv.d.x f19, x8
li x8, 0xb72e06698ff9f828
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3e0d7f57f93d9ecc
sd x10, 0(x9)
li x10, 0xad679f4cc5179a84
sd x10, 8(x9)
li x10, 0xf1074a357910d519
sd x10, 16(x9)
li x10, 0xb70d03ae264098b8
sd x10, 24(x9)
li x10, 0xf2e8538cdcc1c74b
sd x10, 32(x9)
li x10, 0x6ce8e9657424cc49
sd x10, 40(x9)
li x10, 0x2d5315d3c45d3a7d
sd x10, 48(x9)
li x10, 0x4ee7f7b88d89bd3c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
div x20, x20, x15
fdiv.s f16, f14, f15, rdn
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 0(x8)
csrrs x18, fflags, x0
fdiv.d f16, f16, f17, rup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x19, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rdn
csrrs x20, fflags, x0
sraiw x17, x15, 21
fcvt.d.s f19, f18
csrrs x20, fflags, x0
xor x20, x17, x19
fnmadd.s f15, f17, f16, f20, dyn
csrrs x15, fflags, x0
fence.tso
fence.i
fmadd.s f18, f19, f19, f13, dyn
csrrs x16, fflags, x0
fdiv.s f17, f13, f17, rtz
csrrs x13, fflags, x0
c.and x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x18, 815870769495853821
csrrs x19, dscratch1, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fcvt.w.d x17, f17, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x17
fcvtmod.w.d x19, f17, rtz
csrrs x15, fflags, x0
li x11, 2415919045
lhu x18, 3(x11)
li x11, 2415919054
c.sw x13, 8(x11)
lui x16, 712704
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 49
fence.i
fcvtmod.w.d x17, f15, rtz
csrrs x14, fflags, x0
fence.i
fminm.s f20, f18, f14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x19, f18, f20
csrrs x14, fflags, x0
feq.s x14, f13, f18
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
remu x13, x16, x17
fence orw, or
fence.i
c.lui x14, 0xfffff
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, rtz
csrrs x19, fflags, x0
mul x20, x19, x17
fmaxm.d f17, f13, f14
csrrs x13, fflags, x0
li x8, 2415919037
sh x17, 8(x8)
li x12, 2415919070
lwu x17, 8(x12)
fmaxm.s f15, f18, f14
csrrs x14, fflags, x0
li x12, 2415919039
c.sw x14, 12(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1687472514 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3508757134 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x18, 0xffff2
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
c.addw x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x14, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x17
feq.d x14, f15, f15
csrrs x19, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f16, f19, f13, f13, rtz
csrrs x20, fflags, x0
c.and x14, x14
fminm.d f14, f17, f13
csrrs x20, fflags, x0
fmax.d f13, f15, f15
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x16
fnmadd.s f19, f19, f19, f14, rmm
csrrs x19, fflags, x0
divw x14, x16, x16
fltq.d x14, f19, f14
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fsgnjn.d f19, f13, f13
csrrs x19, fflags, x0
fleq.d x14, f18, f18
csrrs x14, fflags, x0
andi x18, x17, 346
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 2(x12)
fmaxm.d f18, f17, f13
csrrs x13, fflags, x0
fmv.w.x f19, x18
csrrs x19, fflags, x0
li x11, 2415919040
fsw f13, 2(x11)
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli x17, x14, 36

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