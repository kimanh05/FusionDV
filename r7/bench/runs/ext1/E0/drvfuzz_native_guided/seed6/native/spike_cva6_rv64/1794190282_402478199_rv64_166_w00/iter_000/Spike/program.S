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
li x13, 0xc8853ded333b7232
li x14, 0xb0de6fccb6d726f2
li x15, 0x341c0bec23267349
li x16, 0xbe2a26206c1a592d
li x17, 0x5bca627c4c400418
li x18, 0xcc7a83911bf52bc
li x19, 0xa2f17edc63735f52
li x20, 0xb3556ec088b6fdb3
li x8, 0x2c0c03ddc96b9209
fmv.d.x f13, x8
li x8, 0x182a4910c14a1bf6
fmv.d.x f14, x8
li x8, 0x5d582da77d15e26f
fmv.d.x f15, x8
li x8, 0x3bd05868701c079c
fmv.d.x f16, x8
li x8, 0x64c50c2be787190a
fmv.d.x f17, x8
li x8, 0xb827325e0daa608c
fmv.d.x f18, x8
li x8, 0x4343a8eb958716
fmv.d.x f19, x8
li x8, 0xf06286f0aa17f245
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x58ddf8187b96cd57
sd x10, 0(x9)
li x10, 0x6b0faed7941f7dbd
sd x10, 8(x9)
li x10, 0x384abbf8b18f35b8
sd x10, 16(x9)
li x10, 0xc1c2af2a546b0104
sd x10, 24(x9)
li x10, 0xecc89dca610ac5fe
sd x10, 32(x9)
li x10, 0xe886cf7fa94568b2
sd x10, 40(x9)
li x10, 0x8314cfa218995f04
sd x10, 48(x9)
li x10, 0x1f5f0f9bb0be065b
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
li x17, 0 # SDModel boundary_value: integer boundary operand
xor x20, x17, x19
fence.i
divuw x14, x20, x19
fli.d f17, 0.375
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919048
lb x20, 15(x10)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 2(x10)
fdiv.d f18, f17, f18, rne
csrrs x18, fflags, x0
fence.i
fsub.d f15, f18, f13, rup
csrrs x14, fflags, x0
li x15, 4378967065638613143
csrrc x15, mtval, x15
c.mv x17, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x19
li x11, 2415919056
c.ld x14, 8(x11)
fcvt.d.wu f19, x15
csrrs x13, fflags, x0
andi x17, x15, 938
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
fmul.d f20, f17, f18, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x18, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919037
c.sw x13, 4(x8)
fadd.s f18, f18, f14, rne
csrrs x18, fflags, x0
fli.s f13, 8.0
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x20, x15, x13
fmaxm.s f13, f17, f13
csrrs x18, fflags, x0
sltiu x17, x14, -1978
fence.tso
slt x18, x18, x16
li x18, -9223372036854775793
csrrc x18, mcause, x18
li x10, 2415919065
fld f15, 0(x10)
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, dyn
csrrs x20, fflags, x0
fence.i
c.and x13, x14
fltq.s x17, f15, f15
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x13
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrwi x18, mcause, 5
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x13, -790
fmv.w.x f13, x14
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f14, f20, f16, rup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x15, x18, 41
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919051
sd x18, 7(x11)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
fsub.s f20, f19, f20, dyn
csrrs x19, fflags, x0
sraiw x19, x17, 21
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x16, x19
mulhu x17, x19, x18
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x16
fcvt.l.d x15, f16, dyn
csrrs x18, fflags, x0
slt x16, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033
c.ld x15, 0(x9)
fence.i
li x12, 2415919053
c.sd x14, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f18, f15, f17, rup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x15
c.addi x14, 26
c.andi x13, -10
fence.i
sllw x19, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.d f15, f20, rne
csrrs x19, fflags, x0
c.li x20, 16
li x12, 2415919046
fsd f15, 16(x12)
csrrs x13, fflags, x0
fcvt.d.wu f16, x15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
and x20, x15, x18
fcvt.s.wu f19, x20, dyn
csrrs x20, fflags, x0
fnmsub.d f19, f13, f13, f17, dyn
csrrs x13, fflags, x0
c.addw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f14, f17, f17
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x15, 33
c.xor x13, x15
fnmadd.d f18, f14, f13, f19, dyn
csrrs x14, fflags, x0
c.lui x18, 0xffff3
fsqrt.s f20, f20, rne
csrrs x14, fflags, x0
c.nop
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x18
li x2, 2415919052
c.swsp x16, 8(sp)
li x18, 5606963254816523704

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