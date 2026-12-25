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
li x13, 0xebd2eb7a9a42abd2
li x14, 0x99e43878801ea5f4
li x15, 0xc45108f126fe09e2
li x16, 0xa7d1003c79af79cf
li x17, 0xff89fccc4e981c0f
li x18, 0xb6566c1aa4d2826
li x19, 0xd9ef36ba64f971fa
li x20, 0xb1a4334284ba004f
li x8, 0x29313388a064fb17
fmv.d.x f13, x8
li x8, 0x9c0fe8af12b2711f
fmv.d.x f14, x8
li x8, 0x4da5c76a64ea0a14
fmv.d.x f15, x8
li x8, 0x857acf5492bd2a42
fmv.d.x f16, x8
li x8, 0x973105189b0efb6b
fmv.d.x f17, x8
li x8, 0x4ea8e7b6d4406e8b
fmv.d.x f18, x8
li x8, 0x7d34f97422aad888
fmv.d.x f19, x8
li x8, 0x9fe2b8a67c14d985
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d620d0e28f5a441
sd x10, 0(x9)
li x10, 0xee5780b1639907a4
sd x10, 8(x9)
li x10, 0x1d169cf2ac6e3b3e
sd x10, 16(x9)
li x10, 0x65b697886c6d82a2
sd x10, 24(x9)
li x10, 0x928a850c84d71f91
sd x10, 32(x9)
li x10, 0xd3d0c02e3d3e464a
sd x10, 40(x9)
li x10, 0xd394a0b2120221ca
sd x10, 48(x9)
li x10, 0xc156cc916e2bf42d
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x15, f19, rne
csrrs x14, fflags, x0
fence.i
li x16, 1
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x17, frm, x16
mulh x14, x14, x15
fli.d f16, 0.5
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x17, x18, x17
fence.i
fcvt.lu.d x15, f14, rdn
csrrs x18, fflags, x0
srliw x15, x20, 8
div x13, x14, x17
fminm.d f17, f13, f20
csrrs x14, fflags, x0
fle.s x19, f17, f19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x15, x18, 431
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, dyn
csrrs x13, fflags, x0
fcvtmod.w.d x14, f20, rtz
csrrs x19, fflags, x0
fltq.d x18, f13, f16
csrrs x16, fflags, x0
divw x20, x16, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
fence ior, ior
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f16, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -17
mul x17, x18, x17
fcvt.l.s x14, f16, rne
csrrs x15, fflags, x0
sll x14, x13, x13
fsqrt.d f16, f16, rne
csrrs x18, fflags, x0
c.addi x13, 1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x15, x20
csrrsi x20, dcsr, 19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x16, x13
fsgnj.s f16, f17, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x14, x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.mv x17, x14
c.li x14, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x18
c.ebreak
fmv.w.x f19, x20
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x19, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x19, 40
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x17
li x10, 2415919071
sw x14, 15(x10)
fcvt.s.l f20, x13, rup
csrrs x13, fflags, x0
divuw x17, x20, x14
c.li x19, -32
srl x20, x19, x20
fsgnj.s f14, f20, f20
csrrs x17, fflags, x0
fence.i
fmul.s f20, f19, f19, rtz
csrrs x13, fflags, x0
c.ebreak
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
fence.i
fclass.d x15, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f14, f17, f17
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fmin.d f19, f19, f13
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x16, x14
fleq.d x17, f15, f20
csrrs x16, fflags, x0
fcvt.w.d x15, f15, dyn
csrrs x20, fflags, x0
li x9, 2415919059
lb x15, 2(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x15, x20, x13
li x2, 2415919069
c.lwsp x16, 0(sp)
fli.s f15, 0x1.0p-16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x20, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919072
c.swsp x13, 12(sp)
c.srai x15, 47
li x9, 2415919047
sh x18, 9(x9)
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 547
fence.i
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919040
c.sdsp x19, 0(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x15, x13, x17
fcvt.wu.d x13, f13, rne
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, dyn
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