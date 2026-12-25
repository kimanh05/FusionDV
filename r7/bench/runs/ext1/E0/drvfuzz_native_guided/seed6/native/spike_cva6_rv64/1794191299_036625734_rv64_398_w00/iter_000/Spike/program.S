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
li x13, 0xaac81611c917b9ee
li x14, 0x4e3964281861e7cf
li x15, 0xe316250c902d987c
li x16, 0x872e0e1e98d0e1d2
li x17, 0xb2a3208b1799f0d9
li x18, 0x77a2e3e6883cbacc
li x19, 0x9293d8e4438ef336
li x20, 0xc88041aea62d95ce
li x8, 0xa80fd32e0c598c76
fmv.d.x f13, x8
li x8, 0xf09ac4378577fabb
fmv.d.x f14, x8
li x8, 0x643ac9c58fe6a140
fmv.d.x f15, x8
li x8, 0x28ed1c51dd38d481
fmv.d.x f16, x8
li x8, 0x21406f481ae81492
fmv.d.x f17, x8
li x8, 0x8e63a875357a4dc9
fmv.d.x f18, x8
li x8, 0x96d42ac29f0043aa
fmv.d.x f19, x8
li x8, 0x6616b66738bae62f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xabbeda8079e98bba
sd x10, 0(x9)
li x10, 0xa4c2a03f81500d2
sd x10, 8(x9)
li x10, 0x16564b7c54914b67
sd x10, 16(x9)
li x10, 0x7ad90d284ce4e6b0
sd x10, 24(x9)
li x10, 0x9e066d640f4643f3
sd x10, 32(x9)
li x10, 0xd5a798d43874ab30
sd x10, 40(x9)
li x10, 0xf90f3adf6eb594ca
sd x10, 48(x9)
li x10, 0xcfb1b835ae1337dd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
c.addiw x16, 26
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
add x15, x18, x14
fence.i
flt.s x16, f17, f19
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x15, x15
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x14
lui x15, 622592
fence.i
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x13, 13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919070
c.lwsp x13, 0(sp)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x10)
fadd.d f19, f16, f20, rne
csrrs x17, fflags, x0
fleq.d x20, f16, f15
csrrs x13, fflags, x0
remw x16, x20, x14
csrrci x14, fflags, 15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919051
sb x14, 3(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x18, x13
fence.tso
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.s f19, f17, rtz
csrrs x16, fflags, x0
fcvt.d.l f18, x14, rup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x13
c.subw x15, x14
csrrsi x14, dscratch1, 11
fcvt.l.d x14, f14, rtz
csrrs x19, fflags, x0
fsqrt.d f16, f17, dyn
csrrs x20, fflags, x0
flt.d x16, f14, f19
csrrs x20, fflags, x0
mulw x14, x13, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divw x13, x14, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
sub x18, x14, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4668580832516532608 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -7412304418170943270 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -7469030681450851966
csrrw x16, time, x16
c.andi x14, -13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f19, f18, f20, f18, dyn
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x17, x20
c.slli x19, 24
mul x17, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, -26
divuw x14, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 31
fleq.d x19, f17, f18
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f20, f13, f14, f17, rtz
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x18
c.lui x13, 0xfffe9
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x19, fflags, x0
c.xor x14, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 121264701 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3210479838 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f19, f18, f19
csrrs x14, fflags, x0
li x18, 1124704400
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x20, dcsr, x18
remuw x18, x15, x15
fcvt.s.l f15, x19, rup
csrrs x16, fflags, x0
fltq.s x14, f14, f13
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x14
rem x19, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
c.srli x13, 8
fsgnjx.d f19, f15, f13
csrrs x20, fflags, x0
li x9, 2415919038
lbu x18, 8(x9)
fsqrt.s f19, f13, dyn
csrrs x13, fflags, x0
srai x15, x16, 44
fcvt.d.wu f15, x13
csrrs x19, fflags, x0
fsgnjn.s f13, f19, f15
csrrs x18, fflags, x0
csrrwi x13, fflags, 17
slli x15, x14, 51
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0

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