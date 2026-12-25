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
li x13, 0x5c89a802c7670efb
li x14, 0x8a2ba55c0012ad58
li x15, 0x954b2c7c20e44a0f
li x16, 0xe01f344d334ea5a8
li x17, 0x5dfde6c0fa92f1a4
li x18, 0xa72a181e4f8aa81b
li x19, 0x3a82088b664ed5f0
li x20, 0xaf6f1fb66a387710
li x8, 0xa9d486b2b59679d6
fmv.d.x f13, x8
li x8, 0x1763bb73e3f693fb
fmv.d.x f14, x8
li x8, 0x6bb5676835c2a76d
fmv.d.x f15, x8
li x8, 0x77f8327ce2b10813
fmv.d.x f16, x8
li x8, 0x58099106249f9e94
fmv.d.x f17, x8
li x8, 0x896f898a6dfe432a
fmv.d.x f18, x8
li x8, 0xfbdfa71321a11951
fmv.d.x f19, x8
li x8, 0x475ff49aa4814c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x86f9a4a9780e58d4
sd x10, 0(x9)
li x10, 0x8c4185d7fcb38627
sd x10, 8(x9)
li x10, 0xed101361772ea794
sd x10, 16(x9)
li x10, 0x9fa2076df230bc69
sd x10, 24(x9)
li x10, 0x44d6ad96251ee73b
sd x10, 32(x9)
li x10, 0x82a385c8e76dbb40
sd x10, 40(x9)
li x10, 0xe529ac84dce6daac
sd x10, 48(x9)
li x10, 0x1401f759564d1f6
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
fence.tso
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x19
fltq.d x13, f13, f13
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x14, fflags, x0
fence.i
fcvt.d.wu f16, x19
csrrs x17, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 10(x10)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
remu x19, x19, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x13, 19
fli.d f18, min
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x16, 13
fcvt.s.l f19, x13, rup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rne
csrrs x15, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 25
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 15(x11)
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x15, x15
mulh x13, x20, x14
li x17, 59
csrrw x19, fcsr, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
or x14, x19, x13
lui x17, 974848
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 15
c.srai x14, 37
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x15, x15
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x15
fnmsub.s f16, f14, f20, f20, dyn
csrrs x16, fflags, x0
mulw x13, x13, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x17, 76
sra x13, x19, x15
fence.i
fcvt.s.d f16, f15, dyn
csrrs x20, fflags, x0
fsqrt.s f14, f20, rtz
csrrs x18, fflags, x0
fmaxm.s f17, f18, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 5(x12)
csrrsi x20, fcsr, 15
fltq.d x16, f13, f19
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, dyn
csrrs x13, fflags, x0
fence.i
mulhsu x15, x18, x15
fcvtmod.w.d x20, f19, rtz
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x14, x19, x14
li x9, 2415919065
c.lw x13, 16(x9)
li x8, 2415919060
fsw f17, 14(x8)
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919057
fld f15, 14(x12)
csrrs x19, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 14(x12)
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x17, x15, 37
fltq.s x13, f14, f17
csrrs x16, fflags, x0
fence.i
li x2, 2415919066
c.swsp x19, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x13
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x19, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.d x17, f17, rmm
csrrs x19, fflags, x0
fence.i
fmv.x.w x15, f17
csrrs x15, fflags, x0
addw x17, x13, x16
li x11, 2415919062
c.lw x15, 0(x11)
c.ebreak
li x11, 2415919052
c.ld x14, 0(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x18, x19, x17
divw x13, x15, x17
c.addiw x20, -28
fltq.d x20, f16, f15
csrrs x16, fflags, x0
li x12, 2415919056
fld f15, 14(x12)
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x16
fsgnjn.d f14, f17, f17
csrrs x16, fflags, x0
li x12, 2415919053
lw x15, 16(x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
fmin.s f13, f18, f18
csrrs x16, fflags, x0
slt x18, x19, x15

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