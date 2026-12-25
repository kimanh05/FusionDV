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
li x13, 0xcbbc2213f7609582
li x14, 0x2914855d45b277a6
li x15, 0x826e1507fee46ee6
li x16, 0x4ea01fa2a462b8d
li x17, 0x8ca882cc90e6607d
li x18, 0xce0d9a83ca0c6530
li x19, 0xeefd0f31cb54cd43
li x20, 0xa2e0e7e05b21aa1
li x8, 0x29e8e120b013061e
fmv.d.x f13, x8
li x8, 0x1782a0fd529cab0b
fmv.d.x f14, x8
li x8, 0x7b9fb3eb680adf70
fmv.d.x f15, x8
li x8, 0x442f3eafd1085e29
fmv.d.x f16, x8
li x8, 0xf73fb58929579344
fmv.d.x f17, x8
li x8, 0xed9dabf1495e8f28
fmv.d.x f18, x8
li x8, 0x66003da6f6474d6a
fmv.d.x f19, x8
li x8, 0x23ad785d9aed6e7f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x99071623116d9de
sd x10, 0(x9)
li x10, 0xa9b0c47a90d71cba
sd x10, 8(x9)
li x10, 0xde195a1d5f05d3b3
sd x10, 16(x9)
li x10, 0xec1d99584e603044
sd x10, 24(x9)
li x10, 0xe125327d8bbb51b8
sd x10, 32(x9)
li x10, 0x3d0cda17a3a95073
sd x10, 40(x9)
li x10, 0xecbc805ccaa5ec22
sd x10, 48(x9)
li x10, 0x98467be33938219e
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
flt.d x19, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x19, f20, dyn
csrrs x15, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 3(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x18, x15, x20
fcvt.lu.s x13, f13, rdn
csrrs x13, fflags, x0
fence.i
sraiw x13, x15, 11
fence or, ir
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x15
fadd.s f20, f18, f18, rtz
csrrs x13, fflags, x0
fltq.d x18, f14, f19
csrrs x17, fflags, x0
ori x13, x16, 828
feq.s x13, f19, f19
csrrs x16, fflags, x0
fence.i
c.addiw x14, 10
sub x18, x19, x16
csrrwi x13, mtval, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, 3530009198317859299
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x14
c.mv x18, x16
csrrci x15, frm, 1
fcvt.d.l f17, x14, rdn
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
fence.i
fcvt.w.d x18, f20, rne
csrrs x14, fflags, x0
li x9, 2415919069
c.ld x14, 16(x9)
xor x18, x17, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
feq.d x15, f17, f17
csrrs x17, fflags, x0
fli.s f16, 0.25
csrrs x16, fflags, x0
froundnx.d f14, f14, dyn
csrrs x18, fflags, x0
fmsub.d f17, f17, f20, f18, rmm
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
c.sub x15, x13
fnmsub.s f15, f17, f13, f20, rtz
csrrs x20, fflags, x0
fence.i
add x14, x19, x20
remuw x13, x20, x18
li x18, 6
csrrw x16, fflags, x18
fcvt.s.lu f20, x15, dyn
csrrs x18, fflags, x0
sraw x18, x16, x13
fle.s x14, f14, f14
csrrs x18, fflags, x0
c.srli x15, 37
divw x15, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f19, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f17, f13, f19, f18, rtz
csrrs x20, fflags, x0
fcvt.wu.d x13, f13, rdn
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x17
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 7(x9)
xori x18, x15, 1621
li x9, 2415919056
lh x17, 5(x9)
remw x14, x13, x16
fround.s f19, f18, rdn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
c.addi16sp sp, 16
remuw x17, x14, x17
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, dyn
csrrs x17, fflags, x0
fli.s f20, 16.0
csrrs x16, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, 1546
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
remuw x18, x20, x16
remuw x16, x20, x16
fcvt.d.wu f15, x17
csrrs x14, fflags, x0
sub x16, x14, x20
li x20, -4915117339709441040
csrrw x20, dpc, x20
fnmsub.d f18, f19, f13, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f16, f17, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.srli x13, 58
fmsub.s f20, f17, f14, f18, dyn
csrrs x13, fflags, x0
csrrci x13, mtval, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, dyn
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 1
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x14, x17
fence.i
fleq.s x14, f17, f20
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x19
fence.i
c.lui x20, 0x11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, dyn
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x19, x16
c.xor x13, x14
sll x15, x17, x15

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