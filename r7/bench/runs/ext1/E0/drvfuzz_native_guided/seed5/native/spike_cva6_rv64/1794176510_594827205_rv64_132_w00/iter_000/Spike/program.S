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
li x13, 0x9dad459abfd54a01
li x14, 0xcdaec21d02b45984
li x15, 0x6d6d9cc38e7c11ba
li x16, 0x44740a8572137f5e
li x17, 0x81739c3f52e76f4e
li x18, 0x27644b10bf09d80a
li x19, 0x59d31b62b7c5b192
li x20, 0x39cc8e4fb0bb2a7b
li x8, 0x76834d1bdbc93db6
fmv.d.x f13, x8
li x8, 0x42aac81c4945be50
fmv.d.x f14, x8
li x8, 0xc79a8aab4e63668c
fmv.d.x f15, x8
li x8, 0xc08315a3d09aa56d
fmv.d.x f16, x8
li x8, 0xcad0af1660b396a9
fmv.d.x f17, x8
li x8, 0x463ead552cb7a5cb
fmv.d.x f18, x8
li x8, 0xae660239cf13a101
fmv.d.x f19, x8
li x8, 0x33a60c4e8957d7f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd98a228691a97121
sd x10, 0(x9)
li x10, 0xea5ec0e5cbe45713
sd x10, 8(x9)
li x10, 0x9ef0f7fa1b30efd3
sd x10, 16(x9)
li x10, 0x50ec31c4c994e775
sd x10, 24(x9)
li x10, 0xa9c15f1ca90415a3
sd x10, 32(x9)
li x10, 0x8f2473b74e459b88
sd x10, 40(x9)
li x10, 0xdcf08004c795aa6d
sd x10, 48(x9)
li x10, 0x17ccbaa849f889df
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
remu x16, x19, x15
fcvt.w.d x17, f14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fnmadd.s f15, f13, f18, f18, rtz
csrrs x20, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
fltq.d x18, f16, f13
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, -17
addi x19, x15, -1865
fcvt.w.d x20, f18, rmm
csrrs x14, fflags, x0
flt.d x17, f16, f14
csrrs x19, fflags, x0
fence.i
c.li x18, 0
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x13, x17, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -351
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2757609945 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1645107601 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919067
fsd f19, 14(x11)
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add x15, x19, x17
fsqrt.s f17, f14, dyn
csrrs x19, fflags, x0
sltiu x16, x13, -729
srli x14, x15, 46
li x12, 2415919042
sw x20, 3(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x13
fsgnj.d f17, f18, f20
csrrs x16, fflags, x0
fle.s x19, f14, f20
csrrs x14, fflags, x0
fence.i
fcvt.w.s x14, f19, dyn
csrrs x19, fflags, x0
fadd.s f19, f13, f16, dyn
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 1(x8)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 8(x11)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x13
fcvt.d.lu f13, x13, rne
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fmaxm.d f15, f15, f20
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f19, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x16, x19, x19
fmul.s f19, f18, f17, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, dyn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rmm
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f15, x17
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rne
csrrs x13, fflags, x0
c.srli x14, 58
fence.i
fle.d x18, f14, f19
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x17
li x12, 2415919046
flw f13, 11(x12)
csrrs x14, fflags, x0
divu x16, x15, x14
fcvt.l.s x19, f18, dyn
csrrs x15, fflags, x0
divuw x20, x15, x14
fclass.s x19, f13
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
remu x13, x18, x13
feq.d x16, f14, f14
csrrs x17, fflags, x0
fltq.d x15, f14, f20
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 10(x8)
fltq.s x20, f16, f17
csrrs x20, fflags, x0
c.srli x15, 59
fadd.s f18, f16, f14, dyn
csrrs x17, fflags, x0
fltq.s x17, f18, f15
csrrs x13, fflags, x0
c.nop
mulhu x15, x18, x16
sraw x17, x14, x14
remw x17, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 7(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x14
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x16, x19
fclass.s x19, f17
csrrs x16, fflags, x0
fence.i
li x18, 19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x14, fflags, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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