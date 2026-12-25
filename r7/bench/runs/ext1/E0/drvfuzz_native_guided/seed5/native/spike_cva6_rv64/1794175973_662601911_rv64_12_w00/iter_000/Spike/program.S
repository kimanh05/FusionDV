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
li x13, 0xfa56aa6ae1d534de
li x14, 0x85c757147c01e9c0
li x15, 0x90b6614d568c9422
li x16, 0xf2a840889d6e5cfc
li x17, 0x9f7f1e7250702b04
li x18, 0xd4f9e019c6117031
li x19, 0x555311b2f10ad64f
li x20, 0x303df622fd07ba44
li x8, 0xe02f3dc6f4beae74
fmv.d.x f13, x8
li x8, 0x7dfe7843a9eaea1d
fmv.d.x f14, x8
li x8, 0x6abf2c5bf5461c2b
fmv.d.x f15, x8
li x8, 0xac540edd90dd23c2
fmv.d.x f16, x8
li x8, 0xc0439e9582fc3160
fmv.d.x f17, x8
li x8, 0x984d3c606b12db3
fmv.d.x f18, x8
li x8, 0xac3cb8607362487c
fmv.d.x f19, x8
li x8, 0x65ff643fc2136427
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9ca9445fbb5f9eec
sd x10, 0(x9)
li x10, 0x9bf9ba1b61726757
sd x10, 8(x9)
li x10, 0xaa4a97d9332fbb19
sd x10, 16(x9)
li x10, 0x7fdbc4180b696c37
sd x10, 24(x9)
li x10, 0xf1cbc629dfc707d1
sd x10, 32(x9)
li x10, 0x3ac64db0481f379a
sd x10, 40(x9)
li x10, 0x3ab6f6e2f4e7f6b3
sd x10, 48(x9)
li x10, 0x464b9c4f3d5d6bdc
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
fsgnjn.s f20, f17, f13
csrrs x14, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 0(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f13, f19, f20, f14, rtz
csrrs x15, fflags, x0
c.srli x15, 48
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x18, x13, x19
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 14(x9)
fle.d x13, f13, f18
csrrs x18, fflags, x0
fdiv.s f18, f20, f17, dyn
csrrs x16, fflags, x0
c.or x13, x13
mulh x14, x16, x13
fsub.s f14, f13, f16, rdn
csrrs x16, fflags, x0
sraiw x14, x17, 6
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919035
flw f16, 1(x8)
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x17
li x8, 2415919040
c.ld x14, 16(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x9, 2415919060
sb x16, 12(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x14
fence.i
remuw x15, x14, x14
mulhu x19, x17, x20
csrrci x15, time, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
srliw x16, x13, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x15, x19, x16
fmul.d f16, f16, f19, rup
csrrs x20, fflags, x0
fence.i
fence.i
sraw x15, x15, x14
c.srli x15, 11
li x2, 2415919041
c.ldsp x19, 0(sp)
fltq.s x18, f16, f15
csrrs x15, fflags, x0
c.srli x13, 11
li x8, 2415919045
sd x14, 4(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x13, x17
fminm.d f13, f20, f14
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x19, x20
fence.i
sraiw x20, x18, 28
fsgnjn.s f19, f17, f19
csrrs x17, fflags, x0
li x2, 2415919048
c.lwsp x15, 0(sp)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x13, f17, f20
csrrs x14, fflags, x0
li x9, 2415919042
fld f20, 10(x9)
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x20
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 15(x8)
csrrs x19, fflags, x0
remw x14, x19, x14
fsgnjx.d f19, f20, f20
csrrs x20, fflags, x0
fence.i
fmadd.d f18, f18, f15, f19, dyn
csrrs x20, fflags, x0
li x8, 2415919062
c.sw x14, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f20, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x20, 10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x20, f17, f17
csrrs x14, fflags, x0
c.ebreak
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 24
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fcvt.w.s x17, f15, rne
csrrs x16, fflags, x0
fsgnj.s f17, f16, f17
csrrs x15, fflags, x0
csrrsi x19, time, 19
c.srai x13, 36
fclass.d x19, f14
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x14
mulhsu x18, x17, x19
fence.i
mul x15, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
fdiv.d f14, f20, f17, dyn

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