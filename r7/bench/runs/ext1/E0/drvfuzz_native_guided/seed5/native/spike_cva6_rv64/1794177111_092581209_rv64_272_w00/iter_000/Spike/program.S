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
li x13, 0x2072a6ddec6ca913
li x14, 0xbeacc87daaecf949
li x15, 0x49308cd8c4ef3f79
li x16, 0xd365fa90f4f306c5
li x17, 0x13323fffb319eb5b
li x18, 0x93e7ac3780918cbd
li x19, 0x73af9efe822b166a
li x20, 0x33d3d8657dbc49f5
li x8, 0x122c2ac3ae7c33e5
fmv.d.x f13, x8
li x8, 0x647ae9bae65c8874
fmv.d.x f14, x8
li x8, 0x844f23f132d04b9c
fmv.d.x f15, x8
li x8, 0x8245565afe7f2d21
fmv.d.x f16, x8
li x8, 0x9270f959e44dc97c
fmv.d.x f17, x8
li x8, 0xfdfb0617c553ba84
fmv.d.x f18, x8
li x8, 0x5f35ec3489813cff
fmv.d.x f19, x8
li x8, 0x6d81d57a10fa38ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb5a93b1f14613fe2
sd x10, 0(x9)
li x10, 0x6637a85d7446cf31
sd x10, 8(x9)
li x10, 0x4bc0b7d4232e9c1d
sd x10, 16(x9)
li x10, 0x6444db5b5ec75f15
sd x10, 24(x9)
li x10, 0x801ea937018fc6db
sd x10, 32(x9)
li x10, 0x6ac73a733243e028
sd x10, 40(x9)
li x10, 0x9de92ffe797ba85f
sd x10, 48(x9)
li x10, 0x29a38bed5d126d24
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
c.nop
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x13, x18, 1979
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4855658703974887458 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3207576701788722809 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x19, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fsgnjx.s f20, f18, f15
csrrs x17, fflags, x0
fsqrt.d f13, f19, rne
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x19, x14, x14
remu x14, x19, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fmaxm.d f20, f20, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -902652269445526093 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3815507405475490402 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x18, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f15, f20, f15, rdn
csrrs x16, fflags, x0
fnmsub.d f18, f18, f17, f13, rmm
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f15, 0.625
csrrs x16, fflags, x0
fcvt.w.s x15, f18, rtz
csrrs x18, fflags, x0
fmadd.d f16, f18, f20, f13, rmm
csrrs x20, fflags, x0
fsgnjx.s f13, f16, f18
csrrs x14, fflags, x0
slli x20, x19, 51
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x16
c.and x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x17, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x16
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 6(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x14, x15, 1601
li x17, -9223372036854775791
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, mcause, x17
fmaxm.d f16, f20, f19
csrrs x15, fflags, x0
fmsub.s f14, f20, f17, f13, rup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rup
csrrs x17, fflags, x0
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
csrrsi x13, instret, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.s f16, f15, rne
csrrs x19, fflags, x0
fnmsub.d f16, f19, f17, f17, rdn
csrrs x13, fflags, x0
fmaxm.s f17, f16, f19
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1365
fminm.s f18, f14, f16
csrrs x13, fflags, x0
c.subw x14, x15
fence.i
fcvt.d.lu f20, x13, rmm
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x19
c.sub x13, x13
li x2, 2415919067
c.lwsp x13, 12(sp)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 16(x12)
li x8, 2415919058
lhu x20, 3(x8)
srlw x14, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.d f15, f20, f14
csrrs x13, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x20, x16, x13
mulw x13, x13, x13
fence.i
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x14, -219
li x11, 2415919034
sd x17, 12(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x16, x15
li x2, 2415919038
c.ldsp x15, 0(sp)
fsgnj.s f18, f16, f18
csrrs x19, fflags, x0
c.andi x14, -24
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x17
fmaxm.s f17, f17, f19
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x16
fltq.s x19, f20, f14
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x14, x17, x15
fcvt.s.w f19, x16, dyn
csrrs x15, fflags, x0
fence.i
fence.i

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