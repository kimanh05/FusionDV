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
li x13, 0x73745362b2226c19
li x14, 0xcf71e2802ebe0013
li x15, 0x21e5d4abb2334ea6
li x16, 0x7ad500bbc66c2a8e
li x17, 0xcd4906db9973ab5f
li x18, 0xb5f8e2f3b9cea9e4
li x19, 0xb03d863b3de4bb15
li x20, 0xa15c58899d918eca
li x8, 0x853d9424df3fa0b6
fmv.d.x f13, x8
li x8, 0x69bc8405f630ca0
fmv.d.x f14, x8
li x8, 0xa722e70e9ef08055
fmv.d.x f15, x8
li x8, 0x18057ef3692c3484
fmv.d.x f16, x8
li x8, 0xdf63c7765f746206
fmv.d.x f17, x8
li x8, 0xd0812a81cc04396f
fmv.d.x f18, x8
li x8, 0xcf86fde2378844a2
fmv.d.x f19, x8
li x8, 0x88072b996fda8327
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1cdc9f5bdee39f1e
sd x10, 0(x9)
li x10, 0x73184e0610380696
sd x10, 8(x9)
li x10, 0x47fcc35591cd296
sd x10, 16(x9)
li x10, 0x65ce6af2c05cf4b3
sd x10, 24(x9)
li x10, 0xe57c45cf3a9117d3
sd x10, 32(x9)
li x10, 0xb897cd9d31928833
sd x10, 40(x9)
li x10, 0x38f5d203e948bcd4
sd x10, 48(x9)
li x10, 0xfe2f819ed860e722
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
srliw x16, x14, 14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, -28
fsgnjn.s f20, f14, f16
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x18, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x14
mulw x15, x16, x16
fadd.d f18, f17, f14, dyn
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -11
fminm.s f20, f14, f16
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x18, x13, x17
li x17, 1124146628
csrrc x14, dcsr, x17
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x19
li x2, 2415919034
c.swsp x16, 12(sp)
fround.s f18, f18, rne
csrrs x20, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x16, x15
fnmadd.d f14, f15, f15, f14, rdn
csrrs x14, fflags, x0
c.xor x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x15, -23
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rmm
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x20
fence.i
c.addiw x13, 21
andi x18, x15, -1369
divw x19, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 8167431129415497828
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, dpc, x17
fence.i
li x9, 2415919059
sh x16, 8(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x14, x15
li x2, 2415919039
c.lwsp x19, 0(sp)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x19, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 0
li x10, 2415919046
sb x15, 13(x10)
fle.d x17, f18, f18
csrrs x14, fflags, x0
fli.d f18, 128.0
csrrs x19, fflags, x0
fmv.x.d x13, f15
csrrs x17, fflags, x0
fence.i
xor x18, x19, x13
fence.i
sllw x20, x19, x13
feq.s x17, f13, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 16(x9)
fminm.d f19, f16, f18
csrrs x18, fflags, x0
xor x14, x19, x15
fcvt.wu.s x16, f19, dyn
csrrs x16, fflags, x0
fcvt.w.s x16, f13, dyn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 0(x8)
csrrs x17, fflags, x0
fence.i
fmv.x.d x14, f20
csrrs x14, fflags, x0
fcvt.wu.d x13, f16, rdn
csrrs x13, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 5(x12)
csrrs x19, fflags, x0
li x8, 2415919051
c.lw x15, 12(x8)
mul x13, x18, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x13
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
xori x19, x16, -1399
li x11, 2415919047
flw f17, 13(x11)
csrrs x15, fflags, x0
c.lui x13, 0x14
fminm.d f17, f15, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f14, 1.0
csrrs x15, fflags, x0
csrrci x13, instret, 29
c.addiw x18, -17
andi x20, x17, 735
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x14
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 6(x11)
csrrs x13, fflags, x0
fence.i
fence.tso
fdiv.s f20, f14, f18, dyn
csrrs x15, fflags, x0
c.nop
fli.d f14, 2.5
csrrs x20, fflags, x0
sra x17, x19, x14
fcvt.s.d f14, f19, rne
csrrs x13, fflags, x0
froundnx.d f14, f15, rtz
csrrs x13, fflags, x0
fcvt.s.wu f16, x16, dyn
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x13
flt.d x17, f13, f13
csrrs x19, fflags, x0
li x12, 2415919043
sw x15, 0(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f13, f18, f15, rmm
csrrs x13, fflags, x0
fence.i
srai x18, x18, 2
li x11, 2415919070
lbu x13, 0(x11)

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