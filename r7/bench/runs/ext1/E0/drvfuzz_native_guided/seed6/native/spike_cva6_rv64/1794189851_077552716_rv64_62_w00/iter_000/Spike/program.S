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
li x13, 0x8a6b3a20ad9703a8
li x14, 0x66d9d5b1c12c1db3
li x15, 0xf66e62aac9b3ffb5
li x16, 0xa767b5b935e3b1d0
li x17, 0xc53a6538c9dc70f8
li x18, 0x69c52d5cdefe0097
li x19, 0x4589a5409207c2c5
li x20, 0xc692a7fc9faa1c4
li x8, 0xcde5d86013ff2e0a
fmv.d.x f13, x8
li x8, 0x6d5d5ad1fcd11bc5
fmv.d.x f14, x8
li x8, 0x6203e228d3eb4ae6
fmv.d.x f15, x8
li x8, 0xdb4b57c505187131
fmv.d.x f16, x8
li x8, 0xa7d91c962a5d4fe1
fmv.d.x f17, x8
li x8, 0x9cd351836ca087d2
fmv.d.x f18, x8
li x8, 0xd121006dda74e835
fmv.d.x f19, x8
li x8, 0x9fd6d0fbf0db8fd4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf43e7bf6924454b4
sd x10, 0(x9)
li x10, 0xb62cfafbb250e9e3
sd x10, 8(x9)
li x10, 0xfc8218f2bc674ec2
sd x10, 16(x9)
li x10, 0xcb4c09780bff81b3
sd x10, 24(x9)
li x10, 0xebff2d891a097a83
sd x10, 32(x9)
li x10, 0x8880ec2fa3c54748
sd x10, 40(x9)
li x10, 0xba2600be4004a59b
sd x10, 48(x9)
li x10, 0xeac2d073dd4b435a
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
li x9, 2415919033
sh x20, 7(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x20
fcvt.d.wu f19, x19
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x12)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x13
li x2, 2415919063
c.lwsp x14, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f19, 0.4375
csrrs x14, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x8)
fltq.d x13, f20, f20
csrrs x15, fflags, x0
li x11, 2415919053
fld f16, 9(x11)
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 8(x9)
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f14, 4.0
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x20, x20
fmax.s f16, f17, f17
csrrs x16, fflags, x0
c.lui x15, 0xfffff
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 1784
sltiu x20, x17, -150
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x16
csrrci x17, instret, 17
fltq.s x17, f17, f19
csrrs x13, fflags, x0
li x15, 111
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x15
divuw x19, x20, x15
c.andi x14, -7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f18, f18, f20, f20, dyn
csrrs x19, fflags, x0
c.li x17, -31
fcvt.s.lu f16, x15, rtz
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919035
sd x14, 7(x12)
remw x14, x18, x16
feq.s x16, f20, f13
csrrs x20, fflags, x0
fcvt.s.d f18, f19, dyn
csrrs x17, fflags, x0
fdiv.s f20, f18, f18, dyn
csrrs x18, fflags, x0
fnmadd.s f20, f19, f17, f15, dyn
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x13
srlw x14, x15, x14
slt x20, x15, x18
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x15, x13, x17
fence.i
fence.i
fence w, orw
divuw x17, x19, x17
fence.i
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f18, f17
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x19, x20, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x16, -11
fadd.s f20, f13, f14, rtz
csrrs x18, fflags, x0
fence or, irw
fence.i
fence.i
c.and x13, x14
fle.d x18, f13, f20
csrrs x14, fflags, x0
c.li x16, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x18, x19
fround.s f14, f16, rup
csrrs x18, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x15, fflags, x0
fcvtmod.w.d x17, f17, rtz
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1991930363 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919044
c.sd x15, 0(x12)
fleq.s x20, f20, f14
csrrs x18, fflags, x0
c.addw x15, x13
flt.d x17, f20, f15
csrrs x13, fflags, x0
li x2, 2415919052
c.lwsp x19, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x2, 2415919039
c.sdsp x18, 0(sp)
c.subw x13, x13
fminm.s f17, f18, f14
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x15, fflags, x0
fcvt.s.l f20, x17, dyn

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