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
li x13, 0xd0a9438af314f607
li x14, 0x1569f7cdd11c91cf
li x15, 0x788e4becfbd6c296
li x16, 0xf494316cc9e30538
li x17, 0x95b6ac07591597e2
li x18, 0x2f19f018c33191ea
li x19, 0x21215467c64267a9
li x20, 0x8aed929114f5877c
li x8, 0xed90b55992f1e4c7
fmv.d.x f13, x8
li x8, 0x709978bba61c5cba
fmv.d.x f14, x8
li x8, 0xa4e976a4e623ec65
fmv.d.x f15, x8
li x8, 0xb6574acf25def563
fmv.d.x f16, x8
li x8, 0xe1ee47f0004bc884
fmv.d.x f17, x8
li x8, 0xf852b35ea54322
fmv.d.x f18, x8
li x8, 0x3f6ee0b52d17e317
fmv.d.x f19, x8
li x8, 0xb386320ada212b14
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68e26ddbbaa05ef5
sd x10, 0(x9)
li x10, 0x586b66b3389be982
sd x10, 8(x9)
li x10, 0x169cb0159afa076f
sd x10, 16(x9)
li x10, 0xab9a89c93ff52cdf
sd x10, 24(x9)
li x10, 0x9afc91a7a2927498
sd x10, 32(x9)
li x10, 0x8342bfd4894b56d6
sd x10, 40(x9)
li x10, 0xd54e147940e73fea
sd x10, 48(x9)
li x10, 0x35bae2093e8751d4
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
fence.i
fltq.d x14, f13, f14
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x16, 53
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x17, 57
li x2, 2415919052
c.sdsp x19, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
c.ebreak
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x20, x20, 927
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x18, x13
csrrwi x17, mcause, 22
fence.i
c.and x14, x14
c.andi x14, 23
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
feq.s x18, f15, f18
csrrs x14, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 3(x11)
csrrs x15, fflags, x0
fsqrt.d f18, f15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
addi x18, x17, -678
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
feq.d x18, f18, f17
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
srai x14, x16, 29
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.s x17, f17, dyn
csrrs x15, fflags, x0
ori x17, x13, 1555
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
slt x20, x14, x13
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1091181832
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, dcsr, x17
fsub.d f13, f14, f16, rdn
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 0(x9)
fmv.x.d x14, f19
csrrs x13, fflags, x0
slli x16, x13, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x15, x20, 580
fence.i
li x2, 2415919033
c.lwsp x18, 4(sp)
srai x13, x13, 30
c.xor x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rne
csrrs x14, fflags, x0
fsqrt.s f14, f17, rmm
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 6
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x13
fsqrt.s f15, f19, dyn
csrrs x20, fflags, x0
fmul.d f19, f19, f19, dyn
csrrs x17, fflags, x0
mulhu x18, x16, x17
fmaxm.s f19, f17, f13
csrrs x14, fflags, x0
mul x18, x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x17, f15, f15
csrrs x18, fflags, x0
fcvt.s.lu f14, x16, rne
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x19
fmul.s f18, f14, f18, rne
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x16
fsgnjn.s f17, f17, f14
csrrs x15, fflags, x0
sraw x17, x14, x15
fli.d f20, 0x1.0p-4
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 0(x12)
fmsub.s f13, f16, f20, f13, rup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x19, x20, 985
fmin.s f15, f17, f16
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
flt.d x20, f17, f16
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x13
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x13
c.xor x13, x13
c.ebreak
slt x19, x17, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x20
fence.i
fence.i
fmaxm.s f18, f13, f13
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup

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