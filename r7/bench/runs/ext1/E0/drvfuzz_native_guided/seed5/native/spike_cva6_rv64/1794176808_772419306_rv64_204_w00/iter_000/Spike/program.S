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
li x13, 0x3bc9d1230ba4b268
li x14, 0xa81c3a063e938058
li x15, 0xc5cc74ad6a998eb7
li x16, 0x6952046e116a2495
li x17, 0x58f61392cf7dd08f
li x18, 0xac809473b5468ec
li x19, 0x18cf05343691855
li x20, 0x1dfabde926a2d084
li x8, 0xa4d4dc71030a4a01
fmv.d.x f13, x8
li x8, 0x4eb9657053e29c52
fmv.d.x f14, x8
li x8, 0x7387db81bae8bd05
fmv.d.x f15, x8
li x8, 0x13777bc4f5b54086
fmv.d.x f16, x8
li x8, 0xd678cef3b30de4a3
fmv.d.x f17, x8
li x8, 0xb00a1405cd38666e
fmv.d.x f18, x8
li x8, 0xc6ceaade9304a10d
fmv.d.x f19, x8
li x8, 0xf96ff2ccdd63bd75
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8e1518ce543b9eee
sd x10, 0(x9)
li x10, 0xc2ed43c080abe5fd
sd x10, 8(x9)
li x10, 0x7d42ce479231c011
sd x10, 16(x9)
li x10, 0x757f509ec6213506
sd x10, 24(x9)
li x10, 0xad8dc1174366c237
sd x10, 32(x9)
li x10, 0xda68d5555e23d546
sd x10, 40(x9)
li x10, 0xcca6c348138209f5
sd x10, 48(x9)
li x10, 0x595f33d5a255c19e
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
fence.i
li x9, 2415919062
lhu x13, 16(x9)
csrrci x15, dscratch1, 0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x18
fmin.s f13, f15, f18
csrrs x15, fflags, x0
fmax.s f19, f15, f19
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x18
li x11, 2415919034
c.lw x15, 8(x11)
fence.i
fnmadd.d f14, f16, f17, f18, dyn
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 35
fcvt.s.wu f19, x15, dyn
csrrs x19, fflags, x0
fminm.s f20, f14, f16
csrrs x18, fflags, x0
fence.i
csrrci x13, cycle, 13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x17
slliw x19, x19, 7
divw x17, x17, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.subw x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x13, x20, x18
rem x16, x14, x18
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f16, f20, f19, f16, rne
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f17, x16
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x14, 764
c.srai x14, 18
fnmadd.d f17, f13, f17, f15, rup
csrrs x15, fflags, x0
feq.s x13, f20, f13
csrrs x20, fflags, x0
fmadd.d f19, f15, f14, f13, rmm
csrrs x19, fflags, x0
fsqrt.s f17, f15, rtz
csrrs x19, fflags, x0
fleq.s x18, f20, f15
csrrs x15, fflags, x0
fle.s x14, f14, f16
csrrs x16, fflags, x0
fsgnjx.s f20, f19, f16
csrrs x14, fflags, x0
fence.i
fence.i
fminm.s f16, f13, f19
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 9(x12)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x19, 466944
fence.i
fround.s f18, f18, rdn
csrrs x13, fflags, x0
fence io, ior
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x17
fmv.x.d x17, f13
csrrs x15, fflags, x0
fnmadd.s f19, f15, f16, f18, rne
csrrs x17, fflags, x0
lui x15, 696320
fence.i
c.lui x13, 0xfffec
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x13
fmin.d f18, f13, f17
csrrs x18, fflags, x0
fle.d x18, f16, f19
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x18, x18
remw x14, x14, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x15
fsgnjx.s f17, f13, f18
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f16, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f17, f13, f15, dyn
csrrs x13, fflags, x0
li x12, 2415919036
c.ld x13, 0(x12)
sltu x15, x16, x19
csrrsi x13, frm, 7
fnmsub.s f18, f15, f15, f18, rup
csrrs x18, fflags, x0
sllw x16, x19, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x16
csrrsi x14, time, 14
sllw x20, x17, x13
fmsub.s f15, f20, f17, f16, rne
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.s x13, f19, dyn
csrrs x19, fflags, x0
divu x16, x18, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x16, 8
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x16, x20
slti x13, x18, -777
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 0(x8)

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