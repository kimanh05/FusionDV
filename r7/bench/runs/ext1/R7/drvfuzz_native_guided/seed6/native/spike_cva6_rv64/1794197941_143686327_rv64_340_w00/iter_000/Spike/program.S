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
li x13, 0xb7e85c8c5b640bb4
li x14, 0x4fd2d7bfba4d4119
li x15, 0xab55a9a43ec51bac
li x16, 0xb04bfe35f578480e
li x17, 0x900df584c99f11d2
li x18, 0x401ad8e129cb37ed
li x19, 0x1859d10f0c8fc887
li x20, 0x747fc6f0411c5533
li x8, 0xd225d11155fb188a
fmv.d.x f13, x8
li x8, 0xdf8f658e4df611f9
fmv.d.x f14, x8
li x8, 0x3ef61e59383b9a9a
fmv.d.x f15, x8
li x8, 0x88e4d473bcae84fc
fmv.d.x f16, x8
li x8, 0xb88e4944f348b3ca
fmv.d.x f17, x8
li x8, 0x2d6344ee297be133
fmv.d.x f18, x8
li x8, 0xcd6134778c888fab
fmv.d.x f19, x8
li x8, 0xa86e4a96980da52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xee2a1aca5146b900
sd x10, 0(x9)
li x10, 0x8a3e409cd9b6b18d
sd x10, 8(x9)
li x10, 0x8b5aacebb5a0a2a6
sd x10, 16(x9)
li x10, 0xab42e7767fda5d06
sd x10, 24(x9)
li x10, 0x2ce1df53f8adfd3a
sd x10, 32(x9)
li x10, 0x232a25cf4f48d506
sd x10, 40(x9)
li x10, 0x1a666f212b5ca98f
sd x10, 48(x9)
li x10, 0x7c1120655d786c6d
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
fcvtmod.w.d x13, f15, rtz
csrrs x17, fflags, x0
slliw x18, x19, 20
fadd.s f13, f18, f15, rmm
csrrs x19, fflags, x0
c.addiw x20, 23
fdiv.d f14, f18, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919040
c.ld x15, 16(x8)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
divw x14, x13, x13
fnmadd.d f15, f14, f20, f14, rup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x13, x20
fmv.x.w x20, f19
csrrs x13, fflags, x0
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f18, x16, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f13, f20, f13, f17, dyn
csrrs x13, fflags, x0
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
fence.i
csrrci x17, dcsr, 8
mulhsu x14, x19, x19
fcvt.w.s x19, f16, rtz
csrrs x19, fflags, x0
fcvt.s.w f17, x16, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3535744841 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1098691364 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srli x13, x19, 24
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, -4
fcvt.d.s f16, f19
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x8)
li x11, 2415919071
c.ld x13, 0(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x19
fence.i
fence.i
csrrsi x18, dscratch1, 8
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
c.slli x15, 12
c.slli x20, 28
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x19
fminm.d f16, f19, f14
csrrs x16, fflags, x0
fence.i
mulh x20, x15, x17
mulhu x19, x16, x18
mulw x18, x16, x13
c.andi x14, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919071
c.sdsp x19, 0(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 5
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2546808572 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1620314058 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x15, x18, x20
fnmadd.d f18, f14, f17, f18, rdn
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 4(x11)
csrrs x14, fflags, x0
and x17, x17, x15
li x14, 6899972826886021719
csrrw x20, mtval, x14
li x8, 2415919070
flw f16, 16(x8)
csrrs x20, fflags, x0
fence.i
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 37
fleq.s x17, f15, f19
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f17, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 9(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x19
subw x19, x19, x18
li x18, -1308348464771229622
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, dscratch0, x18
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 5(x11)
csrrs x13, fflags, x0
fsgnj.d f19, f20, f17
csrrs x18, fflags, x0
sltu x20, x15, x19
fsqrt.s f13, f13, dyn
csrrs x13, fflags, x0
addiw x16, x16, -1910
li x11, 2415919032
lh x18, 10(x11)
sub x19, x18, x19
fleq.d x14, f16, f17
csrrs x13, fflags, x0
fmaxm.s f19, f15, f20
csrrs x19, fflags, x0
fltq.d x15, f15, f18
csrrs x13, fflags, x0
andi x17, x14, 1084
divw x20, x19, x19
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x8)
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6772447963164669572 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5639807288835859416 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulw x20, x16, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x13, 1335
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f13 # Post data-sensitive cleanup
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