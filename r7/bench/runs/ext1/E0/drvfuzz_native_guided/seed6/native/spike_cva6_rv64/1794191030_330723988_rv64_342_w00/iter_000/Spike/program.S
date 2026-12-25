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
li x13, 0x17398bb9fa74db39
li x14, 0x8685bbaf045eecc8
li x15, 0xfb19df455fcbebf7
li x16, 0xc94c713779683691
li x17, 0xa7f7032aa832255d
li x18, 0x481b53d18ccf25c4
li x19, 0xb65c2b25b91d677c
li x20, 0xc7158112fbc56018
li x8, 0x52bd298473554d98
fmv.d.x f13, x8
li x8, 0x15ebc63f0f789e58
fmv.d.x f14, x8
li x8, 0xb1b2a9f01f717dfd
fmv.d.x f15, x8
li x8, 0xda0947cbd2036f6
fmv.d.x f16, x8
li x8, 0x5343ae80150038f7
fmv.d.x f17, x8
li x8, 0xe3cf0644080a1923
fmv.d.x f18, x8
li x8, 0x2be1fa49c0ba8dfe
fmv.d.x f19, x8
li x8, 0x52e29345c5f3c561
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x79f923ef45b4e4b4
sd x10, 0(x9)
li x10, 0x2c91a568fc41ba6c
sd x10, 8(x9)
li x10, 0x8ad3860ba2df8ab5
sd x10, 16(x9)
li x10, 0x52f8875b62d05bc0
sd x10, 24(x9)
li x10, 0xdf49a7b5681101
sd x10, 32(x9)
li x10, 0xde01675b0a9013a
sd x10, 40(x9)
li x10, 0x7adca61f7e38b9f6
sd x10, 48(x9)
li x10, 0xfc2a131d1a38665a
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
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x19, -1468
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
lui x19, 32768
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x13, f14, f13
csrrs x17, fflags, x0
csrrci x14, mscratch, 8
fleq.s x15, f20, f13
csrrs x19, fflags, x0
c.sub x13, x13
fround.d f16, f14, rmm
csrrs x19, fflags, x0
sub x13, x17, x20
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x15
li x14, -4335764632539632668
csrrw x13, cycle, x14
fltq.s x13, f19, f15
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x20, fflags, x0
divu x14, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x10)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
fleq.s x17, f16, f16
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x18, x15
fmax.s f14, f17, f18
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x15
fcvtmod.w.d x17, f20, rtz
csrrs x16, fflags, x0
fround.d f20, f15, dyn
csrrs x18, fflags, x0
fli.d f13, 0x1.0p-15
csrrs x13, fflags, x0
li x13, 6054428795291775506
csrrc x13, mtval2, x13
c.nop
fminm.d f18, f16, f13
csrrs x18, fflags, x0
li x10, 2415919041
c.ld x15, 16(x10)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 5(x10)
csrrs x18, fflags, x0
fmul.s f13, f19, f15, dyn
csrrs x16, fflags, x0
fsqrt.d f13, f13, rne
csrrs x16, fflags, x0
fence.i
fmadd.s f15, f16, f20, f17, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032
lw x20, 13(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x16, 8
li x2, 2415919057
c.sdsp x16, 0(sp)
sraiw x13, x13, 27
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919041
fld f14, 14(x12)
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 6(x12)
csrrs x13, fflags, x0
fmax.s f17, f15, f15
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 9
fmv.x.d x17, f19
csrrs x20, fflags, x0
fence.i
c.add x17, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 10
xor x18, x19, x19
fle.d x20, f19, f14
csrrs x14, fflags, x0
mulw x14, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x13
li x2, 2415919052
c.swsp x16, 4(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x17
li x10, 2415919059
fsd f16, 6(x10)
csrrs x14, fflags, x0
fcvt.d.w f19, x18
csrrs x19, fflags, x0
c.nop
li x12, 2415919032
fsw f16, 16(x12)
csrrs x17, fflags, x0
fmadd.s f17, f13, f13, f18, dyn
csrrs x13, fflags, x0
c.and x13, x14
c.and x14, x13
divu x17, x14, x18
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x17, x19, 56
fle.d x13, f19, f15
csrrs x20, fflags, x0
fence.i
rem x13, x15, x13
fcvt.s.w f19, x19, dyn
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x13, x17
divuw x18, x17, x20
fcvt.lu.s x20, f15, rne
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 6(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x19
li x18, 7146401535185727836
csrrc x15, cycle, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.wu f17, x19, rne
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x15, x17, x17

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