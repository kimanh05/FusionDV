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
li x13, 0x96f5a1d62412a
li x14, 0x8ece53f7675b9752
li x15, 0x71f835e3180cfaa7
li x16, 0xefd7411a1bdbcfef
li x17, 0xe72ac0a05a4738e6
li x18, 0x9cbffa82533dd955
li x19, 0x7ec06d6f84b6e10
li x20, 0x454dc314acf587a7
li x8, 0x3651e9549452fe66
fmv.d.x f13, x8
li x8, 0x905d52629e4d0ecb
fmv.d.x f14, x8
li x8, 0x404f26ebd8a31071
fmv.d.x f15, x8
li x8, 0x8ad63c7df8b63a02
fmv.d.x f16, x8
li x8, 0x9fda35cbdd685232
fmv.d.x f17, x8
li x8, 0xf3fec74d5f926887
fmv.d.x f18, x8
li x8, 0xb04017d4a84a5f0a
fmv.d.x f19, x8
li x8, 0x137d5b71fb9ceb57
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xebf92f65bb0b61f0
sd x10, 0(x9)
li x10, 0x4c8a4725244dff50
sd x10, 8(x9)
li x10, 0x9b93c015949e1e46
sd x10, 16(x9)
li x10, 0xee2dd9b7c3d69c8c
sd x10, 24(x9)
li x10, 0x12faa865d52e8db9
sd x10, 32(x9)
li x10, 0xf87452a46976010e
sd x10, 40(x9)
li x10, 0x6c79698521e688cc
sd x10, 48(x9)
li x10, 0xcbb17109fd175e52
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
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x20
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x15
c.lui x18, 0xffff8
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fminm.d f15, f16, f16
csrrs x13, fflags, x0
fsgnjx.s f14, f18, f19
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1979285688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2216755560 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x13, x18, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x13, x20
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 5(x12)
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919068
lh x18, 4(x11)
fminm.d f14, f15, f15
csrrs x16, fflags, x0
csrrci x14, mscratch, 19
fcvt.d.l f14, x16, dyn
csrrs x14, fflags, x0
div x16, x15, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x14, x15, x17
li x11, 2415919039
lw x17, 14(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 44
fmax.d f16, f17, f16
csrrs x20, fflags, x0
fadd.s f15, f13, f17, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x18
li x10, 2415919035
ld x14, 0(x10)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x13, x16, x18
c.ebreak
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fmax.s f13, f13, f14
csrrs x15, fflags, x0
fround.d f15, f20, rup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919066
fsw f18, 9(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x12)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
subw x18, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x18, x17
or x16, x13, x20
fmin.d f17, f19, f15
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x17
srliw x15, x13, 29
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x17, 47
mulw x20, x20, x16
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x20
li x10, 2415919068
lhu x17, 15(x10)
fleq.s x17, f15, f19
csrrs x13, fflags, x0
fcvt.s.d f18, f17, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x18, x17, x14
flt.s x20, f20, f14
csrrs x15, fflags, x0
fence.i
rem x20, x14, x20
fli.d f18, nan
csrrs x15, fflags, x0
fmaxm.s f20, f17, f14
csrrs x15, fflags, x0
fcvt.d.l f14, x13, rdn
csrrs x20, fflags, x0
fmadd.s f15, f18, f18, f18, rdn
csrrs x19, fflags, x0
fcvt.w.s x15, f16, rne
csrrs x18, fflags, x0
c.addi16sp sp, 16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fminm.s f13, f20, f18
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 31
li x11, 2415919062
c.lw x14, 12(x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f18, f13, rdn
csrrs x14, fflags, x0
fence.i
fsgnj.s f18, f13, f14
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x20
fle.s x14, f17, f16
csrrs x19, fflags, x0
fltq.s x17, f17, f15
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
fli.d f17, inf
csrrs x13, fflags, x0
fcvt.w.d x14, f19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, dyn
csrrs x15, fflags, x0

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