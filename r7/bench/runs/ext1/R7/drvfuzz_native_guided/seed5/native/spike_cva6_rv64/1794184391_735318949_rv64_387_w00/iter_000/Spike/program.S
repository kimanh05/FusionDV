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
li x13, 0x128af9a9d75b3170
li x14, 0xdbd350336aa518ec
li x15, 0xdcdbbb00d28700e1
li x16, 0xf6db082ec6d72069
li x17, 0x235d3e999e4f7ebd
li x18, 0x75d52c6c921d83bf
li x19, 0xee46acefd439db4a
li x20, 0xf26241735dec728
li x8, 0xa82fca0833bd93f2
fmv.d.x f13, x8
li x8, 0x9033d9e9a9791b98
fmv.d.x f14, x8
li x8, 0xc6132a11efa72833
fmv.d.x f15, x8
li x8, 0x6eac3dab5be0ccff
fmv.d.x f16, x8
li x8, 0xdc8716debeee6cfd
fmv.d.x f17, x8
li x8, 0x957fec0771daf097
fmv.d.x f18, x8
li x8, 0x842f009596a0039d
fmv.d.x f19, x8
li x8, 0x49f4064a7927a80b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3eabdcbf86e50254
sd x10, 0(x9)
li x10, 0x7df1752e9924bd66
sd x10, 8(x9)
li x10, 0x5ab09ac8ba47ed8
sd x10, 16(x9)
li x10, 0xdd0785257dbfbba2
sd x10, 24(x9)
li x10, 0x298b1f0b367c3302
sd x10, 32(x9)
li x10, 0xfa158941f05df915
sd x10, 40(x9)
li x10, 0xe89a241f39ccf2
sd x10, 48(x9)
li x10, 0x4f996f7ccba1484b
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
fmaxm.d f20, f19, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 0(x11)
li x8, 2415919049
lb x20, 12(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.s f14, f19, rmm
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
slt x18, x16, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fclass.s x15, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x19, f13, f14
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1500060252559117468 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1285179580168155364 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919050
lwu x13, 7(x10)
slti x15, x14, -843
fence.i
fence.i
fence.i
div x20, x17, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
fence.i
li x10, 2415919054
ld x16, 2(x10)
li x11, 2415919052
fsw f18, 8(x11)
csrrs x20, fflags, x0
rem x16, x13, x18
fcvt.d.w f18, x17
csrrs x13, fflags, x0
c.addi x14, 1
fcvt.s.wu f15, x19, rmm
csrrs x16, fflags, x0
fleq.d x16, f19, f19
csrrs x19, fflags, x0
feq.d x20, f13, f13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919070
c.sw x15, 4(x10)
c.or x14, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x18
c.mv x18, x13
subw x19, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3560362481 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 772209539 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, rmm
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x16, -841
fence.i
lui x13, 479232
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x15, x18, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 48
fli.s f17, 0x1.0p-7
csrrs x13, fflags, x0
c.xor x14, x15
csrrci x18, dpc, 1
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x15
c.mv x13, x18
fsgnjx.s f20, f17, f15
csrrs x16, fflags, x0
fmv.x.d x14, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x20
srli x19, x17, 4
remu x19, x18, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x16
divuw x13, x15, x17
csrrwi x18, instret, 0
fmax.s f14, f14, f18
csrrs x15, fflags, x0
fcvt.d.wu f20, x20
csrrs x19, fflags, x0
c.slli x19, 12
divuw x13, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
fcvt.w.d x16, f20, rtz
csrrs x20, fflags, x0
fsgnj.s f14, f17, f17
csrrs x15, fflags, x0
sra x20, x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rup
csrrs x19, fflags, x0
li x11, 2415919069
sb x13, 11(x11)
divuw x14, x19, x20
fmv.x.d x14, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x16, x13, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rtz
csrrs x16, fflags, x0
fsgnj.d f20, f14, f14
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x18, x17, 25
c.addi16sp sp, 16
fence.i
divw x20, x14, x20
c.xor x13, x14
fnmsub.s f16, f18, f20, f18, dyn
csrrs x18, fflags, x0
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