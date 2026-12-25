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
li x13, 0x32c796afc676cefe
li x14, 0xfc779b013858624a
li x15, 0x6e6fd6ae601d3e92
li x16, 0xc6e2b1867e9ce8b8
li x17, 0x7dc85e1f8316fff7
li x18, 0xf66f42b5945a58c6
li x19, 0x1e78803522d878b8
li x20, 0x50d0255f328d95d5
li x8, 0xd717896cf0c6c55e
fmv.d.x f13, x8
li x8, 0xa62f7f1b45ac7eb3
fmv.d.x f14, x8
li x8, 0xcbca5ff6e226ee5f
fmv.d.x f15, x8
li x8, 0x91e5c257d6dd73da
fmv.d.x f16, x8
li x8, 0x21ddf40005c73779
fmv.d.x f17, x8
li x8, 0xea107cbe695b171d
fmv.d.x f18, x8
li x8, 0xf47d918f79b7f1c6
fmv.d.x f19, x8
li x8, 0x9ae0dbf0483085ba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x59d537a2d2045474
sd x10, 0(x9)
li x10, 0x2474fbb44833540f
sd x10, 8(x9)
li x10, 0x2d00111b3f80c43c
sd x10, 16(x9)
li x10, 0x6518ebe61757364
sd x10, 24(x9)
li x10, 0xa37a5e7658b3f560
sd x10, 32(x9)
li x10, 0xfdace4a2a7ca1b90
sd x10, 40(x9)
li x10, 0x5a6bd4ba6b0dca9f
sd x10, 48(x9)
li x10, 0x6422d1e1a6b13576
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, dyn
csrrs x17, fflags, x0
fence.i
li x10, 2415919061
sb x16, 10(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x15, 143
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x15, x20
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, rup
csrrs x16, fflags, x0
fence.i
li x12, 2415919069
lw x15, 11(x12)
csrrwi x18, cycle, 2
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.addiw x20, 13
fmsub.d f14, f17, f20, f19, rdn
csrrs x16, fflags, x0
fmax.d f16, f17, f18
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 5
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.lu f20, x16, rne
csrrs x18, fflags, x0
remu x19, x14, x15
li x11, 2415919067
lb x13, 4(x11)
fleq.s x16, f19, f14
csrrs x20, fflags, x0
mul x18, x14, x17
fcvt.d.wu f20, x16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f14, f20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.d f14, f17, f18
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f18, f14, f18
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
fsgnjn.d f15, f20, f20
csrrs x16, fflags, x0
li x11, 2415919070
c.sw x14, 0(x11)
sltiu x17, x16, 1681
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x19, f18, rne
csrrs x14, fflags, x0
fence.i
remw x14, x18, x17
c.add x19, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, 13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x17, x13
li x12, 2415919049
flw f15, 8(x12)
csrrs x20, fflags, x0
fmul.s f16, f19, f19, dyn
csrrs x14, fflags, x0
divuw x14, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x9)
fnmadd.d f16, f19, f20, f18, rup
csrrs x16, fflags, x0
li x9, 2415919058
c.sd x15, 16(x9)
fadd.s f20, f20, f18, rtz
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 5
feq.d x15, f14, f14
csrrs x18, fflags, x0
sra x17, x17, x15
li x17, -9223372036854775808
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x13, mcause, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f17, x20
csrrs x15, fflags, x0
fle.d x20, f20, f18
csrrs x20, fflags, x0
fcvt.s.d f15, f19, dyn
csrrs x14, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
c.addi x18, 2
fadd.s f17, f19, f15, dyn
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
or x15, x16, x19
fnmadd.s f20, f17, f17, f14, dyn
csrrs x18, fflags, x0
csrrwi x13, mtval, 4
slti x20, x20, -699
fence.i
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x9)
mulhsu x13, x20, x15
sub x20, x18, x14
c.add x13, x20
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 12(x9)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 6(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x18, f14, f14
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -4505182266120839762 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8697225502280851008 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f20, f17, f17, f18, rtz
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x18
remu x13, x14, x18
fadd.s f19, f18, f17, dyn
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, dyn
csrrs x20, fflags, x0
fcvt.s.lu f18, x18, rne
csrrs x16, fflags, x0
li x10, 2415919038
sb x20, 7(x10)
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x15, x14
div x18, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x19, mcause, 11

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