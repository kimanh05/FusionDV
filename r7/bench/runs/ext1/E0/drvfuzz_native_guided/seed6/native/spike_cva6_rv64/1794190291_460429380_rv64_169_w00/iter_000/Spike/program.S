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
li x13, 0x11c904edad0cb038
li x14, 0x2399dbf8e773c0e5
li x15, 0x16410b8b2f2b9c46
li x16, 0xeb4f8521eccc3354
li x17, 0xb552246912574782
li x18, 0x9b0cc8f518b596f6
li x19, 0xc15ef783b69a6786
li x20, 0x11245c707d8e65a7
li x8, 0x99452205ffa26a19
fmv.d.x f13, x8
li x8, 0x6bcb584e9a46b4c0
fmv.d.x f14, x8
li x8, 0xda97b37c2acf9e82
fmv.d.x f15, x8
li x8, 0x5de6a25d43126c7d
fmv.d.x f16, x8
li x8, 0x120b752555c4f8da
fmv.d.x f17, x8
li x8, 0xda75981df5348e42
fmv.d.x f18, x8
li x8, 0xab552162427103ff
fmv.d.x f19, x8
li x8, 0x56af16bfbe7c5df2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x83f0e8f246d9fa4f
sd x10, 0(x9)
li x10, 0xf756ab89cbfd0d3a
sd x10, 8(x9)
li x10, 0x80c35ba129ba35b1
sd x10, 16(x9)
li x10, 0x111c1f6938b5cdfe
sd x10, 24(x9)
li x10, 0x52bf74713aae0217
sd x10, 32(x9)
li x10, 0x9669fad4254c07ac
sd x10, 40(x9)
li x10, 0xba5a41bd8d69d1a5
sd x10, 48(x9)
li x10, 0xfd46db07574f3d7e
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
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f15, f15, f19
csrrs x18, fflags, x0
fclass.s x14, f18
csrrs x19, fflags, x0
fle.d x15, f18, f18
csrrs x19, fflags, x0
fcvt.lu.s x20, f14, rne
csrrs x17, fflags, x0
divuw x13, x17, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x16, 7696616252541423814
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch1, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x20
c.and x15, x14
mul x13, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919042
fsd f19, 11(x11)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x15, x16, 52
c.li x14, 26
fence.i
fmv.x.d x13, f14
csrrs x16, fflags, x0
fence.i
mulhu x17, x13, x13
li x2, 2415919042
c.sdsp x17, 0(sp)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 7(x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x12)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 6(x11)
csrrs x18, fflags, x0
fcvt.s.lu f18, x18, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 10(x8)
csrrs x14, fflags, x0
addw x16, x15, x18
li x2, 2415919069
c.ldsp x14, 16(sp)
slti x13, x16, 1671
fcvt.wu.d x14, f14, rdn
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, dyn
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x17, x13, 19
c.addi16sp sp, 16
fence.i
fleq.d x20, f18, f19
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
fdiv.d f17, f15, f17, rne
csrrs x18, fflags, x0
fmax.s f15, f15, f13
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rtz
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
divu x19, x15, x14
feq.s x20, f13, f20
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -718
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x19
fminm.s f17, f13, f17
csrrs x18, fflags, x0
divw x18, x15, x14
fence.i
fsqrt.d f15, f17, rdn
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x20, x17
fleq.s x15, f20, f16
csrrs x13, fflags, x0
fsqrt.d f15, f14, rup
csrrs x13, fflags, x0
srliw x20, x20, 9
fmul.d f18, f16, f16, dyn
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
slliw x17, x16, 25
fence.i
li x10, 2415919056
fld f13, 0(x10)
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919057
c.sdsp x17, 8(sp)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x19
remu x18, x15, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
slliw x16, x17, 7
fence.i
c.lui x16, 0xe
fence.i
slliw x17, x17, 11
fence.i
li x2, 2415919044
c.lwsp x13, 8(sp)
remuw x15, x20, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fclass.s x17, f14
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1468800476 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1476808983 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 5(x11)
csrrs x20, fflags, x0
sllw x19, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x16, 8
li x13, 1124176576
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x15, f15, rne
csrrs x15, fflags, x0
fence io, ir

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