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
li x13, 0xfc10edb76e2b3d2c
li x14, 0x444e2fdcb08a8ea6
li x15, 0xb43997ffc2ffab9e
li x16, 0xab5a88dc229887fd
li x17, 0x3fada7ae462aab30
li x18, 0x95600ca496be117a
li x19, 0x55c4ec965a38f793
li x20, 0x9b5a73f8b7b8f737
li x8, 0x4e88f9e3acf8f284
fmv.d.x f13, x8
li x8, 0x83ff742e475a5b90
fmv.d.x f14, x8
li x8, 0x8088afe0c3c04ded
fmv.d.x f15, x8
li x8, 0xb71099b4596bdd77
fmv.d.x f16, x8
li x8, 0xe39c38fa24532873
fmv.d.x f17, x8
li x8, 0x60f1491e1c48f1ae
fmv.d.x f18, x8
li x8, 0xe7ca5b3176de4602
fmv.d.x f19, x8
li x8, 0xc087eae50193166
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x59aed397dd95cafc
sd x10, 0(x9)
li x10, 0xcd3c26192ad4ab5a
sd x10, 8(x9)
li x10, 0x3857cee00daf0d2c
sd x10, 16(x9)
li x10, 0xc4087fc3201a7cd2
sd x10, 24(x9)
li x10, 0x4bafd94f0330fdbc
sd x10, 32(x9)
li x10, 0x3da449ba64235ec2
sd x10, 40(x9)
li x10, 0xaf1f1cc79ed31eb0
sd x10, 48(x9)
li x10, 0x8125a908179abfef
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
div x20, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
c.addw x15, x15
sltu x16, x13, x15
fmaxm.d f17, f20, f17
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 16(x8)
c.subw x14, x13
fmaxm.d f16, f16, f19
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 14(x9)
csrrs x18, fflags, x0
fence.i
slli x16, x15, 34
c.add x16, x16
div x14, x20, x13
fcvtmod.w.d x19, f18, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x20
li x10, 2415919036
sh x16, 1(x10)
fence.i
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x12)
srai x18, x13, 23
fence.i
fnmsub.d f18, f13, f17, f19, rup
csrrs x13, fflags, x0
fminm.s f19, f15, f18
csrrs x14, fflags, x0
subw x14, x18, x16
c.lui x17, 0xffffc
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f13, 0x1.0p-15
csrrs x13, fflags, x0
remw x13, x20, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x13, x15, 39
divu x15, x17, x19
srai x19, x18, 8
fminm.d f19, f17, f13
csrrs x17, fflags, x0
li x11, 2415919071
flw f14, 0(x11)
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x15, x19
sub x18, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x13, fflags, x0
fround.d f14, f19, dyn
csrrs x20, fflags, x0
fadd.d f14, f19, f20, rdn
csrrs x16, fflags, x0
fround.d f15, f14, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919062
c.sw x15, 16(x8)
li x9, 2415919068
lwu x14, 7(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x15
srai x20, x18, 18
c.addw x13, x13
remuw x16, x19, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 37
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x19, -7037741190038591089
csrrc x16, mscratch, x19
fence.i
fmv.x.d x13, f13
csrrs x15, fflags, x0
fclass.s x19, f13
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f16, f17, f13, f17, rmm
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srli x15, 34
fcvt.wu.d x19, f14, dyn
csrrs x16, fflags, x0
divuw x17, x15, x16
c.andi x15, 24
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x17, 557056
fence.tso
addiw x17, x15, 1612
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x15, -1218
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x15, x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f15, x13
csrrs x20, fflags, x0
c.or x15, x13
li x10, 2415919048
c.sd x14, 8(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1076583550 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2875935360 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
csrrci x18, mtval2, 6
fmv.d.x f14, x14
csrrs x14, fflags, x0
xori x20, x20, -1575
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1071333742 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2868028015 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, dyn
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, 6
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.xor x14, x13
fence.i
fmax.d f18, f20, f19
csrrs x13, fflags, x0
fence.i
c.ebreak
fmsub.s f13, f13, f16, f16, dyn
csrrs x14, fflags, x0
divuw x13, x13, x13
fence.i
fmaxm.s f15, f14, f19
csrrs x19, fflags, x0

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