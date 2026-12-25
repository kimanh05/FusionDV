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
li x13, 0x6876cfc8795ad555
li x14, 0x42e735adbafac058
li x15, 0xd5579a075cf3ce63
li x16, 0x8f3bbab07411e21b
li x17, 0xceeb3903987198c1
li x18, 0xc5040e3453fc5f1d
li x19, 0xf77d2330a7f31265
li x20, 0x29df1595441a48e8
li x8, 0xec7b71dbda780d49
fmv.d.x f13, x8
li x8, 0xb3f489db9d84912
fmv.d.x f14, x8
li x8, 0x91ec7eb958ba65a2
fmv.d.x f15, x8
li x8, 0x9a5188968c6899e6
fmv.d.x f16, x8
li x8, 0xb8e7528b04ccef06
fmv.d.x f17, x8
li x8, 0xb98d0a90058df47d
fmv.d.x f18, x8
li x8, 0x2b8b28d5c22efd40
fmv.d.x f19, x8
li x8, 0xf86206d8e15660d1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1cb1fd074afb4c6c
sd x10, 0(x9)
li x10, 0xb3561ec76ea62d24
sd x10, 8(x9)
li x10, 0xcf3263d401939eab
sd x10, 16(x9)
li x10, 0x674d70a3469f145b
sd x10, 24(x9)
li x10, 0x8af2b3b3ee0f6142
sd x10, 32(x9)
li x10, 0xd5bb71b6447a6d70
sd x10, 40(x9)
li x10, 0xfe5b50b7f5b54a7f
sd x10, 48(x9)
li x10, 0xa1928b31939e19f6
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x8, 2415919055
fsd f20, 4(x8)
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x20, x15
fcvt.w.s x18, f17, dyn
csrrs x13, fflags, x0
li x20, 8896171522360606164
csrrc x17, instret, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x13
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x8)
csrrs x19, fflags, x0
fcvt.s.wu f18, x19, rdn
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, dyn
csrrs x19, fflags, x0
fmv.w.x f17, x20
csrrs x18, fflags, x0
fmv.x.d x18, f15
csrrs x19, fflags, x0
fsub.s f19, f18, f14, rtz
csrrs x16, fflags, x0
fcvt.s.w f15, x13, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
div x17, x14, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rne
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
fsub.d f20, f15, f18, dyn
csrrs x17, fflags, x0
srliw x19, x13, 18
mulhu x19, x18, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x20, x20
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 3(x9)
csrrs x16, fflags, x0
fence.i
c.ebreak
fcvt.w.s x17, f17, rne
csrrs x18, fflags, x0
fence.i
fcvt.d.w f16, x16
csrrs x16, fflags, x0
c.li x17, 14
fadd.s f16, f15, f15, rmm
csrrs x19, fflags, x0
froundnx.s f13, f19, rtz
csrrs x19, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
fmin.d f20, f18, f15
csrrs x16, fflags, x0
div x17, x18, x18
fence.i
c.li x20, 1
c.addw x13, x14
c.lui x16, 0xffff5
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x17, x18
fmv.d.x f19, x13
csrrs x15, fflags, x0
c.mv x13, x14
xor x14, x19, x15
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 7(x8)
csrrs x15, fflags, x0
fence iw, iow
rem x18, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x13, x13, x19
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x13
divuw x18, x14, x13
fsqrt.s f18, f16, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x19, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f15, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x19, -37
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f15, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, dyn
csrrs x16, fflags, x0
c.lui x18, 0xfffed
mulh x17, x14, x19
andi x13, x17, -830
fnmsub.s f20, f14, f16, f14, rtz
csrrs x20, fflags, x0
fence.i
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 2(x10)
fcvt.wu.s x18, f16, rne
csrrs x20, fflags, x0
fminm.d f16, f15, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f17, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919054
sh x18, 1(x10)
fence.i
fence.i
fsgnjn.d f17, f14, f13
csrrs x20, fflags, x0
fsgnj.d f19, f18, f18
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 13(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 922862139 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2072986532 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence o, iow
fcvt.d.wu f15, x15
csrrs x13, fflags, x0
fmax.s f16, f19, f13
csrrs x16, fflags, x0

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