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
li x13, 0xad6eea59ebcf9976
li x14, 0xa2e7bb0dc24d6712
li x15, 0x2f9377eba8cece06
li x16, 0xc1103e9ca3d8b239
li x17, 0x8ec86932b3e8ff18
li x18, 0xf6dc6e4db9f0510d
li x19, 0x6e43544b5aca896f
li x20, 0xea9fb1e5e931c6
li x8, 0xb6c586789c2d787c
fmv.d.x f13, x8
li x8, 0xd2266878eb597c60
fmv.d.x f14, x8
li x8, 0x58aaf322f7f316ce
fmv.d.x f15, x8
li x8, 0x35c276003a59387a
fmv.d.x f16, x8
li x8, 0xe73ee82b769c07a4
fmv.d.x f17, x8
li x8, 0x106aa491580e102c
fmv.d.x f18, x8
li x8, 0xf6b82346a49c9596
fmv.d.x f19, x8
li x8, 0xc731ec3876f79bef
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcaa3d1c17dc1179d
sd x10, 0(x9)
li x10, 0x7ecf7cf3a1a306c
sd x10, 8(x9)
li x10, 0x37ae739d4778a7f3
sd x10, 16(x9)
li x10, 0x33c1e32c24124808
sd x10, 24(x9)
li x10, 0x34fcfc6a40c56ea2
sd x10, 32(x9)
li x10, 0xee079c68b07a56c
sd x10, 40(x9)
li x10, 0x23a78d9f8744229e
sd x10, 48(x9)
li x10, 0xc6d5bb623f9d66cd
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
fmin.s f19, f15, f16
csrrs x20, fflags, x0
sra x20, x18, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x14, x13, x16
fdiv.d f17, f17, f17, dyn
csrrs x15, fflags, x0
fence.i
c.srli x15, 47
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x12, 2415919062
ld x13, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x20
csrrsi x17, mtval2, 22
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1162495765606541424 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3341851022581725802 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
sltu x15, x14, x14
fleq.d x17, f18, f16
csrrs x15, fflags, x0
fence.i
xor x15, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919068
lbu x13, 9(x10)
mulhsu x18, x16, x20
c.lui x20, 0x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fence.i
fmax.d f16, f18, f17
csrrs x16, fflags, x0
fence.i
c.addi16sp sp, 16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x14, x20
fence.i
fsgnjn.s f19, f18, f17
csrrs x18, fflags, x0
fcvt.s.wu f19, x13, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
c.xor x13, x14
fmv.w.x f19, x18
csrrs x18, fflags, x0
c.addiw x13, -26
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x13, x14, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x13, fflags, x0
li x2, 2415919068
c.sdsp x15, 8(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x13, x16, x15
fence.i
fsgnj.s f20, f18, f18
csrrs x15, fflags, x0
fmul.d f16, f20, f14, rne
csrrs x16, fflags, x0
c.li x18, -12
li x8, 2415919055
fld f13, 4(x8)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 10(x12)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
mulw x13, x14, x19
fround.d f14, f13, rne
csrrs x18, fflags, x0
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x9)
csrrs x13, fflags, x0
addw x16, x17, x13
fcvt.d.w f14, x18
csrrs x18, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 1124121308
csrrw x13, dcsr, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x16
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
c.srai x14, 8
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x15
remuw x17, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2257481615 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x15, x14
fmaxm.s f18, f13, f18
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f20, f14, f19
csrrs x19, fflags, x0
srai x20, x15, 13
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x18
fence.i
fadd.s f16, f19, f19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f19, f16, f18, rne
csrrs x14, fflags, x0
fmsub.d f14, f20, f14, f19, rmm
csrrs x14, fflags, x0
li x13, 8652750277942643276
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, dpc, x13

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