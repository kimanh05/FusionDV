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
li x13, 0x50bfb30db3baf05e
li x14, 0xa5c834a75f450b59
li x15, 0x1f90abbc40211fa
li x16, 0xcbdb5e5e810fd1f9
li x17, 0x2c71d64ad3944f2e
li x18, 0x6dd21178e7e30aac
li x19, 0x73b5802955131fe8
li x20, 0x91433e347698c0b7
li x8, 0xcb4351062a0a074c
fmv.d.x f13, x8
li x8, 0x8fed65bd1527de25
fmv.d.x f14, x8
li x8, 0x76c211d0fba648f6
fmv.d.x f15, x8
li x8, 0x55abb3204071f125
fmv.d.x f16, x8
li x8, 0x56a62e75afd7f5b9
fmv.d.x f17, x8
li x8, 0xfb1d1bbae9124ca8
fmv.d.x f18, x8
li x8, 0xa101eb3fe895340
fmv.d.x f19, x8
li x8, 0xb5f020cacddcae4c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22788bda9f64c76f
sd x10, 0(x9)
li x10, 0xd2ddaf1157c6e027
sd x10, 8(x9)
li x10, 0xbdb4fac7fa960557
sd x10, 16(x9)
li x10, 0x1bbd5d1f9f73cfeb
sd x10, 24(x9)
li x10, 0x34c9b238a2fb9854
sd x10, 32(x9)
li x10, 0xf391ac8d7c4d1857
sd x10, 40(x9)
li x10, 0x88259472fbc1e920
sd x10, 48(x9)
li x10, 0x28b04824f44625a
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5472732100669069149 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -9077444381969541183 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f20, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f19, f15, f15
csrrs x15, fflags, x0
fcvt.w.s x13, f13, dyn
csrrs x19, fflags, x0
srai x13, x19, 41
divuw x14, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f13, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x16, x19
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x20, x14, x15
fmv.d.x f13, x15
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x14, -1909
fsgnj.d f15, f17, f17
csrrs x14, fflags, x0
li x17, -8981646608676623868
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, time, x17
fltq.d x14, f20, f16
csrrs x15, fflags, x0
fsub.s f13, f19, f19, rne
csrrs x17, fflags, x0
fround.s f16, f17, rdn
csrrs x18, fflags, x0
c.addw x13, x14
fminm.d f18, f18, f18
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x17, x13
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 1(x11)
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 12
li x13, 9081526134055050670
csrrw x17, mtval2, x13
li x17, 1509076521846938524
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x16, dpc, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x13, -574
feq.s x20, f14, f18
csrrs x16, fflags, x0
fmax.d f17, f17, f18
csrrs x14, fflags, x0
li x8, 2415919037
ld x14, 16(x8)
fence.i
slli x19, x20, 50
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x13, x19
fcvt.w.s x17, f16, rdn
csrrs x13, fflags, x0
mulw x15, x14, x18
sll x15, x15, x18
fmin.s f14, f16, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
froundnx.d f19, f16, dyn
csrrs x20, fflags, x0
c.ebreak
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x10)
c.subw x14, x15
srlw x20, x18, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 11(x9)
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, rtz
csrrs x13, fflags, x0
li x9, 2415919040
sh x13, 1(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x20
divw x18, x18, x17
fence.i
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 1(x11)
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
mulw x13, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 320478524339927791
csrrs x14, dscratch1, x14
c.nop
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f18, f20, f16
csrrs x19, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1635060153351819430 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2390041848013913049 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f14, f16, f16, rne
csrrs x16, fflags, x0
fence.i
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x15, x16, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x16, fflags, x0
fcvt.d.s f15, f19
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rne
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f20, f15, f15, rtz
csrrs x18, fflags, x0
div x17, x14, x20
fmaxm.s f13, f18, f20
csrrs x18, fflags, x0
fence.i
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 1(x9)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 11(x9)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x20
sra x13, x16, x14
li x9, 2415919052
sb x13, 5(x9)
slliw x17, x18, 4
c.ebreak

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