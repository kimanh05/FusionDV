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
li x13, 0xb95f957ccdd8633f
li x14, 0xb32d01f5ab0f78ef
li x15, 0x46979a91f951fc4e
li x16, 0xa014fd4a1c4f8768
li x17, 0xa06c17a2be10a66e
li x18, 0xff7512eff160a029
li x19, 0xf59f08862c4e9b3e
li x20, 0xf1f0531861f40bf4
li x8, 0x24042b6020f9ba53
fmv.d.x f13, x8
li x8, 0x61f5e399e431e7e1
fmv.d.x f14, x8
li x8, 0x7ff7448ee9b969ec
fmv.d.x f15, x8
li x8, 0xe659ceb5b06abc70
fmv.d.x f16, x8
li x8, 0x21b7936894cf2d8c
fmv.d.x f17, x8
li x8, 0x98e4e625d0ae023e
fmv.d.x f18, x8
li x8, 0x3a21321ed0c8fa1c
fmv.d.x f19, x8
li x8, 0xb96e6c19526d3d3e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x287c544d4092b136
sd x10, 0(x9)
li x10, 0x7536c75d2337d015
sd x10, 8(x9)
li x10, 0x398ddff528a4c47f
sd x10, 16(x9)
li x10, 0x5c9f336e0f2b4db1
sd x10, 24(x9)
li x10, 0x6621bf048f462ffd
sd x10, 32(x9)
li x10, 0x1d802a4ae71b552b
sd x10, 40(x9)
li x10, 0x69adbd39fc7bc4ce
sd x10, 48(x9)
li x10, 0x27ddf1ac13642e6b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
fnmsub.d f13, f17, f15, f15, dyn
csrrs x13, fflags, x0
fmadd.s f20, f19, f20, f20, rtz
csrrs x15, fflags, x0
fleq.s x17, f13, f18
csrrs x18, fflags, x0
fcvt.d.s f17, f19
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x19
mul x19, x20, x15
slli x15, x19, 22
fence.i
fadd.s f19, f16, f18, dyn
csrrs x19, fflags, x0
fcvt.d.w f18, x20
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x17, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x17, x17
divw x19, x17, x18
fence.i
fcvt.wu.s x18, f14, rdn
csrrs x16, fflags, x0
fcvt.l.s x17, f18, rdn
csrrs x15, fflags, x0
li x11, 2415919068
c.sw x13, 4(x11)
fdiv.d f19, f17, f17, dyn
csrrs x20, fflags, x0
divw x13, x18, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x14, x18, x16
fadd.d f16, f20, f20, rne
csrrs x16, fflags, x0
fmin.d f14, f19, f15
csrrs x17, fflags, x0
fltq.s x16, f14, f19
csrrs x20, fflags, x0
csrrci x20, frm, 29
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 11(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f16, f17, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, 13
li x11, 2415919045
lbu x16, 7(x11)
lui x20, 172032
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x17
c.addw x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rmm
csrrs x18, fflags, x0
fnmadd.s f19, f17, f18, f17, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
c.lui x18, 0xd
li x13, -2604483130374236008
csrrc x20, instret, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 0(x9)
fcvt.s.d f16, f13, rmm
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
li x11, 2415919051
ld x17, 13(x11)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rmm
csrrs x20, fflags, x0
fli.s f16, 0.375
csrrs x13, fflags, x0
fence.i
fsgnjn.d f15, f18, f19
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence.i
fsgnjx.s f17, f17, f13
csrrs x20, fflags, x0
fnmsub.s f13, f14, f14, f17, rne
csrrs x19, fflags, x0
li x15, 4
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, fflags, x15
li x18, 4845007565882658218
csrrc x17, time, x18
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x19
li x10, 2415919067
fsw f19, 4(x10)
csrrs x14, fflags, x0
li x11, 2415919035
sh x16, 14(x11)
fcvt.d.lu f13, x20, dyn
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x17
li x12, 2415919032
c.sw x14, 8(x12)
fdiv.s f13, f19, f18, dyn
csrrs x18, fflags, x0
remw x20, x13, x19
fdiv.s f15, f15, f14, rtz
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x2, 2415919061
c.ldsp x14, 16(sp)
sub x15, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x20, x18, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -12
fltq.s x15, f15, f18
csrrs x19, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fsgnjx.d f14, f19, f20
csrrs x16, fflags, x0
fltq.s x17, f17, f16
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x13, x15
li x12, 2415919055
c.ld x13, 16(x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fminm.d f15, f16, f15
csrrs x13, fflags, x0
slli x13, x19, 32
li x17, 1 # SDModel boundary_value: integer boundary operand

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