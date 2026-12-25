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
li x13, 0x646fa1e423ed6a05
li x14, 0x5c60d3073447f423
li x15, 0xd0be9d0dcb0ee344
li x16, 0x5722df57f746ab5a
li x17, 0x74a0dceccb6f4541
li x18, 0x9995d697f2d703ef
li x19, 0xbc34289a1645781a
li x20, 0x44f255299fe9f08a
li x8, 0xa6c0c7249bb9aea3
fmv.d.x f13, x8
li x8, 0xef9ec50e75acc07f
fmv.d.x f14, x8
li x8, 0x1c18226331f6bc1e
fmv.d.x f15, x8
li x8, 0x837b51defbfa01df
fmv.d.x f16, x8
li x8, 0xd94d122402b5bc69
fmv.d.x f17, x8
li x8, 0x3dd56105bb6e740a
fmv.d.x f18, x8
li x8, 0xd5d25d440e12c3d9
fmv.d.x f19, x8
li x8, 0x8295337425b1f4bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x735fcee5d930057c
sd x10, 0(x9)
li x10, 0xb8a18517ecd7d86b
sd x10, 8(x9)
li x10, 0xe7113149ca1d8638
sd x10, 16(x9)
li x10, 0xbd5a1fcbc8415fd1
sd x10, 24(x9)
li x10, 0xf6e2ec12e2f8ea5a
sd x10, 32(x9)
li x10, 0x7b16bc579b7ecf4e
sd x10, 40(x9)
li x10, 0x5a2fa75ca0aa9205
sd x10, 48(x9)
li x10, 0x4d8f02b1e1a112a5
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f14, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f14, x20
csrrs x15, fflags, x0
li x2, 2415919059
c.ldsp x15, 16(sp)
fli.s f20, 256.0
csrrs x19, fflags, x0
fmaxm.s f15, f19, f13
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
mulw x15, x13, x15
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x19, x13, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1987724849 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3996462100 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmaxm.s f20, f18, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
fmul.d f16, f18, f18, dyn
csrrs x13, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rup
csrrs x15, fflags, x0
c.addi x15, 20
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x16, x20
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 1(x9)
fcvt.d.wu f18, x17
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, dyn
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x10)
fsub.d f14, f19, f15, dyn
csrrs x19, fflags, x0
fence.i
fmv.w.x f16, x15
csrrs x14, fflags, x0
remu x17, x20, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rdn
csrrs x16, fflags, x0
fcvt.w.d x13, f14, dyn
csrrs x17, fflags, x0
addi x17, x13, -96
mulhu x16, x19, x20
feq.s x13, f17, f16
csrrs x13, fflags, x0
mul x15, x19, x17
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x17
fmadd.d f18, f18, f13, f19, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x15, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x8)
sra x13, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x12)
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x13, 8
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x17, x15
li x8, 2415919045
sw x14, 2(x8)
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x18, x19, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.s f14, f17, f15, rup
csrrs x17, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x20
c.lui x15, 0x1
fmin.d f19, f14, f14
csrrs x17, fflags, x0
fsgnjn.s f13, f17, f20
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence w, rw
csrrci x14, time, 15
fence.i
csrrsi x18, time, 27
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x13, 1005
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rmm
csrrs x13, fflags, x0
froundnx.d f16, f19, dyn
csrrs x13, fflags, x0
mulhu x18, x20, x15
li x12, 2415919047
lb x17, 1(x12)
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f17, x17, rmm
csrrs x16, fflags, x0
fmaxm.d f14, f16, f14
csrrs x20, fflags, x0
li x12, 2415919041
fsd f18, 13(x12)
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x14
fsgnj.s f20, f13, f18
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fle.s x19, f19, f19
csrrs x16, fflags, x0
c.nop
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x15
c.ebreak
sll x19, x16, x15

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