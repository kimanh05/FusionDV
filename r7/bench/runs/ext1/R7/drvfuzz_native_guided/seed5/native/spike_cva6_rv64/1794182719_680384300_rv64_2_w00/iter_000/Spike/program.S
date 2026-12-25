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
li x13, 0xe452e308a983fadb
li x14, 0xd25f314c95c6fc2e
li x15, 0x38d00bd119838b77
li x16, 0x35f4ed968318b698
li x17, 0x55af54da5b19b392
li x18, 0xbd139d7a454a90ef
li x19, 0xe776428dcd3fc58c
li x20, 0xc392793dd52b2162
li x8, 0xe68bee4a815140f5
fmv.d.x f13, x8
li x8, 0xa0234e2558cd656d
fmv.d.x f14, x8
li x8, 0x6fb9d3aec697f748
fmv.d.x f15, x8
li x8, 0xaf8cf9ea17035da2
fmv.d.x f16, x8
li x8, 0xf3e4700c4c90c3d1
fmv.d.x f17, x8
li x8, 0x1d9e5958ca9b2bf2
fmv.d.x f18, x8
li x8, 0x69df3aa30e779e17
fmv.d.x f19, x8
li x8, 0xf441e7d2e0ac2e09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3524e683ad07ed07
sd x10, 0(x9)
li x10, 0xc9d4d6678034ef90
sd x10, 8(x9)
li x10, 0xca35b046963d685e
sd x10, 16(x9)
li x10, 0xadd6462c5f41e418
sd x10, 24(x9)
li x10, 0x86452932e4252f85
sd x10, 32(x9)
li x10, 0x7b068a1c351f80c3
sd x10, 40(x9)
li x10, 0xebf2d14fea99b94b
sd x10, 48(x9)
li x10, 0xae943d71fcc09a78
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
fsgnjn.s f16, f18, f17
csrrs x15, fflags, x0
addi x13, x17, -1729
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
c.slli x18, 52
fminm.s f20, f13, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f16, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x15, x18, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 9(x12)
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f18, f16, f15
csrrs x20, fflags, x0
c.and x13, x14
lui x13, 618496
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rne
csrrs x16, fflags, x0
fence.i
fcvt.lu.s x19, f14, rtz
csrrs x20, fflags, x0
srli x17, x15, 63
fence.i
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x19
remw x14, x20, x16
li x12, 2415919044
sw x14, 3(x12)
divu x13, x17, x18
fclass.d x19, f16
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmv.x.d x14, f15
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1737971335 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 187077850 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f18, f16, f20
csrrs x20, fflags, x0
li x19, -8729601695149932371
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x15, x19
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -5301743396901336074 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2298499555586922671 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f17, f20, f15, rup
csrrs x16, fflags, x0
feq.d x18, f20, f20
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x13, 11
fence.i
flt.d x16, f20, f18
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
c.subw x13, x14
c.nop
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x13, 703
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x16, -1349
slti x17, x17, -1109
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1641726490 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 397071121 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x18
fadd.s f20, f19, f17, dyn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x20, fflags, x0
fcvt.w.s x17, f19, dyn
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x16
fence.i
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x13
fltq.d x18, f13, f14
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x17, x18
c.lui x13, 0xfffe6
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 0
li x8, 2415919046
c.sw x13, 8(x8)
sraw x20, x13, x16
fence.i
flt.s x15, f14, f18
csrrs x16, fflags, x0
lui x20, 221184
froundnx.s f16, f13, rup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x20, 36
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f17, f19, f17, f13, dyn
csrrs x18, fflags, x0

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