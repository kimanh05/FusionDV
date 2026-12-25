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
li x13, 0x85410c0a0da189
li x14, 0xab11f65c555d4895
li x15, 0xbb5db10fdbab220b
li x16, 0x84a32dd593049361
li x17, 0xb6be69bfceac48a1
li x18, 0x844807e1e0e74ad6
li x19, 0xc688296cbb240b8
li x20, 0xdc2a0bb5da621c7e
li x8, 0xcf2553124e12e641
fmv.d.x f13, x8
li x8, 0x9a70b2f943d9acb7
fmv.d.x f14, x8
li x8, 0xc28164bb0b42ba1a
fmv.d.x f15, x8
li x8, 0x47ae92b99fb24d73
fmv.d.x f16, x8
li x8, 0x1234aed02cf6d079
fmv.d.x f17, x8
li x8, 0x6d2bdb25a4ffbb5b
fmv.d.x f18, x8
li x8, 0xafda15c28f37412
fmv.d.x f19, x8
li x8, 0xbb858e13289c1ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5253607a78e3a4f6
sd x10, 0(x9)
li x10, 0x1b88ab4005cb9e21
sd x10, 8(x9)
li x10, 0x4365ac4d624ee69b
sd x10, 16(x9)
li x10, 0xb1401bb3b4d337d7
sd x10, 24(x9)
li x10, 0xc8682ffd49788baf
sd x10, 32(x9)
li x10, 0x76b24ce8d65b6fe8
sd x10, 40(x9)
li x10, 0x3209815221cd30a2
sd x10, 48(x9)
li x10, 0xb49b19dc01aab2c9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fli.s f13, 2.0
csrrs x20, fflags, x0
li x10, 2415919050
fsd f19, 4(x10)
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x20
fence.tso
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x18
c.lui x19, 0x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, -1977
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x20
addw x14, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x14
fmax.s f17, f18, f13
csrrs x17, fflags, x0
fli.d f17, 0x1.0p-7
csrrs x15, fflags, x0
fence.i
add x19, x13, x19
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x17, 1398
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x17, fflags, x0
fence.i
li x11, 2415919050
c.ld x13, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x14, x19
fnmsub.s f17, f13, f18, f16, rtz
csrrs x18, fflags, x0
fli.d f15, 16.0
csrrs x20, fflags, x0
c.mv x13, x19
li x2, 2415919071
c.sdsp x18, 8(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x13, x13, 52
li x8, 2415919065
ld x13, 6(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltiu x18, x16, 101
fence.i
fcvt.s.w f19, x17, rtz
csrrs x15, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 234
fcvt.lu.d x17, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919068
c.ld x14, 16(x12)
li x14, 9013596918622473082
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch0, x14
fcvt.lu.d x13, f16, rtz
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x17
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
c.lui x13, 0x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 11(x8)
csrrs x19, fflags, x0
fence.i
fmv.x.d x20, f20
csrrs x17, fflags, x0
fence.i
flt.d x16, f15, f14
csrrs x17, fflags, x0
fcvt.lu.s x17, f18, rne
csrrs x18, fflags, x0
fence.i
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x18, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fcvt.d.l f19, x13, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1073754052
csrrc x18, dcsr, x18
fence.i
fcvt.s.wu f14, x17, dyn
csrrs x17, fflags, x0
li x8, 2415919055
flw f15, 15(x8)
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f13, f14, dyn
csrrs x18, fflags, x0
fmaxm.s f15, f13, f17
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.s x16, f19, dyn
csrrs x19, fflags, x0
remu x16, x15, x14
divuw x16, x18, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 15(x12)
li x11, 2415919053
lb x19, 14(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x16, x14, x19
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x13, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x15
divuw x20, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x15, 9
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 2(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x15, 40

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