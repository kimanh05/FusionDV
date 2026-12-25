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
li x13, 0xc5d11fb1d4baf889
li x14, 0xa80342bfd210632
li x15, 0xdeb25e23bf2033a0
li x16, 0x9de7585b7a2898f6
li x17, 0x577f5ab9848e70ce
li x18, 0x943a1ee3de38323e
li x19, 0x3174702f75d437b2
li x20, 0xe51713525ebe5e31
li x8, 0x4a29da39d71a4319
fmv.d.x f13, x8
li x8, 0x1e9251b5ae0b90ad
fmv.d.x f14, x8
li x8, 0x8d993fd079f365a
fmv.d.x f15, x8
li x8, 0x3a7464d99fe82303
fmv.d.x f16, x8
li x8, 0xbb993f484a69c83e
fmv.d.x f17, x8
li x8, 0x5af9cf7841ca88cf
fmv.d.x f18, x8
li x8, 0x1c9c71d5813a5eaa
fmv.d.x f19, x8
li x8, 0x4e1f4d8018892ef2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x337c4114ab2349c2
sd x10, 0(x9)
li x10, 0x20208a7556a86668
sd x10, 8(x9)
li x10, 0x878d49fac9cad4af
sd x10, 16(x9)
li x10, 0x111d43b2d03d7121
sd x10, 24(x9)
li x10, 0x3482c8383e77665c
sd x10, 32(x9)
li x10, 0xecdcc375dcd76fb7
sd x10, 40(x9)
li x10, 0x1552edf5bf0d3d26
sd x10, 48(x9)
li x10, 0x243a505dcdc278c8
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
sra x17, x14, x17
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 10(x9)
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x17, x18
c.addw x15, x14
fmul.d f19, f17, f20, rmm
csrrs x18, fflags, x0
c.addi x20, 23
csrrci x18, mtval, 12
fsub.d f16, f19, f14, rtz
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
fnmadd.d f20, f20, f13, f16, rmm
csrrs x18, fflags, x0
divuw x17, x19, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x16, x20
ori x13, x20, -1540
fcvt.d.s f13, f13
csrrs x17, fflags, x0
fleq.s x19, f16, f17
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, 14
fminm.s f16, f15, f16
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.d f15, f17, f17
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f17, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
fence.i
divw x20, x19, x17
li x10, 2415919041
flw f20, 1(x10)
csrrs x13, fflags, x0
fence.i
li x11, 2415919048
sw x16, 12(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, -22
fence.i
c.addi x19, 26
fnmsub.s f13, f19, f17, f14, rup
csrrs x20, fflags, x0
fleq.s x17, f18, f16
csrrs x20, fflags, x0
div x19, x15, x20
slli x18, x20, 23
fcvt.d.s f15, f15
csrrs x18, fflags, x0
c.addiw x19, 3
fcvt.wu.s x19, f15, rup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919041
ld x14, 13(x8)
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x12)
srlw x20, x18, x20
fcvt.wu.s x19, f17, rup
csrrs x16, fflags, x0
rem x15, x20, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x13
fsgnjn.s f20, f15, f15
csrrs x14, fflags, x0
li x11, 2415919050
ld x16, 0(x11)
fence.i
csrrci x16, mscratch, 13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x15
divu x20, x13, x17
sraiw x13, x15, 23
fmax.s f13, f19, f19
csrrs x16, fflags, x0
fcvt.s.wu f18, x20, dyn
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
fence.i
fcvt.d.s f20, f19
csrrs x14, fflags, x0
fround.d f13, f13, rtz
csrrs x19, fflags, x0
sll x20, x13, x18
fmv.w.x f19, x20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x14, x17
c.srli x13, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x18, x14, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 14(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rne
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x18, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 22
csrrwi x18, fflags, 21
li x12, 2415919045
sb x15, 0(x12)
fround.s f14, f20, dyn
csrrs x13, fflags, x0
li x20, 7287558967994638378
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x20
fadd.s f15, f20, f16, rmm
csrrs x13, fflags, x0
fleq.s x14, f14, f15
csrrs x15, fflags, x0
fcvt.d.wu f17, x14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addiw x18, 12
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f14, f17, f18
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 1(x11)
fleq.d x19, f14, f14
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