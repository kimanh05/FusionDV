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
li x13, 0xe68fc5f81e2c9213
li x14, 0x9809630431c23521
li x15, 0x199f3e371ae628c3
li x16, 0xcf65525972f4bc9d
li x17, 0x78dcfcbeb3618396
li x18, 0xb7e92ebad204479f
li x19, 0x30ba5754c700b55b
li x20, 0xef6b609e4f9f8349
li x8, 0x7dfd274cf98bd0bc
fmv.d.x f13, x8
li x8, 0x47873400109244ce
fmv.d.x f14, x8
li x8, 0x3fcd2bdf7e8d3672
fmv.d.x f15, x8
li x8, 0xde2e51fa57d7e9f0
fmv.d.x f16, x8
li x8, 0xb9cc1d9ba34de063
fmv.d.x f17, x8
li x8, 0xf3f533ea95ea7ff3
fmv.d.x f18, x8
li x8, 0x19940c1f7c4bcade
fmv.d.x f19, x8
li x8, 0x934429683e04bc7f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1e3cb985158111f
sd x10, 0(x9)
li x10, 0xc96a23533d70a133
sd x10, 8(x9)
li x10, 0x28ea41cd280e00de
sd x10, 16(x9)
li x10, 0x3496242c8d45fcb0
sd x10, 24(x9)
li x10, 0xa52a1702ed791c66
sd x10, 32(x9)
li x10, 0x6e2ef76673cb16b1
sd x10, 40(x9)
li x10, 0x575cbd7f56734676
sd x10, 48(x9)
li x10, 0x9f67adad9f36a37c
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 12(x8)
fence io, iorw
csrrci x16, fflags, 7
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, dyn
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x13, x20
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 1(x11)
csrrs x18, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x13, -29
feq.s x17, f20, f16
csrrs x15, fflags, x0
fle.s x17, f15, f18
csrrs x20, fflags, x0
fence.i
remu x19, x13, x16
fli.d f15, 0.5
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x18, x14, x14
fclass.d x14, f15
csrrs x15, fflags, x0
fmv.x.d x20, f16
csrrs x17, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
c.subw x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, dyn
csrrs x13, fflags, x0
c.nop
li x18, 0 # SDModel boundary_value: integer boundary operand
slli x18, x18, 12
fcvt.d.wu f15, x14
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
fmv.x.d x18, f17
csrrs x15, fflags, x0
xor x17, x16, x16
csrrwi x14, mcause, 27
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3050931341 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4089353268 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 7
fmv.d.x f20, x19
csrrs x13, fflags, x0
fminm.d f16, f20, f18
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x16, 32
remw x18, x19, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x18
remuw x19, x19, x13
sltiu x14, x13, 1839
fmv.d.x f17, x20
csrrs x17, fflags, x0
sllw x15, x19, x18
fadd.d f15, f20, f18, dyn
csrrs x20, fflags, x0
sltu x16, x18, x17
li x9, 2415919069
flw f18, 1(x9)
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x20
xor x16, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f16, 4.0
csrrs x18, fflags, x0
divu x17, x14, x15
li x10, 2415919070
sb x19, 12(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x14
fmul.d f14, f16, f20, dyn
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rtz
csrrs x17, fflags, x0
fcvtmod.w.d x16, f17, rtz
csrrs x13, fflags, x0
remu x17, x20, x19
li x12, 2415919052
sb x13, 6(x12)
fcvt.s.lu f15, x19, rtz
csrrs x20, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 14(x8)
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 9(x10)
csrrs x15, fflags, x0
csrrci x18, cycle, 29
divuw x16, x20, x18
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
c.li x18, -17
fleq.s x13, f15, f16
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x20, fflags, x0
divu x14, x19, x16
c.addi16sp sp, 16
fcvt.s.wu f15, x14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f14, 0.375
csrrs x14, fflags, x0
fence.i
fleq.d x17, f16, f18
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x20
c.nop
c.lui x20, 0x15
li x17, -6103019430933080680
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x14
fence.tso
fence.i
fcvt.s.lu f16, x17, rmm
csrrs x15, fflags, x0
li x9, 2415919049
sb x20, 5(x9)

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