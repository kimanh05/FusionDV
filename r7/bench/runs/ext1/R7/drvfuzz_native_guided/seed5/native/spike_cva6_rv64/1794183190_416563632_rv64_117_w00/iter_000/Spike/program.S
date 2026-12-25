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
li x13, 0x92623b735b583472
li x14, 0x8b79aa026cf4612e
li x15, 0x4e20cd39e319c418
li x16, 0x984826d3790c2b94
li x17, 0xf7c65d0096150b69
li x18, 0x76b860aea5289594
li x19, 0x6f553150c33e6cf3
li x20, 0xe8693d7f441af37e
li x8, 0x833cd7a33a2b611
fmv.d.x f13, x8
li x8, 0xe7efd43c20034d0b
fmv.d.x f14, x8
li x8, 0x79020d72606ee0e1
fmv.d.x f15, x8
li x8, 0x5dd8c4a4c8ed3411
fmv.d.x f16, x8
li x8, 0x60bddead8f07d830
fmv.d.x f17, x8
li x8, 0xc6e131ead5b66e51
fmv.d.x f18, x8
li x8, 0xf12c2face6037e1c
fmv.d.x f19, x8
li x8, 0x15e6ac5d085dbeba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b81445314a01093
sd x10, 0(x9)
li x10, 0x962c1bc3c5a2831c
sd x10, 8(x9)
li x10, 0xdd57ce06796e4829
sd x10, 16(x9)
li x10, 0x4e85dd5db8a0dbbc
sd x10, 24(x9)
li x10, 0x55eb1508008e56ac
sd x10, 32(x9)
li x10, 0x3e7864ec0d30403b
sd x10, 40(x9)
li x10, 0x6b44feac9a554919
sd x10, 48(x9)
li x10, 0xb6d22f287ae9230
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
fence.i
csrrwi x14, cycle, 26
remuw x18, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f16, f17, f14, dyn
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f14, f17, f18
csrrs x18, fflags, x0
fsgnjx.s f19, f13, f16
csrrs x19, fflags, x0
slliw x17, x15, 26
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x13
fminm.d f13, f16, f13
csrrs x17, fflags, x0
mulw x13, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
fmadd.s f20, f20, f15, f20, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x15, fflags, x0
sub x16, x14, x18
fmv.x.d x17, f16
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919051
c.ld x15, 8(x9)
c.addiw x15, -22
li x12, 2415919067
c.sw x14, 0(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x15, 5
fence.i
remuw x20, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x18
fmin.s f14, f15, f16
csrrs x17, fflags, x0
xori x13, x18, 141
li x10, 2415919056
fsw f14, 0(x10)
csrrs x20, fflags, x0
fence.i
fnmadd.d f15, f19, f14, f20, rne
csrrs x14, fflags, x0
or x20, x18, x13
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x13
fmv.x.w x13, f20
csrrs x13, fflags, x0
fmadd.s f18, f14, f14, f19, rup
csrrs x18, fflags, x0
fli.d f16, 1.5
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x19
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 8220268686148331634
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x20
addw x16, x16, x13
mulh x17, x19, x20
fmsub.d f16, f15, f15, f19, dyn
csrrs x13, fflags, x0
fadd.d f14, f18, f19, dyn
csrrs x17, fflags, x0
fminm.d f19, f14, f18
csrrs x15, fflags, x0
fleq.d x13, f18, f15
csrrs x14, fflags, x0
li x2, 2415919057
c.lwsp x13, 4(sp)
li x8, 2415919041
lwu x13, 1(x8)
fcvt.d.s f18, f17
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x17, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rdn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x13, -693
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x18, x19
csrrci x14, mcause, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 7926031148165500328
csrrs x19, dpc, x15
fsgnjn.d f17, f17, f13
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x20
and x19, x20, x18
c.xor x14, x14
c.sub x13, x14
fence.i
li x14, 3082189588330387124
csrrc x20, dpc, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x18
c.srli x14, 5
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x16, x20
fence.i
fsqrt.d f14, f16, dyn
csrrs x19, fflags, x0
c.subw x15, x15
fmsub.s f20, f18, f15, f13, rup
csrrs x16, fflags, x0
fminm.d f13, f19, f13
csrrs x20, fflags, x0
fsub.s f14, f13, f19, rtz
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rmm
csrrs x18, fflags, x0
fleq.d x17, f13, f20
csrrs x19, fflags, x0
fence.i
srl x13, x18, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0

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