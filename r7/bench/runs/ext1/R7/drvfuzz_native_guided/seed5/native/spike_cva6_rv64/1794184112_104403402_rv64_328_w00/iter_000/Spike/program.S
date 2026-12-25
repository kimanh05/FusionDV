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
li x13, 0x768925b481324119
li x14, 0x8eb74f6c7e0aee72
li x15, 0x7f49bce126fefdbf
li x16, 0x1f4844dbcaa6753d
li x17, 0x99ab9458382a3483
li x18, 0x52c1996b8c65eb7b
li x19, 0x69d844b48db4fa00
li x20, 0xa0d8e19f247a7cd3
li x8, 0x6ebe829b8af87a24
fmv.d.x f13, x8
li x8, 0x5334b86559ebe1e9
fmv.d.x f14, x8
li x8, 0xcb75a0bf478a3d1c
fmv.d.x f15, x8
li x8, 0xfcda207d582cd9df
fmv.d.x f16, x8
li x8, 0x53404a1b7b321ecc
fmv.d.x f17, x8
li x8, 0x7579298ac2e3a522
fmv.d.x f18, x8
li x8, 0x829a57dcd8d1591f
fmv.d.x f19, x8
li x8, 0xb130ea30ebb43d6a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf273a25433ddf3b7
sd x10, 0(x9)
li x10, 0xeb1ed41b3701f3b5
sd x10, 8(x9)
li x10, 0x27fc02b604dd2a66
sd x10, 16(x9)
li x10, 0x9ccb878f3f1b3af7
sd x10, 24(x9)
li x10, 0x95b87f92bca3132d
sd x10, 32(x9)
li x10, 0x462d9be725e6e788
sd x10, 40(x9)
li x10, 0x4d9f3a942b2e947d
sd x10, 48(x9)
li x10, 0x7cba5e44e331e12c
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
c.or x15, x13
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x8)
fround.s f15, f18, rtz
csrrs x16, fflags, x0
li x9, 2415919072
fld f19, 6(x9)
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
fcvt.lu.s x20, f13, dyn
csrrs x14, fflags, x0
li x2, 2415919053
c.lwsp x15, 0(sp)
li x2, 2415919045
c.sdsp x14, 16(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919043
flw f14, 7(x11)
csrrs x13, fflags, x0
fcvt.d.lu f13, x16, rne
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 6(x8)
fence.i
c.addi x13, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.d x14, f16
csrrs x17, fflags, x0
li x10, 2415919064
sd x18, 2(x10)
mulhsu x17, x15, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x16, fflags, x0
c.lui x17, 0xfffe6
li x8, 2415919034
fsd f16, 13(x8)
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 1(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, 1489
fcvt.d.lu f16, x19, rdn
csrrs x14, fflags, x0
fltq.s x20, f14, f13
csrrs x13, fflags, x0
fence.i
mulh x13, x14, x14
fround.s f19, f14, rmm
csrrs x17, fflags, x0
feq.s x18, f15, f14
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x20
and x16, x20, x15
c.sub x13, x15
li x9, 2415919062
c.sd x15, 16(x9)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 26
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x15, 11
fence.i
fence.i
fence.i
li x9, 2415919065
fld f13, 11(x9)
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rdn
csrrs x17, fflags, x0
fsgnjn.s f14, f19, f16
csrrs x18, fflags, x0
fli.s f17, 0x1.0p-15
csrrs x20, fflags, x0
fcvt.w.s x20, f20, rmm
csrrs x15, fflags, x0
fmin.d f20, f15, f15
csrrs x19, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 10(x10)
csrrs x19, fflags, x0
fcvt.w.s x16, f16, rtz
csrrs x13, fflags, x0
li x14, -7635444016472366253
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, mscratch, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x12)
li x12, 2415919034
lwu x16, 9(x12)
mul x18, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f17, f17, f14
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x15
fle.s x16, f14, f14
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x16, x15
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 16(x12)
csrrs x18, fflags, x0
subw x19, x19, x16
fmsub.s f17, f20, f19, f19, rmm
csrrs x15, fflags, x0
c.li x17, 9
fli.d f20, 128.0
csrrs x18, fflags, x0
mulh x19, x20, x16
li x17, 3248567027821760504
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, dpc, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x13, x14, x13
mulhu x20, x19, x15
mul x19, x15, x14
fence.i
fclass.d x14, f20
csrrs x15, fflags, x0
fleq.d x14, f17, f20
csrrs x18, fflags, x0
c.andi x13, 11
div x16, x13, x13
feq.s x20, f20, f17
csrrs x16, fflags, x0
fmaxm.d f15, f17, f15
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand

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