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
li x13, 0xc4613297aa3469c0
li x14, 0x38980d76963f2b67
li x15, 0x7befbb1b80155e73
li x16, 0xe35aa42390bb550f
li x17, 0xae4a92bd8ed171d2
li x18, 0xf2f3d1d07f5ccd9c
li x19, 0x2290a86ff123b4e8
li x20, 0xd08a3f5bb38cb0f0
li x8, 0x60c5cac0563a7465
fmv.d.x f13, x8
li x8, 0xc52b0d90d4cc9b7f
fmv.d.x f14, x8
li x8, 0x53aec1cd798912f
fmv.d.x f15, x8
li x8, 0x7af5770b51ee08dc
fmv.d.x f16, x8
li x8, 0xf2049a5a0dc7a84f
fmv.d.x f17, x8
li x8, 0x230a4d64181b2a01
fmv.d.x f18, x8
li x8, 0x3f0a90c21fe9a7fa
fmv.d.x f19, x8
li x8, 0xe2fe642580169035
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x18ae52032d00bdcc
sd x10, 0(x9)
li x10, 0xeaf28fe6895e0b46
sd x10, 8(x9)
li x10, 0x13d8019cf713dd7c
sd x10, 16(x9)
li x10, 0xa5eba40c35726cfb
sd x10, 24(x9)
li x10, 0xc6f6aed0724b3c09
sd x10, 32(x9)
li x10, 0x902caf4ad4ec49be
sd x10, 40(x9)
li x10, 0x77312eec71dc9d5
sd x10, 48(x9)
li x10, 0xcf31afd02068a60a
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
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x18, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, dyn
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
sub x16, x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 9(x12)
remuw x17, x20, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x11)
c.slli x20, 17
fdiv.s f20, f19, f19, rmm
csrrs x14, fflags, x0
mul x19, x19, x19
fence.i
fence.i
fence.i
li x12, 2415919047
sw x14, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f14, 0x1.0p-4
csrrs x19, fflags, x0
c.srai x15, 44
fcvt.lu.d x16, f13, rne
csrrs x18, fflags, x0
fence.i
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 12(x8)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.d f15, f13, f20, rne
csrrs x14, fflags, x0
fltq.d x17, f13, f13
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x19, x13, 31
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f19, f20, f19
csrrs x14, fflags, x0
li x8, 2415919062
sh x13, 16(x8)
c.lui x19, 0xfffeb
c.srai x13, 5
fsgnjx.s f17, f19, f19
csrrs x19, fflags, x0
divu x16, x13, x13
c.addi16sp sp, 16
fmadd.s f15, f14, f15, f15, rmm
csrrs x20, fflags, x0
fcvt.s.l f17, x16, rne
csrrs x17, fflags, x0
fsub.d f15, f13, f18, dyn
csrrs x14, fflags, x0
fdiv.s f14, f17, f17, rtz
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
fence.i
fcvt.lu.s x13, f16, rne
csrrs x15, fflags, x0
mulhu x17, x19, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x15, 1705
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
andi x14, x19, -1058
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x16, x16, x18
fltq.d x20, f18, f15
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rtz
csrrs x15, fflags, x0
remuw x14, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x13, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x11, 2415919055
lh x20, 4(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x13, x13, x20
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
srl x18, x20, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x18, -2
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, 12
fli.d f15, 0.75
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x19
fcvt.d.wu f17, x19
csrrs x15, fflags, x0
li x12, 2415919061
c.lw x13, 12(x12)
remuw x17, x16, x17
mulhu x19, x13, x19
fminm.s f16, f15, f13
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x14
fsqrt.d f13, f13, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x16, x16, 761
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x19
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x18
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x12)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 7(x8)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 3(x11)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f14, f13, f15
csrrs x18, fflags, x0
c.addiw x14, -10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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