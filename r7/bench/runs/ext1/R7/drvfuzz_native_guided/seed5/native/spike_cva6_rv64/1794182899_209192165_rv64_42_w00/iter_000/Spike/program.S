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
li x13, 0x3f37b746d410a111
li x14, 0xfcf16220842d9220
li x15, 0x13bd0546ef568638
li x16, 0xa3c8051faa165805
li x17, 0x7035f543b3bdf9c0
li x18, 0xc54509503a10db1b
li x19, 0x16b29520856e941b
li x20, 0xe1421a526f0f699f
li x8, 0x9254cd25512dcada
fmv.d.x f13, x8
li x8, 0x641d27243b930ef1
fmv.d.x f14, x8
li x8, 0x3e848ffd2c5a9106
fmv.d.x f15, x8
li x8, 0x5f22b6182adf4e62
fmv.d.x f16, x8
li x8, 0x2b77fe927d2d7241
fmv.d.x f17, x8
li x8, 0x889d02d2ed3e157
fmv.d.x f18, x8
li x8, 0x1b79ad72e8974b34
fmv.d.x f19, x8
li x8, 0x6793b7715db6325a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf9492a5b2a8c058c
sd x10, 0(x9)
li x10, 0x5e0c258ff5d95850
sd x10, 8(x9)
li x10, 0x42e6ad54968f6868
sd x10, 16(x9)
li x10, 0xf6263e43b1e2648d
sd x10, 24(x9)
li x10, 0x74e81334c2bf703e
sd x10, 32(x9)
li x10, 0xf7791d2c6a1aa4c4
sd x10, 40(x9)
li x10, 0xf84ba49a58f18349
sd x10, 48(x9)
li x10, 0xf27a82d5d60e3f2a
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
srli x18, x15, 46
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
divu x18, x13, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
froundnx.s f13, f13, dyn
csrrs x19, fflags, x0
fcvt.d.l f20, x18, rup
csrrs x17, fflags, x0
fcvt.lu.d x19, f16, rne
csrrs x19, fflags, x0
li x12, 2415919034
c.lw x14, 8(x12)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fmul.s f15, f18, f17, rmm
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x2, 2415919053
c.lwsp x17, 0(sp)
fcvt.s.lu f17, x14, rmm
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
c.mv x18, x13
c.addw x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -30
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f16, f15, rtz
csrrs x18, fflags, x0
fence.tso
fleq.d x14, f13, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f16, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 745932037 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1030978198 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f13, f16, f17
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 11(x8)
fmsub.s f16, f15, f14, f19, dyn
csrrs x19, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 5(x11)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
fminm.d f16, f17, f14
csrrs x15, fflags, x0
rem x18, x20, x17
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f13, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x19, x13, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
fmaxm.d f19, f18, f14
csrrs x13, fflags, x0
divu x18, x16, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x13, 1302
fence.i
fltq.d x15, f17, f13
csrrs x13, fflags, x0
fence.i
c.andi x15, 12
fadd.d f14, f19, f20, rtz
csrrs x17, fflags, x0
fli.s f16, 128.0
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 27
remu x14, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f17, f19, f16, f15, dyn
csrrs x16, fflags, x0
li x9, 2415919034
sw x20, 4(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f20, f17, f19, f17, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulw x18, x17, x18
fnmsub.s f16, f15, f16, f16, rup
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 7(x11)
srliw x20, x13, 22
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fmsub.s f16, f16, f16, f18, rne
csrrs x20, fflags, x0
csrrwi x20, fflags, 23
c.lui x20, 0xfffef
c.srli x13, 26
mulw x18, x14, x18
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 3(x9)
fence.i
li x17, 8718457702583955022
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x15, mscratch, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x20
div x16, x13, x17
fmin.s f20, f15, f20
csrrs x16, fflags, x0
fle.s x17, f14, f17
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, -476
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, dyn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 10(x12)
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
fcvt.d.s f17, f20
csrrs x17, fflags, x0
remuw x15, x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 28
li x14, -1 # SDModel boundary_value: integer boundary operand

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