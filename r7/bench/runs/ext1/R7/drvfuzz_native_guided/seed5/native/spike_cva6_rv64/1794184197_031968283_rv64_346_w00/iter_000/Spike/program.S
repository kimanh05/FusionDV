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
li x13, 0x2ac690b9573ef442
li x14, 0x54a5ff899f839a37
li x15, 0x7f477eccbb03f4d1
li x16, 0x5bf4c7f3095fb7dd
li x17, 0xeeadd01b5b178254
li x18, 0x6bd2d7c521dcfda2
li x19, 0x9a0d3d99a2f1fc6a
li x20, 0x5bf90f56c4566d5b
li x8, 0x3c3c6c1740a438b3
fmv.d.x f13, x8
li x8, 0x2a62c5b4b0f9dc2f
fmv.d.x f14, x8
li x8, 0x6185d51f35929ac2
fmv.d.x f15, x8
li x8, 0xaccd05a7cd362c9a
fmv.d.x f16, x8
li x8, 0xaf4d9eb1c30483d0
fmv.d.x f17, x8
li x8, 0x8f21137e9e9ec96a
fmv.d.x f18, x8
li x8, 0xccfd891b35cac8e
fmv.d.x f19, x8
li x8, 0x60546c8166f9a3a9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb63331ec3ce37416
sd x10, 0(x9)
li x10, 0xa05e8139f960a7e3
sd x10, 8(x9)
li x10, 0xbfcef6e1a1cd46ed
sd x10, 16(x9)
li x10, 0xa2f58f48e9d44790
sd x10, 24(x9)
li x10, 0xbb42db497ae7a0f2
sd x10, 32(x9)
li x10, 0x6c0fc513d774d997
sd x10, 40(x9)
li x10, 0x22594bc3a000c634
sd x10, 48(x9)
li x10, 0x769c645ec81d349b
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
mul x13, x17, x16
fmv.d.x f18, x13
csrrs x17, fflags, x0
fence.i
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x17
fcvt.s.wu f18, x16, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f17, f14, f19
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x15, fflags, x0
fence.tso
fcvt.l.d x18, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x20, x16, x15
fltq.s x19, f17, f17
csrrs x15, fflags, x0
fltq.d x14, f17, f18
csrrs x14, fflags, x0
fence.i
c.add x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x14, x19, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 29
fli.d f17, 0x1.0p-3
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f18, f16, rne
csrrs x13, fflags, x0
sub x15, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3608344555 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3306375493 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x17, f18, f13
csrrs x20, fflags, x0
fround.d f15, f20, dyn
csrrs x18, fflags, x0
remw x18, x18, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x18
fsub.s f14, f20, f17, dyn
csrrs x15, fflags, x0
li x10, 2415919041
c.sd x13, 16(x10)
lui x16, 172032
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f19, f19, f14
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x9, 2415919041
ld x19, 13(x9)
fcvt.l.s x19, f19, rtz
csrrs x18, fflags, x0
flt.s x15, f13, f16
csrrs x14, fflags, x0
csrrsi x17, time, 25
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 26
c.srai x13, 3
c.lui x20, 0xfffed
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x13, x15, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x16, 1005
fnmadd.s f16, f16, f18, f16, rdn
csrrs x17, fflags, x0
fminm.s f17, f17, f16
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x16, x17
csrrwi x19, dpc, 14
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f20, f17, f15, f14, dyn
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x14
c.li x17, 29
fnmadd.d f13, f14, f18, f15, rne
csrrs x20, fflags, x0
li x20, -628827081100081795
csrrw x15, cycle, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x14, 45
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x14, x20, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, 8
fadd.d f14, f18, f17, rdn
csrrs x17, fflags, x0
fence.i
fcvt.s.d f19, f17, rtz
csrrs x20, fflags, x0
divuw x15, x18, x15
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 13(x8)
li x10, 2415919070
lhu x16, 14(x10)
slliw x17, x17, 6
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 13(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 17
mulhsu x14, x13, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x18, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rdn
csrrs x17, fflags, x0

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