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
li x13, 0xa84af9361f3082a9
li x14, 0xc4f389b21f1e6d3f
li x15, 0xc24e56ef03a7600a
li x16, 0xc0130bc5d4449ebd
li x17, 0x9969cb21d6b26c22
li x18, 0xd804b72e412caf4a
li x19, 0x3a65dedbda0692f4
li x20, 0xcd4a11e561f2c65a
li x8, 0x47a9eb35bc4ad8dc
fmv.d.x f13, x8
li x8, 0x6f6d21a3095fcba1
fmv.d.x f14, x8
li x8, 0x2c954c1a546e942
fmv.d.x f15, x8
li x8, 0xf0b68111f463a77c
fmv.d.x f16, x8
li x8, 0xb114f049418a3ac5
fmv.d.x f17, x8
li x8, 0x3b5f914858dc8796
fmv.d.x f18, x8
li x8, 0xd41ba9ee943e4395
fmv.d.x f19, x8
li x8, 0x24c64e77c9a55b64
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7c61e6fce9f1c2e8
sd x10, 0(x9)
li x10, 0x10ed0792740c0f60
sd x10, 8(x9)
li x10, 0xc4069690308508ba
sd x10, 16(x9)
li x10, 0xe68845a6f11eef66
sd x10, 24(x9)
li x10, 0x531aa7f07948b481
sd x10, 32(x9)
li x10, 0xe8a44ba10d4644d7
sd x10, 40(x9)
li x10, 0x909175c65be8ddf4
sd x10, 48(x9)
li x10, 0x5c0e15241d7e4ac1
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
mulhsu x18, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x18, 454656
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 14(x8)
csrrs x14, fflags, x0
sll x18, x15, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f14, f14, rdn
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x16, -1703
fnmadd.d f20, f16, f15, f16, rne
csrrs x17, fflags, x0
fence.i
div x13, x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 0(x10)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 12(x12)
li x11, 2415919033
fld f18, 6(x11)
csrrs x20, fflags, x0
li x18, 138
csrrc x16, fcsr, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x14
fleq.s x14, f14, f17
csrrs x19, fflags, x0
fmv.x.w x18, f17
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x16, fflags, x0
fence.i
fsqrt.d f14, f15, rup
csrrs x16, fflags, x0
fmadd.d f17, f13, f13, f19, rtz
csrrs x16, fflags, x0
fnmadd.s f17, f19, f18, f20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x15, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7300988220271571636 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6174934145198736276 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1073463345152453121
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, dscratch0, x16
subw x16, x13, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, 5
fmv.w.x f14, x18
csrrs x16, fflags, x0
divw x15, x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x15, -484
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 4(x12)
c.li x20, -4
li x10, 2415919057
flw f18, 2(x10)
csrrs x18, fflags, x0
fence.tso
li x12, 2415919045
lhu x13, 2(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 0(x8)
csrrs x19, fflags, x0
c.sub x15, x13
divuw x15, x17, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x13, 368
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x16
fence.i
li x14, 29
csrrc x13, fflags, x14
fence.i
sub x15, x18, x14
fence.i
fence.i
c.addi x20, 27
fli.s f15, 0.4375
csrrs x19, fflags, x0
fleq.s x13, f18, f18
csrrs x16, fflags, x0
addw x17, x13, x18
li x18, 7740653079128749079
csrrs x17, dscratch0, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x19
li x11, 2415919072
sb x16, 7(x11)
fsub.s f16, f14, f13, rne
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 0(x11)
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x15, x13, x16
fleq.s x13, f14, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f16, f18, f18, f19, rup
csrrs x14, fflags, x0
fminm.d f17, f13, f19
csrrs x16, fflags, x0
c.addi x20, -29
remu x17, x19, x16
li x8, 2415919060
c.ld x13, 16(x8)
li x8, 2415919050
c.lw x13, 12(x8)
fsqrt.d f18, f18, dyn
csrrs x20, fflags, x0
divu x13, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divu x17, x14, x20
mulh x13, x18, x15
fclass.s x15, f15
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6765071133917197108 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3591783765404902439 # Pseudo instruction for data-sensitive setup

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