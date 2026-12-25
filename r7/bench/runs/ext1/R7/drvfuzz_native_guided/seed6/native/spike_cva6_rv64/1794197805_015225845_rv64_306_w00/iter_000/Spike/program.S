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
li x13, 0x9575cb00b9d2d183
li x14, 0xcd0f6213d8dacca
li x15, 0xec6a5a3f80b5a957
li x16, 0x27d8fab97cd2f3f
li x17, 0xc451844d9bba3e36
li x18, 0xe981014ca5211f53
li x19, 0x8dad94c7e4d3bb3e
li x20, 0x2a822b759e4a4a84
li x8, 0x76e33b08e045ec1a
fmv.d.x f13, x8
li x8, 0x51cc1cd74b357fe6
fmv.d.x f14, x8
li x8, 0x57ab7abb9e8e5289
fmv.d.x f15, x8
li x8, 0xbcbd1b3c1f5b825b
fmv.d.x f16, x8
li x8, 0x6e37cb403ba697d0
fmv.d.x f17, x8
li x8, 0x1ffa675211f48d2b
fmv.d.x f18, x8
li x8, 0x83907bde900fca5e
fmv.d.x f19, x8
li x8, 0xee370282b303b1d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f8857a00bf889b1
sd x10, 0(x9)
li x10, 0xdc50547aa03252ce
sd x10, 8(x9)
li x10, 0xb5f0be60d0282309
sd x10, 16(x9)
li x10, 0x318bd9d90b1f014c
sd x10, 24(x9)
li x10, 0xa26651415bee8cf1
sd x10, 32(x9)
li x10, 0x3df89b8fd55c83b
sd x10, 40(x9)
li x10, 0x5252c1dfb05dcd33
sd x10, 48(x9)
li x10, 0xa0079261bf8410c6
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
fence.i
fli.s f13, 0.5
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 11(x10)
li x2, 2415919050
c.ldsp x19, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, rmm
csrrs x20, fflags, x0
divuw x20, x13, x15
c.addi x14, 28
fsqrt.d f16, f14, rtz
csrrs x16, fflags, x0
fmsub.d f16, f19, f18, f18, rup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x18, fflags, x0
fminm.d f14, f18, f16
csrrs x17, fflags, x0
c.ebreak
li x10, 2415919055
lh x17, 7(x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x16
sub x18, x19, x17
fli.d f15, 0.375
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f16, f17, f16, dyn
csrrs x13, fflags, x0
fcvt.wu.s x19, f19, rdn
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
c.and x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x17
fli.d f14, 0x1.0p-8
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x10)
fence.i
divuw x15, x14, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x20
c.li x19, 31
fence.i
fence iow, ow
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7694023624873596917 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8900929256236719040 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x14, x14
li x10, 2415919062
lh x17, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f18, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x10)
csrrs x17, fflags, x0
fmax.d f19, f19, f20
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919039
c.ldsp x13, 0(sp)
remw x20, x20, x16
remu x16, x19, x18
c.xor x15, x13
divuw x19, x15, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 942
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919060
c.sw x13, 12(x9)
fli.s f18, 0x1.0p-16
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 9(x12)
csrrs x13, fflags, x0
fmv.x.d x14, f20
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x20, x19, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x15
fle.s x15, f13, f19
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x18, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rtz
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
and x15, x18, x16
fltq.d x14, f18, f19
csrrs x18, fflags, x0
fence.i
fcvt.s.lu f20, x20, dyn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, dyn
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x16, x19, x18
fleq.s x20, f18, f18
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x15, -74
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 13
srl x16, x13, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
slt x14, x19, x15
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x13, x19, x18
fltq.s x17, f20, f13
csrrs x17, fflags, x0
mul x16, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
or x18, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f18, x20, rdn
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup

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