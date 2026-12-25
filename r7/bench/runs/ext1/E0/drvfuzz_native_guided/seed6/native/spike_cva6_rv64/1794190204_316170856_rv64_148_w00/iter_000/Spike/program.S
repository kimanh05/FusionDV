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
li x13, 0xb025e925957806fc
li x14, 0x566082a041e82601
li x15, 0x96038804d59d05ad
li x16, 0x11495414d8c4aa0a
li x17, 0xc7d439b1bbcebf0d
li x18, 0x2ba374129949a0e1
li x19, 0x8236ae8855b4f6f4
li x20, 0x374d5d9c2d746dc6
li x8, 0xc0db4a569f2577ee
fmv.d.x f13, x8
li x8, 0xc310389d879717fd
fmv.d.x f14, x8
li x8, 0xa989b64cf917649
fmv.d.x f15, x8
li x8, 0xc1d504e34a966894
fmv.d.x f16, x8
li x8, 0xf6e9697ede33d23e
fmv.d.x f17, x8
li x8, 0xd7fd006e03236fa2
fmv.d.x f18, x8
li x8, 0x8f670719bbf033a3
fmv.d.x f19, x8
li x8, 0x77d7c1eaef55e220
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xde7104eba0d62ff3
sd x10, 0(x9)
li x10, 0xbbdb16ac78d1e8d6
sd x10, 8(x9)
li x10, 0xa09dd6ef3dc2e71a
sd x10, 16(x9)
li x10, 0xdad552fc55d5b94b
sd x10, 24(x9)
li x10, 0xecf4de4ed4c6d3c8
sd x10, 32(x9)
li x10, 0x275ed84a6b2c24e7
sd x10, 40(x9)
li x10, 0xce381cbac6fde81e
sd x10, 48(x9)
li x10, 0xf7bef6319db6dd04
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
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033
c.sdsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x17, x15, x14
c.slli x13, 29
fsgnj.s f15, f15, f13
csrrs x18, fflags, x0
fleq.d x20, f19, f20
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xori x14, x18, 1626
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, dyn
csrrs x18, fflags, x0
c.lui x16, 0xfffec
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x14
li x19, 1827228361166826004
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x13, dpc, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x13, fflags, x0
fence.i
li x8, 2415919055
sb x19, 14(x8)
fnmadd.s f17, f15, f19, f19, rdn
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x14, x19, x18
fltq.d x14, f15, f13
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 11
fsqrt.s f20, f15, dyn
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x13
fdiv.d f14, f17, f16, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, -13
fcvt.s.d f13, f18, rmm
csrrs x16, fflags, x0
c.srai x14, 24
srliw x13, x20, 10
xori x16, x13, -1857
flt.d x15, f14, f14
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x14, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x15
li x2, 2415919052
c.sdsp x18, 8(sp)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x18
fence.i
csrrwi x18, frm, 2
c.addw x14, x15
fmin.s f19, f16, f17
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
and x15, x18, x20
fence.i
sub x18, x19, x14
fence.i
mulh x20, x19, x18
fsqrt.s f16, f16, rmm
csrrs x20, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 11(x9)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x20
fround.s f15, f20, dyn
csrrs x14, fflags, x0
fltq.d x17, f20, f15
csrrs x17, fflags, x0
li x12, 2415919058
c.sw x13, 4(x12)
fence.i
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x20, f16, dyn
csrrs x17, fflags, x0
fmax.s f18, f13, f15
csrrs x15, fflags, x0
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 8(x8)
feq.s x15, f14, f15
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 251769272699298121 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6480238811598603275 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919042
ld x16, 4(x9)
fsgnjn.s f15, f20, f18
csrrs x20, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x15, fflags, x0
fminm.s f19, f20, f20
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x17
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 9(x8)
slti x14, x14, -1387
fcvt.wu.d x19, f18, dyn
csrrs x19, fflags, x0
fcvt.w.s x19, f14, dyn
csrrs x15, fflags, x0
fence.i
divu x13, x14, x17
li x8, 2415919039
lwu x19, 15(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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