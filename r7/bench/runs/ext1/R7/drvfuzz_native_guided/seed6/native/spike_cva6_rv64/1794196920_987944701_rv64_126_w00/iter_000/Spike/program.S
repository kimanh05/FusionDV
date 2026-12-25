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
li x13, 0xc894944d154ebe92
li x14, 0x1db34a49f5ca6289
li x15, 0x42ceb1069a6c4429
li x16, 0x17d9e1582dc6605e
li x17, 0x3cc1c84e1a74d7c2
li x18, 0x9e5eb2dd20e678c6
li x19, 0x95a1dbb0931c23e
li x20, 0xc8113eb08d2f51a8
li x8, 0x597519e4e2ac2d3e
fmv.d.x f13, x8
li x8, 0x9dca38e734980c78
fmv.d.x f14, x8
li x8, 0xc7b8fe977e174971
fmv.d.x f15, x8
li x8, 0x8584a5269546afc5
fmv.d.x f16, x8
li x8, 0xf9057eece0c525e
fmv.d.x f17, x8
li x8, 0x97eff51b54d7af6c
fmv.d.x f18, x8
li x8, 0xc4f95fa3988ee91c
fmv.d.x f19, x8
li x8, 0x94a4230fa5347cdc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc02c749ff004702
sd x10, 0(x9)
li x10, 0xd21500e643f05eb6
sd x10, 8(x9)
li x10, 0x60ce3e5abb1bbc3e
sd x10, 16(x9)
li x10, 0x8672971af973e93b
sd x10, 24(x9)
li x10, 0x438cbb01a4b1faab
sd x10, 32(x9)
li x10, 0x54baa3b7e04ba455
sd x10, 40(x9)
li x10, 0x9a9c837b6f4d27e0
sd x10, 48(x9)
li x10, 0xe822cb577564d215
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x14, 5
addw x20, x20, x17
div x15, x20, x17
c.lui x15, 0x2
fmax.s f13, f18, f18
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x14
fsgnjx.d f19, f18, f18
csrrs x14, fflags, x0
csrrsi x16, mscratch, 8
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
fdiv.d f17, f18, f15, rup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x13
c.lui x14, 0xffffe
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x18, x16, x16
c.sub x14, x14
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, -1349
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f16, f13, rdn
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x20
li x8, 2415919061
lhu x16, 7(x8)
fence.i
fmin.s f14, f16, f15
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, dyn
csrrs x17, fflags, x0
fence.i
fence.i
li x11, 2415919055
fsw f16, 12(x11)
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, 1634
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, dyn
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.wu f16, x13, rup
csrrs x14, fflags, x0
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
fadd.d f20, f17, f17, dyn
csrrs x16, fflags, x0
li x13, 4
csrrs x17, fflags, x13
fcvtmod.w.d x15, f16, rtz
csrrs x18, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x18, x14
li x9, 2415919053
c.sd x13, 16(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2757642250590482232 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4911273004252769672 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
c.addiw x19, -26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1034000807 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4236926292 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x13, x20, x20
divuw x15, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3791515633 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 365352698 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x20, f20
csrrs x15, fflags, x0
divu x13, x18, x13
fli.d f20, min
csrrs x15, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x18, x19, 45
flt.d x15, f19, f13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rdn
csrrs x18, fflags, x0
fround.d f18, f16, dyn
csrrs x15, fflags, x0
li x8, 2415919067
lhu x14, 0(x8)
c.nop
lui x19, 1040384
fmin.s f14, f15, f17
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, rdn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f17, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x14, 0x1a
li x11, 2415919066
lb x15, 10(x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, 30
lui x13, 753664
lui x16, 819200
fminm.s f13, f20, f17
csrrs x15, fflags, x0
rem x16, x14, x16
fround.s f20, f15, rup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sub x14, x17, x13
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 14(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x18
andi x16, x18, 1973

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