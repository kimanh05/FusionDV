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
li x13, 0xc44adcbaf8150b0b
li x14, 0xf8af8d6cb46df66c
li x15, 0x64ca606488dbc9f6
li x16, 0x82f1b5a816ba3d64
li x17, 0x1acdf0fa3140bf8d
li x18, 0x97f5ff1a7b6d8010
li x19, 0x9ec5341d87914364
li x20, 0x2ac19341983cfedb
li x8, 0xbc246bb0d07b2417
fmv.d.x f13, x8
li x8, 0x46082a29309249a2
fmv.d.x f14, x8
li x8, 0xfa28042da5685219
fmv.d.x f15, x8
li x8, 0xff281c9cf312914c
fmv.d.x f16, x8
li x8, 0x59c6cb5d76230fdd
fmv.d.x f17, x8
li x8, 0x6329b1d13538ed81
fmv.d.x f18, x8
li x8, 0xc063537c2995cc7f
fmv.d.x f19, x8
li x8, 0xaa71e9ca5bdd43a5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe45c66111dbbc749
sd x10, 0(x9)
li x10, 0xe7f85cdce9f4355f
sd x10, 8(x9)
li x10, 0x9e84455c58cd9db8
sd x10, 16(x9)
li x10, 0xe8d9a4243fa3b29e
sd x10, 24(x9)
li x10, 0xf0567fc5137a473
sd x10, 32(x9)
li x10, 0x286ec747d17ebd30
sd x10, 40(x9)
li x10, 0xec46aacf1bb5016d
sd x10, 48(x9)
li x10, 0x4531a0a7c571e16f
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
fadd.d f14, f14, f16, rne
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
div x16, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x16, x13, x20
fmaxm.s f14, f15, f20
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x13, -1278
fleq.d x15, f13, f19
csrrs x18, fflags, x0
mulw x18, x13, x15
fle.s x17, f18, f19
csrrs x19, fflags, x0
fmul.s f14, f15, f15, rne
csrrs x17, fflags, x0
addiw x16, x15, -691
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f17, f20, f14
csrrs x13, fflags, x0
fmsub.d f19, f20, f20, f20, rup
csrrs x15, fflags, x0
c.sub x15, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x16, x18, 1250
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 2(x11)
sra x17, x18, x15
c.sub x13, x15
fence.i
li x2, 2415919035
c.ldsp x20, 0(sp)
fcvt.l.d x19, f20, dyn
csrrs x18, fflags, x0
sll x15, x15, x19
fsgnjx.s f16, f13, f19
csrrs x18, fflags, x0
li x19, 0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, fcsr, x19
divuw x19, x17, x17
srai x15, x20, 19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919046
c.sd x15, 8(x12)
remuw x16, x14, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x17, x18, 380
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, 124
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 13(x9)
and x17, x17, x15
fence.i
csrrsi x18, fflags, 28
divuw x17, x14, x18
c.srai x15, 53
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x17, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 14
li x2, 2415919062
c.sdsp x15, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919047
c.sw x13, 8(x9)
fnmadd.d f20, f13, f13, f13, dyn
csrrs x13, fflags, x0
li x12, 2415919045
c.ld x15, 16(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x17
fence.i
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x18
csrrsi x20, dpc, 23
fence.i
fsqrt.d f15, f19, rne
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x17, x15, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x14, x16, 45
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -8603671008360338416 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5316477608674142612 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f14, f20, f20
csrrs x19, fflags, x0
remuw x14, x15, x16
csrrsi x13, mscratch, 28
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f17, f17, f16, f19, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addw x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x14, f16, f14
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x20, x19, x18
fmaxm.s f18, f15, f13
csrrs x16, fflags, x0
fence.i
fmul.s f19, f14, f18, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x20
fdiv.d f20, f16, f16, rup
csrrs x20, fflags, x0
fence.i
li x12, 2415919071
flw f16, 3(x12)
csrrs x14, fflags, x0
fcvt.s.l f18, x16, dyn
csrrs x14, fflags, x0
fadd.d f20, f20, f18, rup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
fcvt.d.lu f13, x13, dyn
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8917588329920126367 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2961428762319709326 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f19, rup # Post data-sensitive cleanup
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