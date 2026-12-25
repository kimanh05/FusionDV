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
li x13, 0x4a9595949cc94465
li x14, 0x5c1a88e3bb67ef05
li x15, 0x1bdb24b545b0ecf3
li x16, 0x3466d50eeb602345
li x17, 0x3f11a1b24a86b43c
li x18, 0xb8ec2024d9bdccbc
li x19, 0x9f240d153eb93af5
li x20, 0x777c789fae369b02
li x8, 0x975812b27f91c224
fmv.d.x f13, x8
li x8, 0xc5c2fdb0388a9959
fmv.d.x f14, x8
li x8, 0x2968067fef80b99f
fmv.d.x f15, x8
li x8, 0x2cc0ea4063021a25
fmv.d.x f16, x8
li x8, 0x21e57d665d4c801b
fmv.d.x f17, x8
li x8, 0x4afa217b9b6a6738
fmv.d.x f18, x8
li x8, 0xd939b8a7d75cb50e
fmv.d.x f19, x8
li x8, 0x3384baf0cec39a48
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x85ca011e506369af
sd x10, 0(x9)
li x10, 0xd155f4849f728d1b
sd x10, 8(x9)
li x10, 0x17db659ffaa0acb
sd x10, 16(x9)
li x10, 0xc614e914b26c1627
sd x10, 24(x9)
li x10, 0xecb398b6fd39ba1a
sd x10, 32(x9)
li x10, 0x4cff33a745f4e956
sd x10, 40(x9)
li x10, 0x1a955eb6ff2ba027
sd x10, 48(x9)
li x10, 0xc86b7a0be479e89d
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -490872091529165227 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -7446435132953731917 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f18, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x13
li x2, 2415919032
c.ldsp x20, 8(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, dyn
csrrs x15, fflags, x0
li x18, -1211962237869807556
csrrs x15, dpc, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsgnjn.d f14, f17, f18
csrrs x18, fflags, x0
li x2, 2415919072
c.sdsp x18, 0(sp)
fmul.s f20, f16, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919060
sh x17, 3(x9)
fminm.s f15, f15, f14
csrrs x17, fflags, x0
c.li x19, -8
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x16, 14
fadd.d f15, f14, f18, rne
csrrs x15, fflags, x0
li x2, 2415919070
c.swsp x15, 16(sp)
fcvt.s.lu f15, x19, rmm
csrrs x19, fflags, x0
froundnx.s f15, f18, rup
csrrs x14, fflags, x0
fsgnjx.s f18, f18, f14
csrrs x14, fflags, x0
mulhu x18, x18, x14
fcvt.d.s f13, f20
csrrs x14, fflags, x0
fmsub.d f20, f16, f13, f17, dyn
csrrs x17, fflags, x0
fleq.s x17, f13, f16
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x17
c.addiw x14, -28
div x14, x18, x13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x8)
fsgnj.d f14, f15, f15
csrrs x13, fflags, x0
c.add x13, x17
sub x19, x17, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rtz
csrrs x13, fflags, x0
fdiv.s f13, f17, f16, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x17, 15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x13, 40
c.lui x19, 0xfffef
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3978697135 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 191574998 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x19, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x19, x19, -359
li x10, 2415919071
flw f18, 5(x10)
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x17, rmm
csrrs x14, fflags, x0
fence.i
mulw x13, x13, x14
flt.d x17, f13, f13
csrrs x20, fflags, x0
c.addi16sp sp, 16
fdiv.s f20, f20, f17, rmm
csrrs x16, fflags, x0
li x10, 2415919037
lb x16, 7(x10)
fclass.s x16, f18
csrrs x13, fflags, x0
fli.d f15, 0x1.0p-15
csrrs x20, fflags, x0
c.ebreak
fcvt.l.s x15, f17, rne
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x14, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x20, x17
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x17, x20, 1577
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x17, x16, 1798
fence.i
c.addw x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
fence.i
froundnx.d f14, f20, dyn
csrrs x14, fflags, x0
fsub.s f14, f16, f19, rup
csrrs x16, fflags, x0
remw x15, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 4(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x16, 90
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919048
lbu x20, 11(x8)
fmv.x.d x13, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.s.w f13, x15, rdn
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 8353696705254276464
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrw x18, dpc, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x16
slt x13, x19, x15
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
lui x17, 225280
csrrwi x17, dpc, 25
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, rmm
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x19, x15, 11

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