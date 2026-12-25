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
li x13, 0x2c9c4f4a3f188f30
li x14, 0x18d5ffe52051ae68
li x15, 0x9bcb3b12c9d30f3
li x16, 0x75836e9a46a9ba3c
li x17, 0x32d0d4e3c7c4c2b6
li x18, 0x7791e61e4e2591f1
li x19, 0x933b495506ee5fcc
li x20, 0x147224e38dd445e8
li x8, 0xf37415a9d5e7f669
fmv.d.x f13, x8
li x8, 0x8cf34221ba306a9e
fmv.d.x f14, x8
li x8, 0xc8fcf377d15e75ef
fmv.d.x f15, x8
li x8, 0x317c0532f17bc889
fmv.d.x f16, x8
li x8, 0xa7bc21637e029dcb
fmv.d.x f17, x8
li x8, 0xd7fd553ced7b70e4
fmv.d.x f18, x8
li x8, 0xa0bf4b1e711bf82e
fmv.d.x f19, x8
li x8, 0x1f0adcc4c7c2e92c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfacc08e4a4cf48f
sd x10, 0(x9)
li x10, 0x13fa8ba6019e25d5
sd x10, 8(x9)
li x10, 0x1073e6f966b1fac2
sd x10, 16(x9)
li x10, 0xd0b849eef1793c91
sd x10, 24(x9)
li x10, 0x28b3763a3edf20e5
sd x10, 32(x9)
li x10, 0x8ac49e96636074ab
sd x10, 40(x9)
li x10, 0x80d9b9a118bc5cfb
sd x10, 48(x9)
li x10, 0xfc4c7567676c862c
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
fcvt.d.wu f13, x20
csrrs x15, fflags, x0
csrrsi x20, fflags, 31
li x9, 2415919034
lwu x19, 13(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7640826253963527298 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 7609458413835499083 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x18
fmin.d f13, f20, f18
csrrs x18, fflags, x0
c.li x18, 18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x16, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rtz
csrrs x19, fflags, x0
and x18, x13, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 50
fmadd.s f15, f14, f20, f16, rmm
csrrs x16, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
csrrci x16, mtval, 18
fsub.d f15, f17, f13, rtz
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 27
fence.i
fminm.s f14, f18, f17
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 1187
fsgnjn.d f16, f18, f15
csrrs x20, fflags, x0
fsqrt.s f19, f13, rup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 30
fnmsub.d f14, f15, f20, f16, dyn
csrrs x16, fflags, x0
fmaxm.s f14, f14, f14
csrrs x18, fflags, x0
fmul.d f16, f14, f13, dyn
csrrs x19, fflags, x0
fnmsub.d f14, f13, f18, f18, rtz
csrrs x19, fflags, x0
fcvt.s.d f19, f17, rup
csrrs x17, fflags, x0
fmv.d.x f14, x18
csrrs x18, fflags, x0
fence.i
fence.i
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x11)
mulhu x14, x17, x19
fmul.s f14, f18, f18, rup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x17, x16
fcvt.d.w f16, x14
csrrs x13, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x14, fflags, x0
fltq.s x16, f18, f13
csrrs x18, fflags, x0
fminm.d f14, f17, f15
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 0(x9)
c.li x19, 7
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x15
xori x20, x20, 966
fcvt.s.wu f17, x16, dyn
csrrs x14, fflags, x0
fence.i
li x16, 8068051473583767166
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x18, cycle, x16
c.nop
fmaxm.s f17, f16, f16
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x20
fence.i
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 3(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2333638185 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4269557632 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi16sp sp, 16
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x17, x19
fleq.s x19, f15, f18
csrrs x16, fflags, x0
c.and x14, x14
fmadd.s f17, f15, f13, f20, rtz
csrrs x14, fflags, x0
c.nop
fcvt.lu.s x20, f18, rup
csrrs x18, fflags, x0
li x9, 2415919040
fsw f14, 8(x9)
csrrs x20, fflags, x0
fcvt.wu.d x17, f18, rup
csrrs x14, fflags, x0
li x10, 2415919060
lh x16, 0(x10)
li x12, 2415919061
c.sw x14, 4(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x19
fence.i
fnmadd.s f17, f16, f17, f17, rmm
csrrs x14, fflags, x0
c.lui x17, 0xfffeb
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, -1740
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x15
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, dyn
csrrs x16, fflags, x0
divw x14, x16, x14
c.or x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f13, f15, f18, f19, rtz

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