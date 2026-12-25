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
li x13, 0x45adb0cd7fc1128a
li x14, 0x689afd057894daeb
li x15, 0x246960aa217d3940
li x16, 0x464699b1ad3b79a2
li x17, 0x3b760df06631ff0e
li x18, 0x369d308032b94cc3
li x19, 0x7779aea40d4dda41
li x20, 0xe683e068f0ff47f2
li x8, 0x7ecae38357fcccc2
fmv.d.x f13, x8
li x8, 0x16626b420576511e
fmv.d.x f14, x8
li x8, 0x180d4cd8cce16c7d
fmv.d.x f15, x8
li x8, 0x85fbea68a04a15a
fmv.d.x f16, x8
li x8, 0xca989c60afb0bafc
fmv.d.x f17, x8
li x8, 0x93738dfd2bc3a626
fmv.d.x f18, x8
li x8, 0x42e23f20d204b407
fmv.d.x f19, x8
li x8, 0x541d181be8e05eae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x70737556212ac764
sd x10, 0(x9)
li x10, 0x9775dfcd2ea226e6
sd x10, 8(x9)
li x10, 0xefccf170b22bf196
sd x10, 16(x9)
li x10, 0xc8204eecacb1a47d
sd x10, 24(x9)
li x10, 0xcbef13b6cc2dcb63
sd x10, 32(x9)
li x10, 0x7d1e91690b7f35d7
sd x10, 40(x9)
li x10, 0x2ce80d1676dbb43f
sd x10, 48(x9)
li x10, 0xa8b024e4ddf14b39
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
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.slli x17, 32
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x15, x18, 44
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x20, 1985
flt.s x15, f18, f13
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x18
fmadd.s f17, f15, f16, f13, rdn
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x18, fflags, x0
fle.d x18, f13, f17
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 6(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -20
fmaxm.s f15, f17, f18
csrrs x20, fflags, x0
fmax.d f19, f14, f16
csrrs x18, fflags, x0
divu x19, x18, x19
froundnx.s f13, f19, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f13, f13, rne
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x19
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 7(x12)
csrrs x20, fflags, x0
fmaxm.s f13, f14, f20
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x19, x14, 31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x20
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, -8
fmax.d f19, f17, f16
csrrs x19, fflags, x0
li x8, 2415919051
c.ld x13, 8(x8)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 4(x12)
csrrs x17, fflags, x0
remu x19, x20, x17
mulw x16, x20, x15
fmadd.d f19, f14, f17, f13, rtz
csrrs x17, fflags, x0
li x2, 2415919057
c.sdsp x13, 0(sp)
froundnx.s f20, f19, rdn
csrrs x13, fflags, x0
fltq.d x19, f18, f20
csrrs x17, fflags, x0
fadd.d f17, f20, f15, rtz
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f16, f18, dyn
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x20, x15
c.slli x20, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x14, dpc, 27
fsgnjn.d f20, f17, f18
csrrs x20, fflags, x0
fsgnjx.s f18, f16, f16
csrrs x18, fflags, x0
fmaxm.s f19, f19, f17
csrrs x13, fflags, x0
fence.tso
flt.d x18, f13, f18
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x17, f16, f16
csrrs x18, fflags, x0
mulh x18, x19, x17
c.addiw x14, -18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x20
sll x14, x18, x19
fmax.s f18, f13, f13
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x19, x17, x18
c.andi x14, 15
c.and x14, x15
li x8, 2415919065
c.lw x14, 8(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x19, x18
fence.i
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x17
fence.i
fence.i
li x9, 2415919062
sh x14, 5(x9)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 16(x11)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x19, x20, -1954
mul x13, x16, x15
li x13, 16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, fflags, x13
li x12, 2415919060
c.lw x14, 0(x12)
fence.i
li x11, 2415919048
fld f14, 10(x11)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x13
fmv.x.w x20, f14
csrrs x18, fflags, x0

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