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
li x13, 0x6d2b7f07113cbd67
li x14, 0xa87a083b012a2cb
li x15, 0x2f5434b1a2f57bab
li x16, 0x35c14b74cb744bc5
li x17, 0x69091b8dd832ecb5
li x18, 0x4bcbbadf6b7324ec
li x19, 0xb0627e5dd8bafa31
li x20, 0x59218a24cdb41879
li x8, 0x5f0cbf9df9886bff
fmv.d.x f13, x8
li x8, 0x9b136d1df389acf1
fmv.d.x f14, x8
li x8, 0xc078eb0089fd2232
fmv.d.x f15, x8
li x8, 0x9a8f73e2b7a3ec41
fmv.d.x f16, x8
li x8, 0x27a1acd8ffd47d08
fmv.d.x f17, x8
li x8, 0x194a79aa4f415cbb
fmv.d.x f18, x8
li x8, 0xdb5bb0eb7f27d088
fmv.d.x f19, x8
li x8, 0x69abc0bd27695f45
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef98ba42a21e70cf
sd x10, 0(x9)
li x10, 0xa0ac6d9fc08e6d0c
sd x10, 8(x9)
li x10, 0x6f2466162eb6a47
sd x10, 16(x9)
li x10, 0x8a5c796376b8cc8a
sd x10, 24(x9)
li x10, 0xb7a2b2a85111cc30
sd x10, 32(x9)
li x10, 0xbfe3a761e2923f5c
sd x10, 40(x9)
li x10, 0x4699878540df70c1
sd x10, 48(x9)
li x10, 0xee9da49efffe036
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
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x20, -462
fltq.d x14, f16, f19
csrrs x13, fflags, x0
fmv.x.d x16, f14
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x19
fmaxm.s f14, f14, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fsgnjn.s f15, f20, f17
csrrs x14, fflags, x0
fmsub.s f15, f17, f19, f17, dyn
csrrs x13, fflags, x0
li x8, 2415919046
c.sw x14, 0(x8)
fnmadd.s f16, f14, f17, f13, rdn
csrrs x19, fflags, x0
fmul.s f19, f15, f20, rmm
csrrs x16, fflags, x0
fmv.d.x f20, x14
csrrs x18, fflags, x0
fmv.x.d x15, f17
csrrs x16, fflags, x0
fmax.s f16, f18, f14
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -26
fence.i
fltq.s x14, f16, f14
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
add x20, x16, x14
fclass.s x18, f20
csrrs x13, fflags, x0
csrrsi x15, mscratch, 0
li x10, 2415919041
fsw f18, 14(x10)
csrrs x15, fflags, x0
c.srli x14, 56
li x18, -691201300684617156
csrrw x13, dscratch1, x18
fence.i
fnmsub.d f17, f19, f19, f20, dyn
csrrs x14, fflags, x0
fcvt.wu.d x17, f16, rmm
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919053
flw f14, 0(x8)
csrrs x15, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 15(x10)
fle.s x20, f16, f20
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
or x14, x20, x18
fltq.s x19, f18, f16
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f14, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.d x20, f13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 930212346 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2918389197 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
divu x15, x14, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x18, x17
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 7(x12)
c.sub x15, x13
remw x15, x20, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 4969021360969146030
csrrs x16, mtval, x20
sub x20, x19, x17
froundnx.d f17, f20, rup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
slliw x13, x17, 12
fence.i
li x9, 2415919056
c.lw x15, 12(x9)
fcvt.s.l f16, x17, rup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 4(x8)
fence.i
mulh x13, x20, x14
fclass.s x14, f16
csrrs x14, fflags, x0
fnmadd.d f20, f15, f15, f16, dyn
csrrs x15, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x17, x17
li x19, 5546596786510156116
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, instret, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x14
fence.i
c.nop
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x14, x15
srli x16, x17, 8
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 15(x8)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x14, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x19, x17, x19
li x19, 5765587814768452507
csrrw x17, cycle, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x15, 1512
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x15, x15
li x8, 2415919041
sh x18, 5(x8)
fnmsub.d f19, f18, f13, f15, rne
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x15, x20
li x10, 2415919042
c.sd x14, 8(x10)
srli x20, x18, 38
fclass.d x18, f15
csrrs x20, fflags, x0
remw x16, x19, x18
fence.i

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