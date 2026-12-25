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
li x13, 0xf8ff5bfd1e4963ff
li x14, 0x48c5e6379fbff90c
li x15, 0x2ff99ef0f473be93
li x16, 0x3113211d088775a3
li x17, 0x5e30c6b2f467f642
li x18, 0x11d55bd7ce30d71b
li x19, 0x9ad654657fef05ab
li x20, 0xcb16de9a4c2863a8
li x8, 0x83e8a051f5858186
fmv.d.x f13, x8
li x8, 0x9008822c3e10fdf7
fmv.d.x f14, x8
li x8, 0x520f6d372894a497
fmv.d.x f15, x8
li x8, 0xc2dff7fad0134ed4
fmv.d.x f16, x8
li x8, 0xbb90612c4dc05be7
fmv.d.x f17, x8
li x8, 0x6f8d1ce899029adb
fmv.d.x f18, x8
li x8, 0xe7b775fbcb999091
fmv.d.x f19, x8
li x8, 0xccfe15999cf78c34
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf45081e220105211
sd x10, 0(x9)
li x10, 0xa1fafbe7d1d9247a
sd x10, 8(x9)
li x10, 0x1c961087fa8975fa
sd x10, 16(x9)
li x10, 0xa65ed83768cb522c
sd x10, 24(x9)
li x10, 0x3658247a4deecc09
sd x10, 32(x9)
li x10, 0x6f45200a373bd8a
sd x10, 40(x9)
li x10, 0xf91a8fbb198a0591
sd x10, 48(x9)
li x10, 0xbc4575391c1ae9ab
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
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
fcvt.d.lu f13, x18, dyn
csrrs x16, fflags, x0
li x10, 2415919067
c.sw x14, 12(x10)
div x19, x19, x19
fence.i
li x8, 2415919067
sw x16, 12(x8)
fence.i
fmadd.s f19, f17, f15, f17, dyn
csrrs x18, fflags, x0
fround.d f14, f15, rup
csrrs x20, fflags, x0
li x2, 2415919058
c.lwsp x19, 4(sp)
li x8, 2415919066
c.sw x13, 0(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x17, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 26
fsgnjx.d f15, f16, f16
csrrs x13, fflags, x0
li x11, 2415919066
fld f16, 7(x11)
csrrs x16, fflags, x0
li x18, 89
csrrc x18, fcsr, x18
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f15, f16, f15
csrrs x17, fflags, x0
c.and x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x20, -32
lui x17, 249856
fleq.s x20, f20, f13
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 6(x12)
li x16, 434017454466063901
csrrs x15, dscratch0, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 382
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.li x15, -22
divw x20, x14, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x18, 20
fence.i
fmul.s f20, f18, f16, dyn
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 57
and x16, x14, x20
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 4(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3818270179 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2126988154 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.d x16, f18, rne
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 12(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x19
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 12(x8)
csrrs x14, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, -10
fclass.d x14, f20
csrrs x19, fflags, x0
fmaxm.d f20, f17, f16
csrrs x16, fflags, x0
fcvt.lu.d x18, f17, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x15, x13
fsqrt.s f19, f19, rtz
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x14, x16, 1796
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x18, mtval2, 23
fdiv.s f19, f15, f13, rtz
csrrs x17, fflags, x0
fmaxm.s f17, f20, f13
csrrs x15, fflags, x0
fcvt.s.wu f14, x20, rmm
csrrs x16, fflags, x0
fsgnjn.d f14, f19, f20
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x18, x20
fence.i
fence.i
c.and x15, x15
li x2, 2415919050
c.sdsp x19, 8(sp)
fleq.d x15, f18, f13
csrrs x14, fflags, x0
fround.s f17, f19, dyn
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x20, x15
froundnx.d f18, f14, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.d f20, f16, f15, rmm
csrrs x13, fflags, x0
divu x17, x17, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x19, x17, -940
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x17
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x15
fminm.s f18, f14, f18
csrrs x14, fflags, x0
fcvt.s.lu f16, x18, rdn
csrrs x16, fflags, x0
csrrci x15, mcause, 5
li x8, 2415919042
sw x17, 1(x8)
fsgnjn.s f13, f20, f20
csrrs x17, fflags, x0
c.lui x14, 0xfffe7
fence.i
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x16
li x17, 3077864293725556845
csrrc x14, time, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, -25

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