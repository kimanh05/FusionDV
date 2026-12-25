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
li x13, 0xb5e7055da353c0e8
li x14, 0x1f4d8b3212f5c219
li x15, 0x6180b4afbcf53577
li x16, 0x2eda6074ecc63a16
li x17, 0x57607de7d137f041
li x18, 0x561a92374325d647
li x19, 0xac387d8131371779
li x20, 0x26ca01acfc3eadbe
li x8, 0xf8bc64dc432a9c1b
fmv.d.x f13, x8
li x8, 0x28629b9e99340e42
fmv.d.x f14, x8
li x8, 0xc776adc07c3a12cb
fmv.d.x f15, x8
li x8, 0x2c28600ca05d2079
fmv.d.x f16, x8
li x8, 0x46a39b5fd34ff647
fmv.d.x f17, x8
li x8, 0x2eddf6e13863134d
fmv.d.x f18, x8
li x8, 0x1c98851a210c78de
fmv.d.x f19, x8
li x8, 0xd74222ff09a660bd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7a283415c8b541eb
sd x10, 0(x9)
li x10, 0x924e478f6d33d2dc
sd x10, 8(x9)
li x10, 0x4a3208555d48ff02
sd x10, 16(x9)
li x10, 0x519a2eb1b685f558
sd x10, 24(x9)
li x10, 0xc273bcd52e2245e9
sd x10, 32(x9)
li x10, 0xfc2a39c8c9fb9555
sd x10, 40(x9)
li x10, 0x9621a8392c5a20a
sd x10, 48(x9)
li x10, 0xe38d722da30b6534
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
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x14
fmaxm.d f17, f14, f16
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x17
sub x13, x18, x20
c.li x14, -8
fleq.s x13, f19, f20
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -1
rem x14, x13, x15
li x10, 2415919052
fsw f19, 3(x10)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f19, x20, rtz
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x10)
fli.s f13, min
csrrs x17, fflags, x0
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919064
c.lwsp x16, 0(sp)
froundnx.s f17, f20, dyn
csrrs x20, fflags, x0
c.nop
fence.tso
li x20, -2593383884358718421
csrrs x20, mtval, x20
li x10, 2415919057
c.sd x14, 16(x10)
li x12, 2415919036
c.sd x13, 0(x12)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 4(x8)
csrrs x17, fflags, x0
c.lui x20, 0xffffc
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fcvt.w.s x14, f15, rdn
csrrs x18, fflags, x0
li x8, 2415919060
c.lw x13, 4(x8)
fcvt.s.lu f15, x19, dyn
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1352
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x14, f17, f16
csrrs x16, fflags, x0
fence.i
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 12(x12)
csrrs x15, fflags, x0
fcvt.d.wu f15, x20
csrrs x18, fflags, x0
li x9, 2415919072
fld f13, 0(x9)
csrrs x16, fflags, x0
li x8, 2415919069
sw x13, 8(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x20, x17, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 4
c.addi16sp sp, 16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f19, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x14
fmin.s f13, f13, f13
csrrs x15, fflags, x0
remu x17, x15, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, -22
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x18
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 4(x12)
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
fence.i
flt.s x20, f19, f14
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f14, f20, f15, f14, rmm
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 6(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 18
fmv.x.d x16, f20
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x14
fnmadd.d f19, f18, f16, f13, dyn
csrrs x19, fflags, x0
fcvt.d.s f14, f20
csrrs x14, fflags, x0
c.addiw x20, -31
fle.s x15, f16, f18
csrrs x18, fflags, x0
fadd.d f18, f16, f16, rne
csrrs x17, fflags, x0
fclass.d x20, f18
csrrs x20, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x19, -1575
li x13, 8185873432644327339
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x13
c.add x14, x18
subw x20, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x16
csrrci x15, fflags, 5
and x18, x17, x18
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
csrrs x14, fflags, x0
add x15, x14, x16
mulw x13, x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x14, x16
fence.i
divw x15, x14, x17
addw x15, x20, x17
srai x17, x16, 41
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand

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