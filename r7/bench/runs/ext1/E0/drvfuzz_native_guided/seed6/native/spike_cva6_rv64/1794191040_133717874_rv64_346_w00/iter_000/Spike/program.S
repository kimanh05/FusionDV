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
li x13, 0x7c6797376d662a3b
li x14, 0x6ba9ebb614997757
li x15, 0x6b0b54a3ba01cefb
li x16, 0xd8a3a72b89cac256
li x17, 0x1d985c535c90e407
li x18, 0x5ca9188ec1d52b00
li x19, 0x1ccb0d88479d803a
li x20, 0xc2964655ea2ac76a
li x8, 0xb4124a1b86f2f97f
fmv.d.x f13, x8
li x8, 0x7bc8617ded21a76
fmv.d.x f14, x8
li x8, 0x4c8829981368901d
fmv.d.x f15, x8
li x8, 0x501d13445f63652c
fmv.d.x f16, x8
li x8, 0xb2f7f60ee17f9df4
fmv.d.x f17, x8
li x8, 0x69623eab4d8e9a66
fmv.d.x f18, x8
li x8, 0xc4dfec4f67e6348c
fmv.d.x f19, x8
li x8, 0xfb202205c8057f0a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x537d8572378a8cd8
sd x10, 0(x9)
li x10, 0xe7000791a0ee9b11
sd x10, 8(x9)
li x10, 0x25585b544d5d470c
sd x10, 16(x9)
li x10, 0xa86b92e0166e9b33
sd x10, 24(x9)
li x10, 0x279d75f365f76158
sd x10, 32(x9)
li x10, 0x647e4c5ef8b5c592
sd x10, 40(x9)
li x10, 0x261e4ea806e719d7
sd x10, 48(x9)
li x10, 0x4eb4956fec3360d0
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
fence.i
fence.i
fsgnjn.d f19, f18, f13
csrrs x20, fflags, x0
li x8, 2415919039
sb x13, 13(x8)
divw x14, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 10(x10)
csrrs x19, fflags, x0
remw x19, x13, x16
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x20
fli.s f18, 1.75
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x20
fsgnj.s f15, f18, f13
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, 1530
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.lu f20, x13, rne
csrrs x20, fflags, x0
li x8, 2415919032
fld f15, 3(x8)
csrrs x18, fflags, x0
divuw x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
div x19, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fli.d f16, 0.625
csrrs x17, fflags, x0
mulw x15, x15, x19
c.addw x15, x13
froundnx.s f16, f18, rne
csrrs x18, fflags, x0
fence.i
and x20, x19, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
c.xor x15, x15
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x18
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi16sp sp, 16
fleq.s x18, f19, f14
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x20
li x14, 4
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, frm, x14
fsub.s f20, f18, f20, rdn
csrrs x19, fflags, x0
fence.i
fnmsub.d f13, f17, f15, f19, rne
csrrs x14, fflags, x0
fence.i
fsgnjn.d f19, f20, f20
csrrs x17, fflags, x0
c.srli x15, 24
fence.i
fence.i
li x8, 2415919040
lbu x15, 5(x8)
fcvt.d.lu f13, x13, rne
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 9(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence rw, ow
fround.d f20, f18, rmm
csrrs x15, fflags, x0
c.sub x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x15, 61
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 34
c.addi16sp sp, 16
fmax.s f17, f17, f17
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x18, fflags, x0
fli.s f14, 32768.0
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 16(sp)
fminm.d f14, f14, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 12(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x19, x15
or x16, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
mul x18, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x20, x20, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x18, x16
fltq.s x14, f17, f20
csrrs x20, fflags, x0
li x2, 2415919044
c.sdsp x18, 8(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x20, x16, 167
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
srlw x15, x19, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x15, x14, -997
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919045
lw x17, 15(x11)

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