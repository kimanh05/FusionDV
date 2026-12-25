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
li x13, 0xbaa5d4ef74dcbdef
li x14, 0x99958c84943a5f4e
li x15, 0xf4dd898f02f113e4
li x16, 0xc76ef1a5459a64b0
li x17, 0xfe576625199524f1
li x18, 0xb6f73127464b2e36
li x19, 0x619777f4c243a248
li x20, 0xedc8fd2bf8038ad2
li x8, 0xbe9ccced0af33c3d
fmv.d.x f13, x8
li x8, 0x4677b38d652deb26
fmv.d.x f14, x8
li x8, 0xf63f8e48fd0ce933
fmv.d.x f15, x8
li x8, 0x643f8def08b7ad35
fmv.d.x f16, x8
li x8, 0x9e37b8436d663364
fmv.d.x f17, x8
li x8, 0x5a24aeddc45eaa1f
fmv.d.x f18, x8
li x8, 0xfe9bbd5b8b87f945
fmv.d.x f19, x8
li x8, 0x2c3bcf38bb6cfb51
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x32359768fdcf6fe7
sd x10, 0(x9)
li x10, 0x102d785c6db8c93f
sd x10, 8(x9)
li x10, 0x977f42ceac82b82d
sd x10, 16(x9)
li x10, 0xd4beec5c3c772e61
sd x10, 24(x9)
li x10, 0xd9a852235cde9f2a
sd x10, 32(x9)
li x10, 0x2f8a8fe7ea1f1cd9
sd x10, 40(x9)
li x10, 0x69a7b21acad9ee03
sd x10, 48(x9)
li x10, 0xba8d600186ae165f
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
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f20, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f16, f14, f19
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
fence.tso
fsub.d f14, f17, f13, dyn
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x20
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x17, -1233
li x12, 2415919060
ld x16, 14(x12)
fsgnjn.d f18, f16, f16
csrrs x14, fflags, x0
li x10, 2415919039
ld x19, 6(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x17, x15, x17
srai x14, x14, 24
li x8, 2415919054
fsw f16, 10(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4188218611 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 939897295 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1867
divw x20, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x15, x16, 17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
lui x13, 659456
fmv.d.x f17, x18
csrrs x15, fflags, x0
divu x17, x15, x18
fence.i
fcvt.d.w f15, x16
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x13, x13
fence.i
c.ebreak
or x17, x19, x18
remuw x18, x13, x17
li x19, 8155906825038585783
csrrc x20, dscratch1, x19
fsub.d f18, f15, f15, dyn
csrrs x17, fflags, x0
csrrsi x17, frm, 21
fminm.d f16, f14, f13
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x18, -396
fround.s f19, f20, rmm
csrrs x17, fflags, x0
fdiv.s f19, f20, f15, rup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.d x20, f14, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 6(x10)
csrrci x15, cycle, 23
mulw x16, x18, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x19
fence.i
li x9, 2415919066
flw f13, 15(x9)
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x14, fflags, x0
c.and x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4856773255337524545 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5562803085459851827 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fmul.s f13, f13, f19, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rdn
csrrs x16, fflags, x0
fcvt.l.d x13, f18, rtz
csrrs x18, fflags, x0
fcvt.l.s x18, f13, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x17, x18, x20
rem x19, x13, x20
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 13(x9)
li x2, 2415919059
c.sdsp x20, 8(sp)
sub x13, x17, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fence.i
li x14, 4
csrrc x15, fcsr, x14
fleq.s x18, f14, f18
csrrs x16, fflags, x0
divu x17, x17, x16
csrrci x16, mtval, 22
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x18, x13
fnmadd.s f14, f15, f18, f20, dyn
csrrs x20, fflags, x0
subw x14, x15, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 5
fmul.d f20, f20, f17, dyn
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rne
csrrs x20, fflags, x0
flt.d x19, f18, f15
csrrs x16, fflags, x0
fcvt.s.w f15, x19, dyn
csrrs x18, fflags, x0
c.addi x15, -6
srliw x17, x16, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
fence.i
remu x13, x20, x19
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rtz
csrrs x15, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup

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