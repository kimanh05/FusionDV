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
li x13, 0x77d23df400ce8280
li x14, 0x99767da9ae11867a
li x15, 0xd6caf29d8a45c926
li x16, 0x757acb2ef0eef0db
li x17, 0xb66162e470177ce4
li x18, 0x62231c82e9abb035
li x19, 0x70a34b236a161b3b
li x20, 0x16c4a1c0ed35af71
li x8, 0x46754d13eb2edec8
fmv.d.x f13, x8
li x8, 0xe6cd4dbb78d4bccb
fmv.d.x f14, x8
li x8, 0xa1c96a282f0897ff
fmv.d.x f15, x8
li x8, 0x1b3239095ef2187c
fmv.d.x f16, x8
li x8, 0x35a39cc9061b35d0
fmv.d.x f17, x8
li x8, 0xbcb469a329d76ca5
fmv.d.x f18, x8
li x8, 0x4860d65feec6b676
fmv.d.x f19, x8
li x8, 0xc3fa22231b380676
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x38c7715d243f5388
sd x10, 0(x9)
li x10, 0xfd0650dafb383902
sd x10, 8(x9)
li x10, 0x7f19eb7d598406b2
sd x10, 16(x9)
li x10, 0x58022a25d42ecdb
sd x10, 24(x9)
li x10, 0x730261835f6aee8c
sd x10, 32(x9)
li x10, 0x72a79832d15253a6
sd x10, 40(x9)
li x10, 0xfbd82bbdc0e4d80e
sd x10, 48(x9)
li x10, 0x1015bcd371ef5789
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
li x8, 2415919032
sh x18, 1(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x20, x19
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x17, f20
csrrs x19, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x13, x14
mulh x18, x16, x18
fnmsub.s f13, f13, f17, f16, dyn
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 16(x9)
fcvt.s.w f16, x14, rup
csrrs x20, fflags, x0
c.xor x13, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f20, f19, f15
csrrs x17, fflags, x0
fence.i
c.or x14, x14
fence.i
fmaxm.s f20, f20, f13
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x15, x15
c.xor x14, x15
fli.s f20, 1.75
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
divw x18, x14, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x18, x13
li x11, 2415919043
sh x15, 15(x11)
c.nop
fsub.d f14, f18, f19, rmm
csrrs x18, fflags, x0
c.addiw x15, -24
li x17, -992563213994660657
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x14, mscratch, x17
fcvt.wu.d x16, f20, rdn
csrrs x14, fflags, x0
c.slli x13, 19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x16, x19
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
li x12, 2415919034
flw f16, 13(x12)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 8(x8)
remu x19, x18, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x17
fmv.x.d x15, f17
csrrs x16, fflags, x0
srai x20, x18, 28
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 8(x8)
csrrs x14, fflags, x0
li x10, 2415919062
fld f14, 3(x10)
csrrs x14, fflags, x0
c.nop
c.ebreak
sll x15, x18, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
rem x20, x19, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x15
fle.d x17, f19, f13
csrrs x15, fflags, x0
sraiw x17, x20, 5
li x2, 2415919062
c.lwsp x20, 16(sp)
fsqrt.s f20, f18, rne
csrrs x13, fflags, x0
fence.i
rem x16, x20, x18
fcvt.w.d x17, f14, dyn
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919058
c.ld x15, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2267310881159345785 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2845215500287998610 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x15, x18
divu x15, x13, x14
li x20, 2
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, frm, x20
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fminm.d f20, f20, f17
csrrs x16, fflags, x0
remw x18, x16, x14
c.srli x14, 39
fence.i
fmul.d f20, f17, f16, dyn
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x17, x14, 1255
fli.s f20, 16.0
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x16, x19, 27
c.sub x14, x14
li x11, 2415919044
ld x17, 15(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f18, x14, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f15, f13, f13
csrrs x14, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 10(x9)
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x18, x16
fdiv.d f20, f14, f18, rup
csrrs x19, fflags, x0
fmin.d f17, f15, f17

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