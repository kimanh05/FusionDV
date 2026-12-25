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
li x13, 0x17a9b9b1d67817de
li x14, 0x836fdc2d726a920
li x15, 0x45d23d594b971d48
li x16, 0x623ee763aa7542a9
li x17, 0xad41b922e4d0f9e6
li x18, 0x190acff3cbdeca94
li x19, 0x699cc758113538ea
li x20, 0x836bbd4a34d724c4
li x8, 0xb6ca9b80a746a144
fmv.d.x f13, x8
li x8, 0x6abadfedcf83b8e
fmv.d.x f14, x8
li x8, 0xa03c8f047dc262b5
fmv.d.x f15, x8
li x8, 0x34cb518834e001b5
fmv.d.x f16, x8
li x8, 0x815ba4ab2718f3f0
fmv.d.x f17, x8
li x8, 0x28060d3902596d4a
fmv.d.x f18, x8
li x8, 0x52153f0e93c555eb
fmv.d.x f19, x8
li x8, 0x52d24c6d945e3eb5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x14ffaf320ef9ad10
sd x10, 0(x9)
li x10, 0x7f05b4fad43a5efd
sd x10, 8(x9)
li x10, 0xa34813c0b0a57da2
sd x10, 16(x9)
li x10, 0x5b7d643d78793d68
sd x10, 24(x9)
li x10, 0xbdadaf5c98ed8788
sd x10, 32(x9)
li x10, 0xcd38d09062a65b22
sd x10, 40(x9)
li x10, 0x7d3b91db70b08990
sd x10, 48(x9)
li x10, 0xbd2643bf10aacd2b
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
sllw x18, x18, x15
fsqrt.s f15, f16, rup
csrrs x14, fflags, x0
csrrwi x13, mtval2, 22
fence.i
fmin.d f16, f16, f18
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
or x19, x19, x15
fcvt.l.s x15, f14, rtz
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 51
fmin.s f20, f16, f20
csrrs x14, fflags, x0
c.subw x15, x14
c.li x17, 18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x17
fsgnjn.d f17, f16, f15
csrrs x16, fflags, x0
fminm.s f17, f14, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 24
li x8, 2415919068
fsd f19, 1(x8)
csrrs x19, fflags, x0
mulw x15, x20, x14
div x14, x19, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x18
fmaxm.s f18, f17, f17
csrrs x14, fflags, x0
addiw x15, x20, -1530
csrrwi x14, fflags, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x19, f19, f15
csrrs x19, fflags, x0
fence irw, orw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x15, 29
feq.d x20, f15, f20
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.wu.d x16, f13, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x20, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f15, x14, rdn
csrrs x15, fflags, x0
fcvt.s.lu f13, x19, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 1(x10)
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x17
li x13, -6080553802565387032
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, dpc, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 11(x12)
sub x19, x20, x19
fence.i
fmax.d f15, f19, f13
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x13
mulh x19, x13, x17
fltq.d x17, f17, f19
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 2(x8)
fence.i
fltq.s x13, f18, f14
csrrs x13, fflags, x0
c.andi x14, 17
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
remuw x14, x19, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x13, x19
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
fcvt.s.l f15, x14, rdn
csrrs x13, fflags, x0
lui x17, 122880
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x15
fence.i
divuw x16, x18, x18
c.xor x13, x14
fdiv.s f14, f19, f16, rtz
csrrs x15, fflags, x0
fnmsub.d f19, f18, f13, f19, dyn
csrrs x16, fflags, x0
fcvt.d.w f17, x15
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2784299263152586349 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1561077418213608295 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x14, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 2(x11)
fsgnjn.s f14, f15, f17
csrrs x15, fflags, x0
mul x15, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f16, f19, f14
csrrs x15, fflags, x0
fence.i
fsgnjn.s f19, f17, f18
csrrs x16, fflags, x0
fcvt.lu.s x13, f15, rup
csrrs x20, fflags, x0
lui x15, 385024
fmaxm.d f16, f16, f15
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand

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