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
li x13, 0xd753ccdb4ff36d36
li x14, 0x1d53e4a32346e328
li x15, 0xd567da2d050e6c6d
li x16, 0xcd9e5fd34ab49738
li x17, 0x4eff6cac9aea4d8a
li x18, 0xd7c85cdbaa6307cf
li x19, 0x11ac5105f0a31654
li x20, 0x2efa7b2524ae6c4
li x8, 0xbe33fea6203d0a7c
fmv.d.x f13, x8
li x8, 0xd447184eabc1dd6e
fmv.d.x f14, x8
li x8, 0x2369d03ae8fd16a9
fmv.d.x f15, x8
li x8, 0x6e45b9c55e08c160
fmv.d.x f16, x8
li x8, 0x6ba60753cc9591c8
fmv.d.x f17, x8
li x8, 0x2316d903ac38e45d
fmv.d.x f18, x8
li x8, 0xf3913a3ec2e298c4
fmv.d.x f19, x8
li x8, 0xd8a2d2692c19e6a6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4d76c8f10cad0db8
sd x10, 0(x9)
li x10, 0xe017442648df5f2e
sd x10, 8(x9)
li x10, 0x972857afef9d6075
sd x10, 16(x9)
li x10, 0xa7bb756cddadab0b
sd x10, 24(x9)
li x10, 0xff251af252f9a685
sd x10, 32(x9)
li x10, 0x9a799f3ba95fcc1b
sd x10, 40(x9)
li x10, 0x6e0cdf624c135a80
sd x10, 48(x9)
li x10, 0xafc2c104bc1ef570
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 5350590619547021193 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5212726266396656488 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x14, x14, x17
c.nop
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fsub.s f14, f13, f13, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x15, dscratch1, 12
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x19, x18
li x9, 2415919048
sh x13, 1(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x19
fence.i
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x20, x20
li x10, 2415919048
lw x20, 2(x10)
fminm.s f20, f15, f16
csrrs x13, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x18, x16
fence.i
fcvt.wu.s x15, f17, rdn
csrrs x17, fflags, x0
subw x17, x17, x16
fround.d f15, f16, rup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x19, 48
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f16, f20, f20, f16, rdn
csrrs x20, fflags, x0
fmax.d f14, f17, f20
csrrs x16, fflags, x0
fle.d x17, f20, f14
csrrs x13, fflags, x0
fence.i
srlw x14, x19, x15
sll x18, x14, x18
fmaxm.s f15, f18, f20
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x20, x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919055
c.ldsp x13, 0(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rtz
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 8(x12)
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
or x16, x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
fmin.s f20, f20, f18
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
or x19, x16, x15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x8)
fcvtmod.w.d x14, f15, rtz
csrrs x19, fflags, x0
li x8, 2415919062
fsw f20, 9(x8)
csrrs x20, fflags, x0
divuw x20, x18, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 20
flt.d x18, f15, f15
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 22
fnmsub.s f14, f20, f20, f17, dyn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x16, x13
li x16, 599539790923326907
csrrs x15, dscratch0, x16
csrrci x20, dpc, 27
fence.i
mulhu x17, x18, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.s f19, f15, f19, rne
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x11)
li x10, 2415919032
c.sd x13, 16(x10)
fsgnjn.s f18, f19, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x14, dscratch1, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x13, f18, rtz
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 55
srliw x13, x18, 25
fadd.s f16, f14, f13, rmm
csrrs x20, fflags, x0
li x8, 2415919036
sh x19, 11(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x18, fflags, x0
rem x17, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x15, f19, f19
csrrs x13, fflags, x0
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0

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