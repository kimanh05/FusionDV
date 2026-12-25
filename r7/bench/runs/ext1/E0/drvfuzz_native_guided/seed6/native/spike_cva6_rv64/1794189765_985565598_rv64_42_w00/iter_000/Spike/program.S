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
li x13, 0x3704612e896dc8f7
li x14, 0xce37398f5a772ecd
li x15, 0x205d854b3bd9d8f4
li x16, 0xdc3da223ce365ecf
li x17, 0x33596072112be5f0
li x18, 0x392a12ebe558947c
li x19, 0x626dec88cd7d5cb3
li x20, 0x7f65e8eb45cd7f77
li x8, 0x5366d373a820e341
fmv.d.x f13, x8
li x8, 0x53f678784ce77178
fmv.d.x f14, x8
li x8, 0x3a7a32c72cbe542d
fmv.d.x f15, x8
li x8, 0xe9db81553ccd7e44
fmv.d.x f16, x8
li x8, 0xcac6cbd72092a6db
fmv.d.x f17, x8
li x8, 0xe3ef02d62d7fc714
fmv.d.x f18, x8
li x8, 0xe7cbd022761b64c
fmv.d.x f19, x8
li x8, 0xd4c1a005ac85a9f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ebd17862a395e53
sd x10, 0(x9)
li x10, 0x9351aa42e3f9fd5
sd x10, 8(x9)
li x10, 0x8549442e8b758a63
sd x10, 16(x9)
li x10, 0x1cbc729ed75b1f9c
sd x10, 24(x9)
li x10, 0xbb5d5fcfb8d843a9
sd x10, 32(x9)
li x10, 0x28d193ebab1d95b3
sd x10, 40(x9)
li x10, 0x2a49f1d1834613d8
sd x10, 48(x9)
li x10, 0x6b046acf2ec1b809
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
divu x15, x15, x14
c.li x19, -18
li x8, 2415919040
sw x15, 1(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
or x17, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x19, f16, rmm
csrrs x14, fflags, x0
fli.d f17, nan
csrrs x15, fflags, x0
c.nop
fmax.s f14, f19, f20
csrrs x19, fflags, x0
froundnx.d f15, f15, rtz
csrrs x18, fflags, x0
c.li x15, 7
fcvt.lu.s x14, f20, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4252807179116863239 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x16, x17, x19
fsub.s f15, f14, f20, rmm
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x13, x18, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x14
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence ow, o
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x15, 32
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 4(x10)
csrrs x20, fflags, x0
fmaxm.d f14, f18, f14
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 0(x8)
c.andi x13, -16
feq.s x14, f13, f13
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x18
sllw x19, x15, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x17
lui x18, 167936
c.and x13, x14
c.mv x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x16
fminm.s f14, f17, f17
csrrs x20, fflags, x0
mul x16, x19, x19
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x14, x14
fltq.d x13, f18, f15
csrrs x13, fflags, x0
c.lui x19, 0xfffe5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1073734111 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sub x13, x13, x18
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x12)
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f14, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x19, x13
fli.s f14, 0.75
csrrs x16, fflags, x0
fmv.w.x f19, x19
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6135007491636430849 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1058452657257701288 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 158
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x20
add x14, x13, x14
fleq.d x16, f18, f16
csrrs x13, fflags, x0
fmv.x.w x14, f14
csrrs x17, fflags, x0
lui x14, 978944
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x13, x14, x18
fence.i
fsgnj.s f14, f17, f14
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x11)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 14(x8)
rem x18, x20, x20
fence.i
froundnx.s f17, f17, rdn
csrrs x19, fflags, x0
fcvt.s.w f18, x13, rdn
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x15, x13, 31
flt.d x17, f20, f14
csrrs x14, fflags, x0
c.mv x15, x13
fcvtmod.w.d x20, f16, rtz
csrrs x20, fflags, x0
fence.i
div x15, x16, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x14, x19
fence.i
li x2, 2415919043
c.ldsp x18, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x15, x13
fence.i
csrrci x15, mtval, 8
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
c.subw x13, x14
lui x17, 1007616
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