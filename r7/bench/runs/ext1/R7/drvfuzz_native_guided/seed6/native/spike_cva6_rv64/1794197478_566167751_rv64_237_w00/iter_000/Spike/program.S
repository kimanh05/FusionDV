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
li x13, 0x8afd9f7cd9cbb84a
li x14, 0x88c0db9f9b9190f2
li x15, 0xa33ddbfbe16f27e1
li x16, 0x574d27e7be87bf60
li x17, 0xb781e7842e4df34f
li x18, 0x332cc3b1cd289013
li x19, 0x1b232e10f2779e14
li x20, 0x193edfba705f83bb
li x8, 0x9f8f8c701ddd1f7c
fmv.d.x f13, x8
li x8, 0x528228219583190c
fmv.d.x f14, x8
li x8, 0xcc84433e6e2f2820
fmv.d.x f15, x8
li x8, 0x41faf27d02101031
fmv.d.x f16, x8
li x8, 0xd14ed28430aa3c61
fmv.d.x f17, x8
li x8, 0xed815728f4e2dc91
fmv.d.x f18, x8
li x8, 0xcc1264245f83b8ab
fmv.d.x f19, x8
li x8, 0x30b0470ef7b6543d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x51ddf55da60a41bf
sd x10, 0(x9)
li x10, 0xd53ffc94bee3c66f
sd x10, 8(x9)
li x10, 0x772ed3be9b05eeac
sd x10, 16(x9)
li x10, 0xf4f3ae150a189982
sd x10, 24(x9)
li x10, 0x1b7b51b0ae08246e
sd x10, 32(x9)
li x10, 0xa9dc5cb6be519425
sd x10, 40(x9)
li x10, 0x7d39d536e85a6022
sd x10, 48(x9)
li x10, 0xe6ae7e64c858d489
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
fmsub.s f15, f19, f14, f17, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -28
divuw x17, x16, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 8(x8)
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x16
fcvt.s.w f15, x20, rdn
csrrs x19, fflags, x0
li x11, 2415919047
lhu x18, 0(x11)
and x18, x20, x18
fnmsub.d f13, f13, f14, f14, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1503477337 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2589559793 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x19
mulhu x15, x20, x17
c.srli x15, 24
fsgnjx.d f20, f17, f16
csrrs x13, fflags, x0
fmax.d f17, f18, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f13, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f13, f16, f16, f17, rup
csrrs x20, fflags, x0
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f15, f14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9118332766053266725 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -5970363226749592059 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x15, x13
rem x15, x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
sll x15, x19, x19
srli x20, x18, 51
fli.s f17, nan
csrrs x15, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, -13
fcvt.lu.d x14, f20, rne
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x17
fli.s f20, 3.0
csrrs x17, fflags, x0
fence.i
divuw x18, x13, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.d x16, f17
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
fence.i
c.li x17, -26
fmaxm.d f16, f18, f18
csrrs x19, fflags, x0
li x20, 30
csrrw x18, fflags, x20
fence.i
sraw x13, x16, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x13, cycle, 30
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x9)
srliw x17, x13, 20
fadd.s f20, f20, f16, dyn
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fli.d f16, 3.0
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x13, x19
fence.i
fence.i
fmul.d f19, f17, f18, rne
csrrs x18, fflags, x0
fleq.s x20, f20, f20
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrwi x16, time, 13
li x10, 2415919072
sb x14, 3(x10)
srlw x20, x19, x20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fnmadd.s f17, f13, f17, f17, dyn
csrrs x13, fflags, x0
li x17, 1
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x13, frm, x17
li x16, 16
csrrw x19, fcsr, x16
fcvt.l.d x13, f13, rup
csrrs x14, fflags, x0
fli.s f14, 0x1.0p-3
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919041
flw f13, 12(x9)
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x18, x20
fle.s x15, f20, f17
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x16
andi x19, x15, -1712
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x19, x16
mulh x17, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x16, x19, x14
fmsub.s f13, f17, f13, f13, dyn
csrrs x17, fflags, x0
fmv.x.d x20, f20
csrrs x18, fflags, x0
fcvt.s.d f16, f19, rtz
csrrs x19, fflags, x0
c.sub x13, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fmv.w.x f13, x20
csrrs x20, fflags, x0
fsgnjx.s f17, f15, f16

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