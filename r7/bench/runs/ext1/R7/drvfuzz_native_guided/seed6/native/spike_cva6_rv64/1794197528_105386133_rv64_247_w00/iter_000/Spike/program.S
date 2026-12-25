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
li x13, 0x15c0dd2cdcb910ac
li x14, 0x98d00956f27b6b77
li x15, 0xb7856fb548015c64
li x16, 0x7d2001b281d7f4b1
li x17, 0x38952259573dd523
li x18, 0xa82f8e059f7d30c8
li x19, 0x7663b98cd29c3e60
li x20, 0x68cf4958483f572f
li x8, 0x7559bd56f740dfd5
fmv.d.x f13, x8
li x8, 0xecc56c0fbebf8741
fmv.d.x f14, x8
li x8, 0x6ed1ef08387d6f9c
fmv.d.x f15, x8
li x8, 0x31c68ef9ef5f9bf
fmv.d.x f16, x8
li x8, 0x5cdce0f0e066a81
fmv.d.x f17, x8
li x8, 0x6154728877e6d592
fmv.d.x f18, x8
li x8, 0xadd6484c9ca458f9
fmv.d.x f19, x8
li x8, 0xe6da7d9c7619fdd1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd96d05890c60574f
sd x10, 0(x9)
li x10, 0x5df8d26e830db5ac
sd x10, 8(x9)
li x10, 0x7db3f68b716fcdb2
sd x10, 16(x9)
li x10, 0x837b4fb7e3813e1d
sd x10, 24(x9)
li x10, 0xe0c833868e0a274e
sd x10, 32(x9)
li x10, 0xd87954359c5d8a9
sd x10, 40(x9)
li x10, 0x1bc5f69c64703f01
sd x10, 48(x9)
li x10, 0x684fbc4b03e2a59c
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
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x18
c.subw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.or x14, x15
fence.i
li x11, 2415919043
lw x17, 12(x11)
fence.i
flt.d x14, f18, f15
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x13, x17
c.li x17, 9
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x16, x14
fcvt.d.wu f17, x15
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
mulhsu x17, x20, x16
fsgnj.s f20, f13, f13
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919058
c.sdsp x19, 8(sp)
fmadd.s f19, f13, f13, f20, dyn
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x20, x17
fli.d f20, 0x1.0p-15
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x16, x14, 15
div x16, x20, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fcvt.d.l f14, x13, rdn
csrrs x13, fflags, x0
li x15, 3881207002589385860
csrrc x13, dscratch0, x15
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x16, f15, rup
csrrs x19, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x16, x14
fmaxm.d f13, f15, f16
csrrs x18, fflags, x0
fsub.d f16, f16, f15, rne
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 3(x12)
csrrs x15, fflags, x0
fltq.s x18, f18, f17
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 5(x8)
fdiv.s f18, f20, f20, rtz
csrrs x16, fflags, x0
fcvt.s.l f17, x16, dyn
csrrs x14, fflags, x0
fclass.d x13, f16
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
mulhu x13, x13, x13
mulw x16, x15, x14
fclass.d x13, f13
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fadd.d f13, f16, f15, dyn
csrrs x13, fflags, x0
fdiv.s f20, f15, f20, rdn
csrrs x18, fflags, x0
add x16, x13, x20
fmul.s f19, f18, f18, dyn
csrrs x14, fflags, x0
fcvt.s.lu f15, x19, rdn
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x19, fflags, x0
fence.i
fmadd.s f17, f13, f15, f15, rmm
csrrs x20, fflags, x0
fdiv.d f19, f16, f19, rne
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x13
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x15, x20
li x9, 2415919049
c.lw x13, 16(x9)
fmadd.s f17, f20, f20, f15, rne
csrrs x18, fflags, x0
fence.i
fence.i
fnmadd.d f17, f20, f19, f13, dyn
csrrs x18, fflags, x0
srlw x17, x20, x17
c.andi x13, -14
rem x19, x13, x20
li x12, 2415919040
sw x17, 16(x12)
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x12)
csrrs x15, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 6
mulhsu x15, x18, x18
fleq.s x20, f16, f13
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x16
fence.i
li x11, 2415919044
fld f15, 16(x11)
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x18, x13, -1686
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 587
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 5(x8)
csrrs x14, fflags, x0
froundnx.s f16, f18, dyn
csrrs x17, fflags, x0
fence.i
li x8, 2415919070
flw f17, 0(x8)
csrrs x20, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 5(x9)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 15(x12)
c.addiw x18, 30
li x16, -8873767183819775973
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x16
froundnx.s f19, f19, rup
csrrs x19, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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