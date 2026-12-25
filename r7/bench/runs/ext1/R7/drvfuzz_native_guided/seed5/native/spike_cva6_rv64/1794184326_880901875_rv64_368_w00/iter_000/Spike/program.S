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
li x13, 0x4a51fa678c7356c8
li x14, 0xa83e3c48b29eb296
li x15, 0xc6c8ffbc74c518a4
li x16, 0x73a8a8f92f205f08
li x17, 0x681561052049ff39
li x18, 0x99c1a61ee9f8ff55
li x19, 0x47047e934b80ed95
li x20, 0xb309c16c6e78f34
li x8, 0xdb4d1dba4c5ee0db
fmv.d.x f13, x8
li x8, 0xbc785f21b8c6996a
fmv.d.x f14, x8
li x8, 0x59f51b6d3ecacc9d
fmv.d.x f15, x8
li x8, 0x3486f6e17c828ce8
fmv.d.x f16, x8
li x8, 0x8bd989165f9d9e7
fmv.d.x f17, x8
li x8, 0x98c11d61256b33d4
fmv.d.x f18, x8
li x8, 0x9d3306e0bb1f8940
fmv.d.x f19, x8
li x8, 0xc271a63ad56a7482
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3a7b916600bcab99
sd x10, 0(x9)
li x10, 0xb39548fb32f2912e
sd x10, 8(x9)
li x10, 0x92d9562bb114f9c0
sd x10, 16(x9)
li x10, 0xbc56bda0012eb1ba
sd x10, 24(x9)
li x10, 0xf33765b3c08bf02b
sd x10, 32(x9)
li x10, 0xc732406dc1bee686
sd x10, 40(x9)
li x10, 0x1f124a80582dbda8
sd x10, 48(x9)
li x10, 0xcb11c6e5d6928ef9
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
li x2, 2415919036
c.ldsp x15, 0(sp)
fli.s f20, 2.0
csrrs x16, fflags, x0
li x8, 2415919066
lh x18, 15(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x18, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 5(x10)
addw x15, x19, x20
fence.i
rem x15, x20, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 13
fnmsub.d f20, f18, f20, f17, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2415919069
c.ld x14, 16(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x14
fmax.d f16, f19, f20
csrrs x17, fflags, x0
froundnx.s f20, f19, dyn
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
fcvt.lu.d x15, f13, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919064
flw f15, 0(x11)
csrrs x17, fflags, x0
rem x14, x17, x17
li x2, 2415919063
c.lwsp x19, 12(sp)
fence.i
li x9, 2415919054
flw f13, 1(x9)
csrrs x20, fflags, x0
flt.s x16, f20, f14
csrrs x15, fflags, x0
fence.i
xor x13, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x13, x17, x20
fleq.s x15, f14, f18
csrrs x16, fflags, x0
li x9, 2415919038
lwu x16, 5(x9)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
fence.i
li x12, 2415919049
flw f18, 4(x12)
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x16, x18, x18
fence.i
fclass.d x17, f13
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x20
csrrci x14, dscratch0, 25
fmsub.s f16, f15, f15, f19, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x14
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fence.i
fmv.x.d x13, f18
csrrs x17, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x15, 0xffff9
fltq.s x14, f14, f14
csrrs x16, fflags, x0
fence.tso
fcvt.wu.d x16, f14, dyn
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x19, x13
remw x13, x15, x17
li x8, 2415919051
flw f17, 14(x8)
csrrs x13, fflags, x0
fsgnj.d f14, f16, f17
csrrs x16, fflags, x0
remu x18, x16, x17
c.ebreak
sltu x14, x16, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x20, f20, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919038
lwu x17, 2(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
fmin.d f13, f18, f13
csrrs x17, fflags, x0
fli.s f15, 1.0
csrrs x18, fflags, x0
fnmsub.s f17, f18, f18, f20, rne
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
sub x18, x20, x15
fround.s f17, f20, rtz
csrrs x13, fflags, x0
fltq.s x18, f13, f13
csrrs x13, fflags, x0
c.addi x15, 2
fence.i
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 16(x9)
c.mv x19, x13
fsgnjx.d f15, f19, f20
csrrs x19, fflags, x0
fcvt.w.d x20, f20, rne
csrrs x15, fflags, x0
fnmsub.s f14, f17, f17, f16, rtz
csrrs x19, fflags, x0
remw x14, x14, x15
li x12, 2415919065
fld f14, 2(x12)
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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