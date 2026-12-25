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
li x13, 0x9915910eef8a7f9f
li x14, 0xd0b4b0a1cb3e81da
li x15, 0x1c8db8cdbe9eef30
li x16, 0xfe91d5c9ac46236e
li x17, 0x3e69ab4c9251e321
li x18, 0x4e4997b620a93a54
li x19, 0x3008103d27d9f6bb
li x20, 0x1d61b60b6561cf5c
li x8, 0xdc1087dc859e173b
fmv.d.x f13, x8
li x8, 0xf5301dd122a6e93a
fmv.d.x f14, x8
li x8, 0xa7f8a44d42388975
fmv.d.x f15, x8
li x8, 0x13b6cbf6b606ccb7
fmv.d.x f16, x8
li x8, 0x24cffdf99d600654
fmv.d.x f17, x8
li x8, 0x82ed72b60be7185b
fmv.d.x f18, x8
li x8, 0x1dc89a84623043e9
fmv.d.x f19, x8
li x8, 0xd217a9eb5b1158cd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95027d76252afbe7
sd x10, 0(x9)
li x10, 0xa505247c32997115
sd x10, 8(x9)
li x10, 0x11a3ac4d6318e59c
sd x10, 16(x9)
li x10, 0x5819c213de5c8b0
sd x10, 24(x9)
li x10, 0x64b109bb3ced4539
sd x10, 32(x9)
li x10, 0xe843e0af2c7ea516
sd x10, 40(x9)
li x10, 0x56f90c6e97d67b7
sd x10, 48(x9)
li x10, 0x7ac9d760e9e1a7dc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fence.i
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x18
li x8, 2415919039
c.lw x15, 8(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
fmin.s f20, f17, f19
csrrs x16, fflags, x0
fcvt.wu.d x19, f19, dyn
csrrs x15, fflags, x0
addi x15, x17, -683
fsgnjn.d f13, f13, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x17
c.addi16sp sp, 16
c.or x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x12)
fsgnjn.s f20, f15, f19
csrrs x18, fflags, x0
c.and x13, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 0(x8)
csrrs x20, fflags, x0
remw x14, x19, x18
fence.i
mulhsu x20, x13, x18
c.srli x13, 47
c.subw x13, x13
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x20
lui x16, 999424
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f14, f14, rup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x16, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, -14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f15, f16, f16, rup
csrrs x20, fflags, x0
fround.s f17, f13, rtz
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f15, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919034
lw x18, 16(x10)
csrrsi x13, cycle, 24
c.or x15, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x14
c.add x13, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 3
mulw x16, x16, x16
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 12(x9)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x14, 40960
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f20, f18, f15
csrrs x16, fflags, x0
li x12, 2415919043
lhu x16, 14(x12)
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 4(x8)
feq.d x18, f19, f13
csrrs x16, fflags, x0
addw x15, x13, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 61
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x19, f15, f19
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x18
feq.s x20, f17, f19
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
and x18, x16, x14
li x2, 2415919034
c.swsp x13, 4(sp)
divu x14, x20, x18
fli.s f20, 0x1.0p-16
csrrs x13, fflags, x0
fence.i
fnmadd.s f18, f14, f14, f20, dyn
csrrs x20, fflags, x0
add x20, x18, x13
fence.i
rem x13, x18, x17
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x13
fli.d f15, 16.0
csrrs x18, fflags, x0
li x20, 4989530598295370030
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval2, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x20, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x20, x13
add x14, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 47
mul x16, x19, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.mv x16, x17
fltq.d x13, f15, f18
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x13, 561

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