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
li x13, 0xfbf3d429f74d4a2
li x14, 0xc9199e995df8779
li x15, 0x5a2aeb3934559b56
li x16, 0xb49ecdbc5a5e895e
li x17, 0x116b2d5e90f5ec7e
li x18, 0xd57d9b29869f25a5
li x19, 0xbc24b834df3db3c6
li x20, 0xb0a4cd9ec5f56802
li x8, 0xd3a83e9fb5b3de98
fmv.d.x f13, x8
li x8, 0x16249194f47f2883
fmv.d.x f14, x8
li x8, 0x3145462a5dc74c6c
fmv.d.x f15, x8
li x8, 0xde33c1d69275f0a
fmv.d.x f16, x8
li x8, 0x850a25d545ee459a
fmv.d.x f17, x8
li x8, 0x860206f1508431e8
fmv.d.x f18, x8
li x8, 0x906d03efe2f80240
fmv.d.x f19, x8
li x8, 0x46802bae2c8d3aa5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7811cf8e57c8bb4b
sd x10, 0(x9)
li x10, 0x4726185f607209fa
sd x10, 8(x9)
li x10, 0xdcd293fa829de83b
sd x10, 16(x9)
li x10, 0x3c0bf02a90ffc61d
sd x10, 24(x9)
li x10, 0x719609a4c4549617
sd x10, 32(x9)
li x10, 0x9e16ba6e21f9421
sd x10, 40(x9)
li x10, 0x6c3cb55d30675abc
sd x10, 48(x9)
li x10, 0x11bea29a7a9f2976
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
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x17, x20, x14
fdiv.s f16, f15, f18, rdn
csrrs x16, fflags, x0
fround.s f20, f16, rmm
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x19
c.slli x14, 18
sra x18, x16, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
subw x14, x13, x16
fnmadd.s f19, f19, f15, f19, dyn
csrrs x20, fflags, x0
fle.s x19, f16, f19
csrrs x13, fflags, x0
fcvtmod.w.d x20, f18, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
or x15, x19, x19
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 0(x8)
csrrs x18, fflags, x0
fround.d f14, f18, rtz
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x14, 8
fence.i
fence.i
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x11, 2415919037
lhu x15, 7(x11)
li x12, 2415919069
lb x16, 8(x12)
remu x20, x17, x18
csrrwi x16, instret, 22
li x11, 2415919054
c.ld x15, 8(x11)
fle.s x15, f15, f15
csrrs x20, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 14(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x14, x19
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x20, x15, -759
sllw x17, x18, x18
li x2, 2415919067
c.lwsp x18, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x13, x18, x17
fence.i
fnmsub.d f20, f15, f18, f15, rdn
csrrs x17, fflags, x0
xor x17, x16, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
add x17, x19, x15
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 6(x11)
csrrs x19, fflags, x0
fnmsub.d f13, f20, f17, f17, dyn
csrrs x17, fflags, x0
fcvt.d.w f17, x20
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, 18
div x17, x15, x17
fadd.d f20, f14, f14, rup
csrrs x14, fflags, x0
fcvt.lu.s x17, f15, dyn
csrrs x20, fflags, x0
fsqrt.d f17, f20, rtz
csrrs x18, fflags, x0
fcvt.s.lu f18, x15, rup
csrrs x16, fflags, x0
fmin.s f20, f19, f13
csrrs x15, fflags, x0
fsgnjx.s f15, f15, f16
csrrs x14, fflags, x0
fmsub.d f19, f16, f16, f17, rdn
csrrs x14, fflags, x0
fcvt.w.d x15, f17, rtz
csrrs x14, fflags, x0
fmadd.s f15, f19, f18, f16, rne
csrrs x20, fflags, x0
remu x16, x17, x14
fence.i
li x11, 2415919068
c.lw x14, 0(x11)
fmin.s f19, f17, f16
csrrs x18, fflags, x0
c.srai x13, 41
fli.d f18, nan
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x15
fli.s f14, 0x1.0p-15
csrrs x13, fflags, x0
fmsub.s f17, f15, f19, f13, dyn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x13
fleq.d x15, f20, f20
csrrs x20, fflags, x0
fence.i
fli.d f20, 0x1.0p-4
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x20
divw x15, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x20
li x2, 2415919062
c.ldsp x14, 8(sp)
fltq.d x19, f14, f14
csrrs x15, fflags, x0
fence o, ow
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x17, f16, dyn
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access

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