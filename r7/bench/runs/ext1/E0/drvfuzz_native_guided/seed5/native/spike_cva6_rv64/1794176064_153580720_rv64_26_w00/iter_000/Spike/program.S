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
li x13, 0x38c7471edf214b2a
li x14, 0x94fd4f329a11fc71
li x15, 0xe89e99fe5a5d0a2b
li x16, 0x2767fbf1730782cb
li x17, 0x57e4142dee54b4d
li x18, 0x558d60e937404ab4
li x19, 0xd1459da66455cd94
li x20, 0x21170d2f6207fa2a
li x8, 0x4499d68379181112
fmv.d.x f13, x8
li x8, 0xe05e690a9e9e60da
fmv.d.x f14, x8
li x8, 0x4d3d204ba10ca5b5
fmv.d.x f15, x8
li x8, 0x4fb9614b1868f2d1
fmv.d.x f16, x8
li x8, 0xde0171e1e9a0c7dc
fmv.d.x f17, x8
li x8, 0x86a32b2d93bc8ffe
fmv.d.x f18, x8
li x8, 0x3a22e8f37f5a0619
fmv.d.x f19, x8
li x8, 0xdf4e4a51c26099e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa22db42dcece7d94
sd x10, 0(x9)
li x10, 0xbc106c662b1f96d7
sd x10, 8(x9)
li x10, 0xb8f75ce74a2cc7ad
sd x10, 16(x9)
li x10, 0x3cac9b89c1ef43ac
sd x10, 24(x9)
li x10, 0x4c0e7974cbb64c6c
sd x10, 32(x9)
li x10, 0x92f8196900b304f6
sd x10, 40(x9)
li x10, 0x65ab0d240093ce3f
sd x10, 48(x9)
li x10, 0x9c2a453d9d6ff953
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
c.subw x15, x15
sraw x14, x16, x17
mulh x20, x15, x13
fclass.s x16, f18
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rtz
csrrs x17, fflags, x0
add x19, x13, x17
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 6(x11)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fsgnjx.s f16, f20, f17
csrrs x13, fflags, x0
remuw x19, x17, x13
sllw x13, x18, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x17, -560
fence.tso
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x18, -1633
fround.d f13, f17, dyn
csrrs x16, fflags, x0
li x12, 2415919059
fsw f18, 0(x12)
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fmv.w.x f16, x20
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x13, -1845
fli.d f17, -1.0
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x14, x19, x16
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 18
fmaxm.d f14, f16, f20
csrrs x20, fflags, x0
li x11, 2415919046
fld f13, 0(x11)
csrrs x17, fflags, x0
fence.i
c.addw x14, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919038
c.swsp x17, 12(sp)
fence.i
li x8, 2415919063
c.lw x15, 8(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f15, f17, f16, f19, rdn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 26
c.srli x14, 39
li x18, -8193696052903136912
csrrw x14, dpc, x18
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919045
c.swsp x17, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7516466452186865873 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2165452625854163647 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f15, f15, f18, f14, rup
csrrs x18, fflags, x0
fli.d f20, 0.4375
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x20
mul x20, x17, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x15, x18, x13
fltq.d x13, f16, f15
csrrs x16, fflags, x0
fnmadd.s f14, f14, f13, f15, rup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x19, fflags, x0
mulh x13, x15, x17
fmsub.s f14, f17, f15, f13, dyn
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x16, x15
csrrci x15, time, 31
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x12)
feq.s x13, f17, f17
csrrs x15, fflags, x0
lui x19, 204800
sltu x18, x16, x15
li x2, 2415919071
c.ldsp x19, 0(sp)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 55
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x14
mulhsu x19, x16, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rdn
csrrs x14, fflags, x0
divw x16, x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x15, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f16, f15, f16, rtz
csrrs x17, fflags, x0
froundnx.d f19, f16, dyn
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x14, x17
csrrci x14, mtval, 3
li x20, -6383528609428190103
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand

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