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
li x13, 0xa7e9246bbccf2cb2
li x14, 0xaec1bebc49ecdfc2
li x15, 0xcb337a7aa303f4e7
li x16, 0x43d8ca9000095c28
li x17, 0x6fec14cefdd09424
li x18, 0xbf12795749a0f015
li x19, 0xe38ae73a2493788b
li x20, 0x393714fcc5f4956b
li x8, 0xaca33a240d365bb6
fmv.d.x f13, x8
li x8, 0x780dd9fc8302066f
fmv.d.x f14, x8
li x8, 0x3dcaeccdd266b1bb
fmv.d.x f15, x8
li x8, 0x8b8682adce2e59
fmv.d.x f16, x8
li x8, 0xca5a29102d937d58
fmv.d.x f17, x8
li x8, 0x3e477f8fcba3217a
fmv.d.x f18, x8
li x8, 0x170b516193d28ce2
fmv.d.x f19, x8
li x8, 0x862592023639d080
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe1f1b11954b6807c
sd x10, 0(x9)
li x10, 0x795b5a4f4f4dc17e
sd x10, 8(x9)
li x10, 0x180db0b9a6110ede
sd x10, 16(x9)
li x10, 0x35800b9a791f3b56
sd x10, 24(x9)
li x10, 0x4bf5ca69e42440d7
sd x10, 32(x9)
li x10, 0x3320e36910ad328b
sd x10, 40(x9)
li x10, 0x270fccfae0c38e5c
sd x10, 48(x9)
li x10, 0x18f82148f3c53f4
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
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x13
fmv.x.d x13, f20
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x12)
li x9, 2415919072
fsw f18, 10(x9)
csrrs x19, fflags, x0
fence.i
li x20, -6300645558657521369
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval, x20
slti x18, x16, -973
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x14, x15, x18
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032
ld x15, 1(x10)
fmv.x.w x20, f15
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919059
lw x20, 13(x11)
fence.i
div x13, x13, x19
ori x17, x19, 673
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
feq.d x13, f19, f14
csrrs x18, fflags, x0
li x13, 0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, fflags, x13
fround.d f17, f19, dyn
csrrs x20, fflags, x0
c.mv x13, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 22
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x19, x13
fclass.d x20, f14
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fcvt.s.l f17, x17, dyn
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x19, x16
fcvt.s.lu f20, x19, dyn
csrrs x15, fflags, x0
fence.i
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x13
fence.i
fltq.s x17, f15, f19
csrrs x20, fflags, x0
li x19, -880450274221973666
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x19
c.srai x15, 10
fmaxm.s f18, f18, f19
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 33
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3985676485 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3260033175 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x13
c.srli x13, 19
fence or, irw
c.li x16, 8
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x18
fcvt.lu.d x13, f13, rdn
csrrs x14, fflags, x0
fltq.d x16, f18, f17
csrrs x15, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x15
fminm.d f14, f17, f14
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x16, 3
li x2, 2415919041
c.ldsp x15, 8(sp)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x12)
fcvt.s.d f20, f15, rmm
csrrs x13, fflags, x0
c.srai x15, 10
remw x20, x15, x16
c.slli x13, 25
fadd.s f14, f17, f20, rtz
csrrs x19, fflags, x0
fcvt.s.wu f15, x13, rmm
csrrs x14, fflags, x0
remw x15, x14, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x18, f19, f15
csrrs x14, fflags, x0
fnmsub.d f13, f19, f14, f18, rup
csrrs x18, fflags, x0
ori x16, x16, 846
srl x19, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f18, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x18, f15, f18
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919057
fld f17, 11(x9)
csrrs x17, fflags, x0
c.or x15, x15
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x16, x16, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919051
c.lw x15, 16(x12)
li x11, 2415919032
lbu x18, 1(x11)
c.li x14, 23
li x8, 2415919068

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