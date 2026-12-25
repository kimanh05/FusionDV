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
li x13, 0xb4a5d95c19c357f0
li x14, 0x251f0cbac6fbf17b
li x15, 0x9e12540dc77d4398
li x16, 0xfd9462d7b8946005
li x17, 0x94f49097ce37c23d
li x18, 0x3a2bc46999817a2f
li x19, 0x305eaec61d325ca7
li x20, 0x2039a4c44e7aa0d2
li x8, 0xbad62b0b48ae4a17
fmv.d.x f13, x8
li x8, 0x60f8361cf7fcaa3e
fmv.d.x f14, x8
li x8, 0xc6317e771a839e70
fmv.d.x f15, x8
li x8, 0x82f47698ed3d0e17
fmv.d.x f16, x8
li x8, 0xa74891b09c772453
fmv.d.x f17, x8
li x8, 0xc1e6eb537001fea8
fmv.d.x f18, x8
li x8, 0xd662cf55cc8c25e9
fmv.d.x f19, x8
li x8, 0x39056b01b0c6c2ba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe02952841e6fa39
sd x10, 0(x9)
li x10, 0xd046b0b991d3a701
sd x10, 8(x9)
li x10, 0x4a5755c20d2994bf
sd x10, 16(x9)
li x10, 0xb502cf4c6a436b93
sd x10, 24(x9)
li x10, 0x754f98b61d0a4f57
sd x10, 32(x9)
li x10, 0x3f1bed9e096c4d94
sd x10, 40(x9)
li x10, 0xdb0b881853e31bba
sd x10, 48(x9)
li x10, 0xfe6d9f10b69cfcef
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fnmsub.d f20, f17, f16, f17, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x15, x14, x13
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x17
fltq.d x20, f20, f15
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x16, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
div x14, x15, x17
fnmadd.s f20, f16, f13, f16, rmm
csrrs x15, fflags, x0
c.andi x15, -15
csrrsi x18, frm, 9
li x8, 2415919052
sw x20, 4(x8)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919051
lh x16, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919032
c.lwsp x18, 0(sp)
fcvt.s.w f18, x15, rdn
csrrs x19, fflags, x0
divuw x20, x17, x14
fadd.s f17, f20, f20, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x16
froundnx.s f15, f14, rtz
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x20, x15, x20
fence.i
c.lui x13, 0xfffe5
fmadd.s f13, f15, f19, f15, rdn
csrrs x13, fflags, x0
li x8, 2415919035
lhu x15, 7(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence iw, or
fence.i
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x18
fminm.d f20, f14, f20
csrrs x14, fflags, x0
c.and x14, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x18, x15
remw x20, x13, x17
fcvt.w.s x17, f16, dyn
csrrs x17, fflags, x0
fle.s x17, f20, f14
csrrs x15, fflags, x0
fmv.d.x f15, x18
csrrs x18, fflags, x0
li x9, 2415919045
flw f17, 0(x9)
csrrs x18, fflags, x0
divuw x17, x20, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rmm
csrrs x15, fflags, x0
fsgnjx.s f18, f18, f18
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 5(x10)
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rdn
csrrs x18, fflags, x0
li x20, 21
csrrs x15, fflags, x20
c.addi16sp sp, 16
sraiw x16, x16, 19
fence.i
fmin.d f17, f19, f13
csrrs x14, fflags, x0
fmax.s f18, f20, f14
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919058
lwu x18, 13(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rne
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2350734567 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4056154348 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
srai x18, x14, 9
fmadd.s f13, f18, f16, f17, dyn
csrrs x16, fflags, x0
divu x15, x17, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 2(x10)
flt.d x19, f17, f15
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x17
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -77116080057887080 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3262848778415783501 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.d x16, f19, f20
csrrs x17, fflags, x0
fcvt.d.wu f19, x16
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
c.li x13, 12
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
ori x19, x19, 875
csrrwi x18, dpc, 8
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
fence.i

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