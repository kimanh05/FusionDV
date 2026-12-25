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
li x13, 0xafb1843a9019e6ba
li x14, 0x36f36de265ae38db
li x15, 0xe706f9f7d6be4fde
li x16, 0x3e29c6014f8d7178
li x17, 0xc9942cbec94c3cc1
li x18, 0xb79a83126a2ca0a4
li x19, 0x4de306c9a4cad74e
li x20, 0xd33c095465d6ec19
li x8, 0xd923ad6c2ef168e0
fmv.d.x f13, x8
li x8, 0x96aacdcf371f4e0a
fmv.d.x f14, x8
li x8, 0x6eca64cff9f8313b
fmv.d.x f15, x8
li x8, 0x576e8448dab7a235
fmv.d.x f16, x8
li x8, 0x4c36c5916e7a8496
fmv.d.x f17, x8
li x8, 0x493ffd64f4b0eaaa
fmv.d.x f18, x8
li x8, 0x87ca79bebd699701
fmv.d.x f19, x8
li x8, 0x5c728ee4d33a9927
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf1ec8e22060a88e0
sd x10, 0(x9)
li x10, 0x955440cc86e54adf
sd x10, 8(x9)
li x10, 0xc60c2c9a6f917029
sd x10, 16(x9)
li x10, 0xb28223f6e40aa365
sd x10, 24(x9)
li x10, 0xb638ee9ba539b2d1
sd x10, 32(x9)
li x10, 0x3975ac700a37efb1
sd x10, 40(x9)
li x10, 0x9e012d9fc42f1bf4
sd x10, 48(x9)
li x10, 0x9267d37b159ba8a2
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
fsgnj.s f19, f18, f16
csrrs x16, fflags, x0
flt.d x13, f17, f20
csrrs x17, fflags, x0
fclass.s x18, f19
csrrs x18, fflags, x0
fmv.d.x f16, x19
csrrs x14, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x17
fsqrt.d f17, f14, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x18, mcause, 3
li x18, 105
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x18
fmaxm.d f20, f14, f16
csrrs x16, fflags, x0
li x8, 2415919062
c.ld x15, 8(x8)
fle.d x14, f20, f14
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
c.nop
fcvt.w.d x17, f19, rup
csrrs x19, fflags, x0
csrrci x18, dpc, 15
fence.i
li x10, 2415919059
lw x13, 10(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
addw x20, x17, x16
mulw x14, x13, x15
li x9, 2415919038
lwu x18, 6(x9)
fle.s x18, f18, f16
csrrs x19, fflags, x0
c.xor x14, x14
xori x14, x14, -1995
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f18, x18, rup
csrrs x19, fflags, x0
fmax.s f19, f14, f17
csrrs x19, fflags, x0
fence.i
fdiv.d f17, f16, f17, rmm
csrrs x16, fflags, x0
c.mv x15, x20
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
li x12, 2415919068
lb x20, 3(x12)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 14(x11)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x9)
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 54
fsub.d f16, f15, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919065
c.ldsp x18, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033
c.sd x13, 8(x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x17
fsgnjn.d f16, f14, f14
csrrs x16, fflags, x0
fround.s f14, f14, rup
csrrs x16, fflags, x0
fcvtmod.w.d x13, f19, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 0(x8)
csrrs x20, fflags, x0
li x2, 2415919063
c.ldsp x14, 8(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x19
andi x20, x14, -1191
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1299304845 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1532243509 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x14, f17, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.wu f16, x19
csrrs x18, fflags, x0
fmax.s f14, f14, f19
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 658
li x11, 2415919070
fsw f17, 8(x11)
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 58
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x15
li x8, 2415919071
sw x18, 16(x8)
fence.i
fcvt.l.d x17, f17, rtz
csrrs x18, fflags, x0
csrrci x16, time, 15
divu x14, x18, x17
fence.i
divw x18, x17, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli x13, x13, 42
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, 18
c.addiw x20, 30
ori x13, x14, 889
fltq.s x13, f14, f15
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, -1335
li x12, 2415919033
c.sd x13, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 50
csrrc x20, fcsr, x20
li x9, 2415919036
lhu x16, 1(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x14, x17
fsgnjn.d f14, f20, f20
csrrs x20, fflags, x0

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