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
li x13, 0x64a68b86903d5baa
li x14, 0xc04f5d96514d955
li x15, 0x686b6774e4c2e9a6
li x16, 0xbb45f20d50d67811
li x17, 0x83a4739463f25b20
li x18, 0x6aa434ef23529d49
li x19, 0xa957b5c31c896d8e
li x20, 0xeca3272550cdc8d1
li x8, 0x9d123fdc59135e4a
fmv.d.x f13, x8
li x8, 0x118901e24b2ffb6f
fmv.d.x f14, x8
li x8, 0x3ce97157fbd40a46
fmv.d.x f15, x8
li x8, 0x35e002f9181b669b
fmv.d.x f16, x8
li x8, 0xa11b7a4146ae8b4
fmv.d.x f17, x8
li x8, 0x8e221b287868fe4
fmv.d.x f18, x8
li x8, 0x8da837c7108113d
fmv.d.x f19, x8
li x8, 0xd4a926648165ea04
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcb0d853415740b04
sd x10, 0(x9)
li x10, 0x3a28a4b1d4c7f628
sd x10, 8(x9)
li x10, 0x9b8cd38606212b06
sd x10, 16(x9)
li x10, 0xf55d34271dea30c3
sd x10, 24(x9)
li x10, 0x9e015a8b63d705d3
sd x10, 32(x9)
li x10, 0x1d2a8564c9bbafe1
sd x10, 40(x9)
li x10, 0x2bc4fe8cf83c2dfe
sd x10, 48(x9)
li x10, 0x6b33b8ce22d453ab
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
fnmsub.d f13, f17, f20, f19, rup
csrrs x15, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 2(x8)
fmv.d.x f19, x18
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
and x15, x15, x19
divuw x17, x17, x14
fence.i
c.nop
fcvt.s.wu f18, x17, dyn
csrrs x18, fflags, x0
lui x20, 376832
fnmsub.s f14, f15, f17, f17, rup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 38
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x15
addw x18, x15, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x14, x13
fclass.s x13, f19
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 3(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.d f13, f19, f13
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
remu x15, x17, x17
fence.i
li x10, 2415919070
fld f20, 12(x10)
csrrs x14, fflags, x0
fence.i
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x13
fcvt.s.l f13, x20, rdn
csrrs x13, fflags, x0
fadd.d f19, f16, f13, dyn
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 9
fsgnj.s f16, f13, f14
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -26
sraw x19, x19, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
c.or x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x15, fflags, x0
fmax.s f13, f17, f15
csrrs x18, fflags, x0
li x11, 2415919041
fld f14, 0(x11)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f19, f15, f15, dyn
csrrs x13, fflags, x0
li x9, 2415919040
fsw f19, 3(x9)
csrrs x18, fflags, x0
fsgnjx.s f20, f14, f14
csrrs x16, fflags, x0
fleq.d x18, f14, f15
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x19
add x16, x14, x17
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 62
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x18
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 10(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, dyn
csrrs x15, fflags, x0
li x9, 2415919045
lbu x16, 15(x9)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x8, 2415919051
fsd f17, 10(x8)
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x16, x14, x19
fli.d f18, 0x1.0p-8
csrrs x20, fflags, x0
remu x16, x16, x17
li x11, 2415919057
c.ld x14, 8(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
fence.i
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 1(x8)
fmv.x.d x15, f18
csrrs x16, fflags, x0
fence.i
fminm.d f17, f20, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 55
feq.s x16, f17, f19
csrrs x16, fflags, x0
fli.s f18, 0.3125
csrrs x18, fflags, x0
fsqrt.s f18, f14, rne
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
fence.i
fmsub.s f16, f17, f14, f20, dyn
csrrs x15, fflags, x0
slli x13, x13, 50
fli.s f20, 0.25
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x14
c.ebreak
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x15
mulhsu x19, x15, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rmm
csrrs x18, fflags, x0
csrrci x16, mtval2, 12
csrrci x15, fcsr, 6
andi x14, x17, 1198
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand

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