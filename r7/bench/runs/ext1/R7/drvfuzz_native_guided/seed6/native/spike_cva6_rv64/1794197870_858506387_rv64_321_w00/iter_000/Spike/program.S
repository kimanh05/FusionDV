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
li x13, 0xc6d4e338c7bb0e75
li x14, 0x70a465ef59f3a74
li x15, 0xcdd37ceeff3af9b0
li x16, 0x71397b298877485c
li x17, 0x2494da1ef4f187fe
li x18, 0xb9dca563b6458a1b
li x19, 0xb1e1c7a8e7f8b496
li x20, 0x451509abc0ce2c28
li x8, 0x1675f651b1b97de1
fmv.d.x f13, x8
li x8, 0x1a35aa0938bc5891
fmv.d.x f14, x8
li x8, 0xb27fba9e28da3907
fmv.d.x f15, x8
li x8, 0x4594e439bb76423
fmv.d.x f16, x8
li x8, 0xa636ebac6a1df846
fmv.d.x f17, x8
li x8, 0x7f927f66fd8bd7e4
fmv.d.x f18, x8
li x8, 0x9f5333e63231ab2d
fmv.d.x f19, x8
li x8, 0x98dadebec010ac69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7b5b429a4b8e0be3
sd x10, 0(x9)
li x10, 0xcceb7b3efad87ae
sd x10, 8(x9)
li x10, 0xbf91e2a4fdbe7226
sd x10, 16(x9)
li x10, 0x248dd8a9cb03a51f
sd x10, 24(x9)
li x10, 0xbdf381a6f974fa6c
sd x10, 32(x9)
li x10, 0x789c58d88ab6f123
sd x10, 40(x9)
li x10, 0x2158919c09c3c9ea
sd x10, 48(x9)
li x10, 0x3a6adb72a68b8f89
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.mv x13, x13
and x16, x16, x19
lui x16, 819200
fence.i
fsgnjn.s f13, f16, f16
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x20
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x18
fence.i
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, -1146
feq.s x17, f13, f13
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f19, f13
csrrs x14, fflags, x0
c.nop
fleq.d x14, f20, f20
csrrs x18, fflags, x0
fcvt.d.lu f20, x15, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919053
c.sd x13, 16(x11)
fence.i
fcvt.l.d x15, f16, dyn
csrrs x13, fflags, x0
fcvt.d.wu f17, x20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f17, f15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x14, x15, x16
sra x14, x13, x16
addw x19, x19, x17
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x15
li x2, 2415919046
c.swsp x20, 8(sp)
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
divuw x17, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x19, f14, rmm
csrrs x15, fflags, x0
fdiv.s f20, f13, f15, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.addiw x13, -13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x20, x15
csrrsi x16, dcsr, 11
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 4(x9)
divu x19, x20, x18
fround.d f18, f17, dyn
csrrs x20, fflags, x0
fmul.d f15, f20, f20, rup
csrrs x15, fflags, x0
mulhsu x14, x14, x16
c.add x15, x20
addiw x16, x20, 1625
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 42
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
rem x19, x16, x15
fminm.s f19, f16, f18
csrrs x13, fflags, x0
fli.s f18, nan
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x19, x15, -1435
fdiv.s f13, f15, f15, dyn
csrrs x18, fflags, x0
li x2, 2415919033
c.swsp x15, 4(sp)
fence.i
sltu x16, x15, x15
fcvt.d.l f19, x17, rup
csrrs x16, fflags, x0
li x11, 2415919052
sd x13, 9(x11)
c.nop
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x14, x15, -1140
divuw x17, x15, x15
fminm.s f13, f13, f16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f19, 0.25
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x15, x18
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x10)
csrrs x15, fflags, x0
fmadd.d f19, f16, f18, f18, dyn
csrrs x18, fflags, x0
froundnx.s f20, f18, rtz
csrrs x17, fflags, x0
li x8, 2415919036
c.lw x15, 0(x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
c.addi x14, 21
c.ebreak
li x14, -1690030954462379992
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, instret, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fcvt.d.lu f16, x20, rup
csrrs x18, fflags, x0
fminm.d f17, f15, f20
csrrs x16, fflags, x0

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