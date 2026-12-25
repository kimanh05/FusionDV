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
li x13, 0x832ba92be1a1a3c1
li x14, 0x3ab3ee2e9c130b27
li x15, 0x7872e5ff0d154d6f
li x16, 0xd22b32b1b2c7bc20
li x17, 0xd500410d009df476
li x18, 0x92c40dca690914e2
li x19, 0x9bc643b05a413b3b
li x20, 0x63b4f5a611fa3a5d
li x8, 0x79f67632102fbd7c
fmv.d.x f13, x8
li x8, 0x7b5fd6683e222692
fmv.d.x f14, x8
li x8, 0x51b67645ab19b64
fmv.d.x f15, x8
li x8, 0x629d8063541549dc
fmv.d.x f16, x8
li x8, 0xeae9766a53ea377b
fmv.d.x f17, x8
li x8, 0x9a24f5b66fe2300e
fmv.d.x f18, x8
li x8, 0x75c8a7067a1ecdf6
fmv.d.x f19, x8
li x8, 0x960959942a0f9a87
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb6daaa177e669ede
sd x10, 0(x9)
li x10, 0xbe79323109cb73af
sd x10, 8(x9)
li x10, 0x29404447043f4962
sd x10, 16(x9)
li x10, 0xa6907305800651c3
sd x10, 24(x9)
li x10, 0x7780a0783c240866
sd x10, 32(x9)
li x10, 0xa74cfd98029e0cdf
sd x10, 40(x9)
li x10, 0x1d745682b3f908ea
sd x10, 48(x9)
li x10, 0x1379f0bdf4c0564e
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
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x13, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.s f14, f17, f18, rne
csrrs x13, fflags, x0
srli x15, x13, 4
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x14
fsqrt.d f14, f19, dyn
csrrs x16, fflags, x0
c.addiw x20, -30
li x16, 0 # SDModel boundary_value: integer boundary operand
or x15, x16, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x14
srli x20, x14, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 56
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f20, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f13, f14, f13, rdn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
c.or x13, x13
csrrci x13, dscratch0, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvtmod.w.d x14, f16, rtz
csrrs x19, fflags, x0
fmadd.s f20, f14, f20, f19, dyn
csrrs x17, fflags, x0
c.xor x14, x13
fcvt.s.wu f19, x13, dyn
csrrs x13, fflags, x0
fround.s f13, f15, rmm
csrrs x18, fflags, x0
fsgnj.d f14, f18, f14
csrrs x18, fflags, x0
fmsub.d f14, f17, f17, f20, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x19, x17, x17
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 8(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x18
divuw x13, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 1(x9)
csrrs x19, fflags, x0
fcvt.d.wu f18, x15
csrrs x13, fflags, x0
c.li x19, 15
fcvt.w.s x17, f19, dyn
csrrs x16, fflags, x0
fence.tso
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919047
c.ld x13, 8(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence or, i
fltq.s x15, f19, f19
csrrs x20, fflags, x0
fence.i
csrrwi x13, dscratch0, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.d x13, f15, f18
csrrs x13, fflags, x0
c.lui x19, 0xfffef
divu x20, x16, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x19
fltq.s x14, f13, f20
csrrs x18, fflags, x0
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 12(x8)
fence.i
rem x17, x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x19, 292
fli.s f18, 0.875
csrrs x17, fflags, x0
feq.d x13, f19, f13
csrrs x14, fflags, x0
divw x19, x18, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x19, x19
fcvt.lu.d x16, f13, rup
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 50
fence ow, or
divu x18, x18, x16
fence.i
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 13(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x14, fflags, x0
sllw x20, x19, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x18
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 1(x8)
fmsub.s f14, f19, f13, f16, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x15, -1394
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f15, dyn # Post data-sensitive cleanup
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