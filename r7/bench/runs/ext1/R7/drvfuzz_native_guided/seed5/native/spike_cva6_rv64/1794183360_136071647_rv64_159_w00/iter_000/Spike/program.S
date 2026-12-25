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
li x13, 0xfb8c9115b6d3e827
li x14, 0x649360396d44785c
li x15, 0x490582b31b3f819d
li x16, 0xb7a19f89d8863da9
li x17, 0xaf74203faf07ebec
li x18, 0xb7ae170b74af0837
li x19, 0xf2a3c2c2b4aee856
li x20, 0x7492d91434af9ed8
li x8, 0x68c8484368666305
fmv.d.x f13, x8
li x8, 0x234e069b411d0a7c
fmv.d.x f14, x8
li x8, 0x59bf9385166448e7
fmv.d.x f15, x8
li x8, 0x931d6b316a141ae8
fmv.d.x f16, x8
li x8, 0x5eb91c4020938b35
fmv.d.x f17, x8
li x8, 0x11e5a5dd1a9d8c2c
fmv.d.x f18, x8
li x8, 0x36add72333376bfc
fmv.d.x f19, x8
li x8, 0x1365e9c2ef35b43c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x448162597ad5e005
sd x10, 0(x9)
li x10, 0xb6f6a3d324ca871c
sd x10, 8(x9)
li x10, 0xba809940af2b4241
sd x10, 16(x9)
li x10, 0xd4162ec74a4ea120
sd x10, 24(x9)
li x10, 0x133d1766de10d89c
sd x10, 32(x9)
li x10, 0x2e090edd8a06cc3c
sd x10, 40(x9)
li x10, 0xe3dae7fbe02ca050
sd x10, 48(x9)
li x10, 0x7dd69d15d060993c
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
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7014699681758781179 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4964992199687778718 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919035
c.sd x14, 16(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x19, x20, x15
lui x13, 16384
sub x16, x13, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x17, -136
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remw x16, x15, x19
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x17, x15
rem x16, x16, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rne
csrrs x17, fflags, x0
fmax.s f20, f16, f18
csrrs x18, fflags, x0
li x11, 2415919037
c.sd x14, 0(x11)
fround.d f20, f20, rup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 45
c.srai x14, 12
li x9, 2415919058
lwu x18, 8(x9)
mulh x20, x20, x14
fminm.s f20, f13, f13
csrrs x14, fflags, x0
fcvt.s.w f13, x14, rup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x9, 2415919059
c.lw x14, 16(x9)
fence.i
c.lui x17, 0xf
fltq.s x13, f13, f15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x10)
li x10, 2415919033
fsd f20, 15(x10)
csrrs x15, fflags, x0
fltq.s x13, f19, f16
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x19
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -6885384549221215971 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x15, f19
csrrs x16, fflags, x0
fsgnjx.d f14, f18, f13
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x19
fmaxm.s f16, f18, f16
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, 1339
fmin.s f14, f18, f17
csrrs x19, fflags, x0
c.addi x17, 29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x20, x13, x14
li x9, 2415919059
sw x15, 10(x9)
fli.s f15, 0.625
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x19
fcvt.w.d x14, f17, rtz
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x14
li x10, 2415919034
sw x20, 8(x10)
fence.i
slt x15, x20, x15
fadd.d f13, f15, f16, rtz
csrrs x20, fflags, x0
mulhu x20, x13, x16
fcvtmod.w.d x17, f15, rtz
csrrs x17, fflags, x0
fcvt.s.d f19, f17, rmm
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x17, x14, x16
fmin.d f19, f14, f17
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x16
remu x20, x15, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x19
fcvt.s.wu f13, x19, rne
csrrs x16, fflags, x0
srlw x15, x18, x15
fmadd.d f18, f18, f16, f15, rup
csrrs x17, fflags, x0
li x8, 2415919045
lbu x16, 6(x8)
fcvt.lu.d x20, f19, rne
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x15, x14, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 11
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x13
fmul.d f17, f18, f15, dyn
csrrs x13, fflags, x0
fsgnjx.d f16, f20, f13
csrrs x16, fflags, x0
fdiv.s f17, f18, f18, dyn
csrrs x14, fflags, x0
fence.i
fence.i
fsgnjx.s f20, f15, f13
csrrs x14, fflags, x0
fnmsub.s f18, f16, f13, f18, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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