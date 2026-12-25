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
li x13, 0x4daf720112cbe3d2
li x14, 0x1ef6f45ebfd37266
li x15, 0xd23f1f500385494e
li x16, 0x9bdc971bb16176dc
li x17, 0x45434d9196fc5b07
li x18, 0x3f98fa20016fa0b4
li x19, 0xaa1503533c920720
li x20, 0x8f46829a16acb6c4
li x8, 0xb6af1ea611485648
fmv.d.x f13, x8
li x8, 0x20ecbce9d9b4c31c
fmv.d.x f14, x8
li x8, 0x8f3bbae8cc04cdb7
fmv.d.x f15, x8
li x8, 0x8d8223c7208be390
fmv.d.x f16, x8
li x8, 0x89f80952d5179ffc
fmv.d.x f17, x8
li x8, 0x6c73665eda46d5e0
fmv.d.x f18, x8
li x8, 0x640c0e8c20441ede
fmv.d.x f19, x8
li x8, 0xea772c4d762024c4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x39f684a528440586
sd x10, 0(x9)
li x10, 0x2f12e238d80ddade
sd x10, 8(x9)
li x10, 0xc34091c8e44bfbb1
sd x10, 16(x9)
li x10, 0xcca5e908186343c2
sd x10, 24(x9)
li x10, 0x26f0d06e08422fe3
sd x10, 32(x9)
li x10, 0xe1e5425c3cb261b5
sd x10, 40(x9)
li x10, 0xe5271aab7c74f7ab
sd x10, 48(x9)
li x10, 0x2a59e3709bd0acea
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
divuw x17, x16, x19
fleq.s x19, f16, f14
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x20, x16
mulh x15, x16, x16
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 16(x10)
sll x13, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f15, x15
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
c.addi16sp sp, 16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x2, 2415919066
c.swsp x16, 4(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x13, mscratch, 3
fadd.s f18, f19, f13, rtz
csrrs x15, fflags, x0
fence.i
fminm.s f13, f20, f14
csrrs x19, fflags, x0
fmv.d.x f16, x17
csrrs x19, fflags, x0
li x11, 2415919072
flw f19, 11(x11)
csrrs x19, fflags, x0
li x19, -7372987999146608835
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x19
fle.d x19, f15, f16
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, -1430
mul x20, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f17, x16
csrrs x14, fflags, x0
li x12, 2415919040
lb x20, 9(x12)
fcvt.s.l f15, x18, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x19, -1030
fence.i
li x9, 2415919059
c.sd x14, 0(x9)
c.or x13, x13
froundnx.s f18, f15, rmm
csrrs x20, fflags, x0
flt.d x20, f15, f18
csrrs x15, fflags, x0
sltiu x15, x16, 1207
xor x18, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x13, x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x14, x17, x15
mulhsu x15, x17, x14
fround.d f14, f15, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x19, f16
csrrs x15, fflags, x0
fmax.d f15, f14, f14
csrrs x17, fflags, x0
fmaxm.d f17, f15, f16
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x18
fcvtmod.w.d x13, f19, rtz
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x16, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1976527850 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2599048816 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f20, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x20, x16, x13
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 5(x10)
fence.i
fence.i
fminm.s f15, f15, f15
csrrs x19, fflags, x0
fsgnjn.s f14, f16, f13
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x14
fnmadd.d f17, f14, f19, f19, rtz
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x13, x17
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 3
fli.s f13, 0.75
csrrs x15, fflags, x0
fcvt.wu.d x15, f15, rdn
csrrs x20, fflags, x0
sltu x17, x15, x18
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x13, 30
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, fflags, x13
fltq.d x13, f13, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 24
csrrci x20, mtval, 21
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x14, x19, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
csrrci x20, cycle, 22
fence.i
fmaxm.d f15, f18, f17
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fmsub.d f14, f14, f14, f20, rtz
csrrs x13, fflags, x0
fsgnjx.s f16, f20, f16
csrrs x13, fflags, x0
fmv.d.x f17, x17
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 9(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup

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