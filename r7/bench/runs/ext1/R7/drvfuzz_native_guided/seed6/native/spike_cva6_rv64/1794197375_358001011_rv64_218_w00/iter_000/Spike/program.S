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
li x13, 0xad6d64731d37a255
li x14, 0x19e7d87cef369aa3
li x15, 0x5a8bc8d24b3f939e
li x16, 0x6393cff4ef66b95c
li x17, 0xcb4c476faa6a79b8
li x18, 0x6c34d00019f3259b
li x19, 0x3445b96a5a9b9a47
li x20, 0x13bd24462ed23a7e
li x8, 0xe3d420fec45c5f98
fmv.d.x f13, x8
li x8, 0x2d144b9fb90ff0c2
fmv.d.x f14, x8
li x8, 0x4a8426c7987f3186
fmv.d.x f15, x8
li x8, 0xd7534c71a3faef3b
fmv.d.x f16, x8
li x8, 0x122862f7aa9fc67e
fmv.d.x f17, x8
li x8, 0x4e1fb5f8c154d8e7
fmv.d.x f18, x8
li x8, 0xfad2f94cd55a9c98
fmv.d.x f19, x8
li x8, 0x8ede7c80001d8efc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x73bfd0a0c5732fe8
sd x10, 0(x9)
li x10, 0x857f2de7f2bd1bc7
sd x10, 8(x9)
li x10, 0x643d5a8c4763e0db
sd x10, 16(x9)
li x10, 0x4b99fc9ab453a7c
sd x10, 24(x9)
li x10, 0x2a548f8cbd8bc519
sd x10, 32(x9)
li x10, 0x4a22057dc1347a21
sd x10, 40(x9)
li x10, 0xd2345a88cba1ebfb
sd x10, 48(x9)
li x10, 0x1b1e25e8cacd7075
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x19, x19, 25
li x2, 2415919051
c.lwsp x19, 4(sp)
slti x16, x13, -27
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x12)
fcvt.s.lu f15, x14, rne
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x16
divw x15, x14, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x13, x15, 10
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 12
fence o, r
li x2, 2415919033
c.ldsp x15, 16(sp)
mul x20, x15, x19
fence.i
lui x17, 663552
fdiv.d f18, f20, f14, rne
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x19
fcvt.d.lu f19, x14, dyn
csrrs x15, fflags, x0
fmaxm.s f13, f15, f15
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x17, x14
li x2, 2415919034
c.swsp x14, 16(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 16
mulw x18, x18, x19
slti x19, x14, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, rtz
csrrs x16, fflags, x0
fence.i
li x11, 2415919071
c.ld x15, 16(x11)
flt.d x15, f18, f19
csrrs x15, fflags, x0
c.nop
fltq.s x19, f14, f16
csrrs x14, fflags, x0
fcvt.d.s f15, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
csrrwi x19, mscratch, 30
fnmadd.d f19, f18, f13, f14, rdn
csrrs x17, fflags, x0
c.ebreak
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, -4682929884414786096
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch1, x18
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
li x12, 2415919066
lbu x16, 16(x12)
fsgnjx.d f19, f18, f19
csrrs x13, fflags, x0
li x2, 2415919045
c.sdsp x16, 8(sp)
fnmsub.s f18, f14, f20, f19, dyn
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x16, x15
mulhu x15, x18, x19
fsqrt.d f14, f17, rne
csrrs x13, fflags, x0
fleq.d x15, f20, f14
csrrs x18, fflags, x0
div x18, x14, x19
mulhsu x13, x17, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1978899644039239620 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2648005767276505752 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f15, f14, f17
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 1
froundnx.s f20, f18, rup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
fltq.s x15, f19, f19
csrrs x17, fflags, x0
fmul.d f15, f19, f16, rmm
csrrs x13, fflags, x0
fence.i
sra x20, x17, x16
sltiu x15, x20, -1444
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
srliw x15, x19, 24
fmsub.s f13, f14, f15, f17, dyn
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rup
csrrs x20, fflags, x0
fence.i
fence.i
li x8, 2415919042
c.lw x13, 12(x8)
fmv.w.x f17, x15
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x19, dyn
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x19
fmul.s f17, f15, f19, rmm
csrrs x15, fflags, x0
sll x19, x18, x17
fence.i
fence.i
fcvt.w.s x16, f18, dyn
csrrs x16, fflags, x0
remw x18, x14, x18
fadd.d f18, f16, f17, dyn
csrrs x16, fflags, x0
mulhu x20, x18, x14
and x18, x16, x18
fcvt.w.d x20, f14, dyn
csrrs x19, fflags, x0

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