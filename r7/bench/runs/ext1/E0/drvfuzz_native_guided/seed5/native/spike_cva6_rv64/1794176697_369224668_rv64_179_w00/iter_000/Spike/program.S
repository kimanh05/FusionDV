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
li x13, 0x32e752340a2cceb9
li x14, 0xe9c5c0e2fadde114
li x15, 0xb10ee49593cea9bc
li x16, 0x3fce0463859dfdac
li x17, 0x60b31ae3fde86740
li x18, 0x7584b15eec01d70d
li x19, 0x5d61ca0dfb0f827b
li x20, 0x8224fc9562da3b54
li x8, 0xf80d0d64ea12c57a
fmv.d.x f13, x8
li x8, 0xee7f50b87d5cd58d
fmv.d.x f14, x8
li x8, 0x5795a95fe347b43d
fmv.d.x f15, x8
li x8, 0xe2008a6933a1ef02
fmv.d.x f16, x8
li x8, 0x2ce57609445fdfa4
fmv.d.x f17, x8
li x8, 0x42260047f4832e6d
fmv.d.x f18, x8
li x8, 0xbab34cbcb60981f8
fmv.d.x f19, x8
li x8, 0x2942077cf989010b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4486812e48a38480
sd x10, 0(x9)
li x10, 0xdfb08ba7136fedf6
sd x10, 8(x9)
li x10, 0x862b86136fda6ba9
sd x10, 16(x9)
li x10, 0xa2a50cbe5accd3c6
sd x10, 24(x9)
li x10, 0x592d00745e850014
sd x10, 32(x9)
li x10, 0xb93cf77b619d698b
sd x10, 40(x9)
li x10, 0x390058137bafeda
sd x10, 48(x9)
li x10, 0xf23ad780a8a6df94
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2441249741971798441 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
fmin.s f14, f15, f17
csrrs x19, fflags, x0
fmaxm.d f19, f13, f19
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
feq.d x19, f14, f20
csrrs x13, fflags, x0
fmsub.s f18, f13, f20, f20, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x15, x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x14, f17, f17
csrrs x20, fflags, x0
c.or x14, x13
remw x18, x17, x15
flt.d x18, f20, f16
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f17, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 7(x9)
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 8(sp)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 6(x11)
c.li x19, 22
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1871541382798250908
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x14, 1138
fence.i
fmv.w.x f14, x19
csrrs x19, fflags, x0
fmv.x.d x19, f14
csrrs x16, fflags, x0
li x8, 2415919053
fsw f13, 1(x8)
csrrs x19, fflags, x0
li x14, 3118807449896669072
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x16, dpc, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x13, x14
fadd.s f20, f16, f13, rtz
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x15, x17, x18
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, rne
csrrs x15, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 14(x9)
divw x14, x15, x20
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 14(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmv.x.d x17, f19
csrrs x20, fflags, x0
fence.i
c.andi x13, -32
feq.d x15, f14, f14
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x17
fence.i
fmv.d.x f17, x20
csrrs x15, fflags, x0
lui x15, 458752
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
c.lui x18, 0x17
li x10, 2415919057
c.sw x13, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x19, 0x16
li x15, -6674116168800962106
csrrw x17, time, x15
c.lui x20, 0x1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x18
fleq.s x15, f14, f17
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fence.i
mulhsu x20, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f13, f20, f18
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 7(x8)
csrrs x14, fflags, x0
fmin.s f19, f14, f19
csrrs x20, fflags, x0
fmaxm.d f14, f18, f14
csrrs x17, fflags, x0
c.andi x13, -26
fnmsub.s f19, f15, f17, f15, dyn
csrrs x13, fflags, x0
fltq.s x14, f19, f19
csrrs x17, fflags, x0
fence.i
slli x17, x15, 5
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
srli x15, x20, 60
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x19, x19
slli x18, x18, 33
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f15, f16, f14, rdn
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand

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