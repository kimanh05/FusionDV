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
li x13, 0xf4ca4f39771f2c6f
li x14, 0xe2e22cf759b78657
li x15, 0x53257bdc16ea68d4
li x16, 0x4ac6ce0e03a26ebf
li x17, 0xdaeae21e15261850
li x18, 0x343a8cb8bc6e906e
li x19, 0x5b08a444d4b59c27
li x20, 0x6e53845a4d355b2c
li x8, 0xed11f891ad117b50
fmv.d.x f13, x8
li x8, 0x49359eedc0eebafb
fmv.d.x f14, x8
li x8, 0x8ac3713fd3700088
fmv.d.x f15, x8
li x8, 0xbb0fdf7ff456d9
fmv.d.x f16, x8
li x8, 0x84e70b9e880ed3e9
fmv.d.x f17, x8
li x8, 0x3260cdb85089bece
fmv.d.x f18, x8
li x8, 0x13df95b902d193b
fmv.d.x f19, x8
li x8, 0x553a952d1cff6ebe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe02d0069ac0de9bd
sd x10, 0(x9)
li x10, 0x57b5adb2a5254c8d
sd x10, 8(x9)
li x10, 0x32fe0aa1807782a4
sd x10, 16(x9)
li x10, 0x5152a61495add66b
sd x10, 24(x9)
li x10, 0x25c1d26345a0d83c
sd x10, 32(x9)
li x10, 0x325e328922fc8495
sd x10, 40(x9)
li x10, 0xe6b0db78e430728a
sd x10, 48(x9)
li x10, 0x79f1efacc046ebdc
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
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fdiv.d f14, f18, f20, rne
csrrs x15, fflags, x0
fsgnjx.s f17, f19, f15
csrrs x16, fflags, x0
c.li x20, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f17, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x15, f20, f16
csrrs x13, fflags, x0
froundnx.d f17, f17, dyn
csrrs x18, fflags, x0
fence.i
fmul.d f19, f18, f18, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f16, f18, f14, rne
csrrs x16, fflags, x0
fnmsub.d f14, f17, f18, f20, dyn
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x13
li x12, 2415919058
c.ld x13, 16(x12)
sltiu x13, x20, -863
fcvt.s.wu f17, x13, dyn
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rdn
csrrs x13, fflags, x0
fence.i
fcvt.wu.s x15, f13, rtz
csrrs x14, fflags, x0
div x18, x19, x13
fmv.x.w x18, f20
csrrs x14, fflags, x0
li x11, 2415919066
c.sd x15, 16(x11)
li x2, 2415919040
c.lwsp x19, 12(sp)
div x20, x19, x14
li x19, 4191298594144619072
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, mtval, x19
sll x17, x20, x13
fcvt.s.l f17, x15, dyn
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x20, 611
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rup
csrrs x15, fflags, x0
c.slli x18, 16
csrrsi x19, time, 5
fadd.d f14, f14, f17, rtz
csrrs x19, fflags, x0
fmax.s f18, f16, f15
csrrs x19, fflags, x0
flt.s x16, f13, f19
csrrs x16, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 1(x9)
froundnx.s f15, f18, rup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
mulw x17, x14, x18
li x12, 2415919050
c.sw x15, 12(x12)
c.nop
srli x13, x16, 57
xor x14, x17, x20
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
c.li x14, 6
fmin.d f18, f14, f19
csrrs x15, fflags, x0
fence.i
fsgnjx.d f13, f18, f14
csrrs x14, fflags, x0
fcvt.wu.d x17, f14, rdn
csrrs x14, fflags, x0
li x12, 2415919058
flw f13, 9(x12)
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 25
fnmsub.d f19, f17, f15, f14, dyn
csrrs x13, fflags, x0
fence.i
sltiu x14, x18, -1122
fmadd.s f14, f14, f14, f14, dyn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x20, x15
fence.i
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x14, x20
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x15, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x20, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x14
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x16, x16
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x13
fmul.s f13, f15, f16, rtz
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x16, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x15
divuw x13, x14, x18
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x15, x16
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
fli.s f20, 0.4375
csrrs x15, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x16, x20
fmaxm.d f13, f18, f15
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 12(x11)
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