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
li x13, 0x3477b63774abdfac
li x14, 0x6f6fd038dd15b7f1
li x15, 0xb09a3aa3adb63c48
li x16, 0x377db3e1994d9936
li x17, 0xefda9b4462bf91ed
li x18, 0xab39ac6f99214dec
li x19, 0xaf45f92296201e52
li x20, 0x727b84522a203120
li x8, 0xa5687044e13a00af
fmv.d.x f13, x8
li x8, 0x5a98902857c63891
fmv.d.x f14, x8
li x8, 0xdac6afa4bbad1f8b
fmv.d.x f15, x8
li x8, 0xbd56912e37340a75
fmv.d.x f16, x8
li x8, 0x247a6159606193f9
fmv.d.x f17, x8
li x8, 0xc1c771ed2485451d
fmv.d.x f18, x8
li x8, 0xf6ab12e80c5182b
fmv.d.x f19, x8
li x8, 0x37f318bc61856725
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6b81976ff7f7d73d
sd x10, 0(x9)
li x10, 0xfabe3953ef64e66f
sd x10, 8(x9)
li x10, 0xacdd8d66eed91fc1
sd x10, 16(x9)
li x10, 0xec900f77f60329ee
sd x10, 24(x9)
li x10, 0xe9eeecb60e1f4c3
sd x10, 32(x9)
li x10, 0x84b0bd1ba9c4969a
sd x10, 40(x9)
li x10, 0xb54615ea2d16f2bc
sd x10, 48(x9)
li x10, 0xb301efb7d85c4726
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x20, x18, x19
fsqrt.s f15, f19, rtz
csrrs x13, fflags, x0
fround.d f13, f16, rup
csrrs x17, fflags, x0
c.or x15, x13
fadd.s f17, f20, f20, rup
csrrs x15, fflags, x0
rem x14, x18, x19
fleq.s x14, f16, f16
csrrs x19, fflags, x0
remuw x19, x16, x16
fli.d f13, 0.3125
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x20, x15, -962
fdiv.d f16, f13, f18, rmm
csrrs x16, fflags, x0
li x12, 2415919054
lwu x17, 13(x12)
li x8, 2415919052
c.lw x15, 16(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x16, -1298
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fnmsub.d f13, f18, f16, f16, rne
csrrs x20, fflags, x0
fmax.d f20, f14, f16
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x18, fflags, x0
csrrsi x19, instret, 18
fmin.s f17, f16, f20
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
c.li x15, 7
li x12, 2415919045
sd x19, 13(x12)
rem x15, x16, x13
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x20, 331776
fsqrt.d f20, f14, rdn
csrrs x13, fflags, x0
fmsub.d f14, f20, f20, f13, rne
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
fnmsub.s f13, f16, f20, f17, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775802
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, mcause, x14
lui x18, 544768
fence.i
addi x19, x17, 1955
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x19
fnmsub.s f15, f14, f16, f19, rtz
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x18, x13, x17
c.nop
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 1(x10)
csrrs x19, fflags, x0
fence.i
fence.i
addi x19, x15, -322
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 4(x8)
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x13, x19, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
add x13, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 2(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x19, x14
fltq.s x17, f13, f20
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x14, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
c.addiw x18, 13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 966
fence.i
fence irw, iorw
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x15
mulhu x16, x19, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, rmm
csrrs x14, fflags, x0
fmadd.d f18, f19, f18, f16, rne
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x14, x18, x16
li x13, -8668885038531638034
csrrs x13, cycle, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.w f14, x13
csrrs x14, fflags, x0
li x14, 1073874248
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, dcsr, x14
fround.d f16, f16, rdn
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rup
csrrs x14, fflags, x0
fence.i
fence.i
c.srai x15, 42
fmul.d f17, f16, f20, dyn
csrrs x19, fflags, x0
mul x17, x18, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x20, 47
li x9, 2415919071
c.ld x15, 0(x9)
li x19, 6514992303748736285
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x19
c.lui x19, 0xffff2
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2206668395 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4164441122 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f13, f13, f20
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