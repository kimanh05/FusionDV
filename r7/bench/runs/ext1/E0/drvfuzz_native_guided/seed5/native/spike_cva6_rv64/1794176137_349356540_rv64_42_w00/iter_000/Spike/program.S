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
li x13, 0x9f5e8b030dbc6496
li x14, 0x3fc8720bc0d6fa3b
li x15, 0xe0426ffe3492dbe9
li x16, 0xaadb322ab00c1689
li x17, 0xc73fbe6e8ebfcdbe
li x18, 0xa586c6b392f133f8
li x19, 0x5bac6cfd6b7b982
li x20, 0xd669ff0979b249ce
li x8, 0x2ca9b67f2868554c
fmv.d.x f13, x8
li x8, 0x9636c5463964cb27
fmv.d.x f14, x8
li x8, 0x4e56c61e979a2cf0
fmv.d.x f15, x8
li x8, 0x1e80dc6debef6fbd
fmv.d.x f16, x8
li x8, 0x2333e15299c51f77
fmv.d.x f17, x8
li x8, 0xf315eb4e242c13d4
fmv.d.x f18, x8
li x8, 0xbbba4ba0689d4f53
fmv.d.x f19, x8
li x8, 0xda67bf0a9d418917
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5480d63c85174c4c
sd x10, 0(x9)
li x10, 0xa0e6c0e40afa451a
sd x10, 8(x9)
li x10, 0xb2dc776db945196e
sd x10, 16(x9)
li x10, 0x24907c21f06d51be
sd x10, 24(x9)
li x10, 0x665da21a66c96a0a
sd x10, 32(x9)
li x10, 0xc72e69211f7a4a9f
sd x10, 40(x9)
li x10, 0x98dd831e71d0596b
sd x10, 48(x9)
li x10, 0x4a44779a0a88a41d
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
li x13, -73746040085066313
csrrw x17, mtval, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f14, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f15, f17, f20
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x18, fflags, x0
fround.d f14, f17, dyn
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x20, x16, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x15, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x14
fminm.d f15, f20, f13
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x14
c.or x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x14, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x19
fcvt.d.w f17, x16
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 5
li x12, 2415919038
lhu x14, 6(x12)
c.andi x13, -28
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x20, x13, 1275
fminm.s f17, f20, f18
csrrs x16, fflags, x0
fnmadd.d f14, f18, f15, f15, dyn
csrrs x17, fflags, x0
fsgnjn.d f13, f17, f18
csrrs x16, fflags, x0
fcvt.d.lu f13, x16, rdn
csrrs x13, fflags, x0
sltu x20, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fence.i
fmadd.d f19, f14, f18, f16, rmm
csrrs x14, fflags, x0
mulhsu x18, x15, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x13, x20, x13
fltq.d x14, f18, f19
csrrs x15, fflags, x0
remw x19, x15, x19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x10)
sltu x15, x18, x17
lui x13, 475136
fence.i
fnmadd.s f19, f14, f14, f20, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x14
fli.d f13, 0x1.0p-4
csrrs x16, fflags, x0
lui x17, 667648
fmsub.d f16, f13, f16, f15, dyn
csrrs x20, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 0(sp)
fsgnjn.d f16, f14, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.d x15, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f13, f14, f18
csrrs x18, fflags, x0
slli x17, x16, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divu x17, x18, x14
fclass.s x14, f18
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x13, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
c.li x13, 0
li x12, 2415919066
c.lw x13, 4(x12)
c.subw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fnmsub.s f16, f17, f18, f18, rup
csrrs x13, fflags, x0
fsgnjx.d f16, f19, f18
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
div x13, x14, x15
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f13, f15, f16, dyn
csrrs x14, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fence.i
c.lui x15, 0xfffe6
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 6
li x10, 2415919039
lh x14, 15(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0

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