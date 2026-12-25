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
li x13, 0x6fd024078ff86073
li x14, 0x92e3dd80f0a2fe4b
li x15, 0x96ce09e748464abf
li x16, 0xe64fad06fd00822e
li x17, 0x50c6bdbd0f7b904a
li x18, 0x420ae3eadf863cca
li x19, 0xa8c85d2c003aeb03
li x20, 0xb035e5bb92db35f2
li x8, 0x7cf8208a55de5b36
fmv.d.x f13, x8
li x8, 0x2335c6d4606358da
fmv.d.x f14, x8
li x8, 0x51de43cfd1128e35
fmv.d.x f15, x8
li x8, 0xc89b7ea0832de4af
fmv.d.x f16, x8
li x8, 0xe2018a9935e7b451
fmv.d.x f17, x8
li x8, 0xf051dfad9af5d62
fmv.d.x f18, x8
li x8, 0x4d3a94146822453b
fmv.d.x f19, x8
li x8, 0xe16ba396b0163922
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfd53c4d1d3a2baa6
sd x10, 0(x9)
li x10, 0xc129b6a4e249b70f
sd x10, 8(x9)
li x10, 0x549ddb7f96b21a85
sd x10, 16(x9)
li x10, 0xb86b58f2ffe6eebb
sd x10, 24(x9)
li x10, 0xc2f0260676b919cd
sd x10, 32(x9)
li x10, 0x9305b1b605400588
sd x10, 40(x9)
li x10, 0x78d6fa2d713a5870
sd x10, 48(x9)
li x10, 0xf9324e5e1140044c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x17, x17, 4
fsgnjx.d f16, f20, f18
csrrs x15, fflags, x0
fmv.w.x f15, x17
csrrs x14, fflags, x0
subw x15, x13, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addi x17, x19, 1188
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x20, x18
fnmsub.s f19, f14, f17, f20, rup
csrrs x18, fflags, x0
fli.d f17, -1.0
csrrs x17, fflags, x0
c.nop
li x11, 2415919058
lh x18, 14(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
froundnx.s f19, f14, dyn
csrrs x16, fflags, x0
fence.tso
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 19
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x17
fsqrt.d f14, f13, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f16, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f14, f20, dyn
csrrs x19, fflags, x0
fcvt.wu.d x13, f16, rne
csrrs x20, fflags, x0
c.mv x17, x18
fcvt.d.w f20, x14
csrrs x14, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x18, x17, x14
divw x13, x14, x16
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 10(x9)
addi x17, x19, -1036
fltq.s x19, f14, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rtz
csrrs x20, fflags, x0
c.nop
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
lui x20, 188416
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f15, f19, rne
csrrs x15, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 12(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
fence.i
froundnx.d f17, f16, rne
csrrs x16, fflags, x0
fmv.w.x f15, x14
csrrs x14, fflags, x0
rem x18, x19, x16
li x10, 2415919045
fsw f16, 14(x10)
csrrs x14, fflags, x0
fsqrt.s f14, f19, dyn
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x19, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x14
mulh x16, x13, x14
li x2, 2415919049
c.sdsp x13, 16(sp)
divuw x20, x14, x15
fence.i
fcvtmod.w.d x20, f15, rtz
csrrs x16, fflags, x0
fsgnj.d f14, f18, f16
csrrs x19, fflags, x0
fminm.d f18, f18, f18
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x18, mtval, 28
li x12, 2415919038
lb x13, 16(x12)
c.addw x13, x13
fcvt.w.s x13, f17, rmm
csrrs x17, fflags, x0
fcvt.d.w f15, x19
csrrs x20, fflags, x0
fleq.d x18, f16, f18
csrrs x18, fflags, x0
remu x16, x18, x13
fence.i
fence.i
c.sub x14, x14
fence.i
mulhu x16, x13, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x15
fltq.s x14, f13, f18
csrrs x19, fflags, x0
c.ebreak
fle.d x16, f19, f19
csrrs x13, fflags, x0
csrrci x16, dscratch0, 30
li x11, 2415919068
flw f15, 4(x11)
csrrs x20, fflags, x0
fltq.s x16, f14, f13
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919059
fsw f20, 14(x11)
csrrs x17, fflags, x0
rem x16, x17, x18
fadd.s f19, f15, f13, rne
csrrs x14, fflags, x0
li x14, -1407366532838477960
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x14, instret, x14
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x17
fcvt.d.wu f16, x17
csrrs x17, fflags, x0
fence.i
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
remu x13, x19, x17
fmaxm.s f20, f17, f13
csrrs x14, fflags, x0
li x11, 2415919041
lwu x14, 0(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x13, x20
fleq.d x14, f20, f15
csrrs x13, fflags, x0
flt.d x14, f17, f13
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 12
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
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