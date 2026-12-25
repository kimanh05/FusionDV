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
li x13, 0x1c157ac4948b65b0
li x14, 0xf4994c8b9bf8cd45
li x15, 0xb846110acd6a4cb0
li x16, 0x315c6d37b18fe43f
li x17, 0xb46ca6293ca45e52
li x18, 0xecc67a5262e43bd
li x19, 0xd57c693d7d89e15e
li x20, 0x98aa56b9845d4489
li x8, 0xdf149eba8bcb35c4
fmv.d.x f13, x8
li x8, 0x80d2438665f183ff
fmv.d.x f14, x8
li x8, 0xb7737a9fc6bd5d46
fmv.d.x f15, x8
li x8, 0x340f69dc0ff618d2
fmv.d.x f16, x8
li x8, 0xff0356e5ececf3aa
fmv.d.x f17, x8
li x8, 0x6d31be3eaeb7fa15
fmv.d.x f18, x8
li x8, 0xde6cdd4a1947244a
fmv.d.x f19, x8
li x8, 0xcf5292cff7a1dc04
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb604343953a8a3e0
sd x10, 0(x9)
li x10, 0x43f1554290ea8ed0
sd x10, 8(x9)
li x10, 0x1628c81ceec5dfef
sd x10, 16(x9)
li x10, 0x750957e780764af1
sd x10, 24(x9)
li x10, 0x168bf6f4ab200aac
sd x10, 32(x9)
li x10, 0x3730b09c47dcdb35
sd x10, 40(x9)
li x10, 0xd2372efdf52fe46a
sd x10, 48(x9)
li x10, 0xa4ea2af1d655dab9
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
c.srli x14, 3
fcvt.s.wu f20, x18, dyn
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 14
fcvt.w.d x16, f20, rtz
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fli.d f20, 0x1.0p-7
csrrs x20, fflags, x0
fence.i
fmul.d f18, f17, f18, rmm
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 9(x11)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 12(x12)
fence.i
feq.s x16, f17, f20
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x20
fadd.d f15, f18, f20, dyn
csrrs x19, fflags, x0
lui x14, 503808
fsgnjn.d f13, f14, f17
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fmv.d.x f13, x19
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x15
fclass.d x16, f13
csrrs x18, fflags, x0
froundnx.d f14, f19, rup
csrrs x14, fflags, x0
divu x19, x19, x16
li x10, 2415919063
c.lw x15, 16(x10)
csrrci x13, cycle, 10
mul x13, x18, x17
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x14, x13
li x2, 2415919040
c.lwsp x18, 8(sp)
remuw x19, x20, x19
fence.i
fli.s f19, 0.3125
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3003976859 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 410989933 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x20, 59
fround.s f13, f15, rne
csrrs x18, fflags, x0
fdiv.s f14, f14, f18, rmm
csrrs x17, fflags, x0
addw x18, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x13, -826
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x16, -801
c.srai x13, 11
fnmsub.d f16, f20, f16, f13, rdn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x18
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 2(x8)
fence.i
flt.s x18, f13, f13
csrrs x16, fflags, x0
fence.i
fcvt.s.lu f17, x18, dyn
csrrs x18, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 3(x9)
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, dyn
csrrs x15, fflags, x0
fmadd.d f20, f20, f13, f18, rne
csrrs x13, fflags, x0
mulw x19, x13, x15
feq.s x17, f14, f15
csrrs x16, fflags, x0
fence.i
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 7(x11)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x11)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 4(x11)
csrrs x16, fflags, x0
c.lui x13, 0xffff4
remu x17, x19, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fsgnjn.d f16, f19, f17
csrrs x19, fflags, x0
li x10, 2415919065
sw x18, 12(x10)
fence.i
fminm.d f17, f14, f19
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 7(x8)
csrrs x13, fflags, x0
fround.s f18, f20, rup
csrrs x20, fflags, x0
fence.i
li x11, 2415919054
sb x16, 10(x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fleq.d x19, f15, f13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f19, x14
csrrs x14, fflags, x0
li x8, 2415919064
sd x16, 10(x8)
mulw x19, x18, x13
li x8, 2415919053
lwu x18, 10(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x11)
fence.tso
fcvt.d.lu f14, x13, rdn
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x18
li x12, 2415919051
lbu x13, 11(x12)
fcvt.s.w f15, x18, rtz
csrrs x16, fflags, x0
mulw x19, x19, x14
c.addiw x14, -11
fmax.d f16, f13, f19
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup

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