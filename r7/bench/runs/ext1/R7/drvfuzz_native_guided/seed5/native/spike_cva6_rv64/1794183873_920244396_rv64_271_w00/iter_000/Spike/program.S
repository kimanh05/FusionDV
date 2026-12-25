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
li x13, 0xc3e3941f7028e4e3
li x14, 0xf7b2b8c3ee41ba80
li x15, 0x182566fda77dfba4
li x16, 0xa07949816f9a11f3
li x17, 0xc09bda1a7eaf57ca
li x18, 0x10eba27e2106b72f
li x19, 0xbf6ff2ab7fa07cf1
li x20, 0x92173bac84fecbc3
li x8, 0x95a66c489a0c04ae
fmv.d.x f13, x8
li x8, 0x2e20c59f65e01293
fmv.d.x f14, x8
li x8, 0x858b18208d4d35a8
fmv.d.x f15, x8
li x8, 0xb00de2e02f94de88
fmv.d.x f16, x8
li x8, 0xd20f463c8219ddc6
fmv.d.x f17, x8
li x8, 0x6ab2484a8cb5ccbc
fmv.d.x f18, x8
li x8, 0x6ea85422bda40bc8
fmv.d.x f19, x8
li x8, 0x3c3afd8ad1549728
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x94d0983ef7b371a9
sd x10, 0(x9)
li x10, 0x8961470463b6fa94
sd x10, 8(x9)
li x10, 0x391937819a927179
sd x10, 16(x9)
li x10, 0x9fc7c18bbd9ee72d
sd x10, 24(x9)
li x10, 0xf850f14b1c8d1ab6
sd x10, 32(x9)
li x10, 0xba070fba0e4b4c02
sd x10, 40(x9)
li x10, 0xeee40c66f038f556
sd x10, 48(x9)
li x10, 0x910a9ad4af741614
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
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f14, f17, f20, dyn
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x18, x13, x14
xor x13, x14, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2366268963872603204 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -1198696242314172207 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x13, fflags, x0
csrrwi x18, dcsr, 27
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rdn
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x14, x16, -913
li x2, 2415919044
c.sdsp x20, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f18, f14, f20, rmm
csrrs x18, fflags, x0
mul x15, x19, x20
fence.i
fleq.d x20, f18, f17
csrrs x15, fflags, x0
feq.s x18, f18, f18
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.s x20, f13, f20
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -1430
li x8, 2415919060
c.sd x15, 8(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f18, f20, f14
csrrs x15, fflags, x0
csrrwi x20, dpc, 6
mul x15, x18, x16
li x10, 2415919067
lb x15, 9(x10)
c.ebreak
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x17
remu x13, x14, x19
div x14, x17, x13
c.add x15, x14
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x15, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1096657130 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 928328852 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x15, x15
fsgnjx.s f20, f18, f19
csrrs x18, fflags, x0
sub x20, x19, x15
li x10, 2415919065
c.ld x13, 8(x10)
sltu x16, x17, x15
fcvt.wu.d x18, f14, rup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x15, x20
feq.s x14, f20, f20
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x20, x18, x20
fltq.s x15, f14, f13
csrrs x18, fflags, x0
fcvt.s.l f13, x18, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x17, x17, x17
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x19
c.nop
fence.i
fle.s x13, f15, f14
csrrs x14, fflags, x0
fcvt.d.s f19, f16
csrrs x19, fflags, x0
fence.i
li x19, -8423003312763213785
csrrs x13, mtval, x19
fltq.d x19, f14, f19
csrrs x15, fflags, x0
c.addi x18, 6
c.addw x15, x14
li x11, 2415919038
fsw f17, 13(x11)
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x14, x14, 657
c.lui x19, 0x5
divu x20, x20, x16
fence.i
froundnx.s f16, f13, dyn
csrrs x15, fflags, x0
fence.i
fnmadd.d f18, f17, f13, f18, rdn
csrrs x15, fflags, x0
fcvt.d.s f17, f17
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x14, 814
li x2, 2415919047
c.swsp x15, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, -7
div x14, x14, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x13, x15, x19
fnmadd.d f14, f19, f19, f14, rne
csrrs x19, fflags, x0
c.and x15, x15
fmul.s f20, f18, f18, dyn
csrrs x20, fflags, x0
fsgnjn.d f17, f15, f16
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x10, 2415919044
fsd f16, 15(x10)
csrrs x17, fflags, x0
fence.i
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 13(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x14, f15, f18
csrrs x19, fflags, x0
fclass.d x13, f17
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 8(x8)
mul x20, x14, x18
li x17, 29
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, fflags, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x14, 145
c.lui x19, 0xffff2
li x9, 2415919066
sw x18, 15(x9)
fminm.s f19, f17, f13
csrrs x15, fflags, x0
fence.i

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