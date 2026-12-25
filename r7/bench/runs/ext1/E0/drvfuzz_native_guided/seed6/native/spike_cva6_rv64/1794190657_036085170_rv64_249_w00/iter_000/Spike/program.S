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
li x13, 0xd98c97f214f608a1
li x14, 0x5bfb1f8d8949d036
li x15, 0x6d79f1bf9f65bbb7
li x16, 0x381c525329925a19
li x17, 0x4c7f1d462200054a
li x18, 0x6704a89c0088093c
li x19, 0x3015e190765f7aca
li x20, 0x1e9832293f18a607
li x8, 0x67134b0e558179a9
fmv.d.x f13, x8
li x8, 0xb4acdfa2ab7f945
fmv.d.x f14, x8
li x8, 0x9fb5ab6861580fca
fmv.d.x f15, x8
li x8, 0x78ea8c8bff67b596
fmv.d.x f16, x8
li x8, 0xf7aab1b8d751fa5d
fmv.d.x f17, x8
li x8, 0x5ee100e9194eb95f
fmv.d.x f18, x8
li x8, 0xbc94e432ec558a26
fmv.d.x f19, x8
li x8, 0x85577ce0aea0beb3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x97a63a593f755ff6
sd x10, 0(x9)
li x10, 0x4194ad15b0a32656
sd x10, 8(x9)
li x10, 0x15f1ebe42adca465
sd x10, 16(x9)
li x10, 0x9cac2fe7320def96
sd x10, 24(x9)
li x10, 0x74893f0d5a50c229
sd x10, 32(x9)
li x10, 0x370009ce4683ee5b
sd x10, 40(x9)
li x10, 0xf2008cfd55a6ddd8
sd x10, 48(x9)
li x10, 0xea47af31c83f5323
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
fmaxm.d f13, f20, f18
csrrs x20, fflags, x0
fence.i
li x12, 2415919034
lhu x16, 8(x12)
li x2, 2415919053
c.ldsp x14, 0(sp)
slli x14, x20, 24
c.nop
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x17
lui x15, 126976
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f19, f17, f17, f13, rdn
csrrs x19, fflags, x0
fmaxm.s f14, f18, f14
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rne
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
mulhu x13, x19, x18
fnmadd.d f13, f15, f19, f19, rtz
csrrs x20, fflags, x0
fsub.s f20, f16, f13, dyn
csrrs x18, fflags, x0
li x10, 2415919064
lb x17, 2(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x13, x13
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
froundnx.d f13, f13, dyn
csrrs x20, fflags, x0
c.addi x19, -5
csrrwi x13, cycle, 11
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x18, x14, x15
fcvt.w.d x17, f14, dyn
csrrs x14, fflags, x0
divu x18, x15, x17
fltq.s x20, f14, f19
csrrs x18, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x20
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 13(x12)
fence.tso
li x12, 2415919036
sb x14, 16(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvtmod.w.d x16, f15, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x17
fence.i
divw x20, x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3909684916 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 646115072 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence iow, or
fmv.w.x f16, x16
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x15, x15
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x15, x16
c.xor x13, x15
fmul.d f19, f13, f16, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f18, x17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
addi x16, x14, -386
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvtmod.w.d x18, f16, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
divu x13, x15, x20
fcvt.w.s x20, f17, rup
csrrs x15, fflags, x0
fltq.d x16, f17, f16
csrrs x15, fflags, x0
fminm.s f16, f13, f13
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x14, x20
li x12, 2415919062
fsd f13, 14(x12)
csrrs x18, fflags, x0
li x2, 2415919062
c.swsp x13, 16(sp)
ori x15, x18, 1028
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
c.addi16sp sp, 16
fnmsub.d f17, f13, f15, f20, rmm
csrrs x20, fflags, x0
remu x17, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
xor x18, x15, x19
li x8, 2415919037
fld f20, 11(x8)
csrrs x17, fflags, x0
li x9, 2415919054
c.sw x14, 8(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x20, fflags, x0
fli.s f16, 0.75
csrrs x18, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x16
fmul.s f14, f13, f15, rdn
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x13, fflags, x0
remuw x18, x19, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x11)
li x16, -5435809553129655377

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