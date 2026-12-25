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
li x13, 0xe5d4a0c2aa3594a6
li x14, 0x43732d951d4df89d
li x15, 0xe97c11537ff94049
li x16, 0x90ff359a3c2422aa
li x17, 0x9f78e456995393eb
li x18, 0xb3be6da244e6745a
li x19, 0xa936891fa7db4a28
li x20, 0x6cc7c7e10ebd5e9c
li x8, 0x4277f9c6be134985
fmv.d.x f13, x8
li x8, 0x95430ab8d09c08d4
fmv.d.x f14, x8
li x8, 0x82be1d9bc5402ef1
fmv.d.x f15, x8
li x8, 0x1e0bde766e88329c
fmv.d.x f16, x8
li x8, 0x95debcffaa5dbd67
fmv.d.x f17, x8
li x8, 0xf8c708acc778075c
fmv.d.x f18, x8
li x8, 0x142fb7d8a048f45f
fmv.d.x f19, x8
li x8, 0xfea0581ae24d4007
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa92123c0e9664438
sd x10, 0(x9)
li x10, 0xfd892e61e9c7ef3d
sd x10, 8(x9)
li x10, 0xec86b0fb3a5ab27c
sd x10, 16(x9)
li x10, 0xb457fb35d49515aa
sd x10, 24(x9)
li x10, 0xc898ab8fe270bf5c
sd x10, 32(x9)
li x10, 0x8d51cab0c3fc132f
sd x10, 40(x9)
li x10, 0x8e110de7765f9e89
sd x10, 48(x9)
li x10, 0x2e0242f14ea30fd2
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
addi x16, x19, -995
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x13, 13
c.addi16sp sp, 16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x20
divu x19, x15, x15
feq.s x18, f13, f20
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x14
li x20, -8518537782168662972
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, time, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x15, x14, x16
li x8, 2415919046
fsw f20, 0(x8)
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x16, f14, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fleq.d x19, f18, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
andi x16, x16, -1707
fli.s f17, 0.25
csrrs x13, fflags, x0
li x2, 2415919040
c.ldsp x15, 0(sp)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.d x20, f16, rtz
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x15, x14, x14
fnmadd.s f19, f16, f17, f17, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7133485593414163116 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -838975764171134573 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x18, x15, -1745
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x20, x18, 528
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x20, 55
remuw x19, x19, x20
fcvt.s.l f19, x16, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
addiw x13, x20, -944
fsqrt.s f15, f14, dyn
csrrs x20, fflags, x0
fsqrt.s f19, f14, dyn
csrrs x20, fflags, x0
li x12, 2415919051
fsd f14, 13(x12)
csrrs x20, fflags, x0
div x15, x16, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x15, 591
fli.d f19, 65536.0
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x15, x18, 1299
c.lui x15, 0x1e
fnmsub.d f14, f16, f13, f19, rmm
csrrs x15, fflags, x0
fround.s f16, f16, dyn
csrrs x19, fflags, x0
li x12, 2415919071
c.sd x15, 8(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x20
c.sub x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x17
csrrwi x18, time, 31
srliw x14, x20, 11
fleq.d x14, f18, f20
csrrs x18, fflags, x0
c.addw x14, x15
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x18, x20
sll x19, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x19
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 12(x8)
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rdn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
fmadd.d f17, f14, f15, f13, dyn
csrrs x20, fflags, x0
fnmadd.d f15, f16, f14, f19, rdn
csrrs x19, fflags, x0
xori x20, x14, 1155
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x13, 1641
li x11, 2415919048
sb x15, 12(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 28
fence.i
fdiv.d f15, f17, f16, dyn
csrrs x13, fflags, x0
flt.d x14, f19, f17
csrrs x16, fflags, x0
fltq.s x16, f19, f18
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x10, 2415919058
sh x19, 0(x10)
div x16, x13, x13
fence.i
li x16, 4620226106986252670
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x18, cycle, x16
fence.i
fsub.d f19, f14, f19, rdn
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 7
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -17
fence.i
mulw x18, x18, x14
c.add x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
sraiw x15, x17, 17
ori x15, x13, -66
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, rup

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