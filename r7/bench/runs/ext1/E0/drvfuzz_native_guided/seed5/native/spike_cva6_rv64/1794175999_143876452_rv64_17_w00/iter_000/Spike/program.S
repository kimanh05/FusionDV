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
li x13, 0xfdfc30f5fdd4e693
li x14, 0x5b09eeecea2feea2
li x15, 0x55b8120445567b4
li x16, 0x3cb4373744b1495e
li x17, 0x7947a1d7dcfc9398
li x18, 0x2107e77b8441fa16
li x19, 0xfb39d210525ecc35
li x20, 0x3e64c97274e31b88
li x8, 0x2cb2524e829a9fa2
fmv.d.x f13, x8
li x8, 0x3269ac58467b640d
fmv.d.x f14, x8
li x8, 0x2a9925a5f75f3311
fmv.d.x f15, x8
li x8, 0x917c139e37e07b82
fmv.d.x f16, x8
li x8, 0x54b2874b7712d6b6
fmv.d.x f17, x8
li x8, 0xad09102589787073
fmv.d.x f18, x8
li x8, 0x32e6f0acf432f25c
fmv.d.x f19, x8
li x8, 0xd12551c50d117f2e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x93523100abac007e
sd x10, 0(x9)
li x10, 0xf9b1b3ac791de895
sd x10, 8(x9)
li x10, 0x50fec9725a8d313f
sd x10, 16(x9)
li x10, 0x3f5987f28310ebf3
sd x10, 24(x9)
li x10, 0xa50ff99fa0ba18b4
sd x10, 32(x9)
li x10, 0x69ae52f8d882183a
sd x10, 40(x9)
li x10, 0x9ba7cdb802f4c08a
sd x10, 48(x9)
li x10, 0x521a3d48ec8966e1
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
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x18, x16
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.add x17, x16
fdiv.d f20, f16, f19, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.s f18, f18, f18, rdn
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x18
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x12)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x19
fcvt.wu.s x13, f15, dyn
csrrs x13, fflags, x0
fmadd.d f20, f14, f18, f18, rtz
csrrs x16, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f18, f14, f20, f17, dyn
csrrs x15, fflags, x0
sub x13, x17, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x16
c.lui x18, 0xfffed
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 2(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x20, fflags, x0
remuw x13, x14, x14
fsub.d f15, f16, f18, rmm
csrrs x18, fflags, x0
fminm.d f18, f17, f14
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x15, -4865292728255878075
csrrw x16, cycle, x15
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x17, x15, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
fmv.d.x f20, x17
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x16, x13, -155
c.srai x14, 5
remuw x17, x14, x16
fence.i
c.nop
mulhsu x20, x17, x19
mul x18, x19, x20
fsqrt.d f20, f15, dyn
csrrs x18, fflags, x0
fcvt.s.w f19, x17, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rmm
csrrs x20, fflags, x0
feq.s x13, f19, f15
csrrs x17, fflags, x0
fence.i
fence.i
li x10, 2415919060
c.sw x15, 4(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.s f17, f15, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x14, x13, x15
c.addiw x19, -10
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 7(x10)
fmv.x.d x20, f13
csrrs x14, fflags, x0
c.lui x13, 0x1c
subw x16, x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2573439701 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x20, f13, f19
csrrs x19, fflags, x0
c.lui x15, 0xffff1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 36
remw x16, x18, x17
li x11, 2415919051
fsw f17, 10(x11)
csrrs x18, fflags, x0
fence.tso
fmsub.s f20, f18, f13, f20, rtz
csrrs x14, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
remu x20, x17, x19
lui x13, 409600
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, 28
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x16, f17, rup
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
fsgnjx.s f17, f15, f14
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 16(x8)
fmaxm.d f15, f16, f15
csrrs x16, fflags, x0
fcvt.lu.s x18, f18, rtz
csrrs x20, fflags, x0
li x8, 2415919034
sd x18, 5(x8)
fcvt.l.d x15, f14, dyn
csrrs x14, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
andi x19, x16, 1225
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x20, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13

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