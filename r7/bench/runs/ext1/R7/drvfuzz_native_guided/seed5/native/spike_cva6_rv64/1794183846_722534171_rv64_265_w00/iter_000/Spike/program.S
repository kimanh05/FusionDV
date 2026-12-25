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
li x13, 0xe3d23efe9dedd652
li x14, 0xc00a07a78c354929
li x15, 0x23a2b1b0bdb048f8
li x16, 0xda69a52947a7527d
li x17, 0xd1bd34616d3a7522
li x18, 0x6d99c779a0174104
li x19, 0x3c1f4ca9dc482150
li x20, 0x95f14e101fea9eb5
li x8, 0x78d3782a58b72d18
fmv.d.x f13, x8
li x8, 0x611941f42d3b663a
fmv.d.x f14, x8
li x8, 0x33dc58f55603f8df
fmv.d.x f15, x8
li x8, 0x3cded748492adc12
fmv.d.x f16, x8
li x8, 0xcc0e756a8e071fe3
fmv.d.x f17, x8
li x8, 0x26d09adfffa1af3
fmv.d.x f18, x8
li x8, 0x8ae595dce16244c9
fmv.d.x f19, x8
li x8, 0x84e1350437ce534e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x666654fdc7795a27
sd x10, 0(x9)
li x10, 0xa8f3fef1174fe470
sd x10, 8(x9)
li x10, 0xe61589827553626e
sd x10, 16(x9)
li x10, 0x1a1786614ae55f12
sd x10, 24(x9)
li x10, 0x9114f4572716b954
sd x10, 32(x9)
li x10, 0xa7f890bf3fe3890b
sd x10, 40(x9)
li x10, 0x632d932955100921
sd x10, 48(x9)
li x10, 0xd74d9e0f144071e8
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
fence.i
div x13, x17, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x15, 13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f13, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x9)
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x14, fflags, x0
fmv.x.d x18, f17
csrrs x19, fflags, x0
csrrsi x13, dscratch0, 11
fltq.d x18, f19, f18
csrrs x15, fflags, x0
fcvt.lu.d x17, f15, dyn
csrrs x17, fflags, x0
slliw x15, x15, 0
fcvt.lu.d x17, f19, rtz
csrrs x13, fflags, x0
fcvt.lu.s x15, f15, rup
csrrs x18, fflags, x0
divuw x18, x20, x16
c.srli x15, 48
fence.i
c.srli x13, 4
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x16, 59
andi x17, x17, -555
li x11, 2415919037
c.lw x13, 16(x11)
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
c.ebreak
srl x20, x15, x16
fmaxm.s f17, f20, f14
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x14, x13
fsgnjx.d f14, f16, f13
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x18, 49
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x16
li x9, 2415919071
lbu x15, 5(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x15
sraiw x17, x17, 23
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x19, x18
li x12, 2415919036
lbu x14, 12(x12)
remw x15, x14, x20
fmaxm.d f13, f13, f15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x13, 41
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x18
li x12, 2415919043
c.ld x13, 16(x12)
li x10, 2415919061
fsd f14, 3(x10)
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x13, f19, f16
csrrs x17, fflags, x0
sltiu x13, x15, 150
li x2, 2415919033
c.swsp x14, 0(sp)
fcvt.s.l f20, x14, dyn
csrrs x19, fflags, x0
li x20, 4510744523548084130
csrrw x17, time, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 6(x10)
fnmsub.s f16, f17, f15, f20, rmm
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 4
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 32
slli x15, x16, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f20, f19, f13, dyn
csrrs x16, fflags, x0
li x12, 2415919069
sh x15, 9(x12)
li x8, 2415919065
c.ld x14, 16(x8)
mulhsu x20, x13, x19
fmaxm.d f14, f19, f19
csrrs x20, fflags, x0
fsgnjx.d f20, f17, f14
csrrs x20, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
feq.d x18, f19, f19
csrrs x19, fflags, x0
c.lui x15, 0x2
fmadd.d f15, f20, f15, f14, rmm
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 58
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 10(x9)
csrrs x14, fflags, x0
fnmadd.s f14, f14, f19, f19, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x17, x19
remuw x17, x17, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
fminm.s f19, f16, f13
csrrs x16, fflags, x0
fcvt.l.s x17, f18, dyn
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xor x14, x16, x13
fnmadd.s f19, f20, f15, f17, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x16, x16
li x19, 6687267814732941660
csrrs x20, dpc, x19
fcvt.d.w f17, x18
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