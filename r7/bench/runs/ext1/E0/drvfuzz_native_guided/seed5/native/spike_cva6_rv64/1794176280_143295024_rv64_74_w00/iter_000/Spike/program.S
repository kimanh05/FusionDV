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
li x13, 0xbe6a10345e8970d7
li x14, 0xec413aec9c096afd
li x15, 0xfefc14e4359a8af9
li x16, 0x7ded2d2f0cf3b89e
li x17, 0x729d67f29276a136
li x18, 0x92e06668d0523121
li x19, 0x8e6aeb48cda16ad8
li x20, 0x1e7d7d0151bb24a3
li x8, 0x4fc60cc0e21d4be0
fmv.d.x f13, x8
li x8, 0x3162154002a1d6f6
fmv.d.x f14, x8
li x8, 0x6d23d56cf626d0a6
fmv.d.x f15, x8
li x8, 0xa3862772cd25c964
fmv.d.x f16, x8
li x8, 0xb4c5d0fdd39572c
fmv.d.x f17, x8
li x8, 0x773e54ca8b435f7e
fmv.d.x f18, x8
li x8, 0xd504b59ed2f58baa
fmv.d.x f19, x8
li x8, 0x92d667612f4b9ffc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeb78a6b79c922a5c
sd x10, 0(x9)
li x10, 0xbf11446048dd004d
sd x10, 8(x9)
li x10, 0xddc8d95648a6d100
sd x10, 16(x9)
li x10, 0x64dfe51882dbe493
sd x10, 24(x9)
li x10, 0xbdf399bbd9095976
sd x10, 32(x9)
li x10, 0xa723608c3688e9e2
sd x10, 40(x9)
li x10, 0x493d194c9f498f19
sd x10, 48(x9)
li x10, 0xdf9f978027ca3bc8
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
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -30
c.slli x14, 41
c.slli x16, 32
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x20, -3
fmv.x.w x14, f16
csrrs x14, fflags, x0
and x20, x20, x17
fnmsub.s f14, f14, f13, f15, dyn
csrrs x19, fflags, x0
fence.i
fnmsub.d f20, f15, f15, f17, rup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x20, mscratch, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f13, x13, dyn
csrrs x13, fflags, x0
fence.i
fence.i
csrrwi x17, cycle, 26
fcvt.s.d f13, f15, rdn
csrrs x17, fflags, x0
li x8, 2415919067
lhu x19, 1(x8)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x19, x20, 2
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x15, x19
froundnx.s f18, f16, dyn
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x20, -1536
fmaxm.d f19, f18, f17
csrrs x19, fflags, x0
fsgnjn.d f17, f13, f15
csrrs x15, fflags, x0
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
add x13, x13, x17
fleq.s x13, f15, f15
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
fcvt.s.w f16, x15, rdn
csrrs x13, fflags, x0
c.addi16sp sp, 16
fminm.s f19, f19, f14
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 16(x10)
fmaxm.d f18, f15, f18
csrrs x17, fflags, x0
mulw x13, x15, x14
fsgnj.s f16, f18, f15
csrrs x15, fflags, x0
divuw x16, x14, x13
fminm.s f17, f15, f18
csrrs x20, fflags, x0
fence.i
fli.d f20, 0.3125
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f13, f19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x20, 0xffff4
fmadd.d f17, f18, f13, f13, rdn
csrrs x13, fflags, x0
fence.i
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 13(x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x12)
srl x14, x16, x20
fence.i
c.and x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x20
fcvt.d.wu f18, x15
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x20, x18
li x10, 2415919035
c.sd x13, 8(x10)
fcvtmod.w.d x13, f15, rtz
csrrs x20, fflags, x0
fcvt.lu.s x19, f14, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
lui x20, 401408
fence.i
fence.i
fsgnjn.s f14, f13, f18
csrrs x19, fflags, x0
fence.i
c.li x16, -10
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 9(x10)
fle.d x13, f18, f16
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rmm
csrrs x16, fflags, x0
rem x17, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x20
srliw x17, x16, 12
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x18, x16, -1202
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x14, x19
li x10, 2415919037
sb x17, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f16, x17, dyn
csrrs x19, fflags, x0
remuw x16, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x15, x14, 1746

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