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
li x13, 0x575d3e3625b8a465
li x14, 0x67bf07a5ae821f17
li x15, 0xcb980dae45223b6a
li x16, 0x81bbf6479ebde674
li x17, 0xaa54e462a8e8b053
li x18, 0xc195068417a8db00
li x19, 0x74bb6ea9f4d8dd1d
li x20, 0x777c324b5bb1b8e4
li x8, 0xfb8461a4630ea7a2
fmv.d.x f13, x8
li x8, 0x41c8942cbe26a3ea
fmv.d.x f14, x8
li x8, 0x7b9ecda5971dafc6
fmv.d.x f15, x8
li x8, 0x6d3fa618be99ff34
fmv.d.x f16, x8
li x8, 0x546346f8d1336a3a
fmv.d.x f17, x8
li x8, 0x7a9b4f3e0b1355da
fmv.d.x f18, x8
li x8, 0xa78d3c5bd4918c52
fmv.d.x f19, x8
li x8, 0xcb9e3ea22fe41f19
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x211a6daf050689ce
sd x10, 0(x9)
li x10, 0x7176ff8bb45c9ce0
sd x10, 8(x9)
li x10, 0xa4c200e893cc03d9
sd x10, 16(x9)
li x10, 0xaa7677ba0e59feb9
sd x10, 24(x9)
li x10, 0x4d2c103721aaa91e
sd x10, 32(x9)
li x10, 0xd272e6c7a7651494
sd x10, 40(x9)
li x10, 0xfdcc235eddcd097a
sd x10, 48(x9)
li x10, 0x7a14ddaf16ead6fd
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
fdiv.s f16, f16, f15, rdn
csrrs x20, fflags, x0
fsqrt.d f15, f19, dyn
csrrs x18, fflags, x0
fnmsub.d f17, f13, f20, f18, rne
csrrs x16, fflags, x0
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x12)
c.addi16sp sp, 16
fsgnj.s f13, f17, f14
csrrs x20, fflags, x0
addw x15, x19, x16
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 13(x12)
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x18
fcvt.s.d f18, f17, dyn
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x18
fcvtmod.w.d x17, f18, rtz
csrrs x13, fflags, x0
csrrsi x13, cycle, 15
li x19, 8051147825622377097
csrrc x14, time, x19
c.lui x17, 0xfffe4
fnmadd.d f18, f20, f19, f19, rdn
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
ori x17, x15, -214
fltq.s x13, f17, f18
csrrs x17, fflags, x0
froundnx.d f17, f19, dyn
csrrs x17, fflags, x0
fltq.s x19, f13, f13
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divu x20, x17, x15
feq.s x18, f19, f14
csrrs x20, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x14, x20
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 1(x12)
csrrs x16, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x17, x13, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x13, fflags, x0
fsgnj.d f19, f14, f16
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919039
c.ldsp x15, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1355327922378395726 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4953376124321801588 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x20, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x15, x16
sllw x20, x20, x13
andi x17, x19, 725
c.add x14, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, -22
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x14, fflags, x0
sll x17, x18, x20
froundnx.s f13, f17, rdn
csrrs x20, fflags, x0
andi x15, x15, 1990
fence.i
fence.i
fcvt.w.d x14, f18, rup
csrrs x20, fflags, x0
fence.i
mulhsu x14, x14, x19
fmax.s f13, f13, f18
csrrs x15, fflags, x0
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x19, x18
mul x15, x19, x15
fmin.d f18, f15, f16
csrrs x14, fflags, x0
fence.i
froundnx.s f18, f18, rtz
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fltq.d x17, f14, f13
csrrs x18, fflags, x0
mulw x14, x20, x16
fnmsub.d f13, f19, f19, f18, dyn
csrrs x18, fflags, x0
fence.i
fsgnjn.s f16, f15, f20
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x13, f14, f14
csrrs x16, fflags, x0
fltq.d x13, f18, f17
csrrs x16, fflags, x0
li x8, 2415919063
c.sd x13, 8(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x18, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 2
c.addi x14, -2
li x12, 2415919051
fld f13, 7(x12)
csrrs x18, fflags, x0
fcvt.wu.s x18, f13, dyn
csrrs x20, fflags, x0
c.or x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f17, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f14, f14, dyn
csrrs x20, fflags, x0
fleq.d x18, f14, f13
csrrs x20, fflags, x0
lui x18, 98304
fltq.d x19, f20, f13
csrrs x18, fflags, x0
addi x13, x18, 757
fadd.s f18, f17, f14, rtz
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x20, 36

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