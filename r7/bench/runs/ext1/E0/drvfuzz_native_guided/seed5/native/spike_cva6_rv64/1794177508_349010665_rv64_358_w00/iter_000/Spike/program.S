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
li x13, 0x5f7803a58291c6e3
li x14, 0x6a310ba4de613efe
li x15, 0x5f54b7607a9407f5
li x16, 0x5140fbf519a996d3
li x17, 0x7297af8480902dbc
li x18, 0x5bd6cedf8e7e3019
li x19, 0x19b0d795d5024b2f
li x20, 0xccb8e3c7725158db
li x8, 0x7642ea1ee8e13aa3
fmv.d.x f13, x8
li x8, 0x4fba2de7dab9da87
fmv.d.x f14, x8
li x8, 0x6dfd2436b17999b2
fmv.d.x f15, x8
li x8, 0xc618666adb989629
fmv.d.x f16, x8
li x8, 0x353e5e2aa477d3bf
fmv.d.x f17, x8
li x8, 0x6f9dba3fb1a781ac
fmv.d.x f18, x8
li x8, 0xc70f19d89309f9ec
fmv.d.x f19, x8
li x8, 0x6e61d431ca4ebf40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe7ca97154959f282
sd x10, 0(x9)
li x10, 0x66f5f9e04225b441
sd x10, 8(x9)
li x10, 0x2f045a35f27f5ed3
sd x10, 16(x9)
li x10, 0x6e3bf0b110ad7360
sd x10, 24(x9)
li x10, 0x188381ed436d41b6
sd x10, 32(x9)
li x10, 0x84e5c09163bdf0ba
sd x10, 40(x9)
li x10, 0x9ceb00e70f12e875
sd x10, 48(x9)
li x10, 0x10814d180236e2ca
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
c.srli x15, 5
fsub.s f18, f20, f13, rmm
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
or x15, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fsgnj.s f18, f13, f20
csrrs x18, fflags, x0
fsgnjn.s f15, f14, f15
csrrs x14, fflags, x0
fmax.d f20, f18, f16
csrrs x17, fflags, x0
fsgnj.d f15, f15, f18
csrrs x16, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rne
csrrs x15, fflags, x0
li x15, 1378442315844856210
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval2, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x15, x18, -391
fence.i
c.subw x14, x13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f17, f17, f19, rdn
csrrs x13, fflags, x0
c.mv x15, x14
srlw x15, x14, x18
c.nop
fence.i
fence.i
li x11, 2415919042
flw f14, 2(x11)
csrrs x13, fflags, x0
div x20, x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x13
div x18, x18, x16
div x14, x14, x19
li x10, 2415919042
lbu x16, 4(x10)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 3(x8)
csrrs x20, fflags, x0
fminm.s f14, f15, f18
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x13, fflags, x0
fmv.x.d x14, f20
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 997
fmv.w.x f15, x14
csrrs x20, fflags, x0
flt.s x20, f13, f13
csrrs x18, fflags, x0
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x12)
c.nop
andi x16, x20, -828
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x20
li x10, 2415919063
sb x20, 9(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence o, irw
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f17, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
addw x18, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x16, 13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fence.i
fcvt.wu.s x17, f17, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.mv x14, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x14, fflags, x0
c.xor x13, x14
c.nop
c.srai x14, 13
csrrsi x13, dpc, 28
fnmadd.s f14, f14, f13, f17, dyn
csrrs x15, fflags, x0
fmaxm.d f16, f20, f15
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f19, f18, rdn
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x14
fleq.s x20, f15, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x20
fence.i
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 15(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x13, f13
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x13
csrrwi x15, mcause, 25
feq.d x17, f13, f17
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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