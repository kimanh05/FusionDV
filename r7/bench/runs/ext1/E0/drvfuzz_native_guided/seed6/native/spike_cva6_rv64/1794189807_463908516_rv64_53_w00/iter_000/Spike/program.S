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
li x13, 0xca2863a16e325949
li x14, 0x4e7e3c597b6ff43a
li x15, 0x3eb6f4919f9f6e15
li x16, 0x7bde8b7c81c30152
li x17, 0x496d253efc5d06e8
li x18, 0xc72ac4a9da0bc6d7
li x19, 0x40ad1deae5572612
li x20, 0xe1c25be213374f88
li x8, 0x569eae751f1a728
fmv.d.x f13, x8
li x8, 0xa38625b5e3aeda69
fmv.d.x f14, x8
li x8, 0x3d35407f54618c7f
fmv.d.x f15, x8
li x8, 0xf2dc8dfcebee19a1
fmv.d.x f16, x8
li x8, 0x863e29d081ff0874
fmv.d.x f17, x8
li x8, 0x33cebfd0b9441dd6
fmv.d.x f18, x8
li x8, 0x262334250fb14ef6
fmv.d.x f19, x8
li x8, 0x8080687f96c13b88
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfa17de957cef3873
sd x10, 0(x9)
li x10, 0x1f140ad7f23a6065
sd x10, 8(x9)
li x10, 0xa0b434f98f6ee38d
sd x10, 16(x9)
li x10, 0x2fdbc379489af1a1
sd x10, 24(x9)
li x10, 0x438c3ef301893cb6
sd x10, 32(x9)
li x10, 0x8c62799a231c8bb3
sd x10, 40(x9)
li x10, 0xf9e83555d73c2029
sd x10, 48(x9)
li x10, 0xaa5e54ca38621e5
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
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x13, x15, x14
fli.s f16, 0.625
csrrs x13, fflags, x0
div x13, x16, x18
fsqrt.s f20, f17, rtz
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x19
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x13, x13
fsgnj.s f19, f13, f17
csrrs x14, fflags, x0
c.mv x18, x13
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x13, x15
c.sub x15, x15
fence.i
fence.i
fmv.w.x f19, x14
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 7
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x19, fflags, x0
fadd.s f13, f16, f16, rtz
csrrs x20, fflags, x0
fcvt.w.d x19, f16, rtz
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x20
and x13, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence iow, iorw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.d f20, f15, f19, f14, rne
csrrs x16, fflags, x0
csrrsi x18, time, 4
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x19, fflags, x0
fmv.w.x f14, x15
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x14, frm, 22
addi x17, x14, 1700
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fdiv.s f18, f14, f18, rmm
csrrs x20, fflags, x0
fcvt.s.l f18, x15, dyn
csrrs x20, fflags, x0
mulw x20, x15, x17
fcvt.l.d x16, f20, rtz
csrrs x19, fflags, x0
feq.s x19, f13, f16
csrrs x13, fflags, x0
fmsub.s f20, f13, f20, f20, rtz
csrrs x19, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x20
slli x16, x14, 5
fcvt.wu.d x19, f20, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f15, f16, f18, f14, dyn
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x19, x20
fmadd.d f18, f13, f18, f18, dyn
csrrs x16, fflags, x0
mul x13, x14, x14
sraiw x19, x19, 9
li x2, 2415919035
c.ldsp x14, 0(sp)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 5(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x19
c.ebreak
fmaxm.d f17, f14, f18
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f15, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919055
c.swsp x20, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x20, dpc, 9
div x19, x13, x18
div x16, x17, x13
fence.i
divuw x19, x13, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -11
fsgnjn.d f17, f18, f18
csrrs x17, fflags, x0
fclass.s x15, f17
csrrs x17, fflags, x0
fence.tso
c.andi x15, 15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
or x20, x20, x20
fle.d x19, f16, f16
csrrs x18, fflags, x0
fadd.d f15, f20, f20, rne
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fltq.s x13, f14, f16
csrrs x13, fflags, x0
c.nop
fence.i
c.lui x18, 0x12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f14, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x15, x15, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup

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