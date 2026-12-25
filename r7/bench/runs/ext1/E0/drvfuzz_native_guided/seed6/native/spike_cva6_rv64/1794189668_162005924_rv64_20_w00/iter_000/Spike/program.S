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
li x13, 0xaaa59929486bf73b
li x14, 0x4a524c39f39a0958
li x15, 0x7da54ec5e6eb0194
li x16, 0x971ea57509788924
li x17, 0xdf3510b3f88b80fe
li x18, 0xc3c4ff56ea6e0582
li x19, 0x87ed83fd8e75cfe1
li x20, 0x61fdccbfbed5c463
li x8, 0x7acd7a35cc80babb
fmv.d.x f13, x8
li x8, 0xe11f235133f6be8
fmv.d.x f14, x8
li x8, 0x540e8db9d8d985d8
fmv.d.x f15, x8
li x8, 0x53c60528713ba2d5
fmv.d.x f16, x8
li x8, 0x9fd7f1b74985c770
fmv.d.x f17, x8
li x8, 0x6ced945b9f1860f9
fmv.d.x f18, x8
li x8, 0x5ae0abe6c495d678
fmv.d.x f19, x8
li x8, 0x9a47eebfbbd15883
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf304aa4856e82a71
sd x10, 0(x9)
li x10, 0xade101f7985a13bd
sd x10, 8(x9)
li x10, 0x4918177df1add9b1
sd x10, 16(x9)
li x10, 0x1b5a6f109674dca0
sd x10, 24(x9)
li x10, 0xe362c0e9e3a278a1
sd x10, 32(x9)
li x10, 0x75873131cf93f95a
sd x10, 40(x9)
li x10, 0x919a1547fe3bc694
sd x10, 48(x9)
li x10, 0xbd857074b5f90111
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
fcvt.d.wu f15, x15
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919061
flw f17, 15(x9)
csrrs x13, fflags, x0
fltq.d x19, f13, f15
csrrs x13, fflags, x0
feq.d x17, f13, f17
csrrs x14, fflags, x0
divw x13, x20, x13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x12)
fmin.d f20, f19, f19
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, 1621
c.add x20, x16
fltq.s x16, f16, f17
csrrs x15, fflags, x0
mulhu x16, x19, x17
li x11, 2415919061
c.sw x14, 16(x11)
divuw x15, x16, x14
li x18, -4026554076531653253
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch0, x18
remw x20, x15, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x15, fflags, x0
li x17, 6302133504780123401
csrrw x20, mscratch, x17
c.add x15, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x10)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 5(x9)
csrrs x20, fflags, x0
fround.d f18, f20, rmm
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x12, 2415919054
ld x13, 10(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x15, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
fmadd.s f20, f16, f17, f17, rdn
csrrs x16, fflags, x0
fcvt.s.d f13, f14, dyn
csrrs x17, fflags, x0
fsub.s f19, f14, f20, rtz
csrrs x18, fflags, x0
fcvt.l.d x19, f19, rup
csrrs x14, fflags, x0
fence.i
sllw x14, x15, x20
remuw x17, x19, x13
c.addiw x14, -5
slti x16, x17, 910
fcvt.d.s f16, f16
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x8)
fmax.d f17, f13, f18
csrrs x15, fflags, x0
c.andi x14, 10
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x18
fence.i
fmin.s f16, f13, f17
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x13, x14
li x16, 1410033779833217239
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x20, time, x16
fmsub.s f13, f17, f14, f15, dyn
csrrs x13, fflags, x0
sraiw x20, x18, 6
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x14
fcvt.lu.s x16, f14, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x15, x19, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 10
li x8, 2415919039
c.sw x14, 16(x8)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x16
csrrwi x15, dscratch1, 31
fence.i
flt.s x17, f17, f14
csrrs x15, fflags, x0
fmaxm.d f18, f16, f17
csrrs x19, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, dyn
csrrs x20, fflags, x0
fcvt.w.s x19, f19, rtz
csrrs x16, fflags, x0
fleq.d x19, f17, f15
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
fmaxm.s f18, f15, f14
csrrs x16, fflags, x0
fmin.d f17, f16, f16
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -12
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x14, 1764
fence.i
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x16
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f15, f13, f13, rmm
csrrs x19, fflags, x0
fence.i
li x9, 2415919041
lh x17, 5(x9)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 3(x9)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x16, x13, 15
froundnx.d f18, f20, rmm
csrrs x20, fflags, x0
fcvt.lu.d x18, f13, dyn
csrrs x13, fflags, x0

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