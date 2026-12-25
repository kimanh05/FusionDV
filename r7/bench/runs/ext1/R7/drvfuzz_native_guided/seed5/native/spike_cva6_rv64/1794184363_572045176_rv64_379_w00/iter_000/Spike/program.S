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
li x13, 0xb3327c91982d942f
li x14, 0xc97c5bab16d02d66
li x15, 0x6f75ff7a3b236098
li x16, 0xca90f3c74a16977a
li x17, 0x44d1d5a16cbade31
li x18, 0x62fb712963ef8808
li x19, 0x719012948bf6bc26
li x20, 0x5960f3f70d6d9bd6
li x8, 0x35dba900f630b24a
fmv.d.x f13, x8
li x8, 0xc60296493a664ba7
fmv.d.x f14, x8
li x8, 0xf50633b20f2d8c51
fmv.d.x f15, x8
li x8, 0x588e02dd7fbac578
fmv.d.x f16, x8
li x8, 0x9f1fb8f093181b58
fmv.d.x f17, x8
li x8, 0x6de7382ab4da2902
fmv.d.x f18, x8
li x8, 0xfb1e5d51de46844f
fmv.d.x f19, x8
li x8, 0xaaca00724912ee38
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0dab8226b7bfe0d
sd x10, 0(x9)
li x10, 0xb573e3e6f19d8935
sd x10, 8(x9)
li x10, 0x932d13bf79f2a03d
sd x10, 16(x9)
li x10, 0x7c53b55066e9a99c
sd x10, 24(x9)
li x10, 0x3048c30b51105826
sd x10, 32(x9)
li x10, 0x6e8c3b8a63860be7
sd x10, 40(x9)
li x10, 0xd1a7f9a22342bc76
sd x10, 48(x9)
li x10, 0xba106ff468abe959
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
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919057
sh x18, 4(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3123620444 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 495372935 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f19, f18, f19
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x15, x16
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
c.li x18, 11
c.addi16sp sp, 16
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x13
li x8, 2415919054
lb x18, 11(x8)
csrrci x19, time, 12
li x10, 2415919039
ld x15, 16(x10)
fence.i
li x12, 2415919055
sw x20, 1(x12)
li x19, 6882263905841486632
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x19
c.or x15, x13
fle.s x18, f20, f18
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x20
remu x18, x13, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
fence.i
fcvt.s.w f18, x15, rne
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x17
fence.i
fence.i
div x17, x15, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x19
li x8, 2415919051
sw x17, 4(x8)
fence.i
srai x16, x16, 53
remu x14, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fmin.s f15, f14, f20
csrrs x14, fflags, x0
fsgnjx.s f14, f19, f20
csrrs x16, fflags, x0
c.add x13, x20
c.slli x17, 11
fcvt.s.w f14, x19, rdn
csrrs x18, fflags, x0
slli x16, x16, 1
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 0(x8)
fence.i
li x9, 2415919047
c.ld x15, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x20, x15, x15
fnmsub.s f18, f13, f17, f17, rdn
csrrs x16, fflags, x0
fminm.d f17, f18, f15
csrrs x18, fflags, x0
flt.d x20, f14, f14
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rdn
csrrs x17, fflags, x0
fnmadd.d f15, f20, f20, f14, rmm
csrrs x19, fflags, x0
fcvt.w.s x18, f19, rne
csrrs x20, fflags, x0
fnmsub.s f18, f20, f20, f15, rne
csrrs x18, fflags, x0
c.mv x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919058
c.lwsp x16, 0(sp)
fsgnjx.d f15, f14, f19
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 1092
srai x14, x17, 18
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x13, x13, 1505
slli x19, x17, 61
mul x20, x17, x20
rem x14, x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
add x20, x15, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x18
c.srai x13, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x16, x14, x16
fli.d f16, nan
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 15
xori x14, x18, -741
li x8, 2415919071
c.sd x13, 16(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.d x19, f14, f13
csrrs x16, fflags, x0
fmv.d.x f20, x14
csrrs x20, fflags, x0
fround.s f13, f17, rtz
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, rtz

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