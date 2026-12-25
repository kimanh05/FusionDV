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
li x13, 0x355584c429d924da
li x14, 0x3616a6f1d6472e7
li x15, 0xf6f89f91a781e82a
li x16, 0x2e2846e75bee7da5
li x17, 0xe3602713c745cb19
li x18, 0xbd1214cba1a822cd
li x19, 0x7ec24786282bff36
li x20, 0x905151ce88b15175
li x8, 0xcd5e0ece0819b61e
fmv.d.x f13, x8
li x8, 0x364a568f516e1a1a
fmv.d.x f14, x8
li x8, 0x6bc24c6492c2b5e4
fmv.d.x f15, x8
li x8, 0xf0ef6bb804dd67f9
fmv.d.x f16, x8
li x8, 0xc3f24a9e3ede61a9
fmv.d.x f17, x8
li x8, 0x8cc3f6bff1a73969
fmv.d.x f18, x8
li x8, 0x2e9ef678e18d0608
fmv.d.x f19, x8
li x8, 0x239d174cb2244c4d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x42c8ce312c38b854
sd x10, 0(x9)
li x10, 0x432d8b25d87bb43b
sd x10, 8(x9)
li x10, 0x5b09cce0ea16d93c
sd x10, 16(x9)
li x10, 0xb8601e22a3fab345
sd x10, 24(x9)
li x10, 0xf7e656ab0aba56c2
sd x10, 32(x9)
li x10, 0x24221a74a8039940
sd x10, 40(x9)
li x10, 0x11f263604b737226
sd x10, 48(x9)
li x10, 0xfe54489258af3046
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
remu x16, x20, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2568113253119815718 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6570149197266246564 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x17, x13, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 0(x10)
csrrs x13, fflags, x0
fsgnjx.s f13, f19, f14
csrrs x19, fflags, x0
fle.d x20, f18, f20
csrrs x18, fflags, x0
c.or x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
feq.d x15, f14, f15
csrrs x14, fflags, x0
csrrci x18, mscratch, 0
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x18, x17, x20
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 6(x8)
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x19
fli.s f16, 1.25
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 59
fence.i
fmax.d f14, f16, f16
csrrs x13, fflags, x0
fnmadd.d f17, f15, f14, f17, rdn
csrrs x20, fflags, x0
fmv.w.x f18, x16
csrrs x13, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x15, 37
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x13, 2643046756117550256
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x13
fle.s x17, f20, f20
csrrs x18, fflags, x0
csrrci x20, fflags, 29
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x15, x18
srlw x19, x18, x14
fcvtmod.w.d x13, f17, rtz
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x17, x19
fcvt.d.l f18, x17, rup
csrrs x15, fflags, x0
fcvt.s.wu f19, x17, rne
csrrs x13, fflags, x0
c.lui x14, 0x1a
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x13, fflags, x0
fmsub.s f18, f16, f17, f14, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x20
fence.i
fmsub.d f15, f20, f17, f15, rtz
csrrs x20, fflags, x0
c.ebreak
divw x18, x17, x16
c.lui x18, 0x19
fli.s f13, 0x1.0p-16
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 6(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 4(x11)
fminm.s f20, f18, f19
csrrs x18, fflags, x0
fmaxm.s f15, f15, f17
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 9
fminm.d f20, f20, f20
csrrs x16, fflags, x0
fmv.x.d x20, f15
csrrs x15, fflags, x0
c.srai x15, 40
li x9, 2415919066
sw x19, 1(x9)
mulhu x18, x16, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, dyn
csrrs x14, fflags, x0
fence.i
fence iorw, i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x16
fli.d f20, 0.4375
csrrs x14, fflags, x0
c.mv x19, x13
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.mv x13, x15
li x8, 2415919053
sb x17, 3(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x16
fnmadd.d f18, f15, f18, f18, rtz
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x13
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 11(x11)
csrrs x17, fflags, x0
mulhsu x17, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x15, fflags, x0
fcvt.s.lu f20, x17, rup
csrrs x13, fflags, x0
csrrsi x19, mtval, 3
fmsub.s f13, f17, f19, f20, dyn
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x14
fclass.s x15, f20
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
slliw x17, x19, 19
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
fence.i
c.subw x13, x13
flt.d x20, f14, f14
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x20, x20, x16
csrrsi x15, dscratch0, 13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x15, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 8(x11)
csrrs x19, fflags, x0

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