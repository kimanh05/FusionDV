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
li x13, 0x7492f1e70da2b882
li x14, 0x1a97f98d685bfa61
li x15, 0xf389185218f733d3
li x16, 0xbcc3ebee380334bc
li x17, 0x8f294de38190609f
li x18, 0x9f52f0ebd114f219
li x19, 0x974205398e8f01d7
li x20, 0x61a0deebb4019ab9
li x8, 0xff5ea2aa2e3d6dc9
fmv.d.x f13, x8
li x8, 0xdc99419703500f81
fmv.d.x f14, x8
li x8, 0x65f1ff63143dd9d8
fmv.d.x f15, x8
li x8, 0x3a0678d95323a60b
fmv.d.x f16, x8
li x8, 0xaf4ad2c940383140
fmv.d.x f17, x8
li x8, 0xe756b7fa0ca4e117
fmv.d.x f18, x8
li x8, 0xe221e495463c1419
fmv.d.x f19, x8
li x8, 0xfa0f86e53b3dc908
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x902342de279da956
sd x10, 0(x9)
li x10, 0xc6084dc6f8beb346
sd x10, 8(x9)
li x10, 0x9c4df97d068527f5
sd x10, 16(x9)
li x10, 0xce44edd6ee7004ad
sd x10, 24(x9)
li x10, 0xb8511bf9bd5aae05
sd x10, 32(x9)
li x10, 0x5ee09cb935b702b8
sd x10, 40(x9)
li x10, 0xab053f9a1847d838
sd x10, 48(x9)
li x10, 0xc6bf850066352a4d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.d.l f17, x14, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x16, x14, 31
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
c.srai x15, 4
fle.d x16, f14, f17
csrrs x16, fflags, x0
c.andi x15, -10
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 52
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 1(x9)
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulhu x16, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
addw x14, x20, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x15, x17, 60
fle.s x14, f13, f13
csrrs x16, fflags, x0
li x19, 27
csrrw x20, fflags, x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x17
fmaxm.d f19, f20, f13
csrrs x17, fflags, x0
mulhsu x17, x13, x18
fence.i
divw x13, x13, x18
fmaxm.s f15, f14, f13
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rmm
csrrs x15, fflags, x0
fence.i
fminm.d f16, f17, f15
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x13, x14
fltq.d x13, f19, f19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2217696328 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x18, dpc, 9
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x16, -601
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x14
fence.i
remw x16, x18, x16
fcvt.l.s x19, f14, rtz
csrrs x19, fflags, x0
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 16(x12)
xor x16, x20, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x18
fence.i
fleq.s x17, f16, f13
csrrs x16, fflags, x0
fmul.s f19, f16, f20, rmm
csrrs x18, fflags, x0
c.slli x14, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x19, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x16, f17, f18
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
srai x13, x19, 61
fence.i
c.li x20, 5
srl x13, x15, x16
fmv.d.x f17, x19
csrrs x18, fflags, x0
froundnx.s f16, f16, rmm
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 13
c.slli x17, 28
fcvt.wu.d x15, f19, dyn
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 2
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3886504610 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
slt x14, x20, x15
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
c.nop
or x15, x20, x18
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x14, x16
c.addi x15, 28
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2533782933081722087 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1517009016630255240 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f18, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919053
c.sdsp x15, 16(sp)
fltq.d x13, f15, f15
csrrs x18, fflags, x0
li x19, 1141580424
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x16, dcsr, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.s x15, f18, dyn
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
add x18, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919050
c.swsp x14, 4(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -9
li x9, 2415919049
sb x15, 4(x9)
divuw x15, x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f15, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f18, f13, f15
csrrs x14, fflags, x0
fence.i
c.addi x19, 21
fminm.s f14, f15, f15
csrrs x14, fflags, x0
li x12, 2415919054
lbu x16, 11(x12)
divw x13, x17, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0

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