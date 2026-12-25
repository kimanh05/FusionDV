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
li x13, 0xf17f4d6474bac9a5
li x14, 0x303ad6dbfae526fc
li x15, 0x24b524b76f52d5ec
li x16, 0x2a6683a285138222
li x17, 0xb8e100ca54a432e4
li x18, 0x1430e742e498e407
li x19, 0x137972587aa6d97f
li x20, 0xe8ce6eb21252ce6b
li x8, 0x1d2e74c09926de6d
fmv.d.x f13, x8
li x8, 0xd8a3ef59407af77d
fmv.d.x f14, x8
li x8, 0x199f8c3bc38776f4
fmv.d.x f15, x8
li x8, 0x8c22ab393c3d3caa
fmv.d.x f16, x8
li x8, 0xbb53f5df2ffa5ba9
fmv.d.x f17, x8
li x8, 0x7233d800570569a5
fmv.d.x f18, x8
li x8, 0xb5ae6eda174e2020
fmv.d.x f19, x8
li x8, 0xb3f2a4d0d4468257
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x91585d8698b5a5a9
sd x10, 0(x9)
li x10, 0xcc1835ab7e86b7dd
sd x10, 8(x9)
li x10, 0x6a0304bd3b4b5161
sd x10, 16(x9)
li x10, 0xdacf6d04c9a844a8
sd x10, 24(x9)
li x10, 0xcf98399d0723b8fb
sd x10, 32(x9)
li x10, 0xdbd007f83d439709
sd x10, 40(x9)
li x10, 0xda469c0a6a6e64e0
sd x10, 48(x9)
li x10, 0x3c64a6b937daacf2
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
li x12, 2415919039
c.sw x15, 8(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, rup
csrrs x14, fflags, x0
fnmadd.d f13, f20, f19, f13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1768191520 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 509052008 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvtmod.w.d x16, f13, rtz
csrrs x14, fflags, x0
feq.s x15, f18, f19
csrrs x20, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x18
sltiu x15, x15, -1782
mulw x14, x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
remu x16, x13, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x16, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x19
fcvt.d.wu f19, x19
csrrs x13, fflags, x0
fcvt.d.wu f19, x17
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 8(x8)
fence.i
c.mv x15, x20
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919038
lhu x17, 10(x9)
div x16, x19, x16
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 946158788 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2228723619 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x13, dpc, 3
fleq.d x16, f19, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x16, f13, f19
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
fnmsub.d f14, f16, f16, f20, rmm
csrrs x16, fflags, x0
fsgnj.s f19, f13, f13
csrrs x17, fflags, x0
fdiv.s f19, f18, f17, rdn
csrrs x19, fflags, x0
fence.i
csrrwi x17, dcsr, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919065
flw f14, 11(x9)
csrrs x18, fflags, x0
fnmsub.d f15, f16, f15, f14, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addiw x13, 1
fence.i
li x2, 2415919055
c.sdsp x13, 16(sp)
c.addiw x15, 14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x18, 373
li x18, -7844379446472821099
csrrc x13, time, x18
fleq.d x13, f14, f16
csrrs x16, fflags, x0
li x12, 2415919040
c.sd x15, 8(x12)
remuw x14, x16, x14
fcvt.d.wu f13, x16
csrrs x15, fflags, x0
sltu x13, x15, x19
li x9, 2415919065
c.ld x14, 8(x9)
fmadd.s f14, f18, f13, f19, rne
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 37
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x15
fle.d x13, f16, f15
csrrs x16, fflags, x0
li x2, 2415919044
c.swsp x14, 0(sp)
fence.i
fcvt.s.lu f20, x19, dyn
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 7
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 7(x10)
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 1(x11)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x14
li x12, 2415919072
lbu x13, 10(x12)
fence.i
c.or x14, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x20, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 6
fence.i
divuw x14, x14, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 0(x11)
csrrwi x14, mcause, 4
li x11, 2415919058
flw f15, 12(x11)
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x13, x13, x17
lui x19, 610304
fclass.d x16, f17
csrrs x14, fflags, x0
fmul.d f15, f20, f17, dyn
csrrs x18, fflags, x0
fence.i
fsgnj.d f20, f20, f20
csrrs x19, fflags, x0
fadd.s f18, f19, f20, dyn
csrrs x18, fflags, x0
c.lui x18, 0xfffea
fence.i
c.andi x14, 4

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