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
li x13, 0x6f4f10d10d5d02e3
li x14, 0x6a8cb8309d687272
li x15, 0x57614a9031424ddb
li x16, 0x4ccdee1e5a7e6641
li x17, 0x635eb7b5ee9067b
li x18, 0x21006fd71f300e9d
li x19, 0xc930e0ffcf7bc9ba
li x20, 0xe84fbd26c2807bd5
li x8, 0x10f1eace078a757d
fmv.d.x f13, x8
li x8, 0x8abe7272d32f724b
fmv.d.x f14, x8
li x8, 0x9a64f5cc2b89bd40
fmv.d.x f15, x8
li x8, 0xaa1b90c1bbd392c3
fmv.d.x f16, x8
li x8, 0x37ea34c9a2fa9269
fmv.d.x f17, x8
li x8, 0xd1df006a4bc9bccd
fmv.d.x f18, x8
li x8, 0xcfe6bb668929b2a4
fmv.d.x f19, x8
li x8, 0xa075cc1a321da588
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x97dcaa206e8c2777
sd x10, 0(x9)
li x10, 0x78508d0425050804
sd x10, 8(x9)
li x10, 0x811e4d91b858f33b
sd x10, 16(x9)
li x10, 0x933633fd2383f427
sd x10, 24(x9)
li x10, 0x33f4f6388551a126
sd x10, 32(x9)
li x10, 0x81b61fd09aa3107d
sd x10, 40(x9)
li x10, 0x5d1466f303881d66
sd x10, 48(x9)
li x10, 0x22d6df36d34edc7b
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
li x2, 2415919040
c.ldsp x13, 8(sp)
fmadd.d f20, f13, f13, f18, rne
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x13, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
fdiv.s f17, f14, f17, rmm
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
and x17, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 13(x9)
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x18
fsgnjx.s f18, f16, f13
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x11)
fcvt.lu.s x20, f20, rtz
csrrs x18, fflags, x0
fence.i
li x17, 15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x15, fflags, x17
fle.s x16, f14, f14
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x20, fflags, x0
fleq.s x19, f17, f19
csrrs x13, fflags, x0
c.srli x14, 2
flt.d x16, f15, f15
csrrs x15, fflags, x0
li x20, 7129266470837066385
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -11
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 14(x10)
fmadd.s f13, f17, f19, f15, dyn
csrrs x16, fflags, x0
fmsub.s f19, f20, f17, f16, dyn
csrrs x17, fflags, x0
fltq.s x17, f14, f15
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x17
c.nop
remw x16, x15, x17
li x20, 2042951107250202738
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch1, x20
fence.i
fence.i
li x10, 2415919045
fsd f14, 6(x10)
csrrs x13, fflags, x0
mulh x17, x16, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x20
li x10, 2415919043
ld x13, 1(x10)
fmul.s f14, f17, f19, rup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f16, 1.75
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 29
fcvt.d.s f16, f16
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
mulw x18, x17, x17
fminm.d f17, f15, f17
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, 453
fence.i
fround.s f13, f13, rdn
csrrs x18, fflags, x0
c.li x15, -10
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x19
fround.s f17, f13, dyn
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
slliw x14, x14, 7
fmax.d f15, f18, f19
csrrs x17, fflags, x0
c.srli x14, 12
li x9, 2415919064
fld f20, 15(x9)
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fcvt.d.w f14, x15
csrrs x19, fflags, x0
fence.i
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x12)
fmadd.d f19, f14, f14, f19, dyn
csrrs x15, fflags, x0
fence.i
c.andi x14, -4
c.lui x13, 0x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sll x14, x16, x19
csrrwi x13, mscratch, 25
c.mv x20, x17
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x20
fence.i
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x19, fflags, x0
li x12, 2415919038
fsw f19, 4(x12)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -9217990542050300118 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f14, f15 # Post data-sensitive cleanup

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