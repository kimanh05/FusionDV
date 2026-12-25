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
li x13, 0x59aef1d0be751a61
li x14, 0x4008e95a78b0b6d5
li x15, 0x9511f7da37825bf8
li x16, 0x33a22e9c0c46ef01
li x17, 0xb0891efe4598b312
li x18, 0x88419cfe4b34210a
li x19, 0x6e5a72b323eb8213
li x20, 0x8021795da2c1b5e2
li x8, 0x4a9e650c3125f6fe
fmv.d.x f13, x8
li x8, 0x894de66c996d256b
fmv.d.x f14, x8
li x8, 0x31046ac3e58ac64a
fmv.d.x f15, x8
li x8, 0x2cfcab21c102d3e6
fmv.d.x f16, x8
li x8, 0xae4975bdb88b4020
fmv.d.x f17, x8
li x8, 0xf71bf3a73da1c2d5
fmv.d.x f18, x8
li x8, 0x21296db397b48fe2
fmv.d.x f19, x8
li x8, 0x16cd463f77a5f839
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x378bd51b38ac969d
sd x10, 0(x9)
li x10, 0x3ff66ab2bba2584f
sd x10, 8(x9)
li x10, 0x2002a3f7cb95d6da
sd x10, 16(x9)
li x10, 0xaf2b72623d419d1a
sd x10, 24(x9)
li x10, 0x15d7ed16a13f587f
sd x10, 32(x9)
li x10, 0x141de661ab774f2e
sd x10, 40(x9)
li x10, 0x731f4d367d50692a
sd x10, 48(x9)
li x10, 0x5bff3c83fcb42047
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
divw x16, x15, x14
fcvt.s.wu f15, x16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x14, f15, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fsub.d f17, f14, f16, dyn
csrrs x15, fflags, x0
fcvt.d.l f20, x13, rdn
csrrs x16, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
fmv.x.w x18, f20
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x10)
csrrs x14, fflags, x0
li x12, 2415919068
fsw f19, 1(x12)
csrrs x13, fflags, x0
srl x17, x13, x20
fcvtmod.w.d x16, f16, rtz
csrrs x14, fflags, x0
fcvt.d.l f19, x17, dyn
csrrs x20, fflags, x0
c.addw x13, x15
c.nop
fence.i
csrrci x15, mtval, 29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x17, x19
fence.i
li x10, 2415919063
c.sw x14, 16(x10)
fcvt.w.s x15, f20, rmm
csrrs x16, fflags, x0
fence.i
fcvt.w.s x18, f16, rtz
csrrs x14, fflags, x0
fnmsub.d f16, f18, f15, f19, dyn
csrrs x19, fflags, x0
fcvt.lu.s x17, f18, rne
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x17, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
add x17, x13, x17
fmv.x.w x13, f17
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x18
remw x13, x18, x16
xori x13, x17, 1086
mulw x18, x20, x15
csrrci x20, frm, 23
divuw x15, x19, x15
mulw x13, x13, x20
fmaxm.s f17, f16, f16
csrrs x17, fflags, x0
li x20, -9223372036854775796
csrrs x18, mcause, x20
remuw x18, x15, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2151101345 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3022038339 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence or, or
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fmadd.d f13, f13, f16, f20, rup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, rmm
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x16, x20, 1911
mulw x13, x19, x14
li x2, 2415919037
c.swsp x15, 16(sp)
fround.d f17, f14, rmm
csrrs x13, fflags, x0
fence.i
li x9, 2415919038
sb x19, 6(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 13(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x13, -1845
sub x20, x20, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
or x20, x18, x18
fsgnjx.d f18, f18, f13
csrrs x14, fflags, x0
fleq.d x14, f15, f13
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x14, x14
fence.i
li x11, 2415919041
sw x15, 16(x11)
fmul.s f17, f16, f13, rmm
csrrs x19, fflags, x0
c.addiw x13, 24
xor x17, x15, x20
froundnx.s f15, f13, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x19
c.slli x19, 50
li x18, 3
csrrs x16, frm, x18
fltq.d x14, f17, f18
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x19, x19, x20
c.lui x14, 0xffff7
fence.i
c.xor x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.s f20, f13, rne
csrrs x17, fflags, x0
li x2, 2415919037
c.sdsp x18, 16(sp)
fround.s f16, f15, rup
csrrs x16, fflags, x0
fsgnjx.d f18, f20, f19
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0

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