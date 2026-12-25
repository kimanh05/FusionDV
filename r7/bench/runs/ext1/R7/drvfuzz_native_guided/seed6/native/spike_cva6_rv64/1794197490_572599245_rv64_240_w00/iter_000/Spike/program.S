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
li x13, 0x557dec0b120c1c30
li x14, 0x617627cbb48780b1
li x15, 0x82dca8e0bdc40c32
li x16, 0xfe40f6bf42ea9736
li x17, 0x31fe99cae579289
li x18, 0x27b5f106311dd6b8
li x19, 0xd1d3783fbb4a78df
li x20, 0x917f1c523a119ce2
li x8, 0x6dbb8af1c74a7b8
fmv.d.x f13, x8
li x8, 0x391373951051eab1
fmv.d.x f14, x8
li x8, 0xf029b6c318b58208
fmv.d.x f15, x8
li x8, 0xf8a9dd641a61d7ec
fmv.d.x f16, x8
li x8, 0xb34d60414ee4e50e
fmv.d.x f17, x8
li x8, 0x114cdc50f219886c
fmv.d.x f18, x8
li x8, 0x1c9d5f4f2afed40f
fmv.d.x f19, x8
li x8, 0xa6cc99c5cfdb5701
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4976bfcb90cdc345
sd x10, 0(x9)
li x10, 0x9a07ae89e804d3ad
sd x10, 8(x9)
li x10, 0x5eabf7069ab37454
sd x10, 16(x9)
li x10, 0x6558f821525191eb
sd x10, 24(x9)
li x10, 0x1c42ce04a1dff81a
sd x10, 32(x9)
li x10, 0x43e035fd7a1dad40
sd x10, 40(x9)
li x10, 0xd1a2c93ab6e0ce4a
sd x10, 48(x9)
li x10, 0xb7f3e40748a6d5fc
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
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x15, x17
fsgnjn.d f20, f18, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 3(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x18
fminm.d f13, f17, f18
csrrs x20, fflags, x0
c.addi x19, 22
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 7(x9)
fmsub.s f20, f17, f20, f14, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f15, x14, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x20, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x14
sub x17, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 915637487 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3777942380 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x13
mulh x16, x19, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
fcvt.d.s f20, f17
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
or x14, x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f13, f15, f15, f18, dyn
csrrs x20, fflags, x0
c.addw x13, x13
mulhsu x18, x15, x17
fle.d x20, f17, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
srai x20, x14, 1
fcvt.l.d x19, f14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmadd.s f15, f15, f20, f17, rne
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
fsgnj.s f15, f13, f14
csrrs x17, fflags, x0
fence.i
fle.s x14, f17, f18
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -14
fnmsub.d f15, f18, f17, f17, dyn
csrrs x17, fflags, x0
li x8, 2415919037
lhu x14, 0(x8)
li x8, 2415919036
c.lw x14, 0(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x16, x17, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 19
fltq.d x20, f16, f13
csrrs x18, fflags, x0
fclass.s x14, f20
csrrs x20, fflags, x0
fcvt.s.lu f13, x16, rmm
csrrs x13, fflags, x0
fleq.s x20, f19, f13
csrrs x19, fflags, x0
fence.i
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x11)
fli.s f19, 0x1.0p-3
csrrs x16, fflags, x0
fli.d f14, 0x1.0p-4
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x15, x15, -695
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 25
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x16
fmsub.s f13, f15, f15, f18, rup
csrrs x19, fflags, x0
fence.i
fmv.x.d x17, f16
csrrs x19, fflags, x0
fence.i
fmadd.d f19, f17, f19, f17, dyn
csrrs x16, fflags, x0
c.slli x20, 25
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x17
li x19, 3
csrrw x15, fflags, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x15
li x12, 2415919062
c.sw x14, 16(x12)
fence.i
fmadd.s f13, f13, f18, f15, rmm
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x20, x19
li x16, -861383156712806422
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, cycle, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -16
c.xor x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2932209142901921058
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch0, x19
addi x20, x13, -574
fmin.d f15, f14, f20
csrrs x17, fflags, x0
fence.i
slti x20, x18, -1539
c.addi16sp sp, 16
divu x16, x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup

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