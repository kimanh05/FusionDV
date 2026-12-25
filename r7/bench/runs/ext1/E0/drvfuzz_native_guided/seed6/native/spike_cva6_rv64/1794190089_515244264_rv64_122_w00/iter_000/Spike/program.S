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
li x13, 0x800e42394020a7b9
li x14, 0x414d6fd7432b53b8
li x15, 0xa6eee886e5a5d432
li x16, 0xd5f4aa14e66bee20
li x17, 0xd3f8b3d7ec80ba7e
li x18, 0x593cec4c3b5b8a42
li x19, 0xfcd634d37226ef84
li x20, 0xa55d18343bc44d18
li x8, 0x110cbe89430e20b7
fmv.d.x f13, x8
li x8, 0xb1236f59df5d1f16
fmv.d.x f14, x8
li x8, 0x103f4587112837f6
fmv.d.x f15, x8
li x8, 0x74ebd7aae5d95c00
fmv.d.x f16, x8
li x8, 0x6b2a00f11750a234
fmv.d.x f17, x8
li x8, 0x3620b750278c2e0e
fmv.d.x f18, x8
li x8, 0x4d1ce898f274487f
fmv.d.x f19, x8
li x8, 0xde6d69a72ff12c36
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbaff756337b20611
sd x10, 0(x9)
li x10, 0x833adeb4c4adf9d8
sd x10, 8(x9)
li x10, 0x9060c0d9bc8ed5d1
sd x10, 16(x9)
li x10, 0x6ca3a8befc2a825d
sd x10, 24(x9)
li x10, 0xfc1886265f39cd45
sd x10, 32(x9)
li x10, 0x9e285996077cc6a6
sd x10, 40(x9)
li x10, 0x38be312c4b2d050e
sd x10, 48(x9)
li x10, 0xdc0f133d518747f0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fmsub.d f17, f19, f14, f19, rne
csrrs x16, fflags, x0
fmaxm.d f15, f16, f17
csrrs x13, fflags, x0
slt x19, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x13, x16, x20
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x15, x13
fence.i
li x11, 2415919061
c.sw x14, 16(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x15, x16
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x14
li x8, 2415919058
fsd f20, 5(x8)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x13, x18, x20
fleq.s x15, f13, f16
csrrs x16, fflags, x0
remw x16, x16, x17
c.addi x15, -32
fmv.x.w x15, f14
csrrs x17, fflags, x0
fcvt.s.wu f14, x19, rmm
csrrs x18, fflags, x0
fcvt.wu.d x19, f17, rup
csrrs x17, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
lui x18, 688128
li x8, 2415919061
lb x15, 10(x8)
mulhsu x20, x15, x15
remw x15, x17, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f13, f16, f17, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f19, f19, f18
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x14
sltiu x16, x20, -1232
fcvt.s.d f17, f20, rdn
csrrs x13, fflags, x0
srli x20, x13, 6
divuw x15, x18, x18
fence.i
fcvt.d.s f14, f14
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x16, f19, rdn
csrrs x20, fflags, x0
div x15, x17, x17
c.andi x15, -19
c.or x14, x13
divu x18, x15, x15
fnmadd.d f13, f15, f16, f20, dyn
csrrs x15, fflags, x0
fcvt.l.s x19, f18, rdn
csrrs x13, fflags, x0
li x11, 2415919044
sw x15, 5(x11)
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x14
fmv.w.x f19, x13
csrrs x19, fflags, x0
fence iow, ow
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, 4987679584459345611
csrrc x17, instret, x18
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2552579524 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 915431294 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x13
c.xor x15, x14
li x8, 2415919063
fld f13, 8(x8)
csrrs x20, fflags, x0
sra x13, x19, x18
li x2, 2415919072
c.sdsp x15, 16(sp)
remw x13, x20, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x9)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 8(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x20, x20, 54
fnmsub.s f15, f17, f15, f18, rdn
csrrs x17, fflags, x0
slt x14, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919067
c.ld x14, 8(x12)
fence.i
csrrci x20, dscratch0, 23
fleq.d x20, f16, f16
csrrs x14, fflags, x0
fcvt.lu.d x20, f18, rdn
csrrs x14, fflags, x0
fli.s f14, 0x1.0p-8
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x19
fmul.d f18, f17, f19, rmm
csrrs x20, fflags, x0
fence.i
fsgnjx.d f18, f13, f18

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