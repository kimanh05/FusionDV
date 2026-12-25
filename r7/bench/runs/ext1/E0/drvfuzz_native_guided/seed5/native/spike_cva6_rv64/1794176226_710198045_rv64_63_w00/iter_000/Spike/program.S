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
li x13, 0x559a70c60cbddc4d
li x14, 0x961926396cf0c15d
li x15, 0x91f679e888d0df0f
li x16, 0xc0581519ef3fb8ba
li x17, 0x266a1172b915ef50
li x18, 0x7f3dae0757200631
li x19, 0xe18068c8db95a1b5
li x20, 0x785de4088afbddbd
li x8, 0x66a40d055b66bb7d
fmv.d.x f13, x8
li x8, 0x110f81ec7d5d251c
fmv.d.x f14, x8
li x8, 0x50d30ddf95f54369
fmv.d.x f15, x8
li x8, 0x289cce41f2377461
fmv.d.x f16, x8
li x8, 0x900265ee37b78489
fmv.d.x f17, x8
li x8, 0x13861621a882c488
fmv.d.x f18, x8
li x8, 0xd65b5bb88ba84e01
fmv.d.x f19, x8
li x8, 0xd8364f87de10a8d4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x385b0f0828723cd
sd x10, 0(x9)
li x10, 0x5fa74ffd9c8a48ba
sd x10, 8(x9)
li x10, 0x1d860ff0a2994b11
sd x10, 16(x9)
li x10, 0xe745cd6ad0c4baca
sd x10, 24(x9)
li x10, 0xd703bc4eacf9345a
sd x10, 32(x9)
li x10, 0x284dfed5656ac99b
sd x10, 40(x9)
li x10, 0x750cc8643a6bb372
sd x10, 48(x9)
li x10, 0x59dd3dfb1e0a542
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x20, f16
csrrs x17, fflags, x0
fleq.d x17, f13, f18
csrrs x13, fflags, x0
slti x19, x13, -1737
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, dyn
csrrs x13, fflags, x0
csrrci x15, dcsr, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x18
csrrs x14, fflags, x0
fltq.s x14, f16, f14
csrrs x18, fflags, x0
li x9, 2415919048
lhu x17, 3(x9)
c.nop
fmv.x.w x17, f15
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x15
c.or x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9001447695395560303 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -386462127231908789 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x14, f14, f15
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.d f15, f18, rne
csrrs x17, fflags, x0
li x11, 2415919069
c.sd x13, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
divuw x18, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919058
sw x13, 4(x9)
fence.i
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 7(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addiw x15, 14
fmv.x.d x18, f20
csrrs x13, fflags, x0
mulw x17, x19, x15
fcvt.s.wu f16, x13, rne
csrrs x16, fflags, x0
fence.tso
divuw x17, x15, x18
remu x15, x15, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f13, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x10)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x14
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 7(x11)
csrrs x15, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -688
li x12, 2415919062
c.sw x15, 4(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f19, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x18, x18, 4
fence.i
fround.d f17, f17, rup
csrrs x19, fflags, x0
li x11, 2415919035
sb x13, 5(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x19, x15, 365
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, dyn
csrrs x13, fflags, x0
fcvt.s.lu f20, x18, rne
csrrs x16, fflags, x0
froundnx.d f18, f16, rup
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 31
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x18
fence.tso
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x17
fence.i
fcvt.d.s f19, f13
csrrs x13, fflags, x0
fcvt.s.l f20, x20, rup
csrrs x15, fflags, x0
fround.s f17, f14, dyn
csrrs x20, fflags, x0
li x16, -3280970238990016263
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x13, dscratch0, x16
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x20, 747
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 16(x12)
c.addi16sp sp, 16
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x13
c.add x17, x17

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