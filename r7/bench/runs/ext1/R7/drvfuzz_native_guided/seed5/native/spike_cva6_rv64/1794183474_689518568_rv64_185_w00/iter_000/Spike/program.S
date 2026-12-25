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
li x13, 0xafb4cc17bd6f5bad
li x14, 0x879e637404565109
li x15, 0xab3b60d63ede78e6
li x16, 0x896b8938a3b7ed08
li x17, 0x7d17ab8554aaf079
li x18, 0xf4ea9086775fe558
li x19, 0x241772f1cf6c3d9b
li x20, 0x842618f10b27019b
li x8, 0x211555b7e223318a
fmv.d.x f13, x8
li x8, 0x43ac73b8fa3012d5
fmv.d.x f14, x8
li x8, 0x85716ce66a3b4de0
fmv.d.x f15, x8
li x8, 0x73bd3371cd7ae1b
fmv.d.x f16, x8
li x8, 0xff65a6884f41a12
fmv.d.x f17, x8
li x8, 0x63e74a0c81b3407c
fmv.d.x f18, x8
li x8, 0x5fc86e9825f7bfa7
fmv.d.x f19, x8
li x8, 0x718c5257294e303f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1364650d540e61f3
sd x10, 0(x9)
li x10, 0x8af1f0023b1a40f7
sd x10, 8(x9)
li x10, 0xbc85af9e6b07239b
sd x10, 16(x9)
li x10, 0xf76db95df3fad29
sd x10, 24(x9)
li x10, 0xde67c8965088a5a0
sd x10, 32(x9)
li x10, 0x912ba5a1c390acb
sd x10, 40(x9)
li x10, 0x4caa7adf8c303bbb
sd x10, 48(x9)
li x10, 0xb828398e834c82ee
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
xor x15, x18, x18
li x16, 0
csrrw x15, frm, x16
fnmadd.d f19, f18, f16, f15, rup
csrrs x16, fflags, x0
fmv.d.x f16, x18
csrrs x20, fflags, x0
mulhsu x14, x14, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
sraiw x16, x20, 14
li x20, 1 # SDModel boundary_value: integer boundary operand
c.slli x20, 59
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x19
li x9, 2415919060
lhu x14, 15(x9)
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x17, x19
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
c.nop
csrrci x15, dpc, 21
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919034
c.sdsp x20, 8(sp)
li x12, 2415919043
fsd f15, 5(x12)
csrrs x19, fflags, x0
fdiv.s f20, f17, f16, rmm
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x20
fnmsub.s f16, f17, f17, f14, dyn
csrrs x15, fflags, x0
addi x13, x19, 808
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
remu x14, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x14, x19, x20
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919067
fsd f20, 10(x10)
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x15, x13
fclass.d x20, f13
csrrs x17, fflags, x0
csrrwi x20, frm, 15
fmv.x.w x19, f16
csrrs x18, fflags, x0
c.srli x13, 48
fence.i
remuw x18, x19, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x17, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 44
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x18, x19
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x18, x15, x18
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 8
fmaxm.d f17, f17, f19
csrrs x17, fflags, x0
fence.i
li x9, 2415919034
lhu x13, 8(x9)
mulh x18, x14, x19
fli.d f17, 1.25
csrrs x15, fflags, x0
srliw x13, x17, 24
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rup
csrrs x19, fflags, x0
fcvt.lu.s x20, f15, rdn
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x20, x20, x18
fsqrt.d f15, f17, rup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
fle.s x17, f16, f18
csrrs x17, fflags, x0
fleq.d x15, f18, f18
csrrs x14, fflags, x0
fmv.w.x f14, x18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f13, f19, f13, f15, dyn
csrrs x17, fflags, x0
li x12, 2415919033
lh x14, 14(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x16
fmax.d f19, f16, f20
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2643758451 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3621158577 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
srai x16, x16, 41
fmv.d.x f16, x18
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x17
c.lui x20, 0xfffe1
fround.d f15, f20, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919053
sd x19, 16(x11)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
c.li x15, 29
fence.i
fsgnjn.s f20, f14, f14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x13, fflags, x0
remu x20, x20, x18
fcvt.s.lu f20, x19, dyn
csrrs x14, fflags, x0
fmin.s f19, f17, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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