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
li x13, 0xff3be8bc919dfc29
li x14, 0x9236a78035cd6d65
li x15, 0x53bb4770d8c9779f
li x16, 0x84b2dce72d5f1ee
li x17, 0x8a5ac10afa27eeac
li x18, 0x744d86c9c1a3644f
li x19, 0x4be2b904057c1533
li x20, 0xba82c3909ef3625e
li x8, 0x16fc5b916a6386f0
fmv.d.x f13, x8
li x8, 0x9f38be2e991f8e79
fmv.d.x f14, x8
li x8, 0xedfd244d00d4486c
fmv.d.x f15, x8
li x8, 0xacf7e257fb208578
fmv.d.x f16, x8
li x8, 0x8d1d8d34710ae320
fmv.d.x f17, x8
li x8, 0x9ead4a617f0316af
fmv.d.x f18, x8
li x8, 0xad80543cdf0833bc
fmv.d.x f19, x8
li x8, 0x72e30021cc48c44
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15df21019be1ab7
sd x10, 0(x9)
li x10, 0x46be6d1001f3dc98
sd x10, 8(x9)
li x10, 0x9e6f1d2c3f050718
sd x10, 16(x9)
li x10, 0x3b01a8a1a063cb18
sd x10, 24(x9)
li x10, 0x1418a84dca108fd1
sd x10, 32(x9)
li x10, 0x60c5eaad436d3f18
sd x10, 40(x9)
li x10, 0xef7c25dd034af812
sd x10, 48(x9)
li x10, 0x3c7c6b849410510d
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x18, x14
mulhsu x20, x19, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x15, x18, x13
div x18, x20, x15
sra x17, x15, x16
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 5(x8)
csrrs x15, fflags, x0
li x11, 2415919058
c.ld x13, 0(x11)
sllw x17, x20, x17
fleq.s x19, f19, f17
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rne
csrrs x19, fflags, x0
li x2, 2415919069
c.sdsp x14, 16(sp)
fence.i
fminm.d f19, f17, f19
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
fcvt.d.w f15, x19
csrrs x19, fflags, x0
lui x13, 593920
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 59
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x16, f13
csrrs x16, fflags, x0
li x9, 2415919054
lh x17, 7(x9)
mulhsu x16, x14, x20
li x11, 2415919069
c.lw x13, 8(x11)
fcvt.s.lu f13, x19, rne
csrrs x19, fflags, x0
fmadd.d f18, f13, f19, f19, rmm
csrrs x15, fflags, x0
lui x13, 835584
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
rem x15, x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x16, x20, x16
fence.tso
li x12, 2415919034
c.ld x13, 8(x12)
fsqrt.s f19, f16, rdn
csrrs x14, fflags, x0
subw x15, x19, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x13
div x16, x19, x17
fence r, or
fcvt.s.lu f13, x15, rdn
csrrs x19, fflags, x0
fli.d f16, 16.0
csrrs x15, fflags, x0
li x2, 2415919047
c.ldsp x19, 0(sp)
li x8, 2415919051
c.sw x15, 0(x8)
fence.i
addi x20, x16, -1926
fcvt.wu.s x20, f19, rtz
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f15, f17, f17, rup
csrrs x14, fflags, x0
fcvt.d.s f20, f14
csrrs x14, fflags, x0
fcvt.s.wu f16, x19, dyn
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x18
fmadd.d f17, f19, f18, f15, dyn
csrrs x16, fflags, x0
li x14, 5840658586892240843
csrrw x13, dscratch1, x14
li x17, 157
csrrs x14, fcsr, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fle.d x13, f14, f15
csrrs x18, fflags, x0
fence.i
fence.i
mulw x14, x18, x17
c.ebreak
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x19, x19
fsgnjx.d f15, f15, f14
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 8(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, rup
csrrs x20, fflags, x0
divuw x20, x19, x17
li x9, 2415919037
fld f15, 0(x9)
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slti x16, x18, 233
fmaxm.s f17, f20, f16
csrrs x13, fflags, x0
li x12, 2415919044
fsd f16, 4(x12)
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
sll x15, x15, x13
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x14
addi x18, x14, -788
fsub.s f17, f13, f19, rtz
csrrs x19, fflags, x0
mul x20, x15, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x18
fminm.s f18, f19, f18
csrrs x18, fflags, x0
fence.i
fence.i
fminm.d f20, f13, f17
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, rdn
csrrs x17, fflags, x0
and x13, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x13, x14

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