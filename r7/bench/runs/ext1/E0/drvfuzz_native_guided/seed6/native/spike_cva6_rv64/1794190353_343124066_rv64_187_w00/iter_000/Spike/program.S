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
li x13, 0x74e2a8c98dde9217
li x14, 0xb2cfe88d9124699
li x15, 0x566f83352a0b7cb6
li x16, 0xbb2bbf559c41b236
li x17, 0xd513062fec5e368c
li x18, 0xfbfd51dc6ccc0d2a
li x19, 0x67e70a241f8943fd
li x20, 0x904cfbcd76e9434
li x8, 0xfb59c3c2fed8abef
fmv.d.x f13, x8
li x8, 0x37e8bed86371e32c
fmv.d.x f14, x8
li x8, 0xa2e9ba5f7f3b8109
fmv.d.x f15, x8
li x8, 0x720bcab0b020a4d0
fmv.d.x f16, x8
li x8, 0x917aa5354c22b35c
fmv.d.x f17, x8
li x8, 0x265d9dd2fa40f31e
fmv.d.x f18, x8
li x8, 0x4f76f81d66a33c19
fmv.d.x f19, x8
li x8, 0xe19eed778573926a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x89c252875cab2c1e
sd x10, 0(x9)
li x10, 0x11dae623f697ddbc
sd x10, 8(x9)
li x10, 0xd6eb09e80e991eba
sd x10, 16(x9)
li x10, 0xc9ce907e39fda1b7
sd x10, 24(x9)
li x10, 0x644347a0070e93d4
sd x10, 32(x9)
li x10, 0x45d201df86be44d8
sd x10, 40(x9)
li x10, 0xbe17c914fe3fa133
sd x10, 48(x9)
li x10, 0x512a5b8bdcc4e007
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
fsgnjx.d f14, f16, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x13, x14
fcvt.s.wu f20, x15, rmm
csrrs x19, fflags, x0
divuw x13, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919037
sh x16, 13(x9)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
sll x14, x14, x16
fle.s x16, f16, f16
csrrs x20, fflags, x0
remu x15, x20, x14
remw x14, x20, x18
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
mulhsu x17, x19, x17
fsgnjx.s f19, f16, f20
csrrs x16, fflags, x0
li x11, 2415919065
flw f17, 4(x11)
csrrs x14, fflags, x0
fsub.s f19, f20, f15, dyn
csrrs x20, fflags, x0
divu x15, x14, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x13, x13
fminm.d f18, f14, f15
csrrs x18, fflags, x0
slli x16, x17, 43
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 11(x12)
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fltq.s x15, f19, f17
csrrs x14, fflags, x0
c.ebreak
c.nop
fence.tso
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x17
fence.i
fsqrt.d f18, f15, rne
csrrs x14, fflags, x0
fli.s f13, 1.0
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 13(x10)
fnmadd.d f19, f17, f18, f18, rne
csrrs x18, fflags, x0
fence.i
fence.i
sra x14, x19, x19
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x19
fmul.d f19, f15, f20, dyn
csrrs x18, fflags, x0
remu x18, x13, x13
fence.i
c.mv x18, x15
fadd.d f15, f20, f13, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 10(x12)
c.srli x13, 53
andi x15, x18, 1228
fmv.x.w x20, f16
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f16, f15, f20, rdn
csrrs x17, fflags, x0
fcvt.w.s x20, f16, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.s f20, f19, f14, f18, rne
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fcvt.l.s x16, f18, dyn
csrrs x18, fflags, x0
remuw x15, x15, x13
mulh x16, x20, x16
fclass.d x18, f20
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x18, x19
mulhu x20, x16, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 44
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x15, x13, -203
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 16
fcvt.w.d x19, f18, rup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x19, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 4(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x16
li x15, 119
csrrw x20, fcsr, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919066
sw x18, 15(x9)
li x11, 2415919070
sw x16, 8(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f16, f14, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 7548853619766136343 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2072535330438769639 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x16, x20, -1299
li x17, 0 # SDModel boundary_value: integer boundary operand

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