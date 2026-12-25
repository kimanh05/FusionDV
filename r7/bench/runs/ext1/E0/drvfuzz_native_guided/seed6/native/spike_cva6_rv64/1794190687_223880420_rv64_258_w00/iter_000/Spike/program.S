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
li x13, 0xb8f046fbe1c1229
li x14, 0xd483a01b694d63f2
li x15, 0xc47dd981efb10271
li x16, 0xeb18986ca3f59e46
li x17, 0x57cd30c78c3076ca
li x18, 0x175583e2d6bdaa7f
li x19, 0xcaf7138a6f0d534b
li x20, 0x2165f29c9ce21d95
li x8, 0x7761cd05f02594f0
fmv.d.x f13, x8
li x8, 0xfcd82199481c6ecc
fmv.d.x f14, x8
li x8, 0x694cf58d62f07f3f
fmv.d.x f15, x8
li x8, 0x281df3061f0cf4d5
fmv.d.x f16, x8
li x8, 0xdc24c2dcccdecf81
fmv.d.x f17, x8
li x8, 0xe40c867ffad8b6e0
fmv.d.x f18, x8
li x8, 0x2f1badc0d5ff9e11
fmv.d.x f19, x8
li x8, 0x960289e020182330
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x19551457972305f
sd x10, 0(x9)
li x10, 0xbbb8cd94e73a177e
sd x10, 8(x9)
li x10, 0xbd1b4f2ed0093484
sd x10, 16(x9)
li x10, 0x74ccb9bdfaefac6d
sd x10, 24(x9)
li x10, 0x3fcbee9308f53723
sd x10, 32(x9)
li x10, 0xd470361b7fc9b022
sd x10, 40(x9)
li x10, 0x1fff9f66651a8ba9
sd x10, 48(x9)
li x10, 0x517480ced476f487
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
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x13, -355
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x13, x20, x13
flt.s x13, f18, f14
csrrs x19, fflags, x0
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x17, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x17, x13, x17
fmaxm.s f19, f16, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 7(x9)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
srliw x13, x14, 5
li x10, 2415919042
fld f16, 7(x10)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.d f16, f19, f19, dyn
csrrs x17, fflags, x0
li x17, 100
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, fcsr, x17
mulhu x19, x13, x20
fence.i
c.xor x13, x15
c.ebreak
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 14(x8)
fence.i
mulhsu x20, x20, x15
fence.i
fence.i
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 1(x9)
fcvt.w.d x17, f19, rtz
csrrs x15, fflags, x0
feq.s x16, f14, f14
csrrs x15, fflags, x0
li x11, 2415919056
c.ld x13, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fnmsub.s f16, f13, f14, f13, rne
csrrs x20, fflags, x0
remu x13, x15, x15
li x8, 2415919056
flw f18, 8(x8)
csrrs x15, fflags, x0
sraiw x13, x17, 0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x14
feq.d x16, f14, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli x17, x15, 41
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, rne
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 15
fence.i
fminm.d f17, f15, f19
csrrs x16, fflags, x0
divuw x17, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4792364281353936791 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 5923661126020549852 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.w f19, x17, dyn
csrrs x13, fflags, x0
c.addi x14, -4
fmsub.s f17, f14, f15, f20, rne
csrrs x17, fflags, x0
remuw x16, x18, x14
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f13, x17
csrrs x19, fflags, x0
fence.i
fence.tso
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
addiw x16, x16, -618
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rne
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x18, fflags, x0
c.sub x15, x13
fmaxm.s f20, f18, f13
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919052
flw f18, 10(x12)
csrrs x14, fflags, x0
li x9, 2415919053
flw f20, 16(x9)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f15, f19, f14
csrrs x14, fflags, x0
mulhsu x17, x14, x20
li x9, 2415919050
fld f19, 11(x9)
csrrs x20, fflags, x0
fcvt.l.s x18, f18, dyn
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
divuw x15, x17, x19
fence.i
c.addi x17, 16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x14, x13, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x20
fcvt.d.l f20, x13, rdn
csrrs x18, fflags, x0
or x13, x13, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 31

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