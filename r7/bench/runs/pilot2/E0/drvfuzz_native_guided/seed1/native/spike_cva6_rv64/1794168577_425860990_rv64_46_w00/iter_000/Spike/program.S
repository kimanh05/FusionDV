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
li x13, 0x5c6251fb597b17f7
li x14, 0x6bb4a8909b1eaf3e
li x15, 0xe891406b976725ee
li x16, 0x2589d64a5711a0ea
li x17, 0x672820144a945154
li x18, 0xfa2fb5e893738b6d
li x19, 0x99ce291096715331
li x20, 0xd0020a43d45f64b9
li x8, 0xeb29f8310f9b1838
fmv.d.x f13, x8
li x8, 0x9aee7439e03c12b3
fmv.d.x f14, x8
li x8, 0x30cff8fade9ca945
fmv.d.x f15, x8
li x8, 0xe6f3bbe05b09ff2a
fmv.d.x f16, x8
li x8, 0x30f3d7497e35e1d7
fmv.d.x f17, x8
li x8, 0x2a1d7d6b49fc23a7
fmv.d.x f18, x8
li x8, 0xee0189c5e615ac98
fmv.d.x f19, x8
li x8, 0x7a536b210353d8c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x40e19ca7e369c804
sd x10, 0(x9)
li x10, 0xb165ebb769daa42f
sd x10, 8(x9)
li x10, 0xbb79058ba48fccc5
sd x10, 16(x9)
li x10, 0x18448e7c52295161
sd x10, 24(x9)
li x10, 0x765c475bf3042dde
sd x10, 32(x9)
li x10, 0xc19ab2757c80fb17
sd x10, 40(x9)
li x10, 0xf70ba87a69be62f7
sd x10, 48(x9)
li x10, 0x1e9e37e1974b691a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence.i
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 10(x9)
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 13(x11)
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f19, x13
csrrs x17, fflags, x0
fmsub.s f14, f13, f16, f16, dyn
csrrs x18, fflags, x0
li x10, 2415919039
c.sw x13, 16(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x13
divu x17, x13, x15
addi x20, x16, -795
fence.i
slli x15, x18, 7
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x13, 19
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3451895497 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3649447048 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919054
lhu x15, 7(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 16
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x15, x20, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 8(x10)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x15, f18, dyn
csrrs x16, fflags, x0
fltq.d x17, f19, f14
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x13
li x20, -9047114536801585395
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x14, mscratch, x20
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x20, x15, x16
li x11, 2415919055
c.lw x15, 8(x11)
slliw x14, x20, 2
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 16(x10)
c.nop
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x20, x17
fmv.x.w x17, f15
csrrs x16, fflags, x0
fence.i
fcvt.w.s x18, f13, dyn
csrrs x20, fflags, x0
fminm.d f19, f19, f14
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x20
fence.i
c.mv x13, x13
c.and x13, x13
c.li x14, -7
remu x15, x16, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4382592709146999311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8671475220167434543 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x14, x14, x19
fence.i
divw x14, x15, x17
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x19, 56
c.mv x17, x16
slli x15, x13, 31
mulhu x15, x14, x20
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f20, f15, rup
csrrs x13, fflags, x0
fmax.s f20, f14, f17
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
fli.s f20, nan
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -23
fmax.s f18, f16, f13
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x19, fflags, x0
froundnx.s f16, f15, dyn
csrrs x20, fflags, x0
fadd.s f20, f16, f14, dyn
csrrs x16, fflags, x0
fsub.d f15, f15, f15, rmm
csrrs x14, fflags, x0
fcvt.l.d x13, f20, rne
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rdn
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919037
c.sd x14, 8(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x13, 1663
divuw x18, x14, x19
fnmadd.s f15, f17, f17, f15, rne
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x19, x17, -1035
c.subw x14, x13
mulh x18, x15, x14
fminm.s f17, f13, f17
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x15, 35
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x18, 1844
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup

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