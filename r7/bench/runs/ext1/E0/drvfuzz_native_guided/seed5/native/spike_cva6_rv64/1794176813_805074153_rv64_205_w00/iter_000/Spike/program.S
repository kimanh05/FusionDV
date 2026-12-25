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
li x13, 0x334af375f2125675
li x14, 0xcdcdc5d1de1b3a8b
li x15, 0x878bc88448224cd
li x16, 0x82a2e5f293dcc4d1
li x17, 0xe84d92c10d0b7b1f
li x18, 0xa4f270fcd541fba0
li x19, 0x3bfd887225f19766
li x20, 0x8745a3de72becdcf
li x8, 0x879eaf7c19464c8e
fmv.d.x f13, x8
li x8, 0x7da6340f7653a0bb
fmv.d.x f14, x8
li x8, 0xe4d10be7c62459d8
fmv.d.x f15, x8
li x8, 0x2008275e2dafe1c8
fmv.d.x f16, x8
li x8, 0x4439b0ccb44c5b9b
fmv.d.x f17, x8
li x8, 0xbd370fe49bc10a57
fmv.d.x f18, x8
li x8, 0x52f4fc90731c1e00
fmv.d.x f19, x8
li x8, 0x39111aa970d82fa3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a44f2f4e3f1983
sd x10, 0(x9)
li x10, 0x92d82739e1abd949
sd x10, 8(x9)
li x10, 0x1c6686ec85acb0f4
sd x10, 16(x9)
li x10, 0x5db4034134c172
sd x10, 24(x9)
li x10, 0x299c6bbbd19fb6e8
sd x10, 32(x9)
li x10, 0xc1f9032c7f624a51
sd x10, 40(x9)
li x10, 0x4c66ec4bb74745fb
sd x10, 48(x9)
li x10, 0x59d3afdb162187f6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x15, -7216754178608683691
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval2, x15
rem x15, x14, x20
c.addi x13, 18
li x20, -8200208407984648192
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, time, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x13
fsgnjn.d f15, f17, f18
csrrs x14, fflags, x0
divu x20, x17, x17
fleq.d x20, f15, f14
csrrs x20, fflags, x0
fclass.s x15, f14
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f17, f14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x20, x14, x13
fence.i
fltq.d x15, f14, f19
csrrs x19, fflags, x0
c.li x14, 29
flt.s x14, f15, f20
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x19, x15
rem x15, x15, x20
fence.i
li x8, 2415919040
lhu x17, 14(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x13
fence.i
c.andi x15, -26
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x16, x20, -384
c.lui x17, 0x19
fsgnjn.s f16, f13, f19
csrrs x17, fflags, x0
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919052
lhu x17, 12(x9)
fadd.s f19, f17, f13, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f19, f13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919050
fsw f15, 3(x10)
csrrs x16, fflags, x0
c.lui x18, 0xfffed
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
remu x14, x13, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, -26
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 4(x11)
csrrs x19, fflags, x0
fsgnjx.s f14, f18, f13
csrrs x18, fflags, x0
c.srai x14, 63
fminm.s f20, f17, f15
csrrs x13, fflags, x0
feq.d x20, f17, f14
csrrs x15, fflags, x0
fence.i
slli x14, x13, 28
csrrsi x19, fcsr, 13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x18, x17
fmadd.d f19, f17, f17, f20, dyn
csrrs x14, fflags, x0
fadd.d f13, f14, f19, rne
csrrs x13, fflags, x0
li x10, 2415919068
c.lw x15, 12(x10)
fence.i
fround.s f20, f16, rdn
csrrs x18, fflags, x0
fnmadd.d f17, f17, f17, f14, rup
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x20
mul x20, x15, x16
fence.i
divu x20, x13, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x13, x17
li x12, 2415919058
sb x17, 15(x12)
li x8, 2415919032
c.lw x14, 8(x8)
fence.i
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 10(x10)
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fle.s x14, f15, f15
csrrs x16, fflags, x0
froundnx.s f19, f14, rdn
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x16
fclass.d x17, f14
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919071
c.ldsp x14, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fnmsub.d f14, f17, f18, f18, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x15, x18, x17
fence.i
fcvt.s.d f14, f14, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f16, f15, f19
csrrs x19, fflags, x0
mulh x19, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.s f17, f14, f16, dyn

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