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
li x13, 0xedb790efb9d047ce
li x14, 0x4079118dc3149a8e
li x15, 0x9453aa551afd9f0d
li x16, 0x6be2551693935a8e
li x17, 0xd4fdb57fcfbb8025
li x18, 0xee9cd714dff6cf4d
li x19, 0x4a27208922e88ffa
li x20, 0x4f0aadc65a04573e
li x8, 0x7338d5a51a325c86
fmv.d.x f13, x8
li x8, 0xde6bf159b2ac5863
fmv.d.x f14, x8
li x8, 0xe8458fb582667d39
fmv.d.x f15, x8
li x8, 0x374d586a6634b48c
fmv.d.x f16, x8
li x8, 0x366eaa29a5598582
fmv.d.x f17, x8
li x8, 0xc8d6d58e998e38ab
fmv.d.x f18, x8
li x8, 0x822d11bec1823494
fmv.d.x f19, x8
li x8, 0x6778c7f0155e2c58
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe6994fd77f13b14b
sd x10, 0(x9)
li x10, 0x244ccec8e6ab5ec6
sd x10, 8(x9)
li x10, 0x3eb76052a0e712b0
sd x10, 16(x9)
li x10, 0xbca8c1ed34cd4cc7
sd x10, 24(x9)
li x10, 0xfe0ca9b5b2293c75
sd x10, 32(x9)
li x10, 0x5798927f35c521ce
sd x10, 40(x9)
li x10, 0x4a1c24df9d2b0cd1
sd x10, 48(x9)
li x10, 0xf2f011aa363625fd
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
fnmadd.d f15, f17, f19, f14, rdn
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
mulhu x18, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 5821589496662971897
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x16, mscratch, x17
c.add x14, x14
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x8)
mulw x13, x18, x17
slli x20, x17, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f15, f15, f18, f14, dyn
csrrs x17, fflags, x0
fmul.s f20, f16, f17, dyn
csrrs x13, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.d f17, f17, f17, rdn
csrrs x15, fflags, x0
c.addw x14, x13
fltq.s x15, f16, f16
csrrs x16, fflags, x0
fsqrt.s f15, f20, rtz
csrrs x18, fflags, x0
fnmadd.d f18, f19, f15, f13, dyn
csrrs x16, fflags, x0
fsgnj.s f19, f18, f14
csrrs x18, fflags, x0
li x18, 18
csrrs x14, fcsr, x18
fcvt.l.s x13, f14, dyn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x14, x15
fcvt.s.d f19, f18, rup
csrrs x16, fflags, x0
add x15, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f20, f18, dyn
csrrs x15, fflags, x0
c.li x18, 27
c.li x20, 28
fmin.s f15, f17, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919064
sb x20, 0(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fsgnjn.s f20, f14, f13
csrrs x19, fflags, x0
addi x18, x20, -1842
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x17, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x14
fle.d x19, f15, f18
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x18, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919056
c.sd x13, 0(x12)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x20, x20
fence.i
fence.i
li x10, 2415919071
ld x15, 1(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f18, f13, f15, dyn
csrrs x17, fflags, x0
c.nop
fnmsub.s f17, f15, f13, f18, rup
csrrs x15, fflags, x0
fsgnjx.d f16, f17, f15
csrrs x18, fflags, x0
sll x14, x14, x18
remw x19, x15, x17
mulhu x18, x14, x13
sltu x15, x18, x14
mulhu x17, x15, x19
flt.d x18, f19, f18
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x19
divu x17, x19, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 1
fence.i
fence.i
fli.d f16, 4.0
csrrs x13, fflags, x0
csrrwi x16, mtval, 28
fround.s f20, f18, dyn
csrrs x18, fflags, x0
fnmadd.s f17, f18, f20, f13, dyn
csrrs x14, fflags, x0
csrrci x14, mscratch, 30
fmax.s f16, f20, f18
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x19, -1321
fnmsub.s f20, f18, f19, f14, rdn
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x15
mulh x15, x16, x13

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