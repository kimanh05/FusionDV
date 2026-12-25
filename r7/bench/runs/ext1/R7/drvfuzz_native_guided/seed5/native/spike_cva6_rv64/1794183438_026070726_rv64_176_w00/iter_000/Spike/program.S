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
li x13, 0x10a8e8f23d803c21
li x14, 0x4061525da522f71a
li x15, 0x686b4d97778f59b8
li x16, 0x246cbba3d970832
li x17, 0x83fc43b1cebd053d
li x18, 0xb46e6afd2848f2b6
li x19, 0x6072df00db8dadee
li x20, 0x4aa2fe4e0e4604eb
li x8, 0x6c7f5567c65cd696
fmv.d.x f13, x8
li x8, 0x422ff2f8284cc61
fmv.d.x f14, x8
li x8, 0x5503258a6571bea9
fmv.d.x f15, x8
li x8, 0x5ac8b4823baf6283
fmv.d.x f16, x8
li x8, 0xaa8830a7f6b85155
fmv.d.x f17, x8
li x8, 0x295568799626afc
fmv.d.x f18, x8
li x8, 0x78dcc3f8baa6b0ce
fmv.d.x f19, x8
li x8, 0x5124eb758d6cd758
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf572a9feb7989024
sd x10, 0(x9)
li x10, 0xe788b374e87e4312
sd x10, 8(x9)
li x10, 0x2e3cda7be5bf1daf
sd x10, 16(x9)
li x10, 0x561697fde7f3df4d
sd x10, 24(x9)
li x10, 0x8b4e42c99b5ee62e
sd x10, 32(x9)
li x10, 0xfbb406774b75c995
sd x10, 40(x9)
li x10, 0x12d13c77fc25c673
sd x10, 48(x9)
li x10, 0x3d2beecd8b314927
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
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
divw x15, x19, x17
ori x13, x14, 615
li x8, 2415919044
lb x18, 6(x8)
c.mv x13, x18
fence.i
fsgnjx.s f13, f13, f15
csrrs x20, fflags, x0
li x8, 2415919070
lw x14, 15(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6991110057254706914 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -7514996763260306501 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f14, x18
csrrs x19, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919042
c.ld x14, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f17, f15, f15, dyn
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x20, fflags, x0
li x17, 31
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, mcause, x17
fmin.d f16, f14, f13
csrrs x18, fflags, x0
li x9, 2415919042
flw f15, 9(x9)
csrrs x13, fflags, x0
divuw x17, x19, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x15, x19
divuw x15, x16, x20
fence.i
fli.s f16, 32768.0
csrrs x13, fflags, x0
fcvt.lu.s x19, f17, rup
csrrs x17, fflags, x0
subw x14, x17, x20
div x16, x13, x14
remuw x15, x20, x19
fmul.d f19, f14, f14, dyn
csrrs x17, fflags, x0
fsgnjn.s f19, f19, f15
csrrs x18, fflags, x0
c.xor x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
c.nop
mulw x16, x19, x14
add x14, x20, x15
fround.s f13, f15, dyn
csrrs x19, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 10(x8)
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x15, fflags, x0
mulhsu x20, x20, x17
fcvt.d.l f15, x17, dyn
csrrs x13, fflags, x0
fltq.d x18, f16, f20
csrrs x15, fflags, x0
li x8, 2415919070
sb x20, 8(x8)
fsqrt.s f15, f20, rup
csrrs x16, fflags, x0
fltq.d x16, f15, f16
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x16, x13, -1274
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x20, -666
c.addi x14, -32
fmadd.s f15, f15, f14, f14, rdn
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 6(x12)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x20, f18
csrrs x19, fflags, x0
fcvt.l.s x20, f18, rtz
csrrs x18, fflags, x0
sraw x19, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x14, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f18, f17, f16, f16, dyn
csrrs x14, fflags, x0
c.nop
fdiv.d f19, f13, f19, dyn
csrrs x18, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x16
c.addiw x13, 23
fmv.x.w x13, f19
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x17
c.mv x13, x20
fminm.s f20, f13, f19
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, 1156
fmaxm.d f13, f13, f17
csrrs x14, fflags, x0
fle.d x15, f13, f20
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x14
li x2, 2415919039
c.sdsp x19, 8(sp)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 32
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0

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