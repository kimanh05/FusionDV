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
li x13, 0x619b9796804f7301
li x14, 0xa48c5a13450614ac
li x15, 0x3c60dd8ba641ac3c
li x16, 0x3087e058f2025ae9
li x17, 0xdc9679bbeb59b57
li x18, 0xe3fecdfe5265e305
li x19, 0x85b1ca07089e2877
li x20, 0x16fde81b4f76540
li x8, 0xa974b88cfc0bd588
fmv.d.x f13, x8
li x8, 0x7cb985a8515f03e3
fmv.d.x f14, x8
li x8, 0x22a32e9848ebad42
fmv.d.x f15, x8
li x8, 0x980a966c6474c87d
fmv.d.x f16, x8
li x8, 0x36d20df6a9a4a5da
fmv.d.x f17, x8
li x8, 0xfe572cf06998e860
fmv.d.x f18, x8
li x8, 0xd9f736c953c40e46
fmv.d.x f19, x8
li x8, 0xe9f29457af3d4ec7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x32e494895278e2c4
sd x10, 0(x9)
li x10, 0x8a06f3e74243a568
sd x10, 8(x9)
li x10, 0xf36d2e628a8a6589
sd x10, 16(x9)
li x10, 0xdcdafc8b6cc18a9b
sd x10, 24(x9)
li x10, 0x1db064ac4987ed21
sd x10, 32(x9)
li x10, 0x640dbbfb202e4f2c
sd x10, 40(x9)
li x10, 0x4325abd46a8a9a9e
sd x10, 48(x9)
li x10, 0x863e190fb006d4bf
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
csrrsi x18, frm, 31
fcvt.s.d f15, f20, rne
csrrs x17, fflags, x0
slt x13, x19, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x20
subw x16, x13, x20
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x14
fcvt.d.s f18, f16
csrrs x19, fflags, x0
li x13, 4948060669922299315
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch0, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f17, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919042
fsw f16, 0(x11)
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x14
flt.d x18, f20, f18
csrrs x14, fflags, x0
c.sub x14, x15
rem x13, x13, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x16
fcvt.l.s x17, f19, rdn
csrrs x15, fflags, x0
fle.s x15, f18, f16
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x10, 2415919032
c.sd x15, 16(x10)
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x18
fence.i
fleq.d x20, f16, f16
csrrs x18, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 5(x11)
csrrs x16, fflags, x0
c.addw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 0(x8)
csrrs x15, fflags, x0
fmv.w.x f13, x18
csrrs x19, fflags, x0
li x15, -170440012164074615
csrrs x19, instret, x15
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x15, x13
mulhsu x16, x15, x13
csrrci x20, cycle, 29
fcvt.s.wu f17, x13, rup
csrrs x13, fflags, x0
c.lui x19, 0x1b
fence.i
fltq.d x14, f14, f13
csrrs x19, fflags, x0
c.xor x13, x13
fcvt.wu.d x14, f16, rne
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x19
fmin.d f18, f20, f18
csrrs x14, fflags, x0
li x8, 2415919048
fsd f20, 3(x8)
csrrs x19, fflags, x0
fsgnjn.s f14, f19, f13
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
mulhsu x15, x15, x18
fence.i
li x9, 2415919069
sb x17, 2(x9)
sltiu x19, x16, -1304
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, -15
sltu x20, x14, x20
fcvt.lu.d x18, f16, rtz
csrrs x13, fflags, x0
fsqrt.d f15, f14, dyn
csrrs x19, fflags, x0
fence.i
li x12, 2415919057
fsd f20, 6(x12)
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x11, 2415919041
sh x15, 11(x11)
fence io, ior
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x17, x20, -1969
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x17, 61
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 397792472161926594 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2244539067665616524 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x15
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x11)
li x2, 2415919047
c.sdsp x18, 8(sp)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 2(x9)
csrrs x13, fflags, x0
fcvt.wu.s x17, f15, rtz
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, dyn
csrrs x17, fflags, x0
fence.i
c.addw x13, x14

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