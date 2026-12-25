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
li x13, 0xdb6206cd24e2a9bc
li x14, 0x73b028fa2c83f679
li x15, 0x1fc6c7ac9686215d
li x16, 0x9d2621ef8efcd945
li x17, 0x604957d7fc06996f
li x18, 0x9209d0f9ff0cf2b8
li x19, 0x907d37dc979d7ae4
li x20, 0xa55accf79b564c1d
li x8, 0xdc04a75016315fbc
fmv.d.x f13, x8
li x8, 0x77177d53813e7bd9
fmv.d.x f14, x8
li x8, 0xc4110b4aa287efd7
fmv.d.x f15, x8
li x8, 0x40b8174e03641184
fmv.d.x f16, x8
li x8, 0x7fb4557b880bc696
fmv.d.x f17, x8
li x8, 0x76b75560dc3cef1e
fmv.d.x f18, x8
li x8, 0x65a2909957258fa6
fmv.d.x f19, x8
li x8, 0x57788ea85bd1b5e9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x58f334e07a3ec326
sd x10, 0(x9)
li x10, 0x14328c5634538c44
sd x10, 8(x9)
li x10, 0x4aec0447dd832429
sd x10, 16(x9)
li x10, 0xe0825df9b848799e
sd x10, 24(x9)
li x10, 0x5fdc601c9c0f91ae
sd x10, 32(x9)
li x10, 0x1b45a654fadd0d87
sd x10, 40(x9)
li x10, 0xe6d61a98a1806efd
sd x10, 48(x9)
li x10, 0x52f3e24ab2bbf01d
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
or x15, x17, x20
fsub.s f16, f14, f13, rup
csrrs x19, fflags, x0
fcvt.w.d x18, f14, dyn
csrrs x19, fflags, x0
remw x15, x17, x20
li x8, 2415919062
fld f18, 13(x8)
csrrs x16, fflags, x0
c.andi x14, -9
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x17
fmv.w.x f19, x18
csrrs x13, fflags, x0
mulhsu x19, x15, x13
mul x18, x16, x17
and x17, x19, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 36
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919038
lwu x18, 2(x10)
li x10, 2415919051
lwu x14, 10(x10)
c.addi x16, -7
fminm.s f19, f17, f20
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 7(x9)
csrrs x20, fflags, x0
fence.i
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 5(x10)
csrrs x13, fflags, x0
c.sub x13, x14
feq.s x18, f17, f18
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f14, x13, rtz
csrrs x16, fflags, x0
flt.s x17, f13, f17
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srli x13, 58
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x14, 1256
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x14, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3580659653991308164 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4143294351877470277 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -10
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fltq.d x15, f20, f16
csrrs x19, fflags, x0
divu x19, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addiw x18, 5
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -9
slt x18, x14, x14
mul x20, x16, x20
csrrsi x14, instret, 28
mulh x19, x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -753
li x18, 6416264932535032874
csrrc x15, time, x18
divuw x17, x14, x16
lui x13, 937984
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x9, 2415919062
lhu x15, 12(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f20, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x19, x20
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 6(x8)
csrrs x16, fflags, x0
fence.i
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.slli x19, 55
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 1350
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x17, f15, f16
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x13, 29
csrrsi x14, fcsr, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x18, x19, x13
li x12, 2415919067
ld x14, 2(x12)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x13, 0xfffe8
fsgnj.s f17, f16, f18
csrrs x16, fflags, x0
mulhu x17, x20, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x13, 19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919064
fsd f17, 15(x8)
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fltq.s x15, f18, f14
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f16, 0x1.0p-8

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