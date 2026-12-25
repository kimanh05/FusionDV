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
li x13, 0x4d29aeb036e61713
li x14, 0x5d21590f6084f56b
li x15, 0x557195992cd664be
li x16, 0x94c04af91076b3ef
li x17, 0x204952856943acef
li x18, 0xce4d26fcdae17fc
li x19, 0x2b006117ec282e62
li x20, 0xd77a11ba0685d0ad
li x8, 0x686136236a4183b3
fmv.d.x f13, x8
li x8, 0x300a7131d6123891
fmv.d.x f14, x8
li x8, 0xeb934bb046d1cdcd
fmv.d.x f15, x8
li x8, 0x7e47e3afedd65961
fmv.d.x f16, x8
li x8, 0x133f1de071015bab
fmv.d.x f17, x8
li x8, 0x80b7f8d0a9d51573
fmv.d.x f18, x8
li x8, 0xcd1ba2dc4ae8c52
fmv.d.x f19, x8
li x8, 0x9e09a5ea7e612976
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d77aef4b2055518
sd x10, 0(x9)
li x10, 0xcdec67f1c51906fe
sd x10, 8(x9)
li x10, 0xf113dc21ea5f86c4
sd x10, 16(x9)
li x10, 0xbaf9249d24214fc7
sd x10, 24(x9)
li x10, 0xdbb47fe93d6373b9
sd x10, 32(x9)
li x10, 0xa4d3f82fe52cb030
sd x10, 40(x9)
li x10, 0x98e04118be5e8368
sd x10, 48(x9)
li x10, 0x801adb8bb555ef3b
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
fmin.s f17, f19, f19
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fle.s x19, f16, f19
csrrs x16, fflags, x0
srliw x16, x18, 4
c.srai x15, 46
li x19, 1 # SDModel boundary_value: integer boundary operand
add x17, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x13, f14, rtz
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x13
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x16
fclass.d x13, f14
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
fence.i
li x8, 2415919052
flw f13, 5(x8)
csrrs x13, fflags, x0
fround.s f16, f14, dyn
csrrs x14, fflags, x0
fround.d f15, f20, rne
csrrs x13, fflags, x0
c.addi x20, 17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x14, fflags, x0
fence.i
fmsub.d f19, f16, f17, f13, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919062
lw x13, 4(x11)
mulhsu x13, x17, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 5
mulhu x19, x13, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x20, 45
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1836
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
c.andi x13, 26
c.li x15, 9
fence.i
li x14, 12
csrrs x17, fflags, x14
li x12, 2415919062
c.ld x13, 16(x12)
c.li x15, 22
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x10)
fence ior, io
fsgnjx.d f17, f20, f19
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
flt.d x13, f19, f17
csrrs x19, fflags, x0
fmaxm.s f18, f15, f16
csrrs x19, fflags, x0
fmv.x.d x19, f13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rdn
csrrs x15, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 13(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
add x19, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x18, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x14, x17
csrrwi x16, cycle, 20
li x12, 2415919070
ld x16, 14(x12)
fleq.d x14, f18, f18
csrrs x17, fflags, x0
fmaxm.s f20, f19, f20
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x18, x13, 11
addiw x16, x16, 1995
fmv.x.w x16, f13
csrrs x19, fflags, x0
fence.i
c.andi x14, 12
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 16
froundnx.s f20, f20, rmm
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x15, x15
li x15, 6018605292285714464
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval2, x15
li x8, 2415919054
lb x19, 6(x8)
li x10, 2415919064
lh x16, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3567123653679940704 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1734034968939783458 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divw x19, x18, x13
fcvt.w.d x20, f18, rmm
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
fminm.s f15, f16, f19
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x15
csrrsi x20, dcsr, 13
fence.i
fli.s f15, 128.0
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x12)
mulw x15, x14, x18
fsgnjx.d f18, f16, f13
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rup
csrrs x18, fflags, x0
mul x18, x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 9
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x16
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f19, f15, f15, dyn
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
c.and x13, x13
remuw x20, x16, x16
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i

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