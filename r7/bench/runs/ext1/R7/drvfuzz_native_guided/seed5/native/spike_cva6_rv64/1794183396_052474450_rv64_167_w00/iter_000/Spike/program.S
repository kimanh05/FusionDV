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
li x13, 0x995e8510f9694294
li x14, 0x7baee12cb2058c4d
li x15, 0x5e8b5658036297b6
li x16, 0xef9b311b29ed5488
li x17, 0x80fa21d4ea3f3991
li x18, 0xf28e3924fbe820e
li x19, 0x4f166033d7534d77
li x20, 0x49853bc84cc924ef
li x8, 0xe8c1766f6836e3ac
fmv.d.x f13, x8
li x8, 0xc4ebf4007f99abec
fmv.d.x f14, x8
li x8, 0xc8ad0d31568c173b
fmv.d.x f15, x8
li x8, 0xac0344860a7e6dae
fmv.d.x f16, x8
li x8, 0x3686b8c469a24954
fmv.d.x f17, x8
li x8, 0x9c16ad3804d89f44
fmv.d.x f18, x8
li x8, 0x24f1c607504790a8
fmv.d.x f19, x8
li x8, 0xeaf04f92d03f36c3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x995de51fd4c7ff88
sd x10, 0(x9)
li x10, 0x482a7847149d8686
sd x10, 8(x9)
li x10, 0x26f91784591edd3b
sd x10, 16(x9)
li x10, 0xf3c3d934d3630d32
sd x10, 24(x9)
li x10, 0x76069d87cdf64272
sd x10, 32(x9)
li x10, 0x6d3a38557591d2ea
sd x10, 40(x9)
li x10, 0x6c3d66bc20e069b6
sd x10, 48(x9)
li x10, 0xf4ae743f1e14e05d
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
fle.d x19, f14, f18
csrrs x15, fflags, x0
fcvt.lu.s x18, f16, rtz
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x19, 1997
mul x16, x17, x14
fleq.s x14, f13, f15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
xori x19, x16, -399
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x14, 39
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x17, x16, x19
fmv.x.d x14, f16
csrrs x14, fflags, x0
fmin.s f15, f13, f13
csrrs x18, fflags, x0
li x2, 2415919059
c.lwsp x17, 0(sp)
remuw x15, x13, x15
c.addi16sp sp, 16
fmv.d.x f20, x15
csrrs x18, fflags, x0
li x12, 2415919050
lb x18, 15(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x16, 31
mulhu x13, x14, x20
fleq.s x15, f20, f16
csrrs x20, fflags, x0
fadd.s f17, f18, f19, dyn
csrrs x19, fflags, x0
mulhsu x13, x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
fcvt.lu.s x14, f14, rtz
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
or x14, x20, x20
andi x15, x18, -1582
c.addi x13, 14
li x17, 1 # SDModel boundary_value: integer boundary operand
slti x14, x17, 1474
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 53
csrrsi x13, dpc, 27
csrrsi x15, frm, 0
fminm.d f19, f13, f15
csrrs x13, fflags, x0
fence.i
li x11, 2415919046
fsd f17, 8(x11)
csrrs x15, fflags, x0
fence.i
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x16
fence.i
mul x19, x15, x15
fleq.d x18, f14, f20
csrrs x15, fflags, x0
fmv.x.w x18, f13
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x20
c.addiw x18, -4
c.ebreak
fmax.d f14, f13, f20
csrrs x14, fflags, x0
fence.i
fsqrt.s f16, f17, dyn
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x18, fflags, x0
fle.d x20, f19, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x19, x18, 1194
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f17, f15, f17, rne
csrrs x19, fflags, x0
rem x14, x13, x18
li x9, 2415919066
fsd f19, 13(x9)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x10, 2415919056
c.lw x15, 8(x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x18, x19
sraiw x15, x16, 15
c.addiw x20, -15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f15, f16, f15, f15, rmm
csrrs x20, fflags, x0
li x2, 2415919053
c.swsp x20, 0(sp)
csrrwi x14, time, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x13, f19, f13
csrrs x19, fflags, x0
c.ebreak
fnmsub.s f16, f19, f17, f17, dyn
csrrs x20, fflags, x0
and x20, x17, x15
csrrwi x16, dcsr, 9
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f16 # Post data-sensitive cleanup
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