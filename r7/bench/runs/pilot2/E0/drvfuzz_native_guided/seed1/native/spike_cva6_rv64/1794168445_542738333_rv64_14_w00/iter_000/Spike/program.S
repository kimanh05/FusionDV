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
li x13, 0x7e20d222c1b1bedd
li x14, 0x8a19962f2e4081d5
li x15, 0xec362235827c3a59
li x16, 0x307328cb7c6bf910
li x17, 0x5a6999920ef8da0b
li x18, 0xf63aa44c5f5ee03c
li x19, 0xcf995b2314ccc5dd
li x20, 0xc5a4292bce4d9846
li x8, 0x1b16c1ce0ec53825
fmv.d.x f13, x8
li x8, 0xca511e1cc146b6c2
fmv.d.x f14, x8
li x8, 0x3415223f7fc10a80
fmv.d.x f15, x8
li x8, 0x5bc2ffb461bb50d
fmv.d.x f16, x8
li x8, 0x8c96430081967cd2
fmv.d.x f17, x8
li x8, 0x3c6fb210dcb3983f
fmv.d.x f18, x8
li x8, 0x1e39eb4010f3b463
fmv.d.x f19, x8
li x8, 0xb6ec24f5f2cee76d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71ab1e7980ecce0a
sd x10, 0(x9)
li x10, 0xbcfe1c2ea7cb8877
sd x10, 8(x9)
li x10, 0xc0bdb222974d7ae2
sd x10, 16(x9)
li x10, 0xe61a680a0e8f7116
sd x10, 24(x9)
li x10, 0x5cc2f9d48b060781
sd x10, 32(x9)
li x10, 0x4af482df589c8679
sd x10, 40(x9)
li x10, 0x5b5b8f6bb46a0738
sd x10, 48(x9)
li x10, 0x87bf361ede6b86b9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f19, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x15, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 31
c.andi x15, -24
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x15
fminm.d f19, f13, f13
csrrs x15, fflags, x0
fltq.d x18, f15, f19
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3948593370767193199 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2551583088971696091 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x14
fcvt.lu.d x15, f14, dyn
csrrs x17, fflags, x0
fmv.x.w x16, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f16, f19, rtz
csrrs x17, fflags, x0
divuw x13, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x15, x15
srli x13, x19, 5
fcvt.w.d x20, f19, rmm
csrrs x13, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 5(x11)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3798373148 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2997448114 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 134006104 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x19, f14, f14
csrrs x18, fflags, x0
csrrsi x16, dscratch0, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.xor x14, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
c.nop
fsgnjx.d f16, f20, f20
csrrs x17, fflags, x0
fsub.d f19, f15, f17, rup
csrrs x19, fflags, x0
froundnx.s f13, f14, rne
csrrs x13, fflags, x0
fence.i
c.and x14, x15
fleq.d x19, f16, f15
csrrs x15, fflags, x0
fnmadd.s f13, f19, f13, f18, dyn
csrrs x16, fflags, x0
divu x13, x18, x15
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x18
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x10)
fnmsub.d f19, f20, f17, f13, dyn
csrrs x16, fflags, x0
fnmsub.d f14, f17, f20, f19, dyn
csrrs x14, fflags, x0
sub x19, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f16, f19, f20, f17, rtz
csrrs x15, fflags, x0
csrrsi x18, cycle, 26
li x8, 2415919058
lwu x17, 14(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x17, x19
li x11, 2415919035
flw f19, 13(x11)
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x14, x15, x19
sra x17, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 16(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
froundnx.d f19, f13, rup
csrrs x18, fflags, x0
c.lui x20, 0x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x19, x19
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x18
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 59
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x16, f18, f19
csrrs x14, fflags, x0
fence.i
subw x15, x15, x18
li x11, 2415919057
sw x16, 5(x11)
flt.d x18, f15, f15
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x20, x13
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 3(x9)
fcvt.w.s x17, f15, rne
csrrs x13, fflags, x0
remw x20, x14, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x14, rtz
csrrs x13, fflags, x0
fence.i
fmaxm.s f14, f16, f20
csrrs x17, fflags, x0
li x9, 2415919038
c.lw x15, 4(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1090654928
csrrc x16, dcsr, x19
c.addi x19, -10
flt.d x17, f14, f16
csrrs x14, fflags, x0
fence.i
li x10, 2415919068
sw x15, 14(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup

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