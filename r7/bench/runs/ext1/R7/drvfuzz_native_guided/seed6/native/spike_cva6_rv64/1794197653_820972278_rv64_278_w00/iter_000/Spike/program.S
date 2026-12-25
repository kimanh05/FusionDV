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
li x13, 0x6bbc98500033d88d
li x14, 0x81c89d94b5ac7563
li x15, 0x270f2fc30e287f37
li x16, 0x36df81d182914cb0
li x17, 0x5b11330ee4b01db4
li x18, 0x5768ad7cc6859e3a
li x19, 0x79f1065387fcab6a
li x20, 0x1fd6c6b6287b67bb
li x8, 0x12d6755db5d38b78
fmv.d.x f13, x8
li x8, 0xcd1d350465b59eb4
fmv.d.x f14, x8
li x8, 0x13684b879c04c9d7
fmv.d.x f15, x8
li x8, 0xd1862a5a41e3ce8f
fmv.d.x f16, x8
li x8, 0xfefe7024a1e0fcb1
fmv.d.x f17, x8
li x8, 0xe840488433782629
fmv.d.x f18, x8
li x8, 0x20ebe3a82ccec489
fmv.d.x f19, x8
li x8, 0xe43233072b5e3db4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c158a4c99171a9c
sd x10, 0(x9)
li x10, 0x732f467eaf9da23e
sd x10, 8(x9)
li x10, 0x6bfcee00e4630e36
sd x10, 16(x9)
li x10, 0xfd85e9e454f80b79
sd x10, 24(x9)
li x10, 0x35cafaef23e4ab6f
sd x10, 32(x9)
li x10, 0xb4203802f594c29a
sd x10, 40(x9)
li x10, 0x61ef10dde476cd31
sd x10, 48(x9)
li x10, 0x63770c357a60408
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
fadd.s f15, f14, f20, rup
csrrs x15, fflags, x0
c.nop
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x19, x17, x15
li x11, 2415919053
c.sw x14, 16(x11)
fnmadd.s f15, f13, f20, f20, rup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, rup
csrrs x14, fflags, x0
remuw x14, x18, x13
fminm.s f19, f16, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x19, f15, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x15, 498
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x20
c.xor x14, x15
slli x17, x17, 25
fround.s f16, f19, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -1540281308597790235 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x16, x19, 212
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919040
ld x19, 14(x9)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x18
slliw x17, x16, 22
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x20, 410
fence.i
mulw x17, x20, x15
addw x19, x15, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x19, 1670
divw x17, x14, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.d f16, f14, f18, f18, rne
csrrs x15, fflags, x0
fround.s f15, f13, dyn
csrrs x18, fflags, x0
divuw x17, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x16, f14, f14
csrrs x14, fflags, x0
addiw x15, x14, -1506
fsub.d f14, f13, f14, dyn
csrrs x16, fflags, x0
mulhu x16, x16, x18
fence.i
fleq.s x15, f16, f17
csrrs x20, fflags, x0
fence.i
fclass.d x19, f14
csrrs x16, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 6(x11)
froundnx.d f18, f14, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 18
fsgnj.d f20, f14, f19
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1158676183 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3768656941 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -12
c.addw x13, x14
remuw x19, x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f15, f14, f19
csrrs x20, fflags, x0
fence.tso
li x11, 2415919046
c.ld x15, 0(x11)
fence.i
fle.s x13, f17, f17
csrrs x20, fflags, x0
fclass.d x17, f15
csrrs x16, fflags, x0
li x11, 2415919034
sb x16, 15(x11)
fclass.d x14, f17
csrrs x17, fflags, x0
fli.d f19, 256.0
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x13, x13, 28
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
fence.i
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x20
fdiv.s f15, f17, f20, rtz
csrrs x17, fflags, x0
fence.i
c.xor x13, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 10(x11)
csrrs x15, fflags, x0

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