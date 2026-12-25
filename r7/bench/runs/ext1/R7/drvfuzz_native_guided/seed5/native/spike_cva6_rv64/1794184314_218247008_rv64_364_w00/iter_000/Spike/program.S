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
li x13, 0x8bc0e5d833c1ebcc
li x14, 0xf86fbf7a25beb9e8
li x15, 0xa9bf2e658e687732
li x16, 0x119529b7e616b665
li x17, 0x2aabd0c6501515ed
li x18, 0x76669d6a9cbf8a77
li x19, 0x5c4554fd845c9664
li x20, 0xe95bca1c8bfab8cc
li x8, 0xdc54a0d860135392
fmv.d.x f13, x8
li x8, 0x724a79c263f9445a
fmv.d.x f14, x8
li x8, 0x8af2d13785588b2b
fmv.d.x f15, x8
li x8, 0x45734d679345fab
fmv.d.x f16, x8
li x8, 0x330b966c4fcbe66c
fmv.d.x f17, x8
li x8, 0xa04543c45ce45
fmv.d.x f18, x8
li x8, 0x86d0efe92a1e261e
fmv.d.x f19, x8
li x8, 0xd857964af7ba832c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1262bc2e284aedce
sd x10, 0(x9)
li x10, 0xd845d7d27f3f4510
sd x10, 8(x9)
li x10, 0x5a25d1c96cf6f53d
sd x10, 16(x9)
li x10, 0x702075483467fdd5
sd x10, 24(x9)
li x10, 0xf107193c506280cc
sd x10, 32(x9)
li x10, 0x26768bc3151588f7
sd x10, 40(x9)
li x10, 0x472233f767910370
sd x10, 48(x9)
li x10, 0x4bc05442262fb599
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
c.addi16sp sp, 16
c.srli x14, 17
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x18
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.wu.s x14, f16, rtz
csrrs x19, fflags, x0
fence.i
addiw x20, x14, 235
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x18
fround.d f20, f14, rne
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 8
lui x15, 409600
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 0(x11)
c.srai x14, 63
li x9, 2415919054
lh x16, 14(x9)
fround.d f19, f15, rup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 11(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f14, f20, f13
csrrs x14, fflags, x0
remuw x14, x20, x19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x13
fence.i
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x20
divu x18, x16, x17
li x10, 2415919059
c.sw x14, 8(x10)
fence.i
fence.i
flt.d x17, f13, f16
csrrs x14, fflags, x0
c.subw x15, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -1927
fmin.d f15, f17, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 5798196473677006692 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7300710740238215195 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x20, dcsr, 2
csrrci x16, mscratch, 20
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x18, x15
c.addi16sp sp, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x15
li x13, 6761932896251755836
csrrc x18, cycle, x13
fsgnjx.s f13, f19, f19
csrrs x17, fflags, x0
feq.s x19, f20, f20
csrrs x14, fflags, x0
lui x14, 712704
fsqrt.s f14, f17, dyn
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f16, f20, f17, f13, rdn
csrrs x13, fflags, x0
fcvt.d.wu f15, x14
csrrs x13, fflags, x0
li x20, 11
csrrw x15, fflags, x20
fcvt.d.w f14, x17
csrrs x14, fflags, x0
fclass.d x20, f15
csrrs x13, fflags, x0
fcvt.l.d x13, f15, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 924
fle.s x20, f17, f14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x14, 55
fleq.s x18, f13, f17
csrrs x13, fflags, x0
fadd.d f19, f17, f20, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f16, f18, f18
csrrs x19, fflags, x0
addiw x17, x20, -363
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f19, f19, f18
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x19
c.addi x19, -31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x19
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
fence.i
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 57
srl x17, x13, x15
fence.i
csrrwi x14, dscratch0, 28
fence.i
fmin.d f13, f19, f19
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 6(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, -31
c.addw x14, x13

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