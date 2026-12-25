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
li x13, 0xd5c4bd0b9b0e997c
li x14, 0x5ae30b3ec8f9608e
li x15, 0xc03dd5178fdb515f
li x16, 0xf4226fdad31e17ea
li x17, 0xe0b8fa3d8d9e08c7
li x18, 0xd15f4f847df5d91e
li x19, 0xa56133843d59e2cc
li x20, 0x6c2eae8529d5f977
li x8, 0xc3ebfdb60e192371
fmv.d.x f13, x8
li x8, 0x30e32c28c718c555
fmv.d.x f14, x8
li x8, 0xe5642f8e1c16f035
fmv.d.x f15, x8
li x8, 0x38d4986e3f9218ca
fmv.d.x f16, x8
li x8, 0x3b69a1e31fb0e03e
fmv.d.x f17, x8
li x8, 0xa7b07198ed356fc5
fmv.d.x f18, x8
li x8, 0x8346d44443fd1ed3
fmv.d.x f19, x8
li x8, 0xfeec24a6d7b77026
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7a03031a3524da95
sd x10, 0(x9)
li x10, 0xf57f2133960f1917
sd x10, 8(x9)
li x10, 0xed8a0e99fc8f2ec2
sd x10, 16(x9)
li x10, 0x7bfaab2c8cf25626
sd x10, 24(x9)
li x10, 0x78b23eb243dd4e0f
sd x10, 32(x9)
li x10, 0x578fcec6a8e3df9c
sd x10, 40(x9)
li x10, 0xb6dbfc3960afdda9
sd x10, 48(x9)
li x10, 0x5865b3f2c7159587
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
li x12, 2415919032
ld x20, 6(x12)
fmul.s f20, f16, f19, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x14, fflags, x0
slti x16, x17, 1765
csrrci x15, mtval2, 1
fli.d f17, 1.0
csrrs x14, fflags, x0
fence.i
c.addi x16, -12
fence.i
li x9, 2415919065
sw x18, 15(x9)
fsqrt.s f15, f18, rup
csrrs x14, fflags, x0
remu x19, x17, x17
li x2, 2415919050
c.ldsp x17, 0(sp)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919072
c.ld x14, 16(x11)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 1(x9)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x13, f20, dyn
csrrs x13, fflags, x0
fmaxm.s f19, f19, f17
csrrs x14, fflags, x0
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 12(x11)
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x13, -1743
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x19
fmv.x.w x19, f13
csrrs x20, fflags, x0
subw x16, x16, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x20
mulw x16, x15, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x13, x19
fcvt.w.s x19, f15, rne
csrrs x17, fflags, x0
mulhu x15, x19, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x17, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x18
li x11, 2415919038
c.lw x14, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.wu.s x19, f15, rup
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 8(x10)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.lui x13, 0xffff8
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1311216570 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3979073303 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x15, x15
fadd.d f17, f13, f16, rtz
csrrs x17, fflags, x0
li x11, 2415919047
c.ld x15, 0(x11)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919051
c.sw x14, 4(x9)
sllw x18, x15, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, dyn
csrrs x16, fflags, x0
fcvt.w.d x13, f17, rne
csrrs x13, fflags, x0
fnmadd.d f13, f14, f14, f17, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.i
div x17, x20, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
froundnx.d f13, f19, dyn
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f18, x15, rdn
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x11, 2415919057
fsd f13, 12(x11)
csrrs x17, fflags, x0
flt.s x17, f18, f20
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x18
feq.d x19, f19, f17
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x9)
csrrs x18, fflags, x0
c.xor x14, x15
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 15(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x15
srli x16, x16, 1
remu x14, x14, x18
slliw x16, x18, 11
addiw x19, x13, 291
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f17, f16, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add x14, x15, x16
li x11, 2415919034
lh x16, 14(x11)
rem x20, x14, x14
li x10, 2415919059
fsd f15, 3(x10)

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