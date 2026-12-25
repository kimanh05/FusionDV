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
li x13, 0x16e71433c88206c2
li x14, 0x6f1244d2aec251df
li x15, 0x3182c9a6db64e5e8
li x16, 0x2a2463fad16bc3a8
li x17, 0xad14f53cb94c02f0
li x18, 0x65cca95fdf0f0d10
li x19, 0x3d864fed19eaa84a
li x20, 0xd35dab354aa93d47
li x8, 0x1b45cb50a76fda40
fmv.d.x f13, x8
li x8, 0x694385151beffaeb
fmv.d.x f14, x8
li x8, 0x67f2a6206ac654c1
fmv.d.x f15, x8
li x8, 0x2b58922d1c709ffa
fmv.d.x f16, x8
li x8, 0xe6f8fb9c12b44722
fmv.d.x f17, x8
li x8, 0xec2c84e9fd69d392
fmv.d.x f18, x8
li x8, 0xfabbc8ed0c346b60
fmv.d.x f19, x8
li x8, 0xc736224088cafcf4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x580faabc59742a62
sd x10, 0(x9)
li x10, 0xa241e089139723c1
sd x10, 8(x9)
li x10, 0x8e07aec1725db6a0
sd x10, 16(x9)
li x10, 0xa8c3c3770843c701
sd x10, 24(x9)
li x10, 0x23393ca88e9f234a
sd x10, 32(x9)
li x10, 0xbb0d9e8f1774943b
sd x10, 40(x9)
li x10, 0xa71032ad9be5fdf1
sd x10, 48(x9)
li x10, 0x7874c91cb212b34b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
addi x13, x14, -155
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x16, fflags, 16
fence.i
li x2, 2415919069
c.sdsp x15, 8(sp)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x14, x20
csrrs x18, fflags, x0
li x11, 2415919048
flw f17, 11(x11)
csrrs x15, fflags, x0
csrrsi x16, instret, 7
c.nop
remw x17, x17, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f17, f17, f19
csrrs x20, fflags, x0
fnmsub.d f20, f14, f20, f20, dyn
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 1299
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2254754447375260714 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8832105698418225983 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0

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