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
li x13, 0x2fe41ee59167d9d9
li x14, 0x70e0130ef471b6e7
li x15, 0xcc99435db4323661
li x16, 0xee5df6903966d0e7
li x17, 0xd2aacf5df1346d84
li x18, 0x1bb4028b67cfc5e3
li x19, 0xcce9c4f04a83f694
li x20, 0xede38c33a9c8439e
li x8, 0xa24aa2e0322b9e9d
fmv.d.x f13, x8
li x8, 0xb64de710fcdc5663
fmv.d.x f14, x8
li x8, 0x89c243b8f75b7501
fmv.d.x f15, x8
li x8, 0x339169105f4fb513
fmv.d.x f16, x8
li x8, 0x86501b3ef6befb0c
fmv.d.x f17, x8
li x8, 0xd454054249b9e2fd
fmv.d.x f18, x8
li x8, 0x15a5dfe386981532
fmv.d.x f19, x8
li x8, 0x62da5779175e231e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x385433964dd60216
sd x10, 0(x9)
li x10, 0x8a4fe1605d7106e3
sd x10, 8(x9)
li x10, 0xc521dcf335a38084
sd x10, 16(x9)
li x10, 0x534612847a42a271
sd x10, 24(x9)
li x10, 0x3bc37b3f1e4efd90
sd x10, 32(x9)
li x10, 0xe8afa52eb5ef09c2
sd x10, 40(x9)
li x10, 0x163a0775612eba8
sd x10, 48(x9)
li x10, 0xfb97b4acd39b2346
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
csrrci x17, dscratch1, 6
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x15, x14
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 6(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x17
c.li x14, 3
fsgnjx.d f19, f13, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.d f18, f17, rdn
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x17
divuw x20, x14, x20
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 16(x9)
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x17
fsub.d f14, f19, f18, rup
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x11)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x14
fltq.s x20, f13, f18
csrrs x17, fflags, x0
fmv.x.w x16, f19
csrrs x20, fflags, x0
fnmadd.d f17, f17, f16, f14, dyn
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rmm
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f18, f19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x16, fflags, x0
li x19, -5404648092989488287
csrrc x18, dscratch1, x19
c.nop
fence.i
remu x19, x14, x17
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x15, x17
li x12, 2415919060
c.sd x14, 0(x12)
fsqrt.d f15, f18, dyn
csrrs x15, fflags, x0
sub x18, x17, x16
divu x15, x19, x13
slliw x13, x18, 18
fround.d f16, f15, rmm
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x15, -1360
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f15, 0x1.0p-4
csrrs x18, fflags, x0
sra x17, x17, x20
li x12, 2415919070
c.ld x14, 16(x12)
srlw x19, x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rdn
csrrs x16, fflags, x0
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
and x13, x15, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 1
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, rne
csrrs x18, fflags, x0
li x20, 6738297202226603129
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, mtval2, x20
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f20, f16
csrrs x19, fflags, x0
fcvt.s.lu f18, x19, rtz
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f17, x13, rup
csrrs x13, fflags, x0
fence.i
fleq.s x15, f20, f13
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 60
li x2, 2415919037
c.sdsp x19, 0(sp)
fsgnjx.d f13, f13, f15
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x19, x20, x13
li x9, 2415919059
flw f16, 0(x9)
csrrs x15, fflags, x0
c.sub x14, x15
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
divu x16, x19, x19
sraw x17, x16, x13
fence.i
fence.i
fmax.s f20, f19, f13
csrrs x17, fflags, x0
fmin.d f16, f13, f14
csrrs x15, fflags, x0
c.xor x13, x15
feq.s x14, f19, f19
csrrs x20, fflags, x0
li x9, 2415919052
c.lw x14, 16(x9)
c.mv x18, x13
li x10, 2415919036
flw f18, 4(x10)
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, 1753
fence.i
csrrci x13, fflags, 18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x19
fcvt.w.d x18, f18, rdn
csrrs x13, fflags, x0
flt.s x16, f15, f18
csrrs x15, fflags, x0
fdiv.d f19, f16, f20, rmm
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
subw x16, x13, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rdn
csrrs x18, fflags, x0
fence.i
addiw x14, x14, 1449
li x13, -9223372036854775803
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x19, mcause, x13
fcvt.s.wu f19, x20, rup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f13, dyn # Post data-sensitive cleanup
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