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
li x13, 0xb6915edafaa9a958
li x14, 0x29e4c46e69a4e0bc
li x15, 0x5b1b0b02fa452d00
li x16, 0xdee58d6296ef2945
li x17, 0xc86e3bd8a67db53e
li x18, 0xedc20eb7a65c9a88
li x19, 0xb6780ecf9759ff5d
li x20, 0xd7c384f099547ed
li x8, 0xac58c870a0d704fc
fmv.d.x f13, x8
li x8, 0x885cc41dc1ae6364
fmv.d.x f14, x8
li x8, 0x24e78c425100dede
fmv.d.x f15, x8
li x8, 0x1160fef5c0e05c1a
fmv.d.x f16, x8
li x8, 0xdf4b6ab6278bf07f
fmv.d.x f17, x8
li x8, 0xf8f014d6373b3937
fmv.d.x f18, x8
li x8, 0xcd3046114815cf6a
fmv.d.x f19, x8
li x8, 0xbb77989b404d9c8d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb52feb835f885de5
sd x10, 0(x9)
li x10, 0xb2ae0bce6d9d173e
sd x10, 8(x9)
li x10, 0xc973f6b75c3611ca
sd x10, 16(x9)
li x10, 0x62dd370906295b76
sd x10, 24(x9)
li x10, 0x8aa081908b1bc908
sd x10, 32(x9)
li x10, 0x4196753c3129476e
sd x10, 40(x9)
li x10, 0x7999f638791832b5
sd x10, 48(x9)
li x10, 0x364ddce48f72691e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f20, f19, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x19
c.srai x13, 52
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 31
fcvt.d.l f15, x17, rdn
csrrs x19, fflags, x0
srli x13, x18, 60
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x17, x18, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, rup
csrrs x17, fflags, x0
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 16(x12)
csrrs x18, fflags, x0
li x2, 2415919050
c.ldsp x16, 8(sp)
fmaxm.d f14, f16, f14
csrrs x20, fflags, x0
fence.i
fmv.w.x f14, x15
csrrs x14, fflags, x0
remu x15, x16, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f19, x13
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x17
fli.d f16, 1.5
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.wu f17, x19
csrrs x14, fflags, x0
fsgnj.s f14, f19, f14
csrrs x18, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
fence.i
fence.i
fsgnjx.d f15, f19, f18
csrrs x16, fflags, x0
fsub.d f16, f13, f16, rup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x16, x18, 618
c.srai x14, 43
and x18, x13, x16
li x10, 2415919058
lb x20, 9(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x15, x15
fsgnj.s f16, f16, f20
csrrs x15, fflags, x0
srli x13, x14, 9
c.li x14, 11
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x17
fmul.s f18, f20, f16, rdn
csrrs x18, fflags, x0
li x9, 2415919070
fsd f18, 2(x9)
csrrs x16, fflags, x0
li x12, 2415919057
sw x14, 14(x12)
fsgnj.s f15, f13, f18
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -15
fence.i
fmax.d f20, f17, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fcvt.w.s x14, f14, dyn
csrrs x13, fflags, x0
remuw x16, x13, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rdn
csrrs x20, fflags, x0
remuw x18, x16, x17
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x19, x17, 52
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x20, x19, -894
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f13, f17, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x17, x19, -1956
c.li x16, -20
li x17, 0 # SDModel boundary_value: integer boundary operand
ori x20, x17, 211
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 4(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, -13
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x15
fence.i
li x11, 2415919060
c.lw x13, 0(x11)
fnmadd.d f13, f18, f17, f16, rup
csrrs x20, fflags, x0
remuw x18, x15, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x18, -764
fmul.s f19, f15, f18, dyn
csrrs x16, fflags, x0
fdiv.d f20, f17, f17, rmm
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
c.li x14, -28
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x19
c.lui x18, 0x5
fminm.d f20, f20, f20
csrrs x14, fflags, x0
c.xor x14, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x13
fmul.s f15, f16, f14, dyn
csrrs x16, fflags, x0
fence iorw, rw
li x8, 2415919061
lbu x15, 14(x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f18, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.s x19, f15, f17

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