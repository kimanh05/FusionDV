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
li x13, 0x382f976e03bac00c
li x14, 0xa1e4be7cf3712c0
li x15, 0x14c1f6ae94f2fd7c
li x16, 0x78b675eec4fa337d
li x17, 0x1224a306da1ac1f7
li x18, 0x8777850e9446ba
li x19, 0x29223213566ce18b
li x20, 0x76172a0b92ea998d
li x8, 0x36eb86d19847869c
fmv.d.x f13, x8
li x8, 0xe4418dfa034fb484
fmv.d.x f14, x8
li x8, 0x7187bb936febccd8
fmv.d.x f15, x8
li x8, 0x3b3fc61601e4176f
fmv.d.x f16, x8
li x8, 0xf90ccd8b3655bfff
fmv.d.x f17, x8
li x8, 0xa38d44416abfb55f
fmv.d.x f18, x8
li x8, 0x17d3a5f0c80a12bf
fmv.d.x f19, x8
li x8, 0x991ca3996874565d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x309b82799a5e41d9
sd x10, 0(x9)
li x10, 0x4bf23895289f07e4
sd x10, 8(x9)
li x10, 0x4c437d6e1a0492c2
sd x10, 16(x9)
li x10, 0xb275206064e8c039
sd x10, 24(x9)
li x10, 0x1a771ee3e805526
sd x10, 32(x9)
li x10, 0xca0736b46aa84ede
sd x10, 40(x9)
li x10, 0x1275d7c2daf12590
sd x10, 48(x9)
li x10, 0x3ef50eb27d149312
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x18
csrrsi x20, time, 27
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x19
fsgnj.s f14, f14, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x15
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 3(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -27
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x15, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 9
fdiv.s f14, f20, f20, rtz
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