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
li x13, 0xe0d5d083694e8852
li x14, 0x976a72d0eaf6a562
li x15, 0x3a5b566855e1bc5e
li x16, 0x8ec6ad03b54489c5
li x17, 0x298f5304756c0a58
li x18, 0x55d4a526c3489f7c
li x19, 0xc52319a8442d90e8
li x20, 0xcdf71fc0fdc1beaf
li x8, 0x8d11630d0fb7f4f4
fmv.d.x f13, x8
li x8, 0xeb2d4102bad04b69
fmv.d.x f14, x8
li x8, 0x8904087a18d2b9b7
fmv.d.x f15, x8
li x8, 0x2030ed496ca6cdf5
fmv.d.x f16, x8
li x8, 0x330ede0417eb7858
fmv.d.x f17, x8
li x8, 0xc0224a04ca8f3608
fmv.d.x f18, x8
li x8, 0xbe13599e949822af
fmv.d.x f19, x8
li x8, 0xcecd6130f8196f98
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22ddfde6c62c259c
sd x10, 0(x9)
li x10, 0x3edb2c6fafa8e091
sd x10, 8(x9)
li x10, 0xeecb3b1f206aa2fb
sd x10, 16(x9)
li x10, 0xf611864e58c44ac
sd x10, 24(x9)
li x10, 0x68c574c9ad1f4398
sd x10, 32(x9)
li x10, 0x8959b94a9bed4597
sd x10, 40(x9)
li x10, 0x4d5048d8d61f6a38
sd x10, 48(x9)
li x10, 0x98010e05d0b915dc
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
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
fltq.d x18, f13, f15
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x20
fsub.d f15, f18, f19, dyn
csrrs x14, fflags, x0
sraiw x16, x19, 12
flt.d x16, f14, f18
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x18, x14, x18
fence.i
and x18, x20, x20
li x2, 2415919067
c.ldsp x19, 8(sp)
fmax.s f14, f20, f14
csrrs x16, fflags, x0
fcvt.w.s x16, f19, rup
csrrs x20, fflags, x0
fence.i
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x16, x15
fmin.s f15, f13, f16
csrrs x14, fflags, x0
fcvt.w.d x19, f16, dyn
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
froundnx.s f20, f20, rne
csrrs x17, fflags, x0
xor x17, x20, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x18, 1224
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
c.add x18, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x20
fli.s f17, 0.625
csrrs x20, fflags, x0
li x12, 2415919058
fsw f17, 0(x12)
csrrs x15, fflags, x0
li x8, 2415919069
flw f13, 14(x8)
csrrs x18, fflags, x0
fli.s f16, 256.0
csrrs x15, fflags, x0
sltu x13, x15, x16
or x17, x19, x17
fmv.x.d x19, f17
csrrs x20, fflags, x0
flt.d x20, f18, f18
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 4(x12)
xor x16, x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x17
fround.s f13, f20, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919041
sh x17, 14(x8)
li x2, 2415919034
c.lwsp x19, 4(sp)
divuw x16, x17, x16
csrrci x15, instret, 22
fminm.s f20, f18, f20
csrrs x16, fflags, x0
li x11, 2415919050
c.ld x14, 16(x11)
fadd.s f15, f16, f18, dyn
csrrs x16, fflags, x0
c.sub x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, rdn
csrrs x19, fflags, x0
li x12, 2415919071
fsw f18, 10(x12)
csrrs x17, fflags, x0
fence.i
fadd.s f15, f16, f17, dyn
csrrs x19, fflags, x0
fmsub.d f18, f17, f17, f15, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 63
fcvt.wu.s x13, f20, rtz
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
remw x15, x16, x17
csrrci x19, dscratch1, 26
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
sltiu x17, x17, -1649
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x8)
fence.i
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x19
fli.d f17, 65536.0
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x13
fleq.d x18, f13, f18
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 7(x8)
mul x18, x16, x18
fcvt.d.lu f14, x19, rup
csrrs x19, fflags, x0
li x19, 4813059938866324947
csrrs x15, instret, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x18, f15, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 0(x10)
fleq.s x15, f16, f20
csrrs x14, fflags, x0
fence.i
div x17, x20, x15
fence.i
fence.i
flt.d x15, f19, f20
csrrs x19, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
fence.i
fence.i
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f15, f13, rdn
csrrs x15, fflags, x0
fmadd.d f15, f14, f17, f19, rmm
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 16
mul x14, x18, x19
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 3(x9)
li x15, -2205980283047272472
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch0, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
c.nop
divuw x16, x15, x20
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 223
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x13, x18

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