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
li x13, 0xcdf03be5786a6a29
li x14, 0xabc1c570465d2741
li x15, 0xaf28e5c9c4dd6a10
li x16, 0x6464a541564b0f93
li x17, 0x63ec60d202d5e1b4
li x18, 0xa3a415f4c7385f1c
li x19, 0x4941d2e745a3f274
li x20, 0xd9ed6334efb108d6
li x8, 0x1b0007e82f489bd0
fmv.d.x f13, x8
li x8, 0xa13d14a3a82da92d
fmv.d.x f14, x8
li x8, 0xecda1a1c0c4ad45d
fmv.d.x f15, x8
li x8, 0xa289949cd583eb01
fmv.d.x f16, x8
li x8, 0x5e32052baa8e8ae5
fmv.d.x f17, x8
li x8, 0x93ebd87ec3db52f8
fmv.d.x f18, x8
li x8, 0xdb7172e593e9beb
fmv.d.x f19, x8
li x8, 0xdc18548ad5e28997
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9e19db54c655b148
sd x10, 0(x9)
li x10, 0x282fd5169da23f70
sd x10, 8(x9)
li x10, 0xc03541de0ace15ee
sd x10, 16(x9)
li x10, 0x68db94d6b7b57c3e
sd x10, 24(x9)
li x10, 0x2196f9ece6af8274
sd x10, 32(x9)
li x10, 0x40cb39e2878c4c96
sd x10, 40(x9)
li x10, 0x1cba40f6d5ca0925
sd x10, 48(x9)
li x10, 0x1b1ee1ae5c8cd414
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
fcvtmod.w.d x19, f14, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f17, f16, f19, f18, rup
csrrs x18, fflags, x0
fcvt.wu.d x13, f20, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
csrrci x16, cycle, 1
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x19
fence.i
fmax.s f14, f13, f16
csrrs x20, fflags, x0
li x9, 2415919050
lwu x13, 7(x9)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 10(x9)
fmaxm.s f17, f14, f16
csrrs x16, fflags, x0
c.srai x13, 23
fmul.d f17, f14, f14, rdn
csrrs x19, fflags, x0
li x11, 2415919057
lh x13, 4(x11)
mulh x20, x19, x13
mulhsu x15, x17, x14
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x18, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
fence.i
fsgnj.s f18, f20, f17
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 5
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x15
fcvt.d.s f20, f15
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
fence.i
fcvt.wu.d x15, f20, dyn
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x18, 259
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x17, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919058
c.sdsp x13, 8(sp)
fence.i
fence.i
fltq.d x18, f20, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f20, f15, f15
csrrs x13, fflags, x0
fsgnj.d f13, f19, f15
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x19
froundnx.s f15, f20, rne
csrrs x18, fflags, x0
mulhu x17, x15, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, rtz
csrrs x15, fflags, x0
li x10, 2415919057
fsw f17, 15(x10)
csrrs x18, fflags, x0
add x18, x16, x19
c.addi x18, 8
add x20, x20, x20
fence.i
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 11(x10)
mul x14, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
c.or x15, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
mulhsu x15, x13, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x18, x20, x15
remw x17, x16, x17
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 16(x9)
c.addi16sp sp, 16
c.lui x15, 0x13
c.mv x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f15, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fclass.d x18, f14
csrrs x17, fflags, x0
fence.i
fmv.x.d x18, f14
csrrs x13, fflags, x0
fnmsub.s f16, f17, f19, f18, rup
csrrs x20, fflags, x0
fmul.s f15, f16, f14, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 693567925 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1033620973 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x19, f18, f16
csrrs x18, fflags, x0
fli.d f15, 1.75
csrrs x20, fflags, x0
fmv.x.w x17, f17
csrrs x13, fflags, x0
li x9, 2415919045
c.ld x14, 16(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, -10
divw x18, x20, x17
fmaxm.s f19, f17, f13
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x14
fence.i
div x13, x18, x20
fmul.s f17, f16, f13, dyn
csrrs x17, fflags, x0
fmsub.d f15, f16, f18, f16, dyn
csrrs x17, fflags, x0
fclass.d x15, f13
csrrs x15, fflags, x0
fltq.s x20, f19, f18
csrrs x15, fflags, x0
fcvt.lu.d x15, f19, rtz
csrrs x19, fflags, x0
fminm.d f17, f18, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x14, 0xfffee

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