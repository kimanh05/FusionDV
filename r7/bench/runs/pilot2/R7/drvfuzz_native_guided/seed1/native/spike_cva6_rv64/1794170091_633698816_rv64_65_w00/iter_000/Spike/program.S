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
li x13, 0xd8b93cf8c696e7d4
li x14, 0xb0ed77f27dc5dbd0
li x15, 0x24ae6177d040898d
li x16, 0x1ac52c9306b10200
li x17, 0xecbdd78c867290af
li x18, 0x4be7199c4f98ea2c
li x19, 0x344284158b6d9fa6
li x20, 0xc9649ab6ef99e422
li x8, 0x6ca14688cb2b93b2
fmv.d.x f13, x8
li x8, 0xad3bff7cf4f212ef
fmv.d.x f14, x8
li x8, 0xec28773adb742ed8
fmv.d.x f15, x8
li x8, 0x80a09be3f473398a
fmv.d.x f16, x8
li x8, 0x4399e6af607c672d
fmv.d.x f17, x8
li x8, 0x80c1fa362a046d0e
fmv.d.x f18, x8
li x8, 0x1ca27d2245bb5874
fmv.d.x f19, x8
li x8, 0x21c4be4ecee64f81
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x45d22e9a77bbb11f
sd x10, 0(x9)
li x10, 0xa15a0839a5c8d77a
sd x10, 8(x9)
li x10, 0xacde4c9ef44db1e5
sd x10, 16(x9)
li x10, 0x7272e4bb2928b8f5
sd x10, 24(x9)
li x10, 0x20b0afa9641d792
sd x10, 32(x9)
li x10, 0x1f7b99e5b0948a23
sd x10, 40(x9)
li x10, 0xdf42a617b28df9dc
sd x10, 48(x9)
li x10, 0x7aca32b61bfa0ccb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -6
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x20
fence.i
li x14, 6816163319988559619
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, time, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x13, x15
fence.tso
fcvt.lu.s x16, f17, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x15, x20, x20
fcvt.w.d x13, f18, dyn
csrrs x16, fflags, x0
divuw x14, x19, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, dyn
csrrs x17, fflags, x0
fsub.d f17, f13, f16, dyn
csrrs x14, fflags, x0
fence.i
fround.d f18, f14, rup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 9
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
sub x17, x17, x18
fence.i
fcvt.wu.s x14, f17, rne
csrrs x16, fflags, x0
fcvtmod.w.d x15, f20, rtz
csrrs x20, fflags, x0
c.srai x15, 61
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -5
addiw x20, x16, 1413
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x14, x18
mulh x15, x15, x16
sub x14, x20, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x14
addiw x19, x18, -1679
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f15, x20
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
fli.s f13, 1.0
csrrs x13, fflags, x0
li x8, 2415919036
c.sd x14, 8(x8)
srli x15, x17, 19
c.mv x13, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x13
fmsub.s f13, f14, f14, f17, dyn
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
c.addiw x20, -32
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x13
li x17, -6161293427984226662
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.or x15, x13
fcvt.d.wu f13, x14
csrrs x17, fflags, x0
fence.i
remw x13, x16, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f14, f19, f15, rup
csrrs x15, fflags, x0
fence.i
divu x17, x19, x16
fminm.d f14, f13, f19
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x19
fmadd.s f14, f19, f19, f15, dyn
csrrs x15, fflags, x0
lui x20, 319488
fcvt.lu.d x18, f20, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x15, x15
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x20, f15, f19
csrrs x19, fflags, x0
fence.i
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x10)
fminm.s f17, f19, f16
csrrs x20, fflags, x0
fence.i
fle.s x14, f18, f17
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 15(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, 31
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x13, f17, f14
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x20
remu x19, x13, x15
c.slli x16, 46
c.srli x14, 51
fence.i
fcvt.l.s x15, f20, rdn
csrrs x13, fflags, x0
fltq.s x15, f18, f13
csrrs x18, fflags, x0
fround.s f15, f14, rdn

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