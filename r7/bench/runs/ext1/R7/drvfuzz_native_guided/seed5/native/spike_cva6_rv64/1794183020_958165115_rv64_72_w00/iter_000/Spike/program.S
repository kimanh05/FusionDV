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
li x13, 0x8bd6537c1f87e0af
li x14, 0x220a01c019d70b98
li x15, 0x8c70245a4d82e2f5
li x16, 0x6d7b17a53b26e6df
li x17, 0xe4446c3c012f31b2
li x18, 0xbd758e1051f2226
li x19, 0x7d51e05a73248a22
li x20, 0x3414e359f1433aa3
li x8, 0xbb59d039a5fadc4a
fmv.d.x f13, x8
li x8, 0x4e24075313783aba
fmv.d.x f14, x8
li x8, 0x96ba9d3298bed1ad
fmv.d.x f15, x8
li x8, 0x29f0e9c6763023bb
fmv.d.x f16, x8
li x8, 0xc95fdcde8f0ee5f4
fmv.d.x f17, x8
li x8, 0x85893929e6d37fab
fmv.d.x f18, x8
li x8, 0xcdb6ded4110c6872
fmv.d.x f19, x8
li x8, 0x5e6a335a2f85b6cc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x482b1dbd3e2790a4
sd x10, 0(x9)
li x10, 0x9f5c645bf2574bcf
sd x10, 8(x9)
li x10, 0xf6a6f0868ab11d30
sd x10, 16(x9)
li x10, 0x70abb22246901a1c
sd x10, 24(x9)
li x10, 0xbad2997f234f93e8
sd x10, 32(x9)
li x10, 0xe76aa50ab3cea0ed
sd x10, 40(x9)
li x10, 0x388f5413f706290d
sd x10, 48(x9)
li x10, 0x7088bba1bd4a9389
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
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x14, dyn
csrrs x19, fflags, x0
fcvt.lu.d x13, f17, rup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x14
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 4(sp)
fmadd.d f16, f19, f20, f16, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f14, f17, rne
csrrs x14, fflags, x0
fltq.d x20, f15, f17
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
fcvt.l.d x20, f14, dyn
csrrs x20, fflags, x0
c.addiw x13, 28
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x16, x17
fence.i
fcvt.wu.s x19, f19, rne
csrrs x15, fflags, x0
fence.tso
rem x17, x14, x19
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fminm.s f14, f19, f16
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x11)
fclass.s x17, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x13, x19, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
fcvt.d.lu f20, x15, dyn
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 5(x9)
fltq.d x16, f15, f14
csrrs x14, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x20
fleq.s x20, f15, f16
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x19
c.mv x14, x19
fround.d f16, f15, rmm
csrrs x13, fflags, x0
fcvt.d.s f14, f14
csrrs x13, fflags, x0
c.li x17, -27
csrrci x14, fflags, 31
li x11, 2415919044
lw x19, 10(x11)
flt.d x20, f19, f17
csrrs x15, fflags, x0
fleq.d x19, f15, f13
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x16, fflags, x0
fmaxm.s f17, f20, f13
csrrs x19, fflags, x0
fmin.s f15, f18, f20
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rne
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
xor x17, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x14, x14, x19
fnmsub.s f20, f18, f20, f17, rdn
csrrs x17, fflags, x0
fadd.d f18, f15, f18, rup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x16, 1063
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
divu x13, x19, x19
sra x18, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x17, x19, x14
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 12(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x17, x14
c.sub x14, x14
fence.i
fnmsub.s f14, f19, f16, f16, dyn
csrrs x17, fflags, x0
li x12, 2415919048
fld f19, 6(x12)
csrrs x19, fflags, x0
divw x20, x13, x20
fminm.s f16, f18, f16
csrrs x20, fflags, x0
fmsub.d f18, f16, f16, f15, rmm
csrrs x16, fflags, x0
fcvt.d.wu f15, x17
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x16, x15
fcvt.d.l f20, x17, rmm
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 7(x10)
fmsub.d f15, f19, f17, f16, rup
csrrs x14, fflags, x0
li x11, 2415919059
fsw f15, 12(x11)
csrrs x16, fflags, x0
fdiv.d f15, f19, f16, rmm
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x17, 1688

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