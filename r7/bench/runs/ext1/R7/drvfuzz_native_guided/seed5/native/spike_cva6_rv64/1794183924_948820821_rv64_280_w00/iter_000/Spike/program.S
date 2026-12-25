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
li x13, 0xf58d1469222b672
li x14, 0xd112f0b732bbc9b7
li x15, 0x87f3aac9dc5c48c
li x16, 0xd9dd891c5df25cb1
li x17, 0x490c73c6f7efdb22
li x18, 0xaec893b577d14e6d
li x19, 0x6c48c670ceb17353
li x20, 0xdba297d34ff97fd3
li x8, 0x8cb32807497bebaf
fmv.d.x f13, x8
li x8, 0x754c975a917709a7
fmv.d.x f14, x8
li x8, 0xf931139ab2c856b7
fmv.d.x f15, x8
li x8, 0xeffdbb9a5d05d191
fmv.d.x f16, x8
li x8, 0x344d169ed333ec57
fmv.d.x f17, x8
li x8, 0xa7c8aca740aafc54
fmv.d.x f18, x8
li x8, 0x7d5d978abba6c8ad
fmv.d.x f19, x8
li x8, 0xf50a635ff8487023
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe2179d01dc53be61
sd x10, 0(x9)
li x10, 0xeb206f3981a0eb00
sd x10, 8(x9)
li x10, 0xee1d4b6df98e8a8c
sd x10, 16(x9)
li x10, 0xf4b386319df7801e
sd x10, 24(x9)
li x10, 0x61d49c932d2e4a28
sd x10, 32(x9)
li x10, 0x6b8e60867d32f3c5
sd x10, 40(x9)
li x10, 0x75faabe6699af4ca
sd x10, 48(x9)
li x10, 0xd5200b396f7aa6bf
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
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 15(x9)
csrrwi x14, mtval2, 4
xor x13, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fround.d f15, f20, dyn
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rdn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x14, x17, x14
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x15, f14, dyn
csrrs x13, fflags, x0
c.li x19, 13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2654859324 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3129194672 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
csrrwi x20, dscratch0, 27
subw x15, x20, x16
divw x19, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f20, x14, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x20, x15, 54
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 12(x11)
fence.i
li x10, 2415919065
sd x20, 1(x10)
fmadd.d f18, f19, f15, f19, rup
csrrs x19, fflags, x0
div x14, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.d x14, f16, rmm
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x19
fsgnjx.d f14, f13, f14
csrrs x19, fflags, x0
fmv.w.x f19, x19
csrrs x13, fflags, x0
mulw x15, x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
fmaxm.d f14, f16, f14
csrrs x19, fflags, x0
li x2, 2415919067
c.ldsp x13, 16(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x15, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 3(x11)
csrrs x19, fflags, x0
fence ir, rw
fence.i
sub x15, x13, x20
froundnx.d f13, f13, rtz
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x17
remu x15, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919044
c.lwsp x14, 4(sp)
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 14(x9)
csrrs x18, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 1(x8)
fltq.s x15, f14, f15
csrrs x17, fflags, x0
c.andi x15, -19
fence.i
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2572988738003654684
csrrw x20, mscratch, x19
c.sub x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f15, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x19
li x12, 2415919067
lh x15, 10(x12)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x14
li x19, 2976051411699816254
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x19
c.addi16sp sp, 16
rem x15, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f14, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x17, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, -9
fcvt.l.d x19, f13, rmm
csrrs x18, fflags, x0
fmaxm.s f17, f13, f14
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.d x13, f18, rtz
csrrs x18, fflags, x0
c.srai x13, 7
feq.d x17, f13, f18
csrrs x13, fflags, x0
feq.s x16, f14, f18
csrrs x13, fflags, x0
fmadd.d f14, f13, f19, f20, rne
csrrs x18, fflags, x0
c.addiw x19, -25
c.mv x18, x18
fence.i
c.addi x18, 30
lui x17, 974848
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srl x19, x13, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x13, fflags, x0
li x2, 2415919069
c.ldsp x15, 8(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rdn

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