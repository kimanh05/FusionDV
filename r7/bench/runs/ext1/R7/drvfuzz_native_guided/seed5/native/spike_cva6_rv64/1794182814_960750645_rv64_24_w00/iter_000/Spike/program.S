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
li x13, 0x330f226177fba05d
li x14, 0x4cfa8d7a876a4b54
li x15, 0x40789f1a77f4aab7
li x16, 0xfde1ec8b9e18f0e4
li x17, 0xcc92d123b12067f4
li x18, 0x717c5f392ea42e3f
li x19, 0x824e6b5f6e5cca99
li x20, 0xb74e3fa56906655c
li x8, 0x352a2fb8a953f68f
fmv.d.x f13, x8
li x8, 0xca43f9c83062ed50
fmv.d.x f14, x8
li x8, 0x2682bc1f78583fb4
fmv.d.x f15, x8
li x8, 0x58febeb9a5e44841
fmv.d.x f16, x8
li x8, 0x7c73569d46833a92
fmv.d.x f17, x8
li x8, 0x57f8095e02f0e089
fmv.d.x f18, x8
li x8, 0x6be86ee691dba02b
fmv.d.x f19, x8
li x8, 0x5f3aa3cdd00d89ac
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xad584edf3016bf97
sd x10, 0(x9)
li x10, 0x249bfee8b0d1d75e
sd x10, 8(x9)
li x10, 0x33e5836f393674e7
sd x10, 16(x9)
li x10, 0x10e1ab0fb6f57968
sd x10, 24(x9)
li x10, 0x6bd4fa600dcbfd36
sd x10, 32(x9)
li x10, 0xea66d1fb6d13d988
sd x10, 40(x9)
li x10, 0x3340b328747ceec0
sd x10, 48(x9)
li x10, 0x1319c5759ae61796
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
fcvt.lu.s x17, f18, rne
csrrs x19, fflags, x0
li x2, 2415919056
c.ldsp x19, 0(sp)
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 10
c.addw x15, x15
c.li x15, 3
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x20, x19, x20
fence.i
fcvt.l.s x14, f19, rtz
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x17, x18, 207
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f17, f17, f15
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 1(x11)
div x13, x17, x14
fcvt.d.s f14, f20
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x14
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 12(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x15, 7688244679578431384
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, dpc, x15
froundnx.s f18, f15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f17, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919055
sw x16, 14(x12)
c.lui x17, 0x7
fli.s f16, 0x1.0p-4
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
or x20, x17, x14
fsub.d f14, f14, f14, dyn
csrrs x14, fflags, x0
fmv.x.w x20, f20
csrrs x14, fflags, x0
sltiu x18, x16, -428
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
fence.i
c.sub x15, x14
fence.i
fence.i
c.nop
fnmadd.s f16, f16, f18, f15, rtz
csrrs x17, fflags, x0
li x17, 25
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x20, fflags, x17
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x15, x15, x13
or x18, x18, x14
fence.i
fdiv.s f16, f17, f20, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f18, f18, f19
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x20
fsub.s f17, f13, f17, rtz
csrrs x16, fflags, x0
fmv.x.d x13, f20
csrrs x19, fflags, x0
c.addiw x15, 5
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x15, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x15, x17
mulhu x20, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fltq.d x18, f14, f19
csrrs x20, fflags, x0
fle.s x13, f20, f18
csrrs x15, fflags, x0
divu x16, x17, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x18, 25
fcvt.d.l f14, x16, rmm
csrrs x19, fflags, x0
remw x17, x20, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x19
fdiv.s f15, f16, f18, rne
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1803749021 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1788189792 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919048
lbu x16, 14(x10)
fence.i
c.andi x13, -30
c.addi16sp sp, 16
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x13
remu x14, x20, x17
fcvt.wu.d x19, f15, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -6682545195761628643 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8053821032230366744 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f16, f13
csrrs x14, fflags, x0
fcvt.d.wu f20, x17
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x17, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 19
fcvt.wu.s x13, f18, dyn
csrrs x13, fflags, x0
fcvt.lu.d x14, f15, rtz
csrrs x20, fflags, x0
slti x13, x13, 1399
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f19, f14, f19
csrrs x17, fflags, x0
li x11, 2415919063
sd x13, 12(x11)
fmadd.d f20, f17, f15, f15, rtz
csrrs x20, fflags, x0
fsgnj.s f16, f18, f18
csrrs x17, fflags, x0
fsqrt.d f13, f17, rtz
csrrs x15, fflags, x0
li x12, 2415919056
flw f16, 6(x12)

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