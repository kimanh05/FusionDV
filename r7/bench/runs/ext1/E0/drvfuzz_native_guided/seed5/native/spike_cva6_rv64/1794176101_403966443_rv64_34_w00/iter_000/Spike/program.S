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
li x13, 0x34e7336b2486c2e6
li x14, 0x7ef88d72bf78c56e
li x15, 0x853116aa841ecea9
li x16, 0x78d7169f8bc3075e
li x17, 0x67ea2458f6a9e3c
li x18, 0x4e0eab6217636ee0
li x19, 0x63b2bfb9aacc2126
li x20, 0x4e98aedee63d670
li x8, 0xa3f15ec252d75c74
fmv.d.x f13, x8
li x8, 0xe97cbff360d46c
fmv.d.x f14, x8
li x8, 0xf5f7460a02c54a48
fmv.d.x f15, x8
li x8, 0x295fdc3afc36d4a
fmv.d.x f16, x8
li x8, 0xca6e9f6588f16659
fmv.d.x f17, x8
li x8, 0xf9d4a5ef7f248468
fmv.d.x f18, x8
li x8, 0x64f1f67123cde7af
fmv.d.x f19, x8
li x8, 0xd8b5d34d46d91881
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7686a96ac17d591a
sd x10, 0(x9)
li x10, 0x12e3ced7a7b6739c
sd x10, 8(x9)
li x10, 0xadfea8b4d81db10e
sd x10, 16(x9)
li x10, 0x11ad6b94e4a4b99f
sd x10, 24(x9)
li x10, 0x5d4bf4ba95041651
sd x10, 32(x9)
li x10, 0x3addf4dbb9da6ed1
sd x10, 40(x9)
li x10, 0x7cc43fc08bddd198
sd x10, 48(x9)
li x10, 0x3cb1499b95a434ce
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f19, f18, f18, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x18, 42
fsgnjn.d f16, f20, f16
csrrs x20, fflags, x0
fli.s f17, 0.75
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x13, 25
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x13, fflags, 31
lui x15, 131072
fsgnjx.s f15, f19, f15
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rtz
csrrs x20, fflags, x0
c.li x14, 7
fleq.s x16, f17, f19
csrrs x17, fflags, x0
c.subw x14, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x20
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x14, fflags, x0
fmaxm.d f18, f14, f18
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
c.li x13, 1
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 8
fence.tso
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rne
csrrs x20, fflags, x0
fmv.x.d x19, f19
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x14, fflags, x0
c.srai x15, 36
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x13, x13
fence.i
fsqrt.s f20, f18, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fsqrt.s f18, f19, rtz
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x15, fflags, x0
fleq.d x18, f15, f17
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x14, x14
li x16, 6184164633153067935
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3487089764 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1182213552 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x16, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 12(x11)
mul x15, x15, x14
fcvt.s.wu f13, x19, rdn
csrrs x19, fflags, x0
fmin.d f13, f19, f14
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x9)
divu x15, x18, x15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.w.x f14, x19
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x17, x15, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x20, x18
li x20, 21
csrrs x13, fflags, x20
fence.i
li x12, 2415919071
sw x19, 6(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, dyn
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x19, x17, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x15, x15, x15
fence iow, w
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x18
c.andi x15, 1
c.or x13, x13
div x14, x15, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 1
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x17, x13
fsqrt.s f15, f16, rup
csrrs x18, fflags, x0
li x12, 2415919060
lbu x16, 0(x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x14, f13, f13
csrrs x14, fflags, x0
fence.i
c.nop
xori x18, x18, 795
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x20, 108
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x17, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f17, f13, f20
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x20, dcsr, 0
c.nop
div x14, x18, x17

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