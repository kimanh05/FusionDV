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
li x13, 0xc6c200d63e20273b
li x14, 0xc27fce01e485dc29
li x15, 0x4559bad0a3468a1e
li x16, 0x9b60bc655f4df6ef
li x17, 0x89168f06f0071b21
li x18, 0x592f8565dd94dfe
li x19, 0x4ec6f0fec4bcec38
li x20, 0xbeb9e46c0a787a1f
li x8, 0x3b18b7cce5eba0b3
fmv.d.x f13, x8
li x8, 0x3ed8d9bc486c24d2
fmv.d.x f14, x8
li x8, 0x6d785546624d75ad
fmv.d.x f15, x8
li x8, 0xe6cebfe6a2dedc4b
fmv.d.x f16, x8
li x8, 0x586734a4f62f896c
fmv.d.x f17, x8
li x8, 0x4e5f22d907621356
fmv.d.x f18, x8
li x8, 0x235866eddd01542a
fmv.d.x f19, x8
li x8, 0x655815c99b25fca6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x790e1b25863fca73
sd x10, 0(x9)
li x10, 0x9593c1effafe729f
sd x10, 8(x9)
li x10, 0xfdb2951077cd9dcb
sd x10, 16(x9)
li x10, 0x46f3fa9fc9521899
sd x10, 24(x9)
li x10, 0x6449b8d823a12d4
sd x10, 32(x9)
li x10, 0xba97953d1f726d27
sd x10, 40(x9)
li x10, 0x1b1099b900cc66ad
sd x10, 48(x9)
li x10, 0xd047c8c3bbb4eeff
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
fnmadd.d f16, f17, f16, f20, rne
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x17, instret, 15
sra x20, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x13, x18, x15
fltq.d x15, f13, f16
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
fence.i
addw x16, x17, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
fdiv.s f13, f15, f17, rdn
csrrs x15, fflags, x0
feq.s x16, f18, f19
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, rdn
csrrs x17, fflags, x0
fcvt.wu.s x19, f15, rtz
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x15, x20
li x11, 2415919050
lh x18, 2(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraiw x14, x14, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919062
c.ld x13, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f14, x19, rtz
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x14, x19, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, 1449
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x20, fflags, x0
divu x16, x18, x17
divu x14, x13, x15
fmax.d f13, f19, f14
csrrs x17, fflags, x0
c.andi x15, 12
fence.i
fence.i
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
fmv.x.w x18, f18
csrrs x14, fflags, x0
c.nop
c.li x17, 29
fcvt.d.lu f14, x20, rne
csrrs x16, fflags, x0
div x18, x15, x15
mulh x15, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f20, f17, rmm
csrrs x16, fflags, x0
li x13, 22
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x13, fflags, x13
fmaxm.s f18, f19, f18
csrrs x15, fflags, x0
fence.i
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 2(x10)
csrrs x16, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x19, x15, x20
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x16
fltq.d x20, f18, f13
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f13, f16, f17
csrrs x13, fflags, x0
fence.i
c.slli x17, 12
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x18
li x11, 2415919042
sb x19, 14(x11)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x19
slliw x20, x18, 26
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x16, x18, x16
csrrci x19, cycle, 25
li x8, 2415919049
sw x17, 1(x8)
fmsub.s f16, f15, f15, f13, rdn
csrrs x17, fflags, x0
li x10, 2415919050
c.ld x13, 16(x10)
mul x13, x20, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x14, fflags, x0
c.nop
rem x15, x20, x16
fence.i
c.slli x16, 25
fcvt.s.d f20, f20, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919059
lbu x13, 15(x12)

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