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
li x13, 0xba963c10e211e28f
li x14, 0x2170075873997095
li x15, 0xe8db47313a2a9c5d
li x16, 0x6ece862af24082a4
li x17, 0x85cc1ee230d0fb47
li x18, 0x316b34c0d195b086
li x19, 0x4298bfecd122ae65
li x20, 0x2805a67ec56c3e51
li x8, 0x72c311285fa6bb70
fmv.d.x f13, x8
li x8, 0x3dadac92b0152927
fmv.d.x f14, x8
li x8, 0x9f7be5bd8372d558
fmv.d.x f15, x8
li x8, 0xc5cc8327cbe6e620
fmv.d.x f16, x8
li x8, 0x84ec2031d4f349b7
fmv.d.x f17, x8
li x8, 0xf92956a7806c79b6
fmv.d.x f18, x8
li x8, 0x85370e8381b32fa6
fmv.d.x f19, x8
li x8, 0xb4e782869e57eb41
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf04b27afb95a3919
sd x10, 0(x9)
li x10, 0x71f7611cc4f6947c
sd x10, 8(x9)
li x10, 0xaf8772deca461e3d
sd x10, 16(x9)
li x10, 0xba05c3f48abb1945
sd x10, 24(x9)
li x10, 0x752d209f2db4c760
sd x10, 32(x9)
li x10, 0x49cdc46178fb6811
sd x10, 40(x9)
li x10, 0x22081a3fb833dd57
sd x10, 48(x9)
li x10, 0x6d61afb04d4736ed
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
c.lui x15, 0xffff3
lui x19, 782336
mulw x17, x14, x19
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x18, fflags, x0
csrrwi x16, dscratch1, 23
fcvt.wu.d x19, f19, rdn
csrrs x17, fflags, x0
remw x13, x13, x17
fmin.s f14, f14, f13
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x17, x20
fence ior, irw
srl x16, x20, x18
fcvt.wu.d x18, f19, rne
csrrs x14, fflags, x0
fence.i
c.ebreak
fcvt.d.lu f13, x13, rdn
csrrs x19, fflags, x0
fmv.w.x f13, x13
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x13, fflags, x0
remu x14, x14, x19
fdiv.s f18, f19, f13, rmm
csrrs x14, fflags, x0
remw x18, x19, x17
sltiu x20, x18, 1361
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
and x18, x13, x17
c.li x18, 28
li x11, 2415919056
fld f19, 4(x11)
csrrs x16, fflags, x0
fsqrt.d f20, f19, rtz
csrrs x16, fflags, x0
fmadd.s f18, f17, f15, f15, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.s.d f15, f15, rtz
csrrs x17, fflags, x0
remuw x13, x19, x16
li x11, 2415919035
sw x20, 6(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x15
fle.s x16, f13, f13
csrrs x16, fflags, x0
fcvt.d.l f14, x20, dyn
csrrs x13, fflags, x0
li x9, 2415919041
c.sw x14, 12(x9)
fcvt.d.w f13, x17
csrrs x18, fflags, x0
li x12, 2415919051
lbu x14, 11(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, dyn
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x16
srl x18, x13, x15
feq.s x19, f16, f17
csrrs x19, fflags, x0
fsgnjx.s f19, f16, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 4(x12)
fcvt.d.w f18, x15
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
fence.tso
divuw x13, x18, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x18, x15
li x15, 2693265414673689852
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch1, x15
fmv.d.x f13, x14
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
flt.d x19, f17, f18
csrrs x13, fflags, x0
li x9, 2415919067
fld f19, 6(x9)
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x14, x18
c.lui x17, 0xa
fmv.x.w x14, f18
csrrs x16, fflags, x0
xori x18, x15, 32
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x10)
fence.i
fsqrt.s f18, f13, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi16sp sp, 16
c.subw x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
mulhu x13, x17, x17
fcvtmod.w.d x16, f17, rtz
csrrs x18, fflags, x0
remu x17, x16, x20
remw x15, x18, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x13, x13, x13
froundnx.s f14, f20, dyn
csrrs x14, fflags, x0
c.subw x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f18 # Post data-sensitive cleanup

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