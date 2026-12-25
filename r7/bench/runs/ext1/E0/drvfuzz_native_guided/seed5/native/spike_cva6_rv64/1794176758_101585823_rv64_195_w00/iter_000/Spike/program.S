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
li x13, 0xd18f036e8f083056
li x14, 0xe4cca4c9cc496e5d
li x15, 0x5209e16591c88f52
li x16, 0xc5912e77acaa53d3
li x17, 0xfcf50bb66b256db3
li x18, 0xa843da9e412fc870
li x19, 0xeb12b31a7ca0d39a
li x20, 0xe11b7aa0b94cccd1
li x8, 0x2d626bf162bb474e
fmv.d.x f13, x8
li x8, 0x6a154877524a86e2
fmv.d.x f14, x8
li x8, 0x4dddb5097bfebed1
fmv.d.x f15, x8
li x8, 0xd6031f39dd3ee2c7
fmv.d.x f16, x8
li x8, 0x2a5bb2568e4e1d07
fmv.d.x f17, x8
li x8, 0xcc70e77954e3125d
fmv.d.x f18, x8
li x8, 0xfac0e175044008dc
fmv.d.x f19, x8
li x8, 0x463300bb1bcfdf4a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe909ea712625bd80
sd x10, 0(x9)
li x10, 0x200e224ebfad6b77
sd x10, 8(x9)
li x10, 0xd973d74b8ef77c04
sd x10, 16(x9)
li x10, 0x5e597ae5e04805fd
sd x10, 24(x9)
li x10, 0xc3fae5ca489c265c
sd x10, 32(x9)
li x10, 0xb3194e4ba36f784b
sd x10, 40(x9)
li x10, 0xb404f35f07907702
sd x10, 48(x9)
li x10, 0xa6105be45db597e2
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
fence.i
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 9(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 38
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rdn
csrrs x13, fflags, x0
csrrci x17, dpc, 31
fence.i
fsgnj.d f16, f16, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f17, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
c.srli x13, 16
c.addi16sp sp, 16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fnmadd.s f20, f20, f13, f13, rup
csrrs x19, fflags, x0
fle.d x18, f13, f18
csrrs x18, fflags, x0
fltq.s x13, f14, f19
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f13, f16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f19, f18, f20
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x18
li x17, 4
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, fflags, x17
fence.i
fence.i
fsgnj.d f18, f14, f18
csrrs x20, fflags, x0
srliw x18, x16, 22
li x9, 2415919069
c.sw x13, 4(x9)
divw x15, x19, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 15(x12)
fcvt.w.s x15, f17, rup
csrrs x19, fflags, x0
csrrci x16, frm, 10
addiw x15, x19, 1524
remuw x13, x18, x20
fle.d x19, f14, f20
csrrs x14, fflags, x0
remw x17, x17, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x13, 17
or x17, x18, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, -26
fence.i
fsgnj.s f15, f15, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.d f14, f16, f16
csrrs x15, fflags, x0
fence.i
fltq.d x16, f17, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
sraiw x14, x16, 31
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x18, x16, x16
flt.d x20, f15, f15
csrrs x17, fflags, x0
fence iow, ir
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 15(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919060
c.lwsp x17, 12(sp)
c.xor x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x19
fence.i
fsgnjx.s f18, f16, f18
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x19, x18, x18
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 13(x11)
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x12, 2415919055
ld x14, 7(x12)
fcvt.wu.s x17, f13, rup
csrrs x15, fflags, x0
fnmadd.s f13, f15, f20, f20, dyn
csrrs x18, fflags, x0
li x16, 3
csrrc x17, frm, x16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 15(x12)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 58
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rmm
csrrs x16, fflags, x0
mulh x13, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919041
fld f14, 2(x8)
csrrs x20, fflags, x0
mulh x13, x14, x13
rem x13, x19, x14
fleq.d x16, f19, f17
csrrs x16, fflags, x0
fcvt.d.wu f14, x14
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
fcvt.s.lu f18, x20, rne
csrrs x19, fflags, x0
fence.i
fmadd.s f18, f19, f17, f15, dyn
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x16
fmsub.d f15, f13, f20, f20, dyn
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.li x17, 24
fround.s f14, f14, rtz
csrrs x18, fflags, x0
fcvt.d.lu f14, x18, dyn
csrrs x13, fflags, x0
fmaxm.d f20, f18, f20
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x19, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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