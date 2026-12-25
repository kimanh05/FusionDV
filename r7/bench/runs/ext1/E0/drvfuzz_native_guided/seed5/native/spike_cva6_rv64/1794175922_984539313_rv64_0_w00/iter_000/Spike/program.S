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
li x13, 0xe7a90ff5aa3b375b
li x14, 0x7f0d3c82fc8b6ed5
li x15, 0x7dd3c57c252a2ff1
li x16, 0x7250bb67821b8202
li x17, 0xc22e01d4b249dc6e
li x18, 0x39bbf8928e7cdabe
li x19, 0xe704067ef6fa5cd0
li x20, 0x96ed779daec513d6
li x8, 0x8a34d8d96ceb4844
fmv.d.x f13, x8
li x8, 0xbfdcf69a0101407c
fmv.d.x f14, x8
li x8, 0x7412fc1f1366c947
fmv.d.x f15, x8
li x8, 0xbd27792317892e56
fmv.d.x f16, x8
li x8, 0xef341382720c92bd
fmv.d.x f17, x8
li x8, 0x46e85348bc0992bb
fmv.d.x f18, x8
li x8, 0x32e46e7573bb7d21
fmv.d.x f19, x8
li x8, 0x115eadd8a62129f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4c8519cb72299d4
sd x10, 0(x9)
li x10, 0x607b0af38ffe0a23
sd x10, 8(x9)
li x10, 0xb9e590caa11e06fd
sd x10, 16(x9)
li x10, 0xa997b6660e72855e
sd x10, 24(x9)
li x10, 0xddd76a8ba73d9aef
sd x10, 32(x9)
li x10, 0x19ba4647d92143f8
sd x10, 40(x9)
li x10, 0xb74c154ddbd95795
sd x10, 48(x9)
li x10, 0xa9fc2d12abe836c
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
fle.d x17, f16, f14
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -13
fence.i
c.andi x14, -2
fence.i
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, 6
c.mv x15, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
remu x16, x19, x16
sraiw x15, x15, 5
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rup
csrrs x19, fflags, x0
div x15, x13, x17
c.li x20, 17
fmadd.s f15, f18, f18, f16, rne
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x13, x13
c.subw x15, x14
fli.d f20, 8.0
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x14, x16, x17
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x20
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x19, 999
slti x14, x16, -1191
li x18, -5989057883049310302
csrrc x20, mscratch, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, -19
fmin.s f15, f19, f13
csrrs x15, fflags, x0
fcvt.lu.s x20, f20, rup
csrrs x19, fflags, x0
fle.d x20, f16, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f19, f18, f17
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f16, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x19, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fleq.d x14, f18, f17
csrrs x17, fflags, x0
fcvt.wu.d x16, f17, dyn
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x16, x14
srl x16, x15, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x16, x16
fminm.s f17, f16, f14
csrrs x14, fflags, x0
fence.i
srai x16, x17, 32
fcvt.d.l f15, x15, rne
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x11, 2415919044
fld f14, 12(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x19, fflags, x0
remu x14, x14, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
and x18, x18, x16
rem x16, x18, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x14
csrrsi x17, fcsr, 18
feq.d x15, f13, f13
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x20
fsgnj.d f20, f16, f19
csrrs x20, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 12(x10)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1016699113 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2137440097 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f17, f17, f17
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
fcvt.lu.s x15, f18, rmm
csrrs x15, fflags, x0
li x8, 2415919053
c.sw x15, 8(x8)
csrrwi x17, mcause, 25
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x16
fcvt.s.lu f13, x14, rne
csrrs x16, fflags, x0
c.andi x14, -23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919044
fsw f15, 12(x10)
csrrs x19, fflags, x0
fmin.s f19, f16, f16
csrrs x14, fflags, x0
fence.i
sltu x13, x13, x13
fmax.s f15, f14, f16
csrrs x20, fflags, x0
fnmsub.s f13, f18, f20, f20, rtz
csrrs x20, fflags, x0
fsgnjx.s f20, f17, f17
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x19
divw x16, x13, x20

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