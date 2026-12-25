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
li x13, 0x9dd92dd725ce9e4b
li x14, 0xd30ca50426e9b9ec
li x15, 0x76a930ca707cbc2d
li x16, 0xdd0b2ca1bba6e347
li x17, 0xc3c4a1a4479531e3
li x18, 0xa94d648fe876b2d8
li x19, 0xc0cbaff6c008e899
li x20, 0x7bc389a0fe5526f2
li x8, 0x1df18995e6d45738
fmv.d.x f13, x8
li x8, 0x9a62db0eb7e42f65
fmv.d.x f14, x8
li x8, 0x1bfcbe091ea192d3
fmv.d.x f15, x8
li x8, 0x1997899bace0c185
fmv.d.x f16, x8
li x8, 0x56743820e608a4fd
fmv.d.x f17, x8
li x8, 0x7f8e94461ab1cbb6
fmv.d.x f18, x8
li x8, 0xfbacd6a6fc2a59e2
fmv.d.x f19, x8
li x8, 0xb0db2198d0ed0287
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3664f4d3a61b5bb4
sd x10, 0(x9)
li x10, 0x1a3c9408f0f91bc8
sd x10, 8(x9)
li x10, 0x7ca4f25879b731bb
sd x10, 16(x9)
li x10, 0xc970a9fd063a569b
sd x10, 24(x9)
li x10, 0x791bac590952cb46
sd x10, 32(x9)
li x10, 0x51d6f349659953ae
sd x10, 40(x9)
li x10, 0xc461792a19fc90e3
sd x10, 48(x9)
li x10, 0xa6fb4e0e5683994e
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
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4917687444598033563 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3895065454988817899 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f17, f15
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fcvt.s.lu f20, x15, rne
csrrs x13, fflags, x0
fence.i
c.srai x15, 27
fcvt.lu.s x18, f19, dyn
csrrs x16, fflags, x0
c.ebreak
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x16
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 9(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
addw x17, x16, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
add x17, x18, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x15, x17, x13
fnmadd.s f16, f19, f15, f14, rup
csrrs x18, fflags, x0
fleq.s x20, f20, f19
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x17, x18
fdiv.d f13, f17, f15, rup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x20, -603
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
addw x15, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x15, 0xffff7
li x10, 2415919064
sh x14, 0(x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x20, -4
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x13
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x9)
divw x14, x19, x13
fadd.s f15, f16, f20, dyn
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x9)
div x18, x13, x16
fmul.s f14, f19, f15, rdn
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, 98
fcvt.w.s x19, f16, rdn
csrrs x19, fflags, x0
fence.i
c.or x14, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x16, x16, 7
fcvt.d.s f20, f14
csrrs x15, fflags, x0
c.sub x13, x14
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x12, 2415919042
ld x19, 10(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5789018323211035152 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x13, x15, x20
remu x18, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence w, rw
slli x13, x18, 24
fminm.s f16, f14, f20
csrrs x17, fflags, x0
fence.i
c.nop
divuw x15, x13, x15
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x19, x13
c.li x13, 17
li x15, -2139467975848347627
csrrs x18, cycle, x15
fsgnjx.s f17, f17, f16
csrrs x16, fflags, x0
remw x15, x14, x14
li x20, 22
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x20, mcause, x20
fmax.s f17, f14, f20
csrrs x20, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 14(x9)
fence.i
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x13
fcvt.s.l f16, x14, rmm
csrrs x18, fflags, x0
fence.i
c.addw x15, x15
fnmsub.d f16, f13, f15, f20, rne
csrrs x15, fflags, x0
fmv.w.x f17, x15
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x11)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x8)
fcvt.w.d x16, f17, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f16, f20, f13
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1188175630 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3898046880 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x19, 22
fminm.s f17, f20, f20
csrrs x20, fflags, x0
fclass.d x20, f13
csrrs x18, fflags, x0
fltq.d x16, f20, f13
csrrs x17, fflags, x0
fclass.s x20, f13
csrrs x14, fflags, x0
div x14, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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