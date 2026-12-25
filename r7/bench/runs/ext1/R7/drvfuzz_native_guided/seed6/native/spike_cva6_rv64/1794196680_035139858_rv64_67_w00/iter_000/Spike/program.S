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
li x13, 0x27fe5bf632f69129
li x14, 0xe9e8a7afe4113889
li x15, 0xd49f8a22d273f96
li x16, 0x6e2ef4c22fe83298
li x17, 0x3ee3af695a1f191b
li x18, 0xbc87b27642e73071
li x19, 0xb0d178c6087cdfe3
li x20, 0xd0bb972534b7930a
li x8, 0x53c0f451be5c5356
fmv.d.x f13, x8
li x8, 0xf1c9b978e9597db7
fmv.d.x f14, x8
li x8, 0x8c82d0147cf78b3f
fmv.d.x f15, x8
li x8, 0x61881ffc3120b0af
fmv.d.x f16, x8
li x8, 0x38788f8812535b21
fmv.d.x f17, x8
li x8, 0xdb2c30218a4655cf
fmv.d.x f18, x8
li x8, 0x5227f86aa89ebaf3
fmv.d.x f19, x8
li x8, 0xe199b1810a3d7a77
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf7fa51a0ed8ddc44
sd x10, 0(x9)
li x10, 0x638a73e38dd33e70
sd x10, 8(x9)
li x10, 0x271ede07509d5fd1
sd x10, 16(x9)
li x10, 0xa180d9f5e30e74ae
sd x10, 24(x9)
li x10, 0x90e9b7488d8db9c4
sd x10, 32(x9)
li x10, 0x7107ed2c65f3f1dc
sd x10, 40(x9)
li x10, 0xc0b2f95f33b30b3f
sd x10, 48(x9)
li x10, 0x954db85d4626daf7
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
fmaxm.d f18, f20, f19
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x14, x18, x15
c.lui x17, 0xfffe7
fcvt.s.wu f14, x13, rne
csrrs x14, fflags, x0
fence.i
fence.i
fence.i
fcvt.d.w f18, x20
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x17
srl x15, x16, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x18
fmul.d f16, f20, f13, rmm
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
srlw x14, x16, x17
remu x14, x16, x13
fmadd.s f14, f13, f14, f14, rdn
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x20
fcvt.lu.s x14, f16, rmm
csrrs x17, fflags, x0
fltq.d x13, f20, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x16, 34
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f20, x14, rtz
csrrs x18, fflags, x0
fence.i
fminm.s f14, f18, f16
csrrs x20, fflags, x0
fcvt.s.w f19, x19, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x13, fflags, x0
mulw x19, x16, x16
fnmsub.s f20, f15, f19, f13, dyn
csrrs x14, fflags, x0
csrrwi x20, mcause, 9
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
fcvt.d.lu f15, x19, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f18, f16, f17, f17, dyn
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x13, x17, x18
c.lui x15, 0x1d
mulhsu x17, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7920017191942767020 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1118685565150028932 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x14, -9
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x19
c.srli x13, 57
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 7(x11)
fence.i
srai x14, x20, 0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x17, rdn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
slliw x18, x19, 4
remu x13, x13, x17
fleq.s x20, f15, f20
csrrs x17, fflags, x0
div x16, x19, x14
fmul.d f18, f18, f15, rmm
csrrs x15, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 5(x8)
fdiv.d f13, f14, f18, rmm
csrrs x17, fflags, x0
subw x19, x14, x13
c.addw x14, x14
li x11, 2415919067
sw x13, 13(x11)
fmv.w.x f13, x15
csrrs x19, fflags, x0
fsgnjx.d f15, f18, f18
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x13
or x17, x19, x18
fnmsub.s f13, f20, f13, f19, dyn
csrrs x19, fflags, x0
li x9, 2415919053
ld x13, 2(x9)
sllw x15, x19, x16
li x2, 2415919069
c.swsp x13, 0(sp)
andi x18, x13, 1761
fmax.d f20, f15, f19
csrrs x18, fflags, x0
fadd.d f15, f20, f18, rne
csrrs x13, fflags, x0
fence.i
li x8, 2415919069
lw x18, 11(x8)
csrrsi x16, mcause, 16
c.addw x13, x15
fmv.x.w x18, f13
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1998566822 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4051410084 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, 4
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 5(x12)
fence.i
fle.s x13, f14, f18
csrrs x16, fflags, x0
xori x14, x15, -1444
c.lui x18, 0xc
fsqrt.d f13, f14, rdn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x20, 40
c.addi16sp sp, 16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 1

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