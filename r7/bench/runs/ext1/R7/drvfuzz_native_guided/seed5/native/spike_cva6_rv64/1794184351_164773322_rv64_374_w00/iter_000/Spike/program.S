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
li x13, 0x8d7c3ef67e84a3c6
li x14, 0x636840875d687e48
li x15, 0x85e857e9bb3d7dda
li x16, 0x95a63cb80b7f8716
li x17, 0x2dd72fa8b14b1061
li x18, 0xe974bc15a726e482
li x19, 0xa76499521a3c7eb4
li x20, 0xc8c7d2fbca01d1af
li x8, 0x7736cabc04d10e5e
fmv.d.x f13, x8
li x8, 0x6661eb6d9fb42993
fmv.d.x f14, x8
li x8, 0xdd09250abbb3a6b6
fmv.d.x f15, x8
li x8, 0xa91309ecb2e834a6
fmv.d.x f16, x8
li x8, 0x3446b5b70b6254cc
fmv.d.x f17, x8
li x8, 0x5b72458e597edeca
fmv.d.x f18, x8
li x8, 0xbbe200f908bd4f8b
fmv.d.x f19, x8
li x8, 0xcc43c56b09447b13
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8138d0394d73a6e4
sd x10, 0(x9)
li x10, 0x2aa1fdb4cc62b2ed
sd x10, 8(x9)
li x10, 0x1174cc161120a1d5
sd x10, 16(x9)
li x10, 0x548c409c29fb686d
sd x10, 24(x9)
li x10, 0xeaf846b2314c090e
sd x10, 32(x9)
li x10, 0x42c8015c8dd0c8e1
sd x10, 40(x9)
li x10, 0xf13cbea3a9dbe75c
sd x10, 48(x9)
li x10, 0x4da6e2dfb5f06ea6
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
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.s f14, f14, f20
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 0(x11)
csrrs x18, fflags, x0
fli.s f13, 4.0
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addiw x19, -2
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x14
fence.i
fleq.d x17, f17, f19
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
fence.i
li x2, 2415919058
c.ldsp x14, 0(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f16, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919040
sb x16, 7(x9)
li x11, 2415919033
fsd f17, 6(x11)
csrrs x20, fflags, x0
fsgnj.s f15, f18, f16
csrrs x14, fflags, x0
fmv.x.w x19, f20
csrrs x19, fflags, x0
fence.i
fli.d f17, 32768.0
csrrs x16, fflags, x0
slli x16, x16, 39
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x14, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x15, x15
divuw x17, x13, x14
li x10, 2415919046
sw x17, 1(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fmsub.d f14, f13, f15, f16, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919066
lw x18, 3(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 0(x8)
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 1(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 8
li x8, 2415919036
fsd f16, 2(x8)
csrrs x13, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
divu x15, x20, x13
c.lui x20, 0x1f
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3125812480 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3292751399 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f16, f19, f18, rtz
csrrs x17, fflags, x0
mulw x18, x18, x13
c.addi x16, 29
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x17
fence ior, ior
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x19, -438
fminm.d f13, f14, f14
csrrs x17, fflags, x0
fence.i
fence.i
fmaxm.s f15, f19, f15
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
c.and x15, x13
li x12, 2415919056
lhu x13, 5(x12)
remu x13, x14, x13
fmaxm.s f13, f17, f13
csrrs x14, fflags, x0
sub x19, x20, x20
fmadd.d f17, f19, f17, f17, rdn
csrrs x13, fflags, x0
li x9, 2415919072
lhu x17, 6(x9)
fdiv.s f19, f13, f14, rdn
csrrs x16, fflags, x0
mulw x20, x18, x18
c.addw x13, x14
fcvt.wu.d x20, f19, rmm
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919048
c.sw x15, 4(x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rne
csrrs x20, fflags, x0
fminm.d f14, f15, f19
csrrs x13, fflags, x0
fence.i
c.li x19, -14
fcvt.lu.d x19, f17, rmm
csrrs x15, fflags, x0
fltq.s x15, f16, f20
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3577297308 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2787166193 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0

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