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
li x13, 0x5310337d317ef10b
li x14, 0x4dcb1ef1db706abe
li x15, 0xc04e4c38e016bf7d
li x16, 0x2ce5178a8ef33682
li x17, 0xd52c1fe64c03d382
li x18, 0x436c0a9df0266b63
li x19, 0x73357cd652884346
li x20, 0x6573c37f7af1e1bd
li x8, 0xa88e4e60f53e0a9e
fmv.d.x f13, x8
li x8, 0xbb2f9a39f0cdb521
fmv.d.x f14, x8
li x8, 0x247dc9b3d0150b7d
fmv.d.x f15, x8
li x8, 0xe17a66e525367c17
fmv.d.x f16, x8
li x8, 0x8c0ee966e8bee311
fmv.d.x f17, x8
li x8, 0x552b5a8d7ca0d681
fmv.d.x f18, x8
li x8, 0xc01a52cd48eb111e
fmv.d.x f19, x8
li x8, 0x63d7fc1877b46c9c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6bf71f8ba8f80546
sd x10, 0(x9)
li x10, 0xaa55847d3d875368
sd x10, 8(x9)
li x10, 0x77fcc81a90b53855
sd x10, 16(x9)
li x10, 0x50406bd9c77789a2
sd x10, 24(x9)
li x10, 0xdbe1685a0d8fee35
sd x10, 32(x9)
li x10, 0x8f24316c6bfe085e
sd x10, 40(x9)
li x10, 0x759ee9e4a2a17533
sd x10, 48(x9)
li x10, 0xa315f1878f231d3a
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
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x19
li x9, 2415919040
lwu x13, 0(x9)
fence.i
mulhsu x15, x15, x15
li x10, 2415919055
c.ld x14, 8(x10)
li x18, 3021961968591007007
csrrw x15, dscratch1, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 15
li x9, 2415919063
c.sd x15, 8(x9)
fmv.x.d x20, f18
csrrs x14, fflags, x0
mulhsu x20, x13, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x9, 2415919056
lb x19, 16(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 9
fsgnjx.d f18, f20, f16
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 11
fence.i
fltq.d x13, f19, f16
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
fclass.d x17, f17
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f15, f17, f14, rmm
csrrs x19, fflags, x0
li x10, 2415919039
c.lw x13, 16(x10)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 15(x12)
csrrs x19, fflags, x0
csrrwi x16, dcsr, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f13, f20, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
rem x20, x20, x20
fence.i
fmsub.d f17, f18, f13, f15, rtz
csrrs x16, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919040
fld f19, 9(x10)
csrrs x20, fflags, x0
li x16, -6300926957512775993
csrrw x15, mtval, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1365471999786844680 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -2840132247388392626 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmadd.s f20, f17, f20, f16, rup
csrrs x13, fflags, x0
srl x20, x15, x17
lui x14, 843776
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x20
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x10)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 15(x10)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f13, x17, dyn
csrrs x16, fflags, x0
c.lui x20, 0xfffe4
add x17, x13, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x19, x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x13, -1059
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x17, x13
li x8, 2415919037
fld f18, 6(x8)
csrrs x16, fflags, x0
sllw x18, x20, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x18, 5
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 12(x12)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
srliw x18, x15, 26
c.lui x16, 0x1b
fence.i
remuw x14, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x20, x18, x20
fdiv.d f17, f19, f15, rup
csrrs x14, fflags, x0
fmax.s f18, f13, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 8
divuw x15, x14, x17
fminm.s f14, f17, f18
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 41
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f18, 2.0
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x13, fflags, x0
fmax.d f19, f15, f17
csrrs x19, fflags, x0
li x8, 2415919070
lw x13, 13(x8)
fmax.s f20, f13, f16
csrrs x14, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x10)
csrrs x15, fflags, x0
csrrci x14, time, 10
c.ebreak
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x18
fence.i
li x8, 2415919039
c.lw x13, 8(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x13
fdiv.d f20, f15, f19, rtz
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -11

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