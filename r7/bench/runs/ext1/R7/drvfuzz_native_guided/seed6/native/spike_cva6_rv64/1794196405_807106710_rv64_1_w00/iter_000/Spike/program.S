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
li x13, 0x178a8da79a81f4db
li x14, 0x24d9e9cd624f88a4
li x15, 0xafd96ade5c5db70a
li x16, 0xb7a21c6d60994acd
li x17, 0x366e9a9efbe50a1b
li x18, 0xcb491eb91ba8597d
li x19, 0x3185fbfe2de36a7b
li x20, 0xee3ed023ee0f02fd
li x8, 0xbc4a0d5e47fbdea3
fmv.d.x f13, x8
li x8, 0xcc1c5703abfd5054
fmv.d.x f14, x8
li x8, 0x1e416136178a9c04
fmv.d.x f15, x8
li x8, 0x5c351fb121a26430
fmv.d.x f16, x8
li x8, 0xa509ae321088d23e
fmv.d.x f17, x8
li x8, 0x4f558774e3336ab0
fmv.d.x f18, x8
li x8, 0x7aa109eb0f5c9d0
fmv.d.x f19, x8
li x8, 0xf8e930aed3db367a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x40fbea4bb9a096d6
sd x10, 0(x9)
li x10, 0x81cf529fd408febc
sd x10, 8(x9)
li x10, 0xe7eab39b79a06a33
sd x10, 16(x9)
li x10, 0xf5f48ba7a48ddbbc
sd x10, 24(x9)
li x10, 0xd2b8cb1133f43d19
sd x10, 32(x9)
li x10, 0xe875485c0ba2c17d
sd x10, 40(x9)
li x10, 0x8dac0280c5b44bd9
sd x10, 48(x9)
li x10, 0x968557bee08fda5a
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
mul x16, x19, x13
srliw x15, x19, 18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 22
li x10, 2415919056
c.ld x15, 16(x10)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919066
c.sw x14, 0(x11)
c.nop
fli.s f13, min
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rtz
csrrs x17, fflags, x0
c.lui x18, 0x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 12
slt x20, x14, x15
fmadd.d f14, f19, f16, f13, dyn
csrrs x19, fflags, x0
fleq.s x20, f16, f19
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 4
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
div x19, x15, x19
fadd.s f15, f15, f19, dyn
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 13(x10)
fsub.d f13, f15, f14, rdn
csrrs x14, fflags, x0
c.addiw x20, 19
flt.s x19, f13, f14
csrrs x13, fflags, x0
addiw x15, x16, 1093
fmv.x.d x19, f20
csrrs x18, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x16
fli.d f18, 0.25
csrrs x13, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
or x16, x14, x19
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.add x16, x14
c.add x15, x20
remu x16, x16, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x19, x15
c.ebreak
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x11)
csrrci x19, instret, 20
fmax.d f17, f18, f17
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x16, x16, x13
fli.s f14, 256.0
csrrs x18, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f18, x20, rup
csrrs x13, fflags, x0
subw x19, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f17, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 15(x9)
csrrs x20, fflags, x0
fcvt.lu.d x16, f14, rdn
csrrs x15, fflags, x0
fence.i
li x15, 1141409876
csrrw x15, dcsr, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x19, x16, 6
or x18, x16, x14
feq.s x15, f14, f13
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, dyn
csrrs x16, fflags, x0
fence.i
fence.i
fdiv.d f19, f16, f13, dyn
csrrs x18, fflags, x0
fsub.d f18, f18, f15, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f17, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x16, x19, x15
froundnx.s f16, f14, rdn
csrrs x13, fflags, x0
fence.i
c.addi x16, 31
fcvt.wu.s x15, f20, rup
csrrs x19, fflags, x0
mulh x13, x13, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 53
fminm.s f14, f17, f16
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x14, 258
fmv.d.x f18, x13
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, dyn
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x15
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 3(x9)
fleq.d x19, f14, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919041
c.sd x14, 0(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f17, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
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