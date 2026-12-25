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
li x13, 0xa6c7a2641d306f43
li x14, 0x12153ff9f53c4f0e
li x15, 0xe702a19af29b3fbc
li x16, 0xa5ec2ff7d5c155f2
li x17, 0xf8dfd877891026f8
li x18, 0xcfbc860879da7fbf
li x19, 0xd2d4e632303d0193
li x20, 0x85bc63a2fde52468
li x8, 0xef98a9d7258ecaaf
fmv.d.x f13, x8
li x8, 0x9f3bc49d113a2ba7
fmv.d.x f14, x8
li x8, 0xb3e2f6899092d366
fmv.d.x f15, x8
li x8, 0x623de26f95eabaa0
fmv.d.x f16, x8
li x8, 0x6ed7432db90ef8cc
fmv.d.x f17, x8
li x8, 0x2128e4a0b18c964d
fmv.d.x f18, x8
li x8, 0x7a5e0ba2f62afc56
fmv.d.x f19, x8
li x8, 0xf0fc7999c5d5fcd8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x672378f359facd66
sd x10, 0(x9)
li x10, 0x208d36297c7a2819
sd x10, 8(x9)
li x10, 0xd312c92f2f5e64e3
sd x10, 16(x9)
li x10, 0xcd4ed7b88e05b8cd
sd x10, 24(x9)
li x10, 0xd9e0468eef6828e
sd x10, 32(x9)
li x10, 0x9f5b943aca6baa7b
sd x10, 40(x9)
li x10, 0x456529d6bf21399f
sd x10, 48(x9)
li x10, 0x63857bee37236c84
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
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x16, x20, x13
srli x15, x16, 18
rem x15, x16, x17
fltq.d x19, f19, f14
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 8(x11)
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
fltq.d x18, f19, f13
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x16, x13, x20
li x18, 1417624734567832819
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x18
fli.s f16, 1.25
csrrs x16, fflags, x0
fminm.d f13, f16, f20
csrrs x18, fflags, x0
fcvt.l.d x16, f19, rmm
csrrs x19, fflags, x0
fdiv.d f16, f16, f20, dyn
csrrs x20, fflags, x0
c.subw x14, x15
ori x14, x14, 693
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rne
csrrs x19, fflags, x0
div x19, x16, x19
slliw x19, x20, 28
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 7
fadd.s f18, f13, f15, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f14, f14, f13
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 5(x11)
remuw x18, x17, x14
divuw x16, x20, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f15, f15, f16, dyn
csrrs x13, fflags, x0
li x9, 2415919050
flw f17, 2(x9)
csrrs x16, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x12)
csrrs x15, fflags, x0
fence.i
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rmm
csrrs x20, fflags, x0
or x16, x18, x19
c.nop
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 1(x8)
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fle.d x14, f20, f18
csrrs x18, fflags, x0
rem x19, x17, x16
fdiv.s f20, f19, f19, rtz
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x18, fflags, x0
mulhsu x19, x15, x18
fsgnjx.s f14, f14, f15
csrrs x14, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 2(x8)
csrrs x19, fflags, x0
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.lu.s x16, f15, rmm
csrrs x14, fflags, x0
fnmsub.s f19, f13, f19, f16, rup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2806555430 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 326774378 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
mul x16, x14, x15
addw x19, x15, x15
lui x15, 761856
c.xor x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x17, x19, x16
fsqrt.d f13, f17, rtz
csrrs x15, fflags, x0
c.or x13, x15
fmv.w.x f15, x19
csrrs x15, fflags, x0
fmv.d.x f20, x17
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x20, x20
csrrwi x13, dscratch0, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919047
sd x18, 4(x10)
li x12, 2415919054
sh x14, 14(x12)
slt x19, x14, x20
fcvt.d.l f20, x16, dyn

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