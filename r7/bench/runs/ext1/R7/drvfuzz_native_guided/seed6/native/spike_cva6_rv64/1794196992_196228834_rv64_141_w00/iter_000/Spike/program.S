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
li x13, 0xc285ee6c899b04d7
li x14, 0xd17444ee86829ec1
li x15, 0xd98eaa550994aa38
li x16, 0xb0bdf02d1a73e0db
li x17, 0x7b663736eda1022c
li x18, 0xeed8aa455a71556a
li x19, 0x3a6cf5b646db0606
li x20, 0xb760d089c998490c
li x8, 0xd8f6f1e2ed81fcbf
fmv.d.x f13, x8
li x8, 0xa0d76a6a7ca16c61
fmv.d.x f14, x8
li x8, 0x4674aa1c40fd0c75
fmv.d.x f15, x8
li x8, 0x3b9b10a9ec53609a
fmv.d.x f16, x8
li x8, 0xde1b2641f9d5da01
fmv.d.x f17, x8
li x8, 0x13ed92edea98778c
fmv.d.x f18, x8
li x8, 0xcc1f6853bbb7b7d2
fmv.d.x f19, x8
li x8, 0x13986564e182bca1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x786660306377001e
sd x10, 0(x9)
li x10, 0xc0fcc94d51123da5
sd x10, 8(x9)
li x10, 0x82108dab1e75c4d0
sd x10, 16(x9)
li x10, 0xe430a78b16df2c2f
sd x10, 24(x9)
li x10, 0xbf378a8c41825321
sd x10, 32(x9)
li x10, 0x50a34ea2c1662a85
sd x10, 40(x9)
li x10, 0xa5a4fd1c97690f5b
sd x10, 48(x9)
li x10, 0x406a75c7954b84ee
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
c.mv x13, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 3(x11)
csrrs x14, fflags, x0
fmaxm.d f17, f19, f15
csrrs x19, fflags, x0
fsgnjn.s f14, f14, f19
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x18
li x15, 1
csrrs x17, frm, x15
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.w.s x16, f13, rne
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x19, -1100
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 12(x10)
froundnx.d f17, f18, rne
csrrs x14, fflags, x0
fleq.s x20, f18, f13
csrrs x13, fflags, x0
c.or x13, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
srl x18, x13, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 16(x9)
fence.i
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x15, x19
fnmadd.s f20, f13, f19, f14, rmm
csrrs x16, fflags, x0
c.addiw x18, -32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fclass.s x15, f20
csrrs x15, fflags, x0
fsgnjn.d f15, f14, f19
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 29
csrrsi x13, instret, 15
fsgnjn.d f15, f14, f14
csrrs x18, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x8)
li x2, 2415919057
c.ldsp x17, 0(sp)
mulh x18, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f17, f13
csrrs x16, fflags, x0
mulw x14, x15, x20
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x16, x13
c.xor x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f17, f19, f19, f16, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x18, x18
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x16
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x19
fence.i
fround.s f15, f19, rmm
csrrs x15, fflags, x0
fsub.d f16, f16, f14, rup
csrrs x17, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 1(x8)
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 14(x9)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 12(x12)
csrrs x17, fflags, x0
fcvt.wu.d x16, f15, rmm
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1777
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
fround.d f14, f18, dyn
csrrs x14, fflags, x0
c.addw x13, x13
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 3(x9)
csrrs x18, fflags, x0
fmaxm.s f18, f13, f20
csrrs x14, fflags, x0
fcvt.d.wu f14, x14
csrrs x17, fflags, x0
fence.i
fcvt.d.l f17, x19, rmm
csrrs x15, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x16, x20, 15
csrrwi x20, fflags, 0
slti x19, x18, 1404
mulh x19, x14, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x18, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x17, x17, -861
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x18, x20
fli.d f18, 8.0
csrrs x14, fflags, x0
divu x20, x13, x17
fence.i
fence.i
srlw x18, x19, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x17, 1069
fround.d f19, f20, dyn
csrrs x19, fflags, x0
fmv.d.x f18, x16
csrrs x13, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f13, f19, f18, f18, rne
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919036
lb x20, 1(x9)
divw x15, x16, x13
li x14, 38
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, fcsr, x14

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