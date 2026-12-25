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
li x13, 0x3b5e8b961a15b8f8
li x14, 0x43cb2aadc65719a0
li x15, 0x7bab725d1edb2db1
li x16, 0xa2a29d863fb799f4
li x17, 0x7b32814227fe3c54
li x18, 0xaf43160079c96e66
li x19, 0x683ca73f74b77a0
li x20, 0xcbaa3b406dcab65
li x8, 0xe90e40c71786235a
fmv.d.x f13, x8
li x8, 0x19bd19f85dfb607b
fmv.d.x f14, x8
li x8, 0x8d2c39ac1d74b4b
fmv.d.x f15, x8
li x8, 0x1a79f146b7121be3
fmv.d.x f16, x8
li x8, 0x54cef713159e2d54
fmv.d.x f17, x8
li x8, 0x23a7b112c8c239dc
fmv.d.x f18, x8
li x8, 0x69fee2e4fb40a4a8
fmv.d.x f19, x8
li x8, 0xc1f52d989cfddafd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9f61dab6a26facbf
sd x10, 0(x9)
li x10, 0x892340574d33ccba
sd x10, 8(x9)
li x10, 0x40ef9c74bef211b8
sd x10, 16(x9)
li x10, 0xcc26b5f49d18b19f
sd x10, 24(x9)
li x10, 0x41cf39590ebb3e69
sd x10, 32(x9)
li x10, 0xfba42ff0f393d7d
sd x10, 40(x9)
li x10, 0xd47112b4f18f6ff6
sd x10, 48(x9)
li x10, 0x8e1d83c65eec963a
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
fle.d x20, f18, f19
csrrs x19, fflags, x0
fli.s f14, 0.4375
csrrs x14, fflags, x0
li x10, 2415919068
c.sw x14, 16(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 4
fmaxm.s f18, f15, f15
csrrs x20, fflags, x0
fence.i
csrrsi x13, time, 6
li x11, 2415919051
lhu x16, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f20, x19
csrrs x15, fflags, x0
sltiu x13, x20, 1350
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x16, f13, rup
csrrs x19, fflags, x0
fltq.s x17, f13, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 13(x12)
csrrs x14, fflags, x0
fcvt.d.w f14, x16
csrrs x20, fflags, x0
divw x17, x13, x20
slliw x18, x19, 16
fmsub.s f18, f20, f20, f16, rtz
csrrs x14, fflags, x0
li x8, 2415919062
c.ld x13, 8(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x15, fflags, x0
fltq.s x16, f17, f14
csrrs x16, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x11)
flt.d x18, f14, f19
csrrs x14, fflags, x0
fence.i
sltiu x14, x17, -438
c.and x14, x14
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 1778
mulh x13, x15, x19
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 1(x11)
fsqrt.s f17, f19, rmm
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x18, x16
csrrci x16, dpc, 15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.lu f14, x14, rdn
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x17, x16, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x18, x18
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x15
c.sub x14, x14
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2979511403 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4027579763 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 1023
li x18, 2669461939414454395
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rdn
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 10(x12)
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x13, x19, 20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1529911899 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.xor x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x13, f16, f13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmaxm.s f14, f14, f19
csrrs x19, fflags, x0
li x8, 2415919036
fsd f16, 4(x8)
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -25
li x12, 2415919046
fsd f14, 10(x12)
csrrs x18, fflags, x0
fence.i
fence.i
c.andi x15, -31
c.nop
fdiv.d f13, f17, f19, dyn
csrrs x17, fflags, x0
fminm.d f14, f14, f15
csrrs x18, fflags, x0
fence.i
rem x13, x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x17, 1
c.ebreak
div x14, x20, x18
c.li x13, 28
fsgnjx.s f16, f19, f17
csrrs x16, fflags, x0
fence.i
fmax.s f19, f13, f17
csrrs x18, fflags, x0
addi x20, x17, -1709
divuw x14, x20, x13
fclass.d x19, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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