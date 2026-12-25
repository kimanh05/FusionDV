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
li x13, 0x9b27c99a19e000fb
li x14, 0x94b9c86d5de739d9
li x15, 0x91c4854606d90204
li x16, 0xa7d2d568860b887b
li x17, 0x8fd86f782a3bd14a
li x18, 0x22ed808c93ad9695
li x19, 0x4a5e1a0a16e4b958
li x20, 0xac20b12c20ba3bf3
li x8, 0xecd782ccfcd60bcf
fmv.d.x f13, x8
li x8, 0xa18e73d1836fd563
fmv.d.x f14, x8
li x8, 0x8d692e515105b265
fmv.d.x f15, x8
li x8, 0x3aa9d377fd8a0d94
fmv.d.x f16, x8
li x8, 0xb78cba8c7ee25e47
fmv.d.x f17, x8
li x8, 0xb38eca96d0023640
fmv.d.x f18, x8
li x8, 0x49e266617e329a1f
fmv.d.x f19, x8
li x8, 0xfb2831e19cb8e438
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x75803a1f0e16ee2e
sd x10, 0(x9)
li x10, 0x3aadd77c1a7a5908
sd x10, 8(x9)
li x10, 0xdad522d02e6a1d43
sd x10, 16(x9)
li x10, 0x4801c317628da7db
sd x10, 24(x9)
li x10, 0xbc003d3121243ca0
sd x10, 32(x9)
li x10, 0x8553ad17204db3d6
sd x10, 40(x9)
li x10, 0xdea5903e588d1eda
sd x10, 48(x9)
li x10, 0x615a87c3536916d0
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
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
c.nop
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 13
csrrsi x15, dcsr, 22
addi x17, x13, 1898
fsub.d f16, f16, f17, dyn
csrrs x13, fflags, x0
remu x13, x14, x17
fcvt.s.l f18, x18, rne
csrrs x16, fflags, x0
slliw x18, x15, 28
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, rup
csrrs x16, fflags, x0
c.and x15, x13
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 14(x8)
fclass.s x14, f16
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
c.ebreak
li x2, 2415919034
c.sdsp x13, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fence.i
mulh x17, x16, x14
divw x16, x19, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 0(x9)
csrrs x14, fflags, x0
fcvt.wu.s x15, f14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2429737918 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3879485533 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f15, f16, f17
csrrs x18, fflags, x0
li x15, -4725898672358192078
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 28
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addw x14, x15
fcvt.l.d x18, f16, rmm
csrrs x14, fflags, x0
rem x17, x15, x18
fleq.d x18, f19, f17
csrrs x17, fflags, x0
fli.d f18, 0.375
csrrs x15, fflags, x0
fence.i
li x10, 2415919051
ld x14, 13(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x16
fnmsub.s f19, f16, f14, f18, rtz
csrrs x19, fflags, x0
fcvt.wu.d x20, f15, rdn
csrrs x18, fflags, x0
fence.i
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rtz
csrrs x17, fflags, x0
fmax.s f19, f15, f19
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 12(x12)
csrrs x14, fflags, x0
fmax.d f16, f17, f17
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrsi x16, time, 27
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 14(x8)
mul x20, x19, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
add x13, x14, x13
fsgnj.s f19, f14, f19
csrrs x17, fflags, x0
li x9, 2415919043
lwu x16, 7(x9)
li x12, 2415919053
lh x20, 3(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x15, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x20, x14
remu x20, x16, x18
fdiv.d f20, f20, f18, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f18, x15, dyn
csrrs x16, fflags, x0
fminm.s f16, f15, f19
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f17, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x16, x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4188921776919691397 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8881222536133986899 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919048
c.ldsp x14, 16(sp)
li x11, 2415919063
c.sd x14, 8(x11)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x20
feq.d x16, f13, f17
csrrs x19, fflags, x0
divuw x17, x19, x17
slliw x15, x19, 30
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x9)
fnmadd.d f18, f19, f19, f13, rne
csrrs x16, fflags, x0
fence.i
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x14
froundnx.s f16, f15, rmm
csrrs x16, fflags, x0
fsgnjn.d f13, f18, f15
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x18, fflags, x0
fsgnj.d f19, f14, f18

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