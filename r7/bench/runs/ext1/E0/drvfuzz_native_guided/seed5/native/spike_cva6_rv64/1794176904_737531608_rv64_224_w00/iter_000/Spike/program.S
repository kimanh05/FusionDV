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
li x13, 0x3adb9303fb88f14f
li x14, 0x93636e4e2a7731fc
li x15, 0x597ba126f6cbe78d
li x16, 0x434c0f30115ae732
li x17, 0x2b5552364a3b465f
li x18, 0xa4517c8f503caeb
li x19, 0xe2a477edca94f02d
li x20, 0xa96cb3eaf5958ba1
li x8, 0x7139c0766098e1e6
fmv.d.x f13, x8
li x8, 0x63fc926dec064ac3
fmv.d.x f14, x8
li x8, 0xb5efe9169300e3f
fmv.d.x f15, x8
li x8, 0xfdc73a9c3aaa51b8
fmv.d.x f16, x8
li x8, 0x75d1eb83b6c84daa
fmv.d.x f17, x8
li x8, 0x6569f221cde0c6c2
fmv.d.x f18, x8
li x8, 0x8b7075c352f8c749
fmv.d.x f19, x8
li x8, 0xd9717d20251f8455
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ad511328c7c4d14
sd x10, 0(x9)
li x10, 0xa287576ca6662b90
sd x10, 8(x9)
li x10, 0xc06cddde84eb4a6a
sd x10, 16(x9)
li x10, 0x2c7003b3ee56a73c
sd x10, 24(x9)
li x10, 0xbc74c4fef67dda72
sd x10, 32(x9)
li x10, 0x9bdf384ad1ed2a0c
sd x10, 40(x9)
li x10, 0xebb5edbc8e34b2aa
sd x10, 48(x9)
li x10, 0x463d69e8eb55a2f2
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
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x20, x20
li x2, 2415919033
c.ldsp x17, 8(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -5
li x19, 1 # SDModel boundary_value: integer boundary operand
or x13, x19, x19
fmadd.s f18, f16, f14, f16, rne
csrrs x14, fflags, x0
fli.s f13, -1.0
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
xor x17, x13, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x15
divu x17, x13, x19
c.addw x13, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 30
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
divuw x13, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x15
fli.s f20, 1.25
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x14, f17, f15
csrrs x17, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x20, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 1482
fltq.s x19, f17, f14
csrrs x20, fflags, x0
fleq.d x17, f20, f15
csrrs x17, fflags, x0
fmaxm.d f18, f14, f17
csrrs x16, fflags, x0
fli.d f20, 32768.0
csrrs x13, fflags, x0
fsgnjn.s f18, f15, f15
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrci x20, instret, 27
fleq.d x20, f20, f19
csrrs x16, fflags, x0
c.add x14, x13
sltiu x14, x13, -267
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x15, 0xd
fnmsub.d f14, f15, f19, f19, rdn
csrrs x19, fflags, x0
li x10, 2415919063
ld x14, 13(x10)
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
mulhsu x14, x19, x18
c.mv x14, x14
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 12(x11)
csrrs x20, fflags, x0
c.addw x14, x13
fence.i
fsgnjn.s f13, f14, f16
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x14, x14
add x16, x15, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x20, fflags, x0
csrrwi x14, fflags, 4
fsub.d f17, f16, f16, dyn
csrrs x14, fflags, x0
fmaxm.s f20, f19, f15
csrrs x20, fflags, x0
fsqrt.d f16, f16, rup
csrrs x13, fflags, x0
c.ebreak
fence orw, o
csrrci x19, instret, 6
li x15, 1 # SDModel boundary_value: integer boundary operand
ori x14, x15, -361
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x20, x15, x19
fmin.d f16, f20, f13
csrrs x16, fflags, x0
c.li x17, 27
li x12, 2415919054
lbu x16, 10(x12)
fence.i
subw x13, x15, x15
li x18, 1103875909635760613
csrrw x16, mtval2, x18
li x11, 2415919044
c.sw x13, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x15, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f17, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f15, f17, f20
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
li x11, 2415919039
fsw f15, 16(x11)
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x20, x14
fcvt.s.wu f20, x14, rdn
csrrs x13, fflags, x0
fnmsub.d f13, f17, f14, f16, rtz
csrrs x19, fflags, x0
li x8, 2415919038
fld f14, 5(x8)
csrrs x17, fflags, x0
fdiv.s f17, f20, f14, dyn
csrrs x17, fflags, x0
mulw x13, x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x15, x15, x17
fence.i
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 15(x11)
li x9, 2415919044
lb x17, 15(x9)
fminm.s f13, f16, f17
csrrs x19, fflags, x0
fence.i
fmadd.s f14, f18, f20, f18, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup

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