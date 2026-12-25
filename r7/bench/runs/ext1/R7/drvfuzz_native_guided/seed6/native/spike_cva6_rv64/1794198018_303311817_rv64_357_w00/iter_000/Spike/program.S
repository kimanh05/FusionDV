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
li x13, 0xcc73b2ef8ccb87a2
li x14, 0x49977803b3548eeb
li x15, 0xb5cd8a1cb0c120a3
li x16, 0xc6b01c84f3b68344
li x17, 0xfd9dc5807bead562
li x18, 0xf4e912c2d3ada47e
li x19, 0x6afe08deb947ae8c
li x20, 0xbf9d744793d767a
li x8, 0x2d2fc0e03cd3df16
fmv.d.x f13, x8
li x8, 0x66f4c4dfdd51620c
fmv.d.x f14, x8
li x8, 0xf9c909ac9b1fdeda
fmv.d.x f15, x8
li x8, 0x7edfe0416caa5669
fmv.d.x f16, x8
li x8, 0xf18e0a4885ca1a9b
fmv.d.x f17, x8
li x8, 0xf75e70203841bbf7
fmv.d.x f18, x8
li x8, 0xa71eda009b716f7d
fmv.d.x f19, x8
li x8, 0x582facce8088cdbf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x554da7ed4d5b51f
sd x10, 0(x9)
li x10, 0xe5be0bd53ce4bca1
sd x10, 8(x9)
li x10, 0xd6c15ea3c1e0f5b0
sd x10, 16(x9)
li x10, 0x14d83f2e30600fc7
sd x10, 24(x9)
li x10, 0x165b976da270c6fc
sd x10, 32(x9)
li x10, 0x199c14cc305cc84b
sd x10, 40(x9)
li x10, 0x98e0022503b9a954
sd x10, 48(x9)
li x10, 0x73de9f4c0342b98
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
c.and x13, x14
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rdn
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x18, x18, x15
li x2, 2415919067
c.swsp x14, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f16, f19, f19
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x13, -28
srli x17, x14, 62
xor x15, x19, x17
fcvt.s.l f13, x18, rne
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x19, fflags, x0
fence.i
fcvt.d.lu f17, x15, dyn
csrrs x18, fflags, x0
c.mv x13, x15
c.and x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x14, f14, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x17, f13, rmm
csrrs x13, fflags, x0
fence.i
sll x18, x18, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x13, 33
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 41
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f20, f20, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x17, x14, x16
fence.i
fleq.s x19, f14, f15
csrrs x14, fflags, x0
feq.s x17, f18, f16
csrrs x17, fflags, x0
c.sub x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x17
fminm.d f13, f18, f14
csrrs x19, fflags, x0
mulhsu x18, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f13, f15, f17
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x16
li x14, 14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x17, fcsr, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x13
li x10, 2415919056
c.ld x13, 16(x10)
c.add x16, x19
srlw x14, x13, x16
fence.i
sll x15, x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
slt x20, x19, x16
li x17, -9223372036854775790
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, mcause, x17
mulw x14, x17, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sra x16, x14, x18
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x16
fltq.d x14, f20, f17
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f17, f16, f18, f16, dyn
csrrs x19, fflags, x0
div x17, x13, x15
fclass.s x19, f14
csrrs x19, fflags, x0
fcvt.wu.d x15, f18, rtz
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x17
fence.i
c.or x14, x13
feq.s x17, f14, f18
csrrs x18, fflags, x0
andi x20, x20, -1224
li x2, 2415919038
c.swsp x19, 8(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x20, 81920
div x14, x13, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x14, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919053
c.ldsp x19, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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