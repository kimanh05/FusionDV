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
li x13, 0x41069192e5904ec7
li x14, 0x7b5cd96ad23c7743
li x15, 0x4e81dc8a9ff42a9d
li x16, 0x780b03e2a617ac7
li x17, 0x2dee444f797aa89b
li x18, 0xb0fced16512aefc8
li x19, 0xda19723141332256
li x20, 0x79392c2fa6638e0
li x8, 0x694a1df6d18ec95a
fmv.d.x f13, x8
li x8, 0x3aaee26ae6412661
fmv.d.x f14, x8
li x8, 0xf52da8cf69d4d14d
fmv.d.x f15, x8
li x8, 0x55219688d97c569a
fmv.d.x f16, x8
li x8, 0xe01973f8f00500b
fmv.d.x f17, x8
li x8, 0x47c11a88f9609c86
fmv.d.x f18, x8
li x8, 0xb041b79fbaa48337
fmv.d.x f19, x8
li x8, 0xce787f4c2aa21a55
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90644acb2ea9141d
sd x10, 0(x9)
li x10, 0xc670f851062f8631
sd x10, 8(x9)
li x10, 0xf86a7e54eb94b397
sd x10, 16(x9)
li x10, 0x14919f4464524608
sd x10, 24(x9)
li x10, 0x11e19720b9c4a1ba
sd x10, 32(x9)
li x10, 0xfe997c8f0aebdf3e
sd x10, 40(x9)
li x10, 0x344cd3345fc8a8ab
sd x10, 48(x9)
li x10, 0x2ad3c6907767b44c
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
mul x17, x14, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x19, 38
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f18, f16, f20, f13, dyn
csrrs x20, fflags, x0
fcvt.l.s x14, f19, dyn
csrrs x18, fflags, x0
c.addi x17, 18
c.sub x15, x14
fle.s x16, f19, f15
csrrs x16, fflags, x0
fence.i
li x8, 2415919043
fsw f16, 16(x8)
csrrs x13, fflags, x0
remu x20, x18, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
c.lui x16, 0xfffed
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x18
srli x15, x18, 22
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x16
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x17
fence.i
fence.i
andi x14, x18, 370
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
li x12, 2415919047
lh x16, 7(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f18, f16, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x17, f18, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.lu f19, x16, rne
csrrs x16, fflags, x0
froundnx.s f13, f15, rtz
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1239
fmaxm.s f20, f13, f17
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f17, f13, f20
csrrs x17, fflags, x0
fclass.d x16, f19
csrrs x17, fflags, x0
fcvt.s.lu f19, x19, rdn
csrrs x13, fflags, x0
fmsub.d f15, f18, f15, f18, rtz
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x19, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919065
fld f16, 7(x11)
csrrs x15, fflags, x0
csrrci x14, fcsr, 5
remuw x20, x15, x18
c.addi16sp sp, 16
fence.i
c.ebreak
divuw x13, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4282454782149145084 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1494319060992471878 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
and x19, x15, x13
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x18, -1721
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x15
fsqrt.s f15, f19, rmm
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x11)
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x18, x19
fence.i
fsgnj.s f17, f16, f13
csrrs x20, fflags, x0
c.sub x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, dyn
csrrs x16, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x15, x13
xor x20, x16, x15
mulh x15, x15, x17
c.addw x14, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rmm
csrrs x14, fflags, x0
c.ebreak
fcvt.lu.d x19, f18, dyn
csrrs x19, fflags, x0
li x9, 2415919037
lwu x14, 8(x9)
subw x15, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x15, dscratch0, 11
fsqrt.d f17, f15, dyn
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x13, x15, x14
c.ebreak
fli.d f16, 16.0
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fmadd.s f15, f14, f15, f15, dyn
csrrs x18, fflags, x0
c.nop
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x13, fflags, x0
csrrwi x13, dscratch1, 10
c.subw x14, x14
div x16, x13, x15
fclass.s x13, f19
csrrs x16, fflags, x0
fmv.w.x f13, x14
csrrs x20, fflags, x0
c.addiw x14, -14
fsgnj.d f20, f13, f13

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