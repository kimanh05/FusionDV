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
li x13, 0xded298370576819
li x14, 0x3e336cf3baa440c3
li x15, 0x6de5e66084c9a365
li x16, 0xb5728a1983207074
li x17, 0x718e97ab08b3181f
li x18, 0xe78c982cb1bfd086
li x19, 0xc34e8325fb6b7662
li x20, 0x1ecd93df52bbb8ce
li x8, 0xbdbb619b106bc6e8
fmv.d.x f13, x8
li x8, 0x55847ff31f99dbef
fmv.d.x f14, x8
li x8, 0xf81d7f01a8eda046
fmv.d.x f15, x8
li x8, 0x8228f7e0c7a37ab1
fmv.d.x f16, x8
li x8, 0x322f458c0c399fd9
fmv.d.x f17, x8
li x8, 0xee0aadfd9869cd2e
fmv.d.x f18, x8
li x8, 0xabd1634eefd0ceb7
fmv.d.x f19, x8
li x8, 0x5c9c18040aedf5ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe9d193abfa3bd909
sd x10, 0(x9)
li x10, 0xfbd63f58a57edce2
sd x10, 8(x9)
li x10, 0x1e29d22bb5bbfae2
sd x10, 16(x9)
li x10, 0x59201ccb4ae5b2b
sd x10, 24(x9)
li x10, 0xe0e54c0782191f09
sd x10, 32(x9)
li x10, 0x10138f21a5a7c617
sd x10, 40(x9)
li x10, 0xb0aa14e0d8adbb05
sd x10, 48(x9)
li x10, 0x7e71eabc0aa77443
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
fcvt.s.w f20, x16, rmm
csrrs x16, fflags, x0
c.add x15, x19
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x19
li x14, 130
csrrs x15, fcsr, x14
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 7
c.srli x15, 37
fadd.s f16, f18, f13, rup
csrrs x19, fflags, x0
divu x19, x19, x19
fcvt.lu.d x14, f19, rdn
csrrs x15, fflags, x0
c.nop
div x13, x13, x15
divuw x15, x16, x13
froundnx.d f18, f13, dyn
csrrs x18, fflags, x0
fli.s f20, 8.0
csrrs x17, fflags, x0
fltq.d x16, f20, f17
csrrs x17, fflags, x0
fence.tso
addi x13, x15, 1285
fcvt.s.wu f13, x18, rtz
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fcvt.s.w f17, x20, rmm
csrrs x16, fflags, x0
fsub.s f17, f18, f18, dyn
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x15, x13, x19
flt.s x17, f16, f19
csrrs x18, fflags, x0
fmadd.d f18, f19, f19, f13, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x19, f17, rtz
csrrs x17, fflags, x0
xori x19, x16, 1784
xori x19, x20, -786
divw x15, x18, x20
li x8, 2415919070
lw x19, 13(x8)
csrrwi x16, dscratch1, 26
fminm.d f19, f14, f18
csrrs x20, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 11(x8)
fence.i
feq.s x17, f16, f13
csrrs x14, fflags, x0
fmaxm.d f19, f17, f17
csrrs x17, fflags, x0
fsqrt.s f13, f16, dyn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x17, x15, -535
fence.i
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x16
fence.i
li x10, 2415919064
fld f19, 14(x10)
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f19, f19, f13, f14, rup
csrrs x17, fflags, x0
fli.d f16, 32768.0
csrrs x13, fflags, x0
li x12, 2415919040
fsd f13, 0(x12)
csrrs x19, fflags, x0
add x13, x20, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 58
fsgnjn.d f17, f14, f19
csrrs x19, fflags, x0
mulw x19, x18, x17
fence.tso
fmul.d f19, f18, f16, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x19, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x16, fflags, x0
sltiu x14, x17, 284
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f20, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x13, x18, x16
fence.i
fsub.d f19, f17, f17, dyn
csrrs x16, fflags, x0
csrrci x20, fcsr, 4
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 12(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x18, x16
li x8, 2415919036
c.lw x14, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x18
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 3(x12)
fminm.s f20, f17, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x18, 28
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x20, x16
fround.d f17, f19, rtz
csrrs x14, fflags, x0
fence.i
rem x17, x16, x19
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x8)
c.addiw x16, 8
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fcvt.s.d f19, f18, dyn
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x17, f14, f15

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