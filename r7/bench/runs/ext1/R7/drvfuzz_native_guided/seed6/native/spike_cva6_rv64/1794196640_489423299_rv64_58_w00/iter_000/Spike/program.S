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
li x13, 0x45d5ec2885ebb6a2
li x14, 0x830ad731a65ab268
li x15, 0x5447b062c1b3e98e
li x16, 0x74262bb5a4f9ecde
li x17, 0x5ca2e03637a4690d
li x18, 0xdd0e9895b846ed9f
li x19, 0xdc4ef790d65dcfca
li x20, 0x9038ea16508b4955
li x8, 0x512a77265bd636e3
fmv.d.x f13, x8
li x8, 0x4b0007b42ecc43d5
fmv.d.x f14, x8
li x8, 0x9b35a1d788a86534
fmv.d.x f15, x8
li x8, 0x1b6f29afd89431bc
fmv.d.x f16, x8
li x8, 0x1aef9d536f39ee10
fmv.d.x f17, x8
li x8, 0x1696f5c25008e92b
fmv.d.x f18, x8
li x8, 0xe7441dc4446525c4
fmv.d.x f19, x8
li x8, 0xbcebc4bc2a2b2908
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc3e65b997bcdefaf
sd x10, 0(x9)
li x10, 0xb10fa436820257a6
sd x10, 8(x9)
li x10, 0x18567c6b71c2c8c5
sd x10, 16(x9)
li x10, 0xc4667d64ae0fbb59
sd x10, 24(x9)
li x10, 0x86eb3306060f046b
sd x10, 32(x9)
li x10, 0x6aab9f3cf1780dc2
sd x10, 40(x9)
li x10, 0xfae28ae414a1c06
sd x10, 48(x9)
li x10, 0x847d46156f6dbea4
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f20, 1.25
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x19
mulhsu x18, x13, x20
csrrci x20, dscratch0, 23
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x16, x15
fltq.d x16, f13, f18
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f18, f19, rne
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x15, time, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 8008440398505448269
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x19, dscratch1, x16
sraw x16, x13, x14
sllw x16, x13, x15
li x2, 2415919053
c.ldsp x15, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.s.w f15, x20, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x15, -1873
fclass.d x20, f19
csrrs x17, fflags, x0
fmul.s f19, f17, f14, rup
csrrs x20, fflags, x0
fnmadd.d f15, f20, f13, f20, rmm
csrrs x17, fflags, x0
fsqrt.d f18, f15, rne
csrrs x13, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, -10
fmaxm.s f19, f13, f13
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x17, 674
sllw x14, x20, x16
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 11(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x11)
c.add x18, x19
li x11, 2415919071
c.lw x15, 12(x11)
fence.i
fence.i
fence.i
c.or x15, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1078639497 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 563684630 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x18, x15, x13
li x8, 2415919070
flw f20, 9(x8)
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x13
flt.s x16, f19, f18
csrrs x19, fflags, x0
sub x16, x18, x17
fmin.d f18, f20, f19
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rtz
csrrs x14, fflags, x0
fcvt.d.wu f18, x15
csrrs x19, fflags, x0
fence.tso
fcvt.wu.d x15, f17, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f19, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x16, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x18
fence.i
fleq.d x18, f14, f18
csrrs x20, fflags, x0
fcvt.d.l f18, x16, rdn
csrrs x18, fflags, x0
srliw x14, x17, 19
fmsub.d f13, f17, f16, f17, rne
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x20, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 16(x8)
csrrs x18, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 7(x8)
csrrs x14, fflags, x0
fence.i
srliw x16, x18, 5
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
rem x20, x17, x14
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x16
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x15, x20
fli.s f19, 0x1.0p-8
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x16, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
srliw x18, x13, 14
fmul.d f17, f16, f18, rne
csrrs x18, fflags, x0
fsgnj.s f19, f20, f18
csrrs x14, fflags, x0
fadd.s f17, f15, f20, rmm
csrrs x20, fflags, x0
fli.s f19, 0x1.0p-15
csrrs x19, fflags, x0
c.li x19, -19
csrrci x18, mtval, 2
fsgnj.s f13, f17, f13
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand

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