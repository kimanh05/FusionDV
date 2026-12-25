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
li x13, 0x5314ef1d71e6a140
li x14, 0x5aff67d1ea150619
li x15, 0x5e8229493d145075
li x16, 0x21b17b72fdbe90af
li x17, 0x93a34d8e681c4b5c
li x18, 0xa9eefba62edf56dc
li x19, 0x9edd0f7bfcb1df9a
li x20, 0x87f3e2e4dc1d3ee8
li x8, 0x16d7a516b3e5bc9a
fmv.d.x f13, x8
li x8, 0xa21e586560f6b95e
fmv.d.x f14, x8
li x8, 0x56b1fe4cdaea0eed
fmv.d.x f15, x8
li x8, 0xb713aff5a0c1bcbb
fmv.d.x f16, x8
li x8, 0x3c435a4987ea6912
fmv.d.x f17, x8
li x8, 0x95c446d806edbb95
fmv.d.x f18, x8
li x8, 0x1d285ed858380a65
fmv.d.x f19, x8
li x8, 0x81200656f57abcd0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68cad106d2b8d8f0
sd x10, 0(x9)
li x10, 0x3ef4766311c36035
sd x10, 8(x9)
li x10, 0x8fc428149b0a97a2
sd x10, 16(x9)
li x10, 0x64aa10f067dea1d
sd x10, 24(x9)
li x10, 0xcf69c3d3fb3df46d
sd x10, 32(x9)
li x10, 0x25a4a446db147a0c
sd x10, 40(x9)
li x10, 0xb21380dce3351d0
sd x10, 48(x9)
li x10, 0xbd707aae3dc36190
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1010232589770283858 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -1620608405703563545 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x13, x17, x20
fence.i
fleq.d x15, f15, f14
csrrs x14, fflags, x0
fence.i
srliw x16, x15, 3
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x20, x14
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x20
fence.tso
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x13, -12
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x16, x17
c.li x13, 21
fsgnjn.d f20, f16, f20
csrrs x20, fflags, x0
c.li x15, 29
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
fcvt.s.l f13, x14, rdn
csrrs x16, fflags, x0
c.addw x14, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x19
c.andi x14, -32
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, 4
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
fence.i
li x10, 2415919043
fld f20, 1(x10)
csrrs x16, fflags, x0
li x13, 26
csrrw x16, fflags, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 0(x8)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x16, x14
divuw x19, x20, x17
fcvt.s.lu f16, x19, rne
csrrs x14, fflags, x0
fence.tso
or x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x14, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.s x16, f14, f19
csrrs x19, fflags, x0
fsgnjn.s f13, f17, f20
csrrs x20, fflags, x0
fnmadd.s f16, f19, f20, f14, rne
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -42
csrrwi x16, mtval2, 21
fmsub.s f18, f13, f20, f20, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -3016748493290277632
csrrc x18, time, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x16
fence.i
fence.i
fli.s f20, 65536.0
csrrs x16, fflags, x0
li x10, 2415919042
lb x18, 11(x10)
fleq.d x19, f17, f14
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x16, rdn
csrrs x19, fflags, x0
li x14, 2655649113580240987
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval2, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.s f20, f18, f16
csrrs x14, fflags, x0
c.sub x13, x14
fmv.x.d x19, f13
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x18, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x20
li x9, 2415919053
lh x19, 7(x9)
fence.i
srliw x15, x17, 25
fsqrt.d f17, f14, dyn
csrrs x16, fflags, x0
c.subw x15, x14
fmadd.d f19, f16, f18, f17, rmm
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rup
csrrs x18, fflags, x0
fmadd.d f13, f20, f18, f17, dyn
csrrs x13, fflags, x0
c.nop
fmsub.d f18, f14, f20, f13, rdn
csrrs x20, fflags, x0
c.slli x15, 10
fmin.s f14, f16, f20
csrrs x14, fflags, x0
csrrwi x14, cycle, 27
fcvt.s.wu f13, x17, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x18, f16, rne
csrrs x13, fflags, x0
divu x17, x13, x18
fmin.s f15, f14, f20
csrrs x13, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x10, 2415919038
sw x19, 12(x10)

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