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
li x13, 0x2878499fb7ea405b
li x14, 0x277357b8bfad2db9
li x15, 0x8d697f66ecf09b58
li x16, 0xfdbe840efe232006
li x17, 0x96fc1c629a9e1aa8
li x18, 0x7a097a5d33747e8f
li x19, 0x7f027c9964e95320
li x20, 0x76e6bb5b53c9ba2d
li x8, 0xf2f77b1d13f6a74a
fmv.d.x f13, x8
li x8, 0x9f24e137991853dd
fmv.d.x f14, x8
li x8, 0x9be780ea840f2bb5
fmv.d.x f15, x8
li x8, 0xe7acb9d7dff7a4b2
fmv.d.x f16, x8
li x8, 0x9a3c69a3babfe5a9
fmv.d.x f17, x8
li x8, 0x2cae8e1399c3f51c
fmv.d.x f18, x8
li x8, 0xe8f14d1c64a69e57
fmv.d.x f19, x8
li x8, 0xc58f7af40e7c8b1a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2ae31c0a6956f451
sd x10, 0(x9)
li x10, 0x60613a90a0ba63f8
sd x10, 8(x9)
li x10, 0xa8f0895e95257c02
sd x10, 16(x9)
li x10, 0x9a6e9fcb874f9c14
sd x10, 24(x9)
li x10, 0xb93027fbaf868fa
sd x10, 32(x9)
li x10, 0x18db3fe928e4c4d3
sd x10, 40(x9)
li x10, 0xc7c85e8811e3b81e
sd x10, 48(x9)
li x10, 0x91693eabd607acba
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rdn
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x17
c.addiw x17, -29
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x17
fmsub.d f13, f20, f15, f15, rdn
csrrs x19, fflags, x0
fence i, rw
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x13, f20, f13
csrrs x13, fflags, x0
li x12, 2415919049
sb x13, 12(x12)
fmadd.s f13, f14, f14, f19, rtz
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x19, x16
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srlw x19, x13, x18
fli.d f18, 8.0
csrrs x17, fflags, x0
li x8, 2415919069
c.ld x13, 0(x8)
fltq.s x14, f18, f19
csrrs x14, fflags, x0
fence.i
sraiw x13, x16, 26
fence.i
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
or x18, x19, x17
li x2, 2415919034
c.swsp x14, 0(sp)
li x11, 2415919064
lwu x16, 12(x11)
mulh x14, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x14
srliw x20, x14, 28
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x17
fence.i
fclass.d x15, f18
csrrs x13, fflags, x0
fcvt.s.lu f19, x19, rtz
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x16, f16, f19
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x19, fflags, x0
fli.s f15, 0.5
csrrs x14, fflags, x0
c.ebreak
fence.i
fsgnj.d f13, f17, f13
csrrs x16, fflags, x0
fround.d f13, f13, dyn
csrrs x17, fflags, x0
divu x19, x13, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
fnmsub.d f14, f14, f16, f15, rmm
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x18, x18
fdiv.s f20, f16, f13, dyn
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x15, x14
fence.i
fcvt.s.wu f17, x18, rup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x13, x13
fle.d x15, f19, f19
csrrs x17, fflags, x0
fence.i
fcvt.wu.d x20, f15, dyn
csrrs x14, fflags, x0
fltq.s x16, f15, f18
csrrs x16, fflags, x0
sraiw x13, x20, 16
fclass.d x17, f20
csrrs x19, fflags, x0
li x2, 2415919064
c.lwsp x15, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, -1570
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.wu.s x19, f16, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x17, x20, x17
fmv.w.x f17, x14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x19, mtval2, 1
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, 9
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x15
c.mv x13, x20
feq.d x18, f17, f18
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3091511057 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, 1812
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -8
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
li x10, 2415919061
sh x20, 1(x10)
fmsub.s f19, f14, f19, f17, rne
csrrs x14, fflags, x0
li x2, 2415919041
c.ldsp x13, 16(sp)
li x11, 2415919055
c.ld x13, 16(x11)
fence.i
fence.i
li x12, 2415919056
sb x14, 14(x12)
fcvt.w.s x14, f18, dyn
csrrs x13, fflags, x0
fence.i
fmsub.d f20, f18, f18, f14, rdn
csrrs x19, fflags, x0
fmaxm.s f16, f18, f13
csrrs x13, fflags, x0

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