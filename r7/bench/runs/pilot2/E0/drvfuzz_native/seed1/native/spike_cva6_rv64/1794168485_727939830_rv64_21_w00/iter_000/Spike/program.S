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
li x13, 0xd8e2c7a7f011e1ea
li x14, 0xbba96276964077a2
li x15, 0x1da560880cb991eb
li x16, 0x1354750e4f9104e
li x17, 0xdb91f2c80b5856e7
li x18, 0x47f6406605420215
li x19, 0x1d34d7436dd23309
li x20, 0x48e6ed1a8d596f73
li x8, 0x5adc0af8a5d88c1d
fmv.d.x f13, x8
li x8, 0x65e6eab7de2c9e0e
fmv.d.x f14, x8
li x8, 0x62713140d7d6ba8d
fmv.d.x f15, x8
li x8, 0xf68313a8d83ba59
fmv.d.x f16, x8
li x8, 0xb2632bd556b28fe
fmv.d.x f17, x8
li x8, 0x91e633a1d13a40e8
fmv.d.x f18, x8
li x8, 0xfaa39e0c76016052
fmv.d.x f19, x8
li x8, 0xc79b3575e23dc004
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15966cbe3c418ec7
sd x10, 0(x9)
li x10, 0xa7c07a52548e049c
sd x10, 8(x9)
li x10, 0x5dc32c0624399088
sd x10, 16(x9)
li x10, 0xb5c3db0815ae534f
sd x10, 24(x9)
li x10, 0xf02bc700df9e4caf
sd x10, 32(x9)
li x10, 0x87b1fc530b8b81d2
sd x10, 40(x9)
li x10, 0x42cff9e0a6b33a6f
sd x10, 48(x9)
li x10, 0x9597f4678d90b4ea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
ori x19, x19, 1634
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919034
lbu x14, 12(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x17
fence.i
fmax.d f18, f18, f17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f20, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919064
sb x13, 9(x12)
c.lui x14, 0xfffe5
fsgnj.s f13, f19, f20
csrrs x15, fflags, x0
fence.i
c.andi x13, 23
fmaxm.d f13, f16, f20
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x16
fnmadd.s f18, f15, f15, f15, dyn
csrrs x14, fflags, x0
li x10, 2415919050
c.ld x15, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x16, x15, x13
fmaxm.d f18, f13, f14
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1751564806 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3528567466 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f20, 65536.0
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4147063915869946459 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6746356937613495780 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x9)
remu x19, x20, x16
c.lui x14, 0xffff9
fmaxm.s f16, f20, f13
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 7(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x13, f15, rup
csrrs x18, fflags, x0
li x9, 2415919037
flw f20, 9(x9)
csrrs x20, fflags, x0
li x2, 2415919064
c.swsp x20, 4(sp)
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x16
fence.i
c.li x16, -19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 26
csrrsi x19, fflags, 10
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x20, x15
fence.i
fence.i
addw x15, x19, x17
li x9, 2415919052
c.sd x15, 16(x9)
csrrwi x18, mtval, 27
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x13, 56
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x19, x13, -2020
fence.i
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 6(x9)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 13(x9)
li x2, 2415919057
c.sdsp x17, 16(sp)
fcvt.d.w f17, x16
csrrs x20, fflags, x0
li x2, 2415919040
c.ldsp x16, 0(sp)
mulhu x19, x18, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 14
c.addi16sp sp, 16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
mulhu x18, x13, x17
rem x20, x18, x17
fdiv.d f16, f20, f19, rdn
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x18, x16, x18
remu x18, x18, x17
fsgnjx.s f16, f20, f20
csrrs x14, fflags, x0
li x11, 2415919048
lb x16, 13(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x19, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x14
csrrci x13, cycle, 5
fsgnjx.d f18, f13, f13
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x14
fli.d f15, 2.0
csrrs x15, fflags, x0
li x12, 2415919069
fsw f19, 4(x12)
csrrs x19, fflags, x0
fle.s x18, f18, f18
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x13, x17
fence.i
flt.d x15, f16, f16
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.s f13, f14, rdn
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x15
fsgnjn.s f19, f14, f14
csrrs x18, fflags, x0
c.or x15, x15
c.ebreak
fminm.d f20, f16, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f15, f17, dyn
csrrs x18, fflags, x0
slt x18, x17, x16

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