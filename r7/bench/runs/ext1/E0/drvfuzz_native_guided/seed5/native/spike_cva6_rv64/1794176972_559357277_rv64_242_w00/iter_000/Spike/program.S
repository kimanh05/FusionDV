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
li x13, 0xddd3660a479c4ecb
li x14, 0x88665448f42a236a
li x15, 0xf41c9e93065f8840
li x16, 0x4befcab5e0800800
li x17, 0x71e5319b973855d6
li x18, 0xe20159c2a2e9b05b
li x19, 0x7a22114bbe29ea1f
li x20, 0x78f6c2017cbef180
li x8, 0x526f8e9653928d9a
fmv.d.x f13, x8
li x8, 0x2449dfe5a6d3d4ce
fmv.d.x f14, x8
li x8, 0xdc46655c473a56c
fmv.d.x f15, x8
li x8, 0xf04fc753950944c6
fmv.d.x f16, x8
li x8, 0xea277c9a15973765
fmv.d.x f17, x8
li x8, 0xc1f65c3ae0f50412
fmv.d.x f18, x8
li x8, 0x6a022a997021da77
fmv.d.x f19, x8
li x8, 0xbe97f5a3f82c6b2b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf6043c335db5e3d
sd x10, 0(x9)
li x10, 0x65448f0a834bcd68
sd x10, 8(x9)
li x10, 0xb21e048283f2e554
sd x10, 16(x9)
li x10, 0x6c0868e5307d98ed
sd x10, 24(x9)
li x10, 0xbe4853f87244a0c5
sd x10, 32(x9)
li x10, 0x73bdaee09dd5e719
sd x10, 40(x9)
li x10, 0x741f2ba091368249
sd x10, 48(x9)
li x10, 0x9ca4a7ee9d8a4e0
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
fcvt.d.s f17, f19
csrrs x19, fflags, x0
fcvt.s.l f13, x15, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
mulhu x17, x19, x18
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x15
c.xor x14, x14
fmax.s f19, f16, f20
csrrs x15, fflags, x0
c.addi x14, -26
fcvt.w.s x19, f14, dyn
csrrs x19, fflags, x0
sra x15, x19, x19
flt.s x14, f17, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x18
c.andi x15, -18
fltq.d x14, f19, f17
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srli x13, x17, 7
fcvtmod.w.d x16, f17, rtz
csrrs x16, fflags, x0
fence.i
remu x16, x18, x13
li x10, 2415919053
lbu x19, 13(x10)
slt x13, x18, x14
fcvt.lu.d x14, f15, rdn
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x13
fli.s f16, 1.75
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x19, x15, x15
sltiu x20, x13, -949
li x8, 2415919068
fsw f13, 16(x8)
csrrs x20, fflags, x0
fsgnjx.d f13, f20, f17
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f20, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x14, x14
fmsub.s f13, f15, f19, f17, rmm
csrrs x16, fflags, x0
fsqrt.s f15, f15, rne
csrrs x19, fflags, x0
divw x16, x18, x19
fence.i
divw x19, x18, x16
sll x14, x15, x15
li x10, 2415919065
c.sd x13, 8(x10)
c.lui x20, 0x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 11
rem x16, x20, x18
fence.i
c.add x13, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x20, x20, 1594
fmadd.s f17, f13, f17, f18, rdn
csrrs x14, fflags, x0
li x2, 2415919071
c.sdsp x17, 16(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 1997
fence.i
c.addi x18, -1
li x2, 2415919069
c.ldsp x14, 16(sp)
fcvt.d.w f18, x14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x17, f17, f16
csrrs x19, fflags, x0
sraiw x14, x18, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x15, x19, x16
rem x17, x14, x18
mul x13, x13, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, -2012
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f15, f18, f13
csrrs x14, fflags, x0
fcvt.l.s x15, f13, rup
csrrs x15, fflags, x0
c.and x14, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x9)
fcvt.d.wu f16, x16
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2525674974228118506 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1815331341073626152 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
sra x15, x13, x17
fdiv.d f13, f13, f19, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x18
fleq.d x17, f20, f19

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