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
li x13, 0x62824113ac889864
li x14, 0x68b4ead47045cb8a
li x15, 0xd77bb85db3784e5e
li x16, 0x5eca421bc3e21fe0
li x17, 0xc3ff8dcb7f059bc1
li x18, 0x9399664ab4a0d5ec
li x19, 0x92f698de589a92ba
li x20, 0x323c1dd3b2925a51
li x8, 0x8cb7dfb88b58ee29
fmv.d.x f13, x8
li x8, 0x3716d3635cf60e75
fmv.d.x f14, x8
li x8, 0x1ea577b66e849188
fmv.d.x f15, x8
li x8, 0x691479a02fafc103
fmv.d.x f16, x8
li x8, 0xc91769249146e741
fmv.d.x f17, x8
li x8, 0x8006a6e56dd17416
fmv.d.x f18, x8
li x8, 0x9d22a35a40f05b9b
fmv.d.x f19, x8
li x8, 0x7987b46031295b5a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdb71176d5c28a825
sd x10, 0(x9)
li x10, 0xe9fc0e3c0cc6623d
sd x10, 8(x9)
li x10, 0x28a41579b43ee491
sd x10, 16(x9)
li x10, 0x51a90687e5ba12eb
sd x10, 24(x9)
li x10, 0x865c7c97ec20ab26
sd x10, 32(x9)
li x10, 0x22280114e23f04f8
sd x10, 40(x9)
li x10, 0x6f4030f87c24b995
sd x10, 48(x9)
li x10, 0x27d1b386c610b45e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x18, f15, f13
csrrs x14, fflags, x0
fsgnjx.d f16, f14, f19
csrrs x18, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 9(x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x20, fflags, x0
fmin.s f20, f19, f17
csrrs x19, fflags, x0
srlw x16, x14, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x17
fnmadd.s f20, f19, f20, f20, dyn
csrrs x15, fflags, x0
fli.d f18, min
csrrs x17, fflags, x0
fclass.d x13, f13
csrrs x13, fflags, x0
c.nop
slti x20, x16, -366
li x14, 1090666312
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x14
fle.s x16, f17, f19
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 49
mulh x13, x17, x19
fcvt.s.l f16, x19, dyn
csrrs x14, fflags, x0
fclass.d x19, f20
csrrs x16, fflags, x0
divu x15, x16, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x20, x17, -31
mul x14, x16, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x17, fflags, x0
mulh x14, x13, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 25
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x9)
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3122155810 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1035341617 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence iow, ior
fmv.x.d x17, f16
csrrs x20, fflags, x0
fence.i
fle.s x16, f13, f15
csrrs x15, fflags, x0
mulhu x18, x18, x15
fence.i
c.lui x19, 0xd
fadd.s f17, f18, f13, dyn
csrrs x15, fflags, x0
remuw x13, x14, x16
c.addi16sp sp, 16
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fsgnj.d f16, f15, f19
csrrs x15, fflags, x0
fli.d f20, -1.0
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x17, f16, dyn
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x19, fflags, x0
fsqrt.s f16, f19, rne
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x18, x17
fdiv.s f16, f13, f15, dyn
csrrs x16, fflags, x0
fmadd.s f17, f18, f18, f17, dyn
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 741
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
xori x16, x13, 1062
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 14(x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, dyn
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x14, x14
divw x17, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x16, x17, x17
mulhu x18, x16, x14
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x9)
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x11, 2415919052
c.ld x14, 16(x11)
li x9, 2415919032
c.ld x15, 16(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x13, x18
fence.i
fnmadd.d f18, f19, f16, f15, rmm
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x20
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
fmsub.s f13, f13, f14, f17, dyn
csrrs x14, fflags, x0
addiw x15, x20, 29
li x10, 2415919071
sw x19, 3(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x16, x18
fnmsub.d f20, f20, f14, f15, dyn
csrrs x18, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 27
li x2, 2415919070
c.sdsp x19, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x17, cycle, 13
fence.i
fence.i
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 2(x12)
fence.i
fle.s x20, f18, f15
csrrs x19, fflags, x0
fli.d f18, 0x1.0p-4
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -13
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
fleq.s x14, f16, f13
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fcvt.l.d x13, f20, dyn
csrrs x15, fflags, x0
li x17, 0
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 646693671 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 268028566 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f16, f19, f15, rtz
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x15, x14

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