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
li x13, 0xf09c24e4166b0c7b
li x14, 0xcd9df0dc1c8e3798
li x15, 0xa014e3400af84f99
li x16, 0x5a3873c48116a4a7
li x17, 0x93b3a3273e37798e
li x18, 0x16bec9e157b3654
li x19, 0x3121b1b3c5a59dd4
li x20, 0xf569f2f3110e95ca
li x8, 0x27aed5fc2ccf35d4
fmv.d.x f13, x8
li x8, 0x5319fe1e3d6ce4bd
fmv.d.x f14, x8
li x8, 0xa8c3ada9ea74caab
fmv.d.x f15, x8
li x8, 0xa408c20faf8a3c65
fmv.d.x f16, x8
li x8, 0xc041c79d2c866d6d
fmv.d.x f17, x8
li x8, 0xcbb35405379f3717
fmv.d.x f18, x8
li x8, 0x6e85b283fb370f28
fmv.d.x f19, x8
li x8, 0xf0147b4199b35395
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xafe9433df35b431a
sd x10, 0(x9)
li x10, 0x78d6db9c10ce0f92
sd x10, 8(x9)
li x10, 0xd7c738c14e9abfa8
sd x10, 16(x9)
li x10, 0xed08cf7af2e041bd
sd x10, 24(x9)
li x10, 0xbce7d88600c97f3e
sd x10, 32(x9)
li x10, 0x3438417145a605a2
sd x10, 40(x9)
li x10, 0x5d55be08b16cd466
sd x10, 48(x9)
li x10, 0xf5cd57d7ca87c223
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrci x13, cycle, 0
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 20
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x20
mul x15, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, 11
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
fcvt.wu.s x19, f17, rtz
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, -3472214072230881414
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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